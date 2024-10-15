{ runCommandLocal, bash, openldap, ldif2json, docdir }:
let
  inherit (docdir) jq tree2dir;
in
runCommandLocal "gather-user" { } ''
  # dd:urn:uuid:259b3280-a405-4ebe-b0c7-05b5474bb86c?rel=implement
  mkdir -p $out/bin
  cat > $out/bin/gather-user <<EOF
  #!/usr/bin/env bash
  set -eux
  set -o pipefail
  if [ \$# -lt 4 ]; then
    echo "usage: \$0 <LDAP URI> <user> <base dn> <filter> [<password>]"
    exit 1
  fi
  PASS="\''${5:+-w} \''${5:--W}"
  ${openldap}/bin/ldapsearch \
    -x \
    -H "\$1" \
    -D "\$2" \
    \$PASS \
    -b "\$3" \
    "\$4" \
  | ${ldif2json}/bin/ldif2json \
  | ${jq}/bin/jq -f ${./out.jq} \
  | ${tree2dir}/bin/tree2dir
  EOF
  chmod +x $out/bin/gather-user
''
