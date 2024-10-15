#!/usr/bin/env bash
set -eu
set -o pipefail

redo-always

redo-targets | xargs rm -f

DOCDIR_STORE_PATH=$(realpath "${DOCDIR_STORE_PATH:-./store}")

# redo-apenwarr and compatible implementations store build information in .redo/
# Removing the store frees disk space by removing the only hard links
# pointing on outdated fragments.
rm -rf .redo/ "$DOCDIR_STORE_PATH"

# redo-c generates .dep.* and .lock.* files, which contain the build information
# text.tidy.log is created using the echo command in default.xml.do
find . \(                                                                     \
  -name ".dep.*" -o -name ".lock.*" -o -name ".depend.*" -o -name ".target.*" \
  -o -name "text.tidy.log"                                                    \
\) -delete
