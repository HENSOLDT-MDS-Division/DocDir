{ writeShellScriptBin, jq }:
writeShellScriptBin "ldap2user-db" ''
  set -eu
  exec ${jq}/bin/jq -s -f ${./user.jq} $@
''
