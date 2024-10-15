import "json2xml" as j2x;

def hasCaption: length > 1 and (.[-2] | all(. == ""));
def hasHead: length > 1;

# Data needs to be terminated for markdown evaluation with a newline.
def serialize: "\(.)\n";

def main:
  optional
  ( length < 1
  ; error("at least one row is needed") )
| { table:
    [ {}
    , ( select(hasCaption)
      | { caption: [ {}, (.[-1][0] | serialize) ] })
    , ( select(hasHead)
      | { thead:
          [ {}
          , ( .[0]
            | { tr:
                [ {}
                , map({ th: [{}, serialize]}) ]})]})
    , { tbody:
        [ {}
        , ( optional(hasCaption; .[:-2])
          | optional(hasHead; .[1:])
          | map({ tr: [ {}, map({ td: [{}, serialize]}) ]}) )]}]}
| j2x::main
;


def runtest:
  [ [ [ ["H1", "H2"]
      , ["D1", "D2"]
      , ["", ""]
      , ["CAP", ""] ]
    , "<table><caption>CAP\n</caption><thead><tr><th>H1\n</th><th>H2\n</th></tr></thead><tbody><tr><td>D1\n</td><td>D2\n</td></tr></tbody></table>" ]
  , [ [ ["D1", "D2"] ]
      , "<table><tbody><tr><td>D1\n</td><td>D2\n</td></tr></tbody></table>" ]
  , [ [ ["H1", "H2"]
      , ["D1", "D2"] ]
    , "<table><thead><tr><th>H1\n</th><th>H2\n</th></tr></thead><tbody><tr><td>D1\n</td><td>D2\n</td></tr></tbody></table>" ]]
| map
  ( select((first | main) != last)
  | . + [first | main] )
| optional
  ( length > 0
  ; error(tostring) )
;
