{ writeScriptBin
, jq
}: writeScriptBin "json2lua" ''
  exec ${jq}/bin/jq -rf "${./lua.jq}"
''
