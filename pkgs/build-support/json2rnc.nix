{ runCommandLocal, jq }:

name:
file:

runCommandLocal "${name}-schema.rnc" { } ''
  ${jq}/bin/jq -r \
    '  map("element ${name}:\(. | gsub(" "; "_")) {text} *")
     | join(" & ")
     | "namespace ${name} = \"http://docdir.esg-gmbh.de/${name}\"\n\nitem.meta.content &= ${name}\n\n${name} = \(.)"
    ' \
    ${file} \
    > $out
''
