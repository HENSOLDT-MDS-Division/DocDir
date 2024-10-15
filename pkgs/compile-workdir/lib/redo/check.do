#!/usr/bin/env bash

set -eu

redo-ifchange 'all'

SCHEMA_ALL="${SCHEMA_ALL:-}"
if [ -z "$SCHEMA_ALL" ]; then
  echo 'check.do: Skipping because variable SCHEMA_ALL is not set or empty' >&2
  exit 0
fi

find . -type f \( -name 'fragment.xml' \
     -o -name 'item.xml' \
     -o -name 'annotation.xml' \) \
     -a -exec jing -c "$SCHEMA_ALL" {} + >&2 \
  || (echo "error: failed to check RelaxNG schema:"; cat "$SCHEMA_ALL"; exit 1) >&2
