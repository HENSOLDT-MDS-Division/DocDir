def tree(id):
  { "\(id | last)":
    { "\(id | join("-")).json":
        tojson2(2)
      | @base64 }}
;

def dxljson2json:
  .[0] as $heading
| .[1:]
| map
  ( [$heading, .]
  | transpose
  | map({ key: first, value: last })
  | from_entries )
;

  .
| dxljson2json
| map
  ( if has("Modul URL") then
      tree(."Modul URL" | split("-") | .[-2:])
    else
      tree(."Object URL" | split("-") | .[-3:])
    end )
| deepMerge
