  [ recurse(.children[]).count
  | to_entries
  | .[] ]
| group_by(.key)
| .[]
| [ first.key
  , ( [ .[].value ]
    | add )]
| join(" ")
