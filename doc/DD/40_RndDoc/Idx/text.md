# Index

DocDir will index certain structure elements before it is passed to the exporters.
The index can be used for the identification of document elements of an exported and distributed document.
Each index is relative to one document (`article`).
The index is only valid and can only be used in the same revision of a document.
The index is stored as a [`data-*` attribute][HTMLData] in the corresponding XHTML structure tag.

The following structure elements get an index stored in an attribute:

Fragments (`data-dd-fragment-idx`)
  ~ The DocDir item's first XHTML tag will get a fragment index, representing the fragment hierarchy by counting the preceding fragment on each level.

*S*ections (`data-dd-section-idx`)
  ~ A qualified section will get a section index, representing the section hierarchy by counting the preceding qualified sections on each level.
  ~ A qualified section is an XHTML section, which is the root tag of a DocDir item and whose parent fragment is an article or also a qualified section.

*P*reliminaries (`data-dd-prelim-idx`)
  ~ An XHTML section of class `prelim` will get a prelim index, counting the preceding preliminaries in one document.

*F*igures (`data-dd-figure-idx`)
  ~ An XHTML figure will get a figure index, counting the preceding figures in one document.

*T*ables (`data-dd-table-idx`)
  ~ An XHTML table with a caption will get a table index, counting the preceding tables in one document.

*R*eferences (`data-dd-reference-idx`)
  ~ A DocDir reference will get a reference index, counting the preceding DocDir references in one document.

All these indices will merge into one DocDir index (`data-dd-idx`), that identifies a fragment relative to a reader understandable scope.
The resulting DocDir index will use the section, prelim, figure, table, or reference index, in combination with the fragment index, delimited by a `-`.
For nested fragments inside a structure element, it will use the preceding structure index on its level and append the fragment index component relative to the structure level.

The DocDir index will be prefixed by a letter determining the structure type that is used as scope.

## Example

    A: article, S: qualified section, U: unqualified section
    D: div, T: table, TR: table row
    X#: fragment index on the level
    (): data-dd-idx, []: structure's data-dd-*-idx, {}: data-dd-fragment-idx

      A1
      | - P1                     (P1)             [0]           {1}
      | - S2                     (S1)             [1]           {2}
          | - S1                 (S1.1)           [1.1]         {2.1}
              | - S1             (S1.1.1)         [1.1.1]       {2.1.1}
              |   | - T1         (T1)             [1]           {2.1.1.1}
              |       | - TR1    (T1-1)           [1]           {2.1.1.1.1}
              |       | - TR2    (T1-2)           [1]           {2.1.1.1.2}
              |           |- TR2 (T1-2.1)         [1]           {2.1.1.1.2.1}
              | - S2             (S1.1.2)         [1.1.2]       {2.1.2}
              |   | - T1         (T2)             [2]           {2.1.2.1}
              | - S3             (S1.1.3)         [1.1.3]       {2.1.3}
              |   | - D1         (S1.1.3.0-1)     [1.1.3.0]     {2.1.3.1}
              |   | - S2         (S1.1.3.1)       [1.1.3.1]     {2.1.3.2}
              |   |   | - S1     (S1.1.3.1.1)     [1.1.3.1.1]   {2.1.3.2.1}
              |   | - D3         (S1.1.3.1-3)     [1.1.3.1]     {2.1.3.3}
              |       | - D1     (S1.1.3.1-3.1)   [1.1.3.1.0]   {2.1.3.3.1}
              |       | - U2     (S1.1.3.1-3.2)   [1.1.3.1.1]   {2.1.3.3.2}
              |           | - U1 (S1.1.3.1-3.2.1) [1.1.3.1.1.1] {2.1.3.3.2.1}
              | - T4             (T3)             [3]           {2.1.4}

For the path `A1 / S2 / S1 / S3 / D3 / D1`:

* the fragment index is: 2.1.3.3.1
* the section index is: 1.1.3.1.0
  * the first number is 1, because the `A1 / P1` is a prelim section and does no count
  * the fourth number is 1, because on the level of `A1 / S2 / S1 / S3 / D3`
    there is one preceding qualified section on that level
  * the fifth number is 0, because on the level of `A1 / S2 / S1 / S3 / D3 / D1`
    there is no preceding section on that level
* the resulting DocDir index is the combination:

                      S1.1.3.1-3.1
       section index  ^^^^^^^^
      fragment index          ^^^


[HTMLData]: https://html.spec.whatwg.org/multipage/introduction.html#extensibility
