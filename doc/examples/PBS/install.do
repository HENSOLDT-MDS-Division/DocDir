#shellcheck shell=dash
exec>&2
set -e

redo-ifchange tree2dir.json
TREE2DIR="$(pwd)/tree2dir.json"

cp -r --no-preserve="mode" "${ddenv:?}/." "${out:?}"
cd "$out"
tree2dir < "$TREE2DIR"
