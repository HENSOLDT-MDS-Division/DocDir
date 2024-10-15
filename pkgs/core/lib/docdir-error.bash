set -E
trap err ERR

DEBUG=${DEBUG:-0}
function err(){
  echo "${FUNCNAME[1]}(${BASH_LINENO[0]}): ${1:-exit $?}" >&2
  if [ "$DEBUG" != 0 ]; then
    for index in ${!BASH_LINENO[*]}; do
      echo -n "${BASH_LINENO[$index]}->${FUNCNAME[$(( index))]} " >&2
    done
    echo ""
  fi
  exit 1
}
