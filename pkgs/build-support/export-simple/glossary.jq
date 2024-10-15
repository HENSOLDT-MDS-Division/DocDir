import "xml" as xml;

  ."glo-entries".row
| map
  ( { "Alias path": ."alias-path"
    , "Abbreviation": .abbr
    , "Term": .term
    , "Description": .description
    , "URN": ."urn"
    , "Ignore count": ."num-ignored" | tonumber })
| { "glossary": [ (first | keys_unsorted), (.[] | [.[]]) ] }
