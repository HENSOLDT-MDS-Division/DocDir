# Table

Tables can be created in extended Markdown format as

```
| a | b | 3 |
|---|:-:|--:|
| a | b | 3 |
   : caption
```

and are rendered to

| a | b | 3 |
|---|:-:|--:|
| a | b | 3 |
   : caption

Colons can be used to align columns.

Bigger tables can be created in extended Markdown format as

```
-------------------------------------------------------------
 Centered   Default           Right Left
  Header    Aligned         Aligned Aligned
----------- ------- --------------- -------------------------
   First    row                12.0 Example of a row that
                                    spans multiple lines.

  Second    row                 5.0 Here's another one. Note
                                    the blank line between
                                    rows.
-------------------------------------------------------------
```

and are rendered to

-------------------------------------------------------------
 Centered   Default           Right Left
  Header    Aligned         Aligned Aligned
----------- ------- --------------- -------------------------
   First    row                12.0 Example of a row that
                                    spans multiple lines.

  Second    row                 5.0 Here's another one. Note
                                    the blank line between
                                    rows.
-------------------------------------------------------------
