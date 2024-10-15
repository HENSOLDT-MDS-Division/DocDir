def origin:
{ "meta.json":
  ( { "@xmlns:origin": "http://docdir.esg-gmbh.de/annotation/origin"
    , "origin:url": . }
  | tostring) }
;

def comment($iid;$ikey):
{ "\(.value.created | split(":") | join ("-"))_\(.key + 1)":
    .value
  | { "name.txt": "urn:jira:issue:\($iid):cmnt:\(.id)"
    , "text.jira": .body
    , "@origin":
      ( "\($jiraurl)/browse/\($ikey)?focusedCommentId=\(.id)&page=com.atlassian.jira.plugin.system.issuetabpanels%3Acomment-tabpanel#comment-\(.id)"
      | origin )
    , "meta.json":
        { "author": ( "urn:esg:user:" + .author.name )
        , "date": .updated }
      | tostring }}
;

def issue:
{ "name.txt": "urn:jira:dummy"
, "text.md": "# JIRA batch container (do not use this fragment)"
, "default.xml.attrs.do": "echo 'xmlns:jira=\"http://docdir.esg-gmbh.de/jira\"'"
, "\(.fields.project.key)":
  { "alias.txt": "\(.fields.project.key)"
  , "name.txt": "urn:jira:project:\(.fields.project.id)"
  , "text.md": "# \(.fields.project.name)"
  , "type.txt": "article"
  , "@@origin": # hack: should be a fragment annotation, but subfragment is incomplete in case of partitioning issues; see doc.ext.JIRA
    ("\($jiraurl)/projects/\(.fields.project.key)"
    | origin )
  , "\(.id | tostring | padZero(10))_\(.key | split("-") | last)":
    ( .
    | { "author": ( "urn:esg:user:" + .fields.reporter.name )
      , "date": .fields.created | split("T")[0] }
      as $meta
    | { "name.txt": "urn:jira:issue:\(.id)"
      , "text.md": "# \(.fields.summary | @html)"
      , "@origin":
        ( "\($jiraurl)/browse/\(.key)"
        | origin )
      , "meta.json":
        ( $meta
        + { "shortName": .key }
        + ( .fields
          | with_entries
            ( select
              ( .key
              | includedin($metaAttr) )
            | .key |= "jira:" + .
            | .value |= if type == "array" then map(.name) else .name end ))
        | tostring )}
      + if (.fields.description) then
        { "1_Dscr":
          { "name.txt": "urn:jira:issue:\(.id):dscr"
          , "text.jira": "\(.fields.description // "")"
          , "meta.json": $meta | tostring }}
        else {} end
      + if (.fields.comment.total > 0) then
        { "2_Cmnts":
            [ ( { "name.txt": "urn:jira:issue:\(.id):cmnts"
                , "text.md": "# Comments" })
            , ( .id
                as $id
              | .key
                as $key
              | .fields.comment.comments
              | sort_by(.created)
              | to_entries
              | .[]
              | comment($id;$key) )]
          | add }
        else {} end )}}
;

  .
| if type == "array"
  then map(issue) | deepMerge
  else issue end
| base64_values
