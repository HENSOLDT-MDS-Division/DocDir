{ runCommandLocal, jq }: runCommandLocal "docdir-jq" { } ''
  DEST="$out/lib/jq"
  install -m 444 -D ${./docdir.jq} "$DEST/docdir.jq"
  ${jq}/bin/jq -en -L "$DEST" 'include "docdir"; runtest'
''
