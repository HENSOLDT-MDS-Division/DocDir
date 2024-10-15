subfragments() {
  echo -n '<subfragments xmlns="http://docdir.esg-gmbh.de">'
  read -r NAME < 'name.txt' || true
  echo -n "<name>$NAME</name>"
  docdir-include ./*/fragment.xml
  echo -n '</subfragments>'
}

subfragments | docdir-c14n > "$3"
