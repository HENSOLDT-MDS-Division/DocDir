# Figure

A figure fragment defines a figure within the rendered DocDir document.
These figures are automatically added to a table of figures rendered to the document.
A figure fragment must contain at least the following files:

**type.txt:**

    figure

**text.txt**, containing the HTML element `figcaption` for defining a figure caption, e.g.:

See [doc/examples/WorkingDir/4_Fig/1_Fig/text.txt](https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir/blob/main/doc/examples/WorkingDir/4_Fig/1_Fig/text.txt)

**name.txt**, containing a URN, e.g.:

```{include=./name.txt}
```

A valid figure must contain a subfragment of type [][Img], see [doc/examples/WorkingDir/4_Fig/1_Fig](https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir/blob/main/doc/examples/WorkingDir/4_Fig/1_Fig).

Figures can be marked as *wide* by adding a file named `class.list`, see [doc/examples/WorkingDir/3_Img/3_WideImg/class.list](https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir/blob/main/doc/examples/WorkingDir/3_Img/3_WideImg/class.list).

[Img]: dd:urn:uuid:1b1ed287-725a-4b06-8917-42d1908f9599
