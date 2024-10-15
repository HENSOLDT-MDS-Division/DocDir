{ runCommandLocal, jq }: runCommandLocal "url" { } ''
  DEST="$out/lib/jq"
  install -m 444 -D ${./url.jq} "$DEST/url.jq"
  install -m 444 -D ${./urldecode.jq} "$DEST/urldecode.jq"
  ${jq}/bin/jq -en -L "$DEST" 'include "url"; runtest'
''
