def main:
  optional
  ( type == "array"
  ; .[] )
| if type == "object" then
    to_entries[]
  | .value |= (. // [])
  | { tag: .key
    , attr:
      ( .value[0] // {}
      | to_entries
      | map
        ( select(.value)
        | " \(.key)=\"\(.value)\"")
      | add )
    , data:
      ( .value[1:]
      | map(main)
      | add )}
  | if .data | length > 0 then
      "<\(.tag)\(.attr // "")>\(.data)</\(.tag)>"
    else
      "<\(.tag)\(.attr // "")/>"
    end
  else
    "\(. // "")"
  end
;

def runtest:
  [ [ { a: [ {b:1}, 2] }, "<a b=\"1\">2</a>" ]
  , [ {a}, "<a/>" ]]
| map
  ( select((first | main) != last)
  | . + [first | main] )
| optional
  ( length > 0
  ; error(tostring) )
;

