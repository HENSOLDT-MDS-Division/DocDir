# Signature Page

The author can decide to override the rows on this page by specifying a custom set of signatures.
Therefore, the author has to define a list of roles via the `kdm:signature` meta field.
If there are custom signatures defined the given activity and/or role will be used instead of the ESG defaults.

Additionally, the author can specify the organization and name of a signature.
The according table cell will than be filled with the given data.

Example in a `meta.yaml` file:

```
kdm:signature:
  - kdm:activity: Prepared
    kdm:org: ESG
    kdm:name: Max Mustermann
  - kdm:role: PL
  - kdm:activity: Released
    kdm:role: HoA
```
