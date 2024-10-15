{ jq
, writeScriptBin
, buildEnv
, jqPkg ? jq
, cmd ? "jq"
, plugins ? [ ]
}:
let
  env = buildEnv {
    name = "jq-with-plugins-env";
    paths = plugins;
  };
in
writeScriptBin cmd ''
  exec ${jqPkg}/bin/${cmd} -L "${env}/lib/jq" "$@"
''
