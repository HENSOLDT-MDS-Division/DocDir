import "url" as url;

def cutWWWPref: optional(startswith("www."); .[4:]);

def makeOrigin:
{ "meta.json":
  ( { "@xmlns:origin": "http://docdir.esg-gmbh.de/annotation/origin"
    , "origin:url": .url.raw
    , "origin:description": .description }
  | tostring )}
;

def makeError:
{ "text.md": "<pre><code>\(@base64d | @html)</code></pre>"
, "meta.json":
  ( { "@xmlns:log": "http://docdir.esg-gmbh.de/annotation/log"
    , "log:severity": "err"
    , "log:facility": "extObjs" }
  | tostring )}
;

def handleObj:
{ (.alias[:8]):
    ( { "name.txt": (.name | @base64)
      , "@origin": (makeOrigin | with_entries(.value |= @base64))
      , "@error": (.error | optional(. != null; makeError | with_entries(.value |= @base64))) }
    + ( if has("error") then
        { "text.txt": ("<p>Error</p>" | @base64) }
        elif .ref.query."mime-type" == "text/csv" then
        { "text.csv": "SYM \(.path | @base64)"
        , "class.list":
          ( .ref.query.class
          | optional
            ( type == "string"
            ; split(",") | join("\n") | @base64 ))}
        else
        { object: "SYM \(.path | @base64)" }
        end ))}
;


  map
  ( .url |= if . != null then url::parse else { domain: "null" } end
  | .ref |= url::parse )
| group_by(.url.domain)
| map
  ( (first | "\(.url.domain?)")
    as $domain
  | { ( $domain | cutWWWPref ):
      ( { "name.txt": ( "urn:hash:sha256:\($name + $domain | @sha256)" | @base64 )
        , "text.md": ( "# \($domain)" | @base64 ) }
        + ( map(handleObj) | add ))})
| deepMerge
