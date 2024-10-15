# List Export

A DocDir fragment can be rendered in a list.
The list is defined as a spreadsheet (a workbook that contains sheets).
All articles in a workbook are listed in the first sheet known as `TOC` (table of contents).
The items of one article are collected in its own sheet inside a workbook.
If an article has no subfragments (e.g. bibliography entries), it is only listed in the `TOC` without a separate sheet.

The DocDir items are rendered into columns that display:

* the index (inside an article)
* the document alias (inside the `TOC`)
* the text
* the relations
* the name
* the alias-path
* all meta fields (dynamic)

If any field has more than one value, they are joined into one column and separated by a `, \n`.
