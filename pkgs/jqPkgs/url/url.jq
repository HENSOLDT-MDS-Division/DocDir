# inspired from
# https://github.com/stedolan/jq/issues/537
# added query splitting and fix problem when no query is given
include "urldecode";


def serialize:
  [ .scheme
  , "://"
  , ( .domain // empty )
  , ( .port
    | select(length > 0)
    | ":"
    , . )
  , ( .path
    | select(length > 0)
    | "/"
    , join("/") )
  , ( .query
    | select(length > 0)
    | to_entries
    | map("\(.key | @uri)=\(.value | @uri)")
    | "?"
    , join("&") )
  , ( .fragment
    | select(length > 0)
    | "#"
    , . )]
| add
;

def parse:
  . as $in
| capture("^((?<scheme>[^:/?#]+):)?(//(?<authority>(?<domain>[^/?#:]*)(:(?<port>[0-9]*))?))?((?<path>[^?#]*))?(\\?(?<query>([^#]*)))?(#(?<fragment>(.*)))?")
| .raw = $in
| .query |=
  ( . // ""
  | split("&")
  | map
    ( split("=")
    | select(first | length > 0)
    | { key: (first | urldecode)
      , value: (last | optional(length > 0; urldecode)) })
  | from_entries )
| .path |= (. // "" | split("/") | .[1:])
| with_entries(select(.value | length > 0 and . != 0)) # remove_unneeded
;

def test:
  . as $in
| parse
| serialize
| $in == .
;

def cases_pos:
[ "a://a"
, "b://a/"
, "c://a?b=https%3A%2F%2Fexample.com%2Ftest" ]
;

def cases_neg:
[ ":a://a/"
, "b://a?" ]
;

def execcase(f; err):
  { input: .
  , passed: f }
| optional
  ( .passed | not
  ; .err = err )
;

def runtest:
  []
| . +
  ( cases_pos
  | map(execcase(test; parse | serialize) | .case = "pos") )
| . +
  ( cases_neg
  | map(execcase(test | not; parse | serialize) | .case = "neg") )
;

def inv_parse: .raw;
