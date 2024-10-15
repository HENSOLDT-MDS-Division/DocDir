import "doors-basics" as doors;

def doorsModule:
[ { "name.txt":
    ( ."Modul URL"
    | split("urn=")[1] )
  , "text.md":
    ( if .E_Doc_Title | length > 0 then .E_Doc_Title else .Name end
    | "# " + . )
  , "redo.target": "meta.json"
  , "meta.json.1":
    ( { author: ( "urn:esg:user:" + ."Created By" )
      , date: ."Created On"
      , publisher: "esg"
      , language: ."DD_Language" # dd:urn:uuid:ab0acc72-4332-4608-a25f-c73bf31e5284?rel=implement
      , classification: ."DD_Classification" # dd:urn:uuid:acbeac4c-6d5a-4abe-b94d-65ef598857ab?rel=implement
      , "kdm:author": ( ."E_Author" // "!E_Author missing!" )
      , "kdm:date": ( ."E_Author_date" // "!E_Author_date missing!" )
      , "kdm:issue":
        ( ( ."E_Issue" // "" )
        | optional(length == 4; "0" + .) ) # TODO: DOORS author has to add leading zero
      , "kdm:number": ( ."E_Doc_Nr" // "!E_Doc_Nr missing!" )
      , "kdm:project": ( ."E_Doc_Nr_SAP" // "!E_Doc_Nr_SAP missing!" ) }
    | with_entries(select(.value != null))
    | tostring )
  , "@origin": doors::makeModulOrigin
  , "type.txt": "article" }
, ( select(."DD_Meta_Yaml" != null)
  | { "meta.yaml.2": (."DD_Meta_Yaml" | doors::removeRtf) } ) ]
| add
;

  .[]
| doorsModule
| base64_values
