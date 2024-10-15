The data from the fields above is deduced from a DocDir `item`.
Therefor, special meta data fields are generated from existing glossaries or can be additionally defined with the namespace: `xmlns:glo="http://docdir.esg-gmbh.de/glossary"`.

* The `<term>` corresponds to the field `glo:term`.
* The `<abbreviation>` corresponds to the field `glo:abbr`.
* The `<description>` corresponds to the field `glo:desc`.

As source for collecting defined terms, abbreviations and descriptions serves the top level DocDir `fragment`.
The lookup for defined terms and abbreviations is scoped, the more local hit wins.
