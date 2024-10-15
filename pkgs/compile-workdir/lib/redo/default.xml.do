#!/usr/bin/env bash
set -Eu
set -o pipefail

test "${REDO_TRACE:-0}" = 1 && set -o xtrace

# shellcheck source=lib/redo/docdir.bash
source './docdir.bash'

DIR="${2%/*}" # dirname
# fix substitution for $2 not containing a "/"
[ "$DIR" = "$2" ] && DIR="."
# fix annotation expects at least one "/" in DIR
DIR="./$DIR"
NS="http://docdir.esg-gmbh.de"

function printErr {
  local ERR="Error: "
  [ -f "$DIR/name.txt" ] && ERR+=" $(<"$DIR/name.txt")"
  local -a output=()
  output+=("$ERR $DIR: $1")
  if [ -z "$1" ]; then
    output+=(
      "  cmd: ${BASH_COMMAND}"
      "  exit: ${2}"
    )
  fi
  output+=("Backtrace:")
  for index in ${!BASH_SOURCE[*]}; do
    if [ "$index" -lt 2 ]; then
      # skip printErr and errMsg/err
      continue
    fi
    output+=("  ${BASH_SOURCE[$index]}:${BASH_LINENO[$((index - 1))]}@${FUNCNAME[$index]} ")
  done
  >&2 printf '>>> %s\n' "${output[@]}"
}

function errMsg {
  printErr "" "$1"
  exit "$1"
}

trap 'errMsg $?' ERR

function err {
  printErr "$1" 99
  exit 99
}

function getName {
  local NAME
  mapfile -tn 1 NAME < "$DIR/name.txt"
  echo -n "<name>${NAME[*]}</name>"
}

if [ "${IN_NIX_SHELL:-}" = "impure" ]; then
  function isFile {
    if [ -f "$1" ]; then
      redo-ifchange "$1"
    else
      redo-ifcreate "$1"
      false
    fi
  }
else
  function isFile {
    [ -f "$1" ]
  }
fi

function generate_meta {
  redo-ifchange "$2"
  local ATTRS
  mapfile -t ATTRS < "$2"
  ATTRS+=("xmlns=\"$1\"")
  yaml2xml --root="meta" --attrs="${ATTRS[*]}" "$3" \
  | xsltproc "$DOCDIR_COMPILE_WORKDIR_LIB/delete-unused-ns.xslt" -
}

function do_meta {
  if isFile "$DIR/meta.yaml"; then
    generate_meta "$1" "$2" "$DIR/meta.yaml"
  elif isFile "$DIR/meta.json"; then
    generate_meta "$1" "$2" "$DIR/meta.json"
  else
    echo -n "<meta/>"
  fi
}

function do_relations {
  echo -n "<relations>"
  if isFile "$DIR/relations.list"; then
    lua "$DOCDIR_COMPILE_WORKDIR_LIB/do-relations-list.lua" < "$DIR/relations.list"
  elif isFile "$DIR/relations.json"; then
    lua "$DOCDIR_COMPILE_WORKDIR_LIB/do-relations-json.lua" < "$DIR/relations.json"
  fi
  echo -n "</relations>"
}

function buildText {
  local CLASS=""
  if isFile "$DIR/class.list"; then
    read -r -d '' CLASS < "$DIR/class.list" || true
  fi
  local TYPE=""
  if isFile "$DIR/type.txt"; then
    read -r -d '' TYPE < "$DIR/type.txt" || true
  fi
  local TXT
  read -r -d '' TXT || true
  printf -v XML '<body xmlns="http://www.w3.org/1999/xhtml">%s</body>' "$TXT"
  xsltproc --stringparam type "$TYPE" --stringparam class "${CLASS//$'\n'/ }" "$DOCDIR_COMPILE_WORKDIR_LIB/text.item.xslt" - <<< "$XML"
}

function dd-html-tidy {
  LOG_FILE='text.tidy.log'
  if docdir-tidy -file "$DIR/$LOG_FILE"
  then
    :
  else
    if [ "$?" -eq "1" ]; then # warnings
      mkdir -p "$DIR/@@tidy"
      echo -e '```{include=../'$LOG_FILE'}\n```' > "$DIR/@@tidy/text.md"
      echo -e '"@xmlns:log": "http://docdir.esg-gmbh.de/annotation/log"\nlog:severity: err\nlog:facility: html-tidy' > "$DIR/@@tidy/meta.yaml"
    else
      err "$(<"$DIR/$LOG_FILE")"
    fi
  fi
}

function do_alias {
  local ALIAS
  if isFile "$DIR/alias.txt"; then
    read -r -d '' ALIAS < "$DIR/alias.txt" || true
  else
    local A="${DIR##*/}" # basename
    ALIAS="${A#*_}"
  fi
  local ALIAS_STRIPPED="${ALIAS%%!}"
  test -n "$ALIAS_STRIPPED" || err "empty alias is not allowed"
  echo -n "<alias>$ALIAS_STRIPPED</alias>"
  if [ "$ALIAS" != "$ALIAS_STRIPPED" ]; then
    echo -n '<aliasScope>article</aliasScope>'
  fi
}

