import "xml" as xml;
import "docdir" as dd;
import "url" as url;

# dd:urn:uuid:47e54d51-7d0c-4187-8f7e-1cdcf41f1d40?rel=implement

def addparents($parent):
  .item.parents = $parent
| (.item.parents + [.item])
  as $child
| .subfragments.fragment[] |= addparents($child)
;

def splitted($char; f): split($char) | f | join($char);

def apply(f): if type == "array" then map(f) else f end;

# dd:urn:uuid:c040cb4e-9e1d-44e7-b88f-0d63ea692c11?rel=implement
def gatherParentsJiraStatus:
  .parents
| map
  ( .meta // {}
  | with_entries(select(.key | test("jira:"))))
| add
;

def gatherItem:
  .item
| .meta |= (. // {})
| optional
  ( .name | test("jira")
  ; .meta += gatherParentsJiraStatus )
| { "1_alias-path": ."alias-path"."#text"
  , "2_name": .name }
+ ( .meta
  | with_entries
    ( .value |= apply(xml::text)
    | .key |= "4_meta/" + . ) )
;

def gatherAnnotation:
  .annotation
| map
  ( .meta // {}
  | with_entries
    ( select(.key == "origin:url")
    | .value |= apply(xml::text)
    | .key |= "5_annotation/meta/" + . ))
| add
;

def gather: gatherItem + gatherAnnotation;

def toCsv:
  ( map(keys_unsorted)
  | flatten
  | unique )
  as $head
| ( $head
  | map
    ( splitted
      ( "/"
      ; map
        ( splitted
          ("_"
          ; optional
            ( length > 1
            ; .[1:] ))))))
, ( .[]
  | [ getpath($head | .[] | [.])
    | optional(type == "array"; join(",")) ])
| @csv
;

 .fragment # first object has only a fragment
| walk
  ( optional
    ( dd::isfrag
    ; .subfragments.fragment |= dd::toarray
    | .item.relations |= (.relation // [] | dd::toarray | map(select(.url.query.dir != "inverse")))
    | .annotation |= dd::toarray ))
| addparents([])
| [ recurse(.subfragments.fragment[]) ]
| dd::frags2db
  as $db
| map
  ( . as $src
  | .item.relations[]
  | .url
    as $link
  | ( $src
    | gather
    | ."3_revision" = $src.item."@rev"
    | with_entries(.key |= "1_src/" + .) )
  + ( { place: ."@ddsrc"
      , relation: .url.query.rel
      , definition: .url.query.def
      , "dest/type": .url.path[1]
      , "dest/revision": .url.query.rev }
    | with_entries(.key |= "2_link/" + .) )
  + ( $db[$link.path[0]]
    | (. != null)
      as $available
    | if $available then
        { "3_revision":
            optional($link.path[1] != "fragment"; .[$link.path[1]])
          | ."@rev"
        , "9_#items": (if $link.path[1] == "item" then 1 else [ recurse(.subfragments.fragment[]) ] | length end) }
      + gather
      | ."8_good-revision" = (($link.query.rev == null) or ($link.query.rev == .revision))
      else { "2_name": $link.path[0] } end
    | ."7_available" = $available
    | with_entries(.key |= "3_dest/" + .) ))
| toCsv
