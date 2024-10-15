#!/usr/bin/env bash
set -eu

# trigger pre build hook
redo-ifchange "$2.prebuild"

redo-ifchange "$2.xml"
:>"$3" # touch

DIR="${2%/*}" # dirname
[ "$DIR" = "$2" ] && DIR="."

for ANNO in "$DIR"/@*/; do
  if [ -e "$ANNO" ] ; then
    redo-ifchange "${ANNO}annotation.complete"
  fi
done

if [ "${2##*/}" = "fragment" ]; then
  # Using $DIR inside find would cause issues for directories with * or [] in their name.
  pushd "$DIR" &> /dev/null
  find . \( -path "./@*/annotation.xml" \
       -or -path "./fragment.xml" \
       -or -path "./item.xml" \
       -or -path "./subfragments.xml" \) \
       -exec docdir--store-add-item {} + >&2
  popd &> /dev/null
fi

# trigger post build hook
redo-ifchange "$2.postbuild"
