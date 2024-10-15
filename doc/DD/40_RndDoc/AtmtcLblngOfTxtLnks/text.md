# Automatic labeling of text links

DocDir links within text data with no explicitly defined label automatically get a label while the document is being built.

The label of links to a section or paragraph of a document contains the document alias name,
 and the DocDir index.
The label of links to a figure/table of a document contains the document alias name,
 and the DocDir figure/table index.
When the link points to a section in the same document, the document alias name shall be omitted.

The following types of labels (and its combinations) may occur within a document, for example:

[SQAP]
  ~ Link to the SQAP document.

[SQAP] § 3.5
  ~ Link to the external SQAP document, section 3.5.

§ 3.5
  ~ Link to section 3.5 of the current document.

Figure 3
  ~ Link to figure 3 of the current document.

Table 3
  ~ Link to table 3 of the current document.

T3-1
  ~ Link to the first subfragment (row) of table 3 of the current document.
