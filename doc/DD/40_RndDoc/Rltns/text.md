# Relations

The relations that exist between fragments can be rendered as table rows,
 to make them visible in the document body.
This is especially useful for non-interactive exports like PDF,
 where the render space near the fragment is limited.
One use-case for this is to render traceability data.

The relations that shall be rendered are selected mainly by

- the source fragment and
- the destination fragment.

Relations defined in the sub-tree of a source fragment that point into the sub-tree of a destination fragment are considered to be rendered.
Additionally the relations that are considered to be rendered can be further filtered by their respective relations type and direction.

The table rows are automatically generated and inserted at the DocDir data placeholder of type `relation-rows`, like:

```
<table>
  <caption>Caption</caption>
  <thead>
    <tr><th>Source Column</th><th>Destination Column</th></tr>
  </thead>
  <tbody data-dd-placeholder="relation-rows" data-dd-relation-source="source" data-dd-relation-destination="target" data-dd-relation-type="refine" data-dd-relation-direction="direct" />
</table>
```

The following parameters of this placeholder can be specified:

`data-dd-relation-source`
~ Specifies the relation type, inside the placeholders relations (e.g. in `relations.list`), that is used to determine the source fragments.

`data-dd-relation-destination`
~ Specifies the relation type, inside the placeholders relations (e.g. in `relations.list`), that is used to determine the destination fragments.

`data-dd-relation-type`
~ Specifies the relation type filter of relations between source and destination fragments.

`data-dd-relation-direction`
~ Specifies the direction filter of relations between source and destination fragments.
  
  - `direct`: source -> destination
  - `inverse`: source <- destination
  - `bidirect`: source <-> destination
