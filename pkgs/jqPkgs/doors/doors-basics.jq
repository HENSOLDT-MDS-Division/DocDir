def makeFolderName($objectNr):
  $objectNr
| split(".")
| map(split("-") | [ .[0], .[1] // "0" ] | map(padZero(3)) | join("-"))
;

def removeRtf:
  # partially copy from urldecode
  def unhex:
    if 48 <= . and . <= 57 then
      . - 48
    elif 65 <= . and . <= 70 then
      . - 55
    else
      . - 87
    end
  ;

  def bytes:
    def loop($i):
      if $i >= length then
        empty
      else
        16 * (.[$i] | unhex) + (.[$i+1] | unhex), loop($i+2)
      end
    ;
    [loop(0)]
  ;

  gsub("\\\\lquote"; "‘")
| gsub("\\\\rquote"; "’")
| gsub("\\\\ldblquote"; "“")
| gsub("\\\\rdblquote"; "”")
| gsub("\\\\'84"; "„")
| gsub( "\\{\\*?\\\\[^{}]+}|[{}]|\\\\\n?[A-Za-z]+\\n?(?:-?\\d+)?[ ]?" ; "")
| gsub("(\r+\n)+$"; "")
| gsub("^(\r+\n)+"; "")
| gsub("\r+\n"; "\n")
| gsub("\\\\~"; " ")
| gsub("\\\\'(?<c>[0-9a-fA-F]{2})"; .c | explode | bytes | implode)
;

def with_text(f):
  if type == "array" then
    map(with_text(f))
  elif type == "object" then
    with_entries(with_text(f))
  elif type == "string" then
    f
  else
    .
  end
;

def makeObjectName:
  ."Object URL" | split("urn=")[1]
;

def makeAlias:
  if (."Short Text" | length) > 0
  then ."Short Text"
  else ."Absolute Number" | tostring end
;

def makeObjectMeta($metaAttr):
  . as $in
| [ { "author": ( "urn:esg:user:" + ."Created By" )
    , "date": ."Created On" }
  , ( select((."DD_Set_Short_Name" // [ "True" ])[0] == "True")
    | { "shortName":
        ( if has("DD_Short_Name") then
            ."DD_Short_Name"
          | optional(type == "string"; removeRtf)
          else
            ."Object Identifier"
          end )})
  , ( select(has("C_Export_Allocation"))
    | { "view": ."C_Export_Allocation" })
    # dd:urn:uuid:b996f965-125a-43c6-9d0f-41eb50b92fea?rel=implement
  , ( select(has("Object External Out-Links"))
    | { "link": ( ."Object External Out-Links"
                | map({ "label": .[0], "href": .[1] }))})
  , ( $metaAttr
    | with_entries
      ( .key
        as $namespace
      | .value[]
        as $path
      | $in
      | { key: ($namespace + ":" + ($path | gsub(" "; "_")))
        , value: (.[$path] | select(. != null) | with_text(removeRtf)) }))]
| add
| tostring
;

def makeRelations:
  ."Object URL of Out-Links"
| optional(type == "string"; split(" ")) # support of old data format
| map(split("urn=")[1] | "dd:" + . + "?rel=doorsOut")
| tostring
;

def makeObjectOrigin:
{ "meta.json":
    ( { "@xmlns:origin": "http://docdir.esg-gmbh.de/annotation/origin"
      , "origin:url": ."Object URL" }
    | tostring) }
;

def makeModulOrigin:
{ "meta.json":
    ( { "@xmlns:origin": "http://docdir.esg-gmbh.de/annotation/origin"
      , "origin:url": ."Modul URL" }
    | tostring) }
;
