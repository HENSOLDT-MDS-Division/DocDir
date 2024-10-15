The DOORS importer treats the DOORS attributes `Object Text` and `Object Heading` per default as `RTF+Markdown`.
The author can define an enumeration attribute `DD_Object_Text_Type` to select how text and heading shall be treated by the importer.
Possible values are:

`RTF+Markdown`
~   What you see is what you get.
    RTF is converted to Markdown and processed as Markdown text `text.md`.
    If Markdown control symbols are used (e.g. `-` for unordered lists), this symbol has to be free from RTF controls like italic or bold).

`Text+Markdown`
~   Only text itself (no bold, italic, ...) is processed.
    RTF is removed and processed as Markdown text `text.md`.
    This allows to write HTML for e.g. the generator functions.
