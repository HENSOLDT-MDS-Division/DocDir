import "xml" as xml;

  .annos.an
| map
  ( { "item/aliaspath": ."alias-path" | xml::text | (. // "")
    , "item/rev": .item."@rev"
    , "item/name": .name."#text"
    , "item/shortname": .shortname | (. // "")
    , alias: .alias | xml::text
    , reference: .reference | xml::text
    , logfacility: ."log:facility" | xml::text
    , logseverity: ."log:severity" | xml::text
    , text: .text | xml::text })
| { "log-annotations": [ (first | keys_unsorted), (.[] | [.[]]) ] }
