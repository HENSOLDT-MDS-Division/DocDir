The name of a folder within the hierarchical tree structure of items defines the `alias` of this item.
The directory path to an item within this tree structure is called `alias-path`.

Any prefix to the folder name ending with `_`, e.g. `123xyz_`, can be used for fragments ordering and is ignored and not appended to the `alias`.
Note that DocDir uses Linux order.

The alias of an item can also be defined as plain text within a file, called `alias.txt`.

Adding a postfix expression `!` to a folder name gives the opportunity to define an important alias, which has to be unique in the scope of the corresponding article.
The uniqueness of this alias is checked during the generation of the output document, see [][AliasUniqueCheck].

[AliasUniqueCheck]: dd:urn:uuid:a56f75c0-4278-4499-8c01-c506d2cf1b6f
