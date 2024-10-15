import "doors-basics" as doors;

def doors2tree:
  . as $object
| optional
  ( has("Object Heading") | not
  ; error("Attribute Object Heading is not available") )
| optional
  ( has("Object Text") | not
  ; error("Attribute Object Text is not available") )
| optional
  ( has("DD_Object_Text_Type") and
    ( .DD_Object_Text_Type | type != "array" or length > 1 )
  ; error("Attribute DD_Object_Text_Type has to be an enumeration and max. one value is selected") )
| ( .DD_Object_Text_Type
  | if length > 0 then first else "RTF+Markdown" end )
  as $textType
| [ { "name.txt" : doors::makeObjectName
    , "alias.txt" : doors::makeAlias
    , "object_heading.\($textType)": ."Object Heading"
    , "object_text.\($textType)": ."Object Text"
    , "text.md": (if ."Object Heading" == null and ."Object Text" == null then "" else null end)
    , "redo.target": "meta.json"
    , "meta.json.1": doors::makeObjectMeta($metaAttr)
    , "relations.json": doors::makeRelations
    , "@origin": doors::makeObjectOrigin }
  , ( select(."DD_Meta_Yaml" != null)
    | { "meta.yaml.2": (."DD_Meta_Yaml" | doors::removeRtf) } )
  , ( select(."Absolute Number" == null)
    | { "@error":
        { "meta.json":
          ( { "@xmlns:log": "http://docdir.esg-gmbh.de/annotation/log"
            , "log:severity": "err"
            , "log:facility": "doors-import" }
          | tostring )
        , "text.md": "Permission denied!" } } )
  # ignore table cell
  , ( select(."TableType"[0] != "TableNone")
    | { ".docdir.ignore": "" } )
  , ( select(has("DD_Class"))
    | { "class.list": (."DD_Class" | optional(type == "array"; join("\n"))) })]
| add
  as $folderContent
| {}
| setpath(doors::makeFolderName($object."Object Number"); $folderContent)
# ignore table row (number - 1)
, if $object."TableType"[0] != "TableNone"
  then setpath( doors::makeFolderName($object."Object Number")[:-1]
              ; { ".docdir.ignore": "" } )
  else empty end
# ignore table (number - 2)
, if $object."TableType"[0] != "TableNone"
  then setpath( doors::makeFolderName($object."Object Number")[:-2]
              ; { ".docdir.ignore": "" } )
  else empty end
;

  map(doors2tree)
| deepMerge
| base64_values
