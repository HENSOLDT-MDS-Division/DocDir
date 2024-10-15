# Repository Structure

A DocDir repository within the best-practices workflow for document creation using DocDir is structured as follows:

The DocDir working directories containing the data used for document generation are stored in `./doc`.
Each generated DocDir document has its own package build task, and thus describes a single Nix derivation inside a Nix package.
It is declared in the `./doc/default.nix` file.

The setup of the build machine hydra, see [][CntnsInt], is defined in `./hydra`.

Additional modules, like a flake update service are stored in `./modules`.

Project specific overrides to the DocDir building pipeline described in [][DDBuild] are added in the `overlay.nix` file and defined in `./pkgs/docdir`.

[CntnsInt]: dd:urn:uuid:47559d2a-4677-448c-ab0b-1eaae2ad2c6e
[DDBuild]: dd:urn:uuid:33df770c-cd8d-4982-bfc9-60c12e0976d3