function do_content {
  if isFile "$DIR/text.md"; then
    docdir--md2html "$DIR/text.md" | dd-html-tidy | buildText
  elif isFile "$DIR/text.txt"; then
    buildText < "$DIR/text.txt"
  elif isFile "$DIR/text.csv"; then
    csv2json < "$DIR/text.csv" | jq -r 'include "array2tbl"; main' \
    | docdir--md2html | dd-html-tidy | buildText
  elif isFile "$DIR/text.row.csv"; then
    csv2json < "$DIR/text.row.csv" | jq -r 'include "array2tbl"; main' \
    | docdir--md2html | dd-html-tidy \
    | xmllint --xpath "/table/tbody/tr" - \
    | buildText
  elif isFile "$DIR/text.item.md"; then
    docdir--md2html "$DIR/text.item.md" | dd-html-tidy \
    | xmllint --xpath "//li" - \
    | buildText
  elif isFile "$DIR/reference.txt"; then
    lua "$DOCDIR_COMPILE_WORKDIR_LIB/do-reference.lua" < "$DIR/reference.txt"
  elif isFile "$DIR/text.jira"; then
    docdir--jira2html "$DIR/text.jira" | dd-html-tidy | buildText
  elif redo-ifchange "$DIR/object"; then
    # more performant to do it here than in default.do
    docdir--store-add-item "$DIR/object" >&2

    local TYPE
    TYPE=$(file -L --mime-type -b "$DIR/object")

    # file returns image/svg if header <?xml...> is missing
    # we have to append the +xml
    if [ "$TYPE" = "image/svg" ]; then
      xmllint --noout "$DIR/object"
      TYPE="image/svg+xml"
    fi

    echo -n '<object>'
    if [ "$TYPE" = 'application/pdf' ]; then
      echo -n "<xhtml:object type=\"$TYPE\" data"
    else
      echo -n '<xhtml:img src'
    fi
    echo -n '="objects/'
    docdir-hash "$DIR/object"
    [[ "$TYPE" =~ [a-z]+/([a-z]+) ]]
    echo -n ".${BASH_REMATCH[1]}\" xmlns:xhtml=\"http://www.w3.org/1999/xhtml\" /></object>"
  else
    err "no type found; one of object, text or reference must be defined"
  fi
}

function item {
  echo -n "<item xmlns=\"$NS\">"

  # trigger custom build
  # dd:urn:uuid:5309fbe2-be55-4559-96a8-4059eb6959cb?rel=implement
  if isFile "$DIR/redo.target"; then
    local CUSTOM_TGTS
    readarray -t CUSTOM_TGTS <"$DIR/redo.target"
    redo-ifchange "${CUSTOM_TGTS[@]/#/$DIR/}"
  fi

  do_content

  do_relations

  local NAME
  read -r -d '' NAME < "$DIR/name.txt" || true
  [ "${NAME:0:4}" = "urn:" ] || err "name has to be a URN"

  echo -n "<name>$NAME</name>"
  do_alias
  do_meta "$NS" item.meta.xml.attrs
  echo -n '</item>'
}

function subfragments {
  echo -n "<subfragments xmlns=\"$NS\">"
  getName
  shopt -s nullglob
  docdir-include "$DIR"/*/fragment.xml
  echo -n "</subfragments>"
}

function fragment {
  echo -n "<fragment xmlns=\"$NS\">"
  getName
  docdir-include "$DIR/item.xml" "$DIR/subfragments.xml"
  echo -n "</fragment>"
}

function annotation {
  local ANNO_NS="$NS/annotation"
  [ -f "$DIR/name.txt" ] && err "name.txt is not allowed for annotation"
  echo -n "<annotation xmlns=\"$ANNO_NS\">"
  echo -n "<alias>@${DIR#*/@}</alias>" # needed for uniqueness in one fragment
  local TYPE='annotation'
  if [[ -e "$DIR/../item.xml" && "${DIR##*/}" =~ ^"@@".* ]]; then
    TYPE='item'
  elif [ -e "$DIR/../fragment.xml" ]; then
    TYPE='fragment'
  fi
  local TGT="$DIR/../$TYPE.xml"
  local NAME
  if [ -f "$DIR/../name.txt" ]; then
    read -r -d '' NAME < "$DIR/../name.txt" || true
  else
    NAME=$(docdir-name "$TGT")
  fi

  echo -n "<name>$NAME</name><reference>docdir:///$NAME/$TYPE?rev="
  docdir-hash "$TGT"
  echo -n "</reference><dda:text xmlns=\"http://www.w3.org/1999/xhtml\" xmlns:dda=\"$ANNO_NS\">"
  if isFile "$DIR/text.md"; then
    docdir--md2html "$DIR/text.md" | docdir-tidy
  elif isFile "$DIR/text.txt"; then
    docdir-tidy "$DIR/text.txt"
  fi
  echo -n '</dda:text>'
  do_meta "$ANNO_NS" annotation.meta.xml.attrs
  echo -n '</annotation>'
}

TGT="${2##*/}"

case "$TGT" in
'fragment')
  # build item before subfragments for following reasons:
  #  1. allow item to create fragments
  #  2. better performance with redo-c because one task is handled as
  #     implicitd job, which do not nead a job lease
  redo-ifchange "$DIR/item.xml"
  redo-ifchange "$DIR/subfragments.xml"
  ;;
'subfragments')
  DEPS=()
  shopt -s nullglob
  for DEP in "$DIR"/*/; do
    if [[ "$DEP" != */@* ]]; then
      if [ ! -e "$DEP"/.docdir.ignore ]; then
        DEPS+=("${DEP%/*}/fragment.complete")
      fi
    fi
  done
  [ "${#DEPS[@]}" -eq 0 ] || redo-ifchange "${DEPS[@]}"
  ;;
esac

# pipeling commands causes propagated errors, but results in better performance
"$TGT" | docdir-c14n > "$3"
