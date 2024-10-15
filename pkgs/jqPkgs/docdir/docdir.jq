def isfrag: type == "object" and has("item");

def frags2db:
  map
  ( { key: .item.name
    , value: . })
| from_entries
;

def toarray:
if not then
  []
elif type == "array" then
  .
else
  [.]
end
;

def flatten_object:
  [ paths(type != "object") as $path
  | { "key": $path | join("")
    , "value": getpath($path) } ]
| from_entries
;

def item_tree2dir:
  { "name.txt": .name
  , "alias.txt": .alias
  , "meta.json": ( .meta | tostring )
  , "relations.json": ( (.relations // []) | tostring )
  , "text.md"
  , "text.txt"
  }
;

def fragment_tree2dir($root):
  .
  as $in
| {}
| [ ( setpath
      ( $root
      ; $in | item_tree2dir ) )
  , ( ($in | .subfragments // [])
    | to_entries
    | .[]
    | .key as $key
    | .value
    | fragment_tree2dir([ ($root | .[]), ($key | tostring) ]) )
  ]
| deepMerge
;

def runtest:
  { "A":
    { "B":
      { "name.txt": "urn:uuid:e406d5d6-285b-41b7-b519-2ff2ad6ef6ee"
      ,"alias.txt": "A"
      ,"meta.json": "null"
      ,"relations.json": "[\"dd:urn:uuid:d4bff6cd-63d8-4814-b4eb-95b7e9f2c056?rel=refine\"]"
      ,"text.md": "# Section"
      ,"text.txt": null
      , "0":
        { "name.txt": "urn:uuid:d4bff6cd-63d8-4814-b4eb-95b7e9f2c056"
        , "alias.txt": "Intro"
        , "meta.json": "{\"date\":\"2023-06-21\",\"srs:\":{\"derived\":true},\"type\":\"info\"}"
        , "relations.json": "[]"
        , "text.md": "This is some **markdown** text."
        , "text.txt": null}}}}
  as $fixture
| { name: "urn:uuid:e406d5d6-285b-41b7-b519-2ff2ad6ef6ee"
  , alias: "A"
  , "text.md": "# Section"
  , relations: [ "dd:urn:uuid:d4bff6cd-63d8-4814-b4eb-95b7e9f2c056?rel=refine" ]
  , subfragments: [
    { name: "urn:uuid:d4bff6cd-63d8-4814-b4eb-95b7e9f2c056"
    , alias: "Intro"
    , "text.md": "This is some **markdown** text."
    , meta:
        { date: "2023-06-21"
        , "srs:": { derived: true }
        , type: "info" } } ] }
| fragment_tree2dir("A/B" | split("/"))
| if . != $fixture
  then debug | error("unexpected output!")
  else . end
;
