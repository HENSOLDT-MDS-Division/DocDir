exec>&2

# SC2148: not needed since redo calls /bin/sh if #! is missing
shellcheck --external-sources --exclude=SC2148 \
  lib/*.bash

cd fixtures
find . -name '*.xml' -exec jing -c ../lib/docdir.rnc {} +
