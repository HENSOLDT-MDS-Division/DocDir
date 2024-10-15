# Build System Nix

A best-practices working directory makes use of the [][Nix] feature called Nix Flakes.
The `flake.nix` file is a Nix file but has special restrictions, see [Nix Flake schema](https://nixos.wiki/wiki/Flakes).
Flakes allow you to exactly specify your code's dependencies simply by listing them as inputs inside a `flake.nix` file and each dependency gets pinned by its commit hash.

[Nix]: dd:urn:uuid:3af25a3a-1632-4c11-9959-cd29e71878b3
