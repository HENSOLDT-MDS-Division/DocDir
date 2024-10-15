def commonMeta:
{ "pbs:type": .type
, "pbs:status": .status
}
;

def commonText:
"\(.title)\n~ Status: \(.status)"
;

def textMd:
{ "text.md": join(" | ") }
;

def common:
{ "name.txt": .name
, "alias.txt": "\(.alias)!"
}
;

def metaJson:
{ "meta.json":
    ( add
    | tostring )
}
;

def relation($type):
  "dd:\(.)?rel=\($type)"
;

def relationsList:
{ "relations.list": join("\n") }
;

def locationText:
  to_entries
| map("[\(.key)](\(.value))")
| join(" ")
;

def artifact:
  [ common
  , ( [ commonMeta
      , { "link":
            ( .location
            | to_entries
            | map(
              { "href": .value
              , "label": .key } ) )
        }
      ]
    | metaJson )
  , ( [ commonText
      , "Location: \(.location | locationText)"
      ]
    | textMd )
  ]
| add
;

def configurationItem:
  [ common
  , ( [ commonMeta ] | metaJson )
  , ( [ commonText ] | textMd )
  , ( [ ( .contain // []
        | map(relation("contain")) )
      , ( .definedBy // []
        | map(relation("definedBy")) )
      ]
    | flatten
    | relationsList )
  ]
| add
;

def partitionTree($type; f):
  map(select(.type == $type))
| to_entries
| map
  ( { "\(.key)": (.value | f) })
| add
;

  .
  as $in
| {}
| [ setpath
      ( $artifactsRoot | split("/")
      ; $in | partitionTree("artifact"; artifact) )
  , setpath
      ( $configurationItemsRoot | split("/")
      ; $in | partitionTree("configuration-item"; configurationItem) )
  ]
| deepMerge
| base64_values
