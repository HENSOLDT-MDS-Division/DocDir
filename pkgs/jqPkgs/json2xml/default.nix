{ runCommandLocal, jq }: runCommandLocal "json2xml" { } ''
  DEST="$out/lib/jq"
  install -m 444 -D ${./json2xml.jq} "$DEST/json2xml.jq"
  ${jq}/bin/jq -en -L "$DEST" 'include "json2xml"; runtest'
''
