def user:
{ "\(.value.company)":
  { "name.txt": "urn:hash:sha256:\("ldap:company:\(.value.company)" | @sha256)"
  , "text.md": "# \(.value.company)"
  , "\(.value.department)":
    { "name.txt": "urn:hash:sha256:\("ldap:company:\(.value.company):department:\(.value.department)" | @sha256)"
    , "text.md": "# \(.value.department)"
    , "\(.key)":
      .value
    | { "name.txt": "urn:esg:user:\(.shortName)"
      , "text.md": "\(.displayName)<br/>Tel.: \(.telephone)<br/>E-Mail: [\(.mail)](mailto:\(.mail))"
      , "meta.json":
        ( { "user:givenname": .givenName
          , "user:surname": .surname
          , "user:office": .office
          , "user:department": .department
          , "user:company": .company }
        | tostring ) }}}}
;

  to_entries
| map(user)
| deepMerge
| base64_values
