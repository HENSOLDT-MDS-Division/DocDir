set -eu

DOCDIR_STORE_PATH=$(realpath "${DOCDIR_STORE_PATH:-./store}")
export DOCDIR_STORE_PATH

mkdir -p "$DOCDIR_STORE_PATH/entities" "$DOCDIR_STORE_PATH/objects" "$DOCDIR_STORE_PATH/annotations"
touch "$DOCDIR_STORE_PATH/.docdir.ignore"

redo-ifchange "fragment.complete"

ln -f "fragment.xml" "$DOCDIR_STORE_PATH/HEAD"
