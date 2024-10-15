# Preliminary Matter

Preliminary pieces of text (like e.g. a foreword or edition notice) are to be marked within DOORS by a DOORS attribute of type `enum` named "DD_Class".
This attribute should be set to "prelim" for all DOORS object headings, whose content should be rendered to an unnumbered section of the document.

The DOORS importer reads this optional attribute and stores the information in the metadata of this fragment.
