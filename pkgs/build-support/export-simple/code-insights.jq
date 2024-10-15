def group_key:
  "\(."@project")-\(."@repo")"
;

def annotations:
  map(del(."@project",."@repo"))
| { "annotations": [  (.[]) ] }
| tostring
| @base64
;

  .insights.insight
| select(.!=null)
| group_by(group_key)
| map( { key: "code-insights-\(.[0] | group_key).json"
       , value: annotations } )
| from_entries
