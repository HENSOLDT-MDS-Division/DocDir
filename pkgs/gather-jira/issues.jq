# When IT department add a custom field, all objects are updated.
# Ignoring empty custom fields reduces a lot of change noise.
def filterCustomFields:
  .fields |=
    with_entries
    ( select
      ( ( .key
        | startswith("customfield_") ) and
        ( .value
        | type == "null" or
          type == "array" and length == 0 )
      | not ))
;

  .
| map
  ( { "\(.id).json":
      ( filterCustomFields
      | tojson2(2)
      | @base64 )})
| add
