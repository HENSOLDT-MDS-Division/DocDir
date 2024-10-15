def decode:
if type == "string" then
  [@base64d]
elif type == "array" then
  map(@base64d)
else
  [empty]
end
;

def getField($name):
  [ (."\($name)" // empty)
  , (."\($name):" | decode) ]
| flatten
| if length == 0 then
    null
  elif length == 1 then
    .[]
  else
    .
  end
;

def user:
{ shortName:
    getField("sAMAccountName")
  | ascii_downcase
, displayName: getField("displayName")
, givenName: getField("givenName")
, surname: getField("sn")
, mail: getField("mail")
, telephone: getField("telephoneNumber")
, mobile: getField("mobile")
, office: getField("physicalDeliveryOfficeName")
, department: getField("department")
, company: getField("company")
, language: getField("msExchUserCulture")
, memberOf: getField("memberOf")
, thumbnail: ."thumbnailPhoto:" }
;

  map
  ( user
    as $u
  | { key: $u.shortName
    , value: $u })
| from_entries
