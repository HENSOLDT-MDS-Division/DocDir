# Nix

The DocDir repository is based on [Nix](https://nixos.wiki/wiki/Nix_package_manager), a purely functional package manager.
Nix treats packages like values and stores them in the Nix store, usually the directory `/nix/store`, where each package has its own unique subdirectory, with a name generated through cryptographic hashes.
Dependencies from each software package are included within each hash, solving the problem of inconsistent and/or unreachable dependencies.
This approach to package management provides more reliable, reproducible, and portable packages.
Each of these packages is accessible in Nix commands via the `<attribute path>`.
