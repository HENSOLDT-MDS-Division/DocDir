# Definition List

A definition list serves as a glossary and contains all abbreviations and terms that occur within the document where the definition list was generated for.

DocDir lists the definitions automatically where a DocDir data placeholder of type `definitions` is detected,
 e.g. where the following appears:

```
<div data-dd-placeholder="definitions" />
```

The definitions are sorted alphabetically by its term.
A definition list entry is structured as follows:

```
<term> (<abbreviation>)
~ <description>

```
