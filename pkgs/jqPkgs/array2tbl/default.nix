{ runCommandLocal, jqWrapper, jqPkgs }: runCommandLocal "array2tbl" { } ''
  DEST="$out/lib/jq"
  install -m 444 -D ${./array2tbl.jq} "$DEST/array2tbl.jq"
  ${jqWrapper.override { plugins = with jqPkgs; [ json2xml ]; }}/bin/jq -en -L "$DEST" 'include "array2tbl"; runtest'
''
