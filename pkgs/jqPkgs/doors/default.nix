{ runCommandLocal }: runCommandLocal "doors" { } ''
  DEST="$out/lib/jq"
  install -m 444 -D ${./doors-basics.jq} "$DEST/doors-basics.jq"
''
