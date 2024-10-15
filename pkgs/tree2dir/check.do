exec>&2
set -eu

cargo clippy --release
cargo fmt -- --check

set -o xtrace

PROG="cargo run --"

$PROG <tree.json
test -d f1
test -f f1/emptyfile
test -f f1/t1
! test -f f1/null
test -d f1/emptyfolder

echo "folder exists already"
$PROG <tree.json
rm -rf f1

echo "file exists already"
$PROG <tree.json && false || test "$?" = "1"
rm -rf f1

echo "false Database (Base64)"
$PROG <tree_notBase64.json && false || test "$?" = "2"
rm -rf f1

echo "not a json format"
$PROG <tree_noJSON.json && false || test "$?" = "1"
rm -rf f1

echo "slash in file name"
$PROG <tree_fileSlash.json && false || test "$?" = "2"
rm -rf t11

echo "two adjacent folders"
$PROG <tree_TwoAdjacentFold.json
rm -rf f1 f2

echo "JSON object null"
$PROG <tree_null.json

echo "empty JSON object"
$PROG <tree_emptyObj.json
