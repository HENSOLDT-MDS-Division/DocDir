exec>&2

# SC2148: not needed since redo calls /bin/sh if #! is missing
shellcheck --source-path=$DOCDIR_CORE_LIB --external-sources --exclude=SC2148 \
  lib/redo/*
