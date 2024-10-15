# Tables

Small tables can be defined directly as a DOORS object according to [Markdown table](https://pandoc.org/MANUAL.html#tables) code.

 ```
| <header 1>      | <header 2>      | <header 3>                              |
| :-------------- | :-------..----: | --------------------------------------: |
| <first row>     | <data>          | Very long data entry                    |
| <second row>    | **<cell>**      | *<cell>*                                |
| <third row>     | **<cell>**      | *<cell>*                                |

Table: <caption>
```

A table caption can be added by `'Table: <caption>'`, or by using the short version `': <caption>'`.

Bigger tables should be defined externally as CSV file and can be included in DOORS as a DOORS object with the following content:

```
TBL <URL> wide,long
```

A table caption can be added to the last line of the CSV file after a blank line in order to separate the table content from the table caption.
Below is an example of a CSV file containing a table with a caption:

```
H1,H2
D1,D2
,
<caption>,
```
