# Abbreviation Tables

An abbreviation table can be inserted at any place in the current document.

The table layout must be specified by the author as depicted below,
 it's content is automatically generated and inserted at the DocDir data placeholder 'abbreviation-rows'.

Abbreviation elements are specified through the attributes `glo:abbr` and `glo:term` in any DocDir fragment,
 as specified in [][Glo],
 and will be added to the generated table, when used in the document at least once.

```
<table>
  <thead>
    <tr><th>Abbreviation</th><th>Term</th></tr>
  </thead>
  <tbody data-dd-placeholder="abbreviation-rows"/>
</table>
```
[DDAbbrev]: dd:urn:uuid:9ee5feff-d175-4c69-842f-2a1567e969f5
[Glo]: dd:urn:uuid:5387db81-63ec-4da7-9fb9-a4d194b284ba
