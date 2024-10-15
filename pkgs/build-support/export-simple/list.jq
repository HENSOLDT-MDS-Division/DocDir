# dd:urn:uuid:918bc091-2da7-4719-bbb5-1f2ef845e664?rel=implement
import "xml" as xml;

def toArray:
  if type == "null" then []
  elif type == "array" then .
  else [.] end
;

def field:
  if type == "array" then join(", \n")
  else .
  end
;

def items:
  select(length > 0)
| ( [ foreach .[] as $i ({}; . * $i; .) ]
  | last
  | keys_unsorted )
  as $head
| [ $head
  , ( .[]
    | [ (getpath($head | .[] | [.]) | field) ])]
;

def article:
  select(.item | type == "array")
| { "\(."@name")":
      ( .item[1:]
      | if type == "array" then .
        elif type == "null" then [ { text: "empty" } ]
        else [.]
        end
      | items ) }
;

def docLink:
  { l: { Target: "#\(.)!A1" }
  , t: "s"
  , v: . }
;

def toc:
  { "0_TOC":
    [ [ .[]
      | .item
      | toArray
      | first ]
    | items
    | .[0]
    , ( .[1:][]
      | [ (.[0] | docLink), .[1:][] ] ) ] }
;

  .
| .articles.article
| toArray
| toc as $toc
| map(article)
| reduce .[] as $i ($toc; . + $i)
