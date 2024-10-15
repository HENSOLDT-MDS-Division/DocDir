# Content

The DocDir author can specify how the item (text, object, reference, meta, ...) is built.

Therefore he has to explicitly tell the build system what file he wants to generate, before the actual item is build.
This is done by creating a file named `redo.target`.
This file's content has to state one filename per line that needs to be generated (e.g. `text.md`).

The redo build system will now try to build the files stated in `redo.target`.
So the author has to provide instructions how to build the file in an `.do` file.
This `.do` file has to be encoded in `UTF-8`.
This can either happen exactly at a specific location or more general by the redo default match patterns.
For the former one, the `.do` file (e.g. `text.md.do`) needs to be in the directory where the `redo.target` files is.
For the latter one, a default `.do` file (e.g. `default.md.do`) needs to be in an common ancestor directory, where it is needed.
For more details about `.do` files read the redo documentation.

Since the build system will provide a most clean build environment, the programs used in the `.do` files, need to be put into the build environment explicitly.
Therefore the programs need to be added to the documents `default.nix`, that specifies the documents DocDir pipeline.
Please, ask a DocDir developer for help.

An example can be found in the `compile-workdir` tests.
