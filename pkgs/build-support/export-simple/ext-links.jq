import "url" as url;

  .extO.ref
| if type == "array" then
    .
  elif type == "null" then
    []
  else
    [.]
  end
| map
  ( url::parse
  | { name: .path[0]
    , dname: $dname
    , url: .query.extObj
    , ref: .raw } )
