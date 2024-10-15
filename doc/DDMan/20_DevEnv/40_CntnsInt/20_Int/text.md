# Integration

The hydra project `<repo-name>-integration` has the following jobset:

* `latest` which is used for automatic input updates.
  All git inputs defined in the `flake.nix`, will be updated, ignoring the locked version in `flake.lock`.
  The repository `url` and branch (`ref`) are used as specified in `flake.nix`.
