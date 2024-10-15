def serialize:
if type == "array" then
  "{"
, ( .[]
  | serialize
  , "," )
, "}"
elif type == "object" then
  "{"
, ( to_entries
  | .[]
  | "[\(.key|serialize)]=\(.value|serialize)"
  , "," )
, "}"
else
  @json
end
;

  [ "return "
  , serialize ]
| add
