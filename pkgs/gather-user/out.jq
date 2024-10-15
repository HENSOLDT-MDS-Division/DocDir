def user:
{ "\(.sAMAccountName).json":
  ( .
  | with_entries
    ( select
      ( .key
      | includedin
        ( [ "mobile"
          , "displayName"
          , "displayName:"
          , "mail"
          , "givenName"
          , "givenName:"
          , "sn"
          , "sn:"
          , "physicalDeliveryOfficeName"
          , "telephoneNumber"
          , "sAMAccountName"
          , "msExchUserCulture"
          , "thumbnailPhoto:"
          , "memberOf"
          , "company"
          , "department"] )))
  | tojson2(2)
  | @base64 )}
;

  .
| map(user)
| add
