function docdir-c14n {
  xmllint --c14n11 -
}

function docdir-name {
  xmllint --xpath "//*[local-name() = 'name']/text()" "$1"
}

function docdir-include {
  if [ "$#" -gt 0 ]; then
    echo -n '<include xmlns="http://docdir.esg-gmbh.de">'
    docdir-hash --sep '</include><include>' "$@"
    echo -n '</include>'
  fi
}
