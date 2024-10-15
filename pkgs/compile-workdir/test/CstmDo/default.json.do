TMP_JSON=$(mktemp -d)

for y in "$2".yaml.* ; do
  yaml2json <"$y" >"$TMP_JSON/${y##*.}"
done

jq -s 'add' "$TMP_JSON"/* "$2".json.*
