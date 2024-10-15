# Continuous Integration

The DocDir repository is based on Nix, and thus can be built on a Linux machine that uses [Nix](https://nixos.wiki/wiki/Nix_package_manager) as a package manager enabling a completely declarative approach to package and configuration management.

Hydra is a continuous integration service for Nix based projects.

It is recommended to paste the URL to the project specific hydra into the README file in the repository.

The best-pratices workflow recommends that a project specific hydra has three different hosted hydra projects for each working repository named `repo-name`:

* `<repo-name>-config`
* `<repo-name>-integration`
* `<repo-name>-pull-request`
