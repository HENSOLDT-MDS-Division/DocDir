{ runCommandLocal }: runCommandLocal "xml" { } ''
  DEST="$out/lib/jq"
  install -m 444 -D ${./xml.jq} "$DEST/xml.jq"
''
