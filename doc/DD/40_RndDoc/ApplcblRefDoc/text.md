# Applicable and Referenced Documents

Applicable documents are documents that are linked with relation type *apply* within the current document.
Documents that are no applicable documents but that are linked with any other relation types are called referenced documents.

DocDir lists the applicable and referenced documents automatically where a DocDir data placeholder of type `applicable-docs`,
 respectively `referenced-docs` is detected,
 e.g. where the following appears:

```
<div data-dd-placeholder="applicable-docs" />
```

Only documents whose relation can be resolved, can be included in the creation of the list.
The documents are sorted alphabetically by its alias.
A document list entry is structured as follows:

```
<key> <docNr>; <author>: <title>. <publisher/organization>, <address>, <date>

```
