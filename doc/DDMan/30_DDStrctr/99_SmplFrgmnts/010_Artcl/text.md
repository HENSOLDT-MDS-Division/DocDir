# Article

An article fragment defines a new document within a DocDir repository, thus creates a new working directory.
It is the root node of the DocDir tree of this document and must contain at least the following files:

**type.txt:**
```{include=./../../../type.txt}
```

**text.md**, starting with a number sign (`#`) followed by the document title, e.g.:
```{include=./../../../text.md}
```

**name.txt**, containing a URN, e.g.:
```{include=./../../../name.txt}
```


Additional meta fields for configuration and data management (KDM), e.g. issue or document number, can be additionally added, see [`doc/examples/PDFTmpl`](https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir/blob/main/doc/examples/PDFTmpl), and will be rendered to the title page.
To use the predefined set of KDM meta fields, the XML namespace `xmlns:kdm` has to be added to the article fragment by adding a file, see [`doc/examples/PDFTmpl/default.xml.attrs.do`](https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir/blob/main/doc/examples/PDFTmpl/default.xml.attrs.do).

[SignPage]: dd:urn:uuid:24ec1e1b-8d3d-46b8-b63b-61a8d879165e
