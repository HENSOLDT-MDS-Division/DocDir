echo "\\startluacode"

TMP=$(mktemp -d)
for img in "$ARTWORK"/*.svg; do
  BASE=$(basename "$img")
  NAME=${BASE%%.*}
  PDF="$TMP/$NAME.pdf"
  inkscape "$img" --export-dpi=600 --export-filename="$PDF"
  echo -n "local $NAME = mime.unb64(\""
  base64 -w0 "$PDF"
  echo "\")"
  echo "figures.setmemstream(\"$NAME\", $NAME)"
done

echo "\\stopluacode"
