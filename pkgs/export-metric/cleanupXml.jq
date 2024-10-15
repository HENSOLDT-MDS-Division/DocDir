  .children
| walk
  ( optional
    ( type == "object"
    ; with_entries(select(.key | startswith("@xmlns") | not))
    | optional
      ( has("name")
      ; .children |= (. // [] | optional(type != "array"; [.])) )
    | optional
      ( has("@type")
      ; ."@type"
        as $type
      | ."#text"
      | if $type == "integer" then
          tonumber
        elif $type == "boolean" then
          . == "true"
        else
          .
        end )))
