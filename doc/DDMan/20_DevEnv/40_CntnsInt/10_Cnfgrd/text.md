# Configured

The hydra project `<repo-name>-config` has the following jobsets:

* `configured` which keeps "clean" builds from the `master` branch.
* additional jobsets are generated for each git tag with the prefix `config/`.
  These are named configured versions, that will be easily accessible and will not be garbage collected.
  To secure git tags from unauthorized modifications, see also Bitbucket Branch permissions.
  **Important**: the git tag name after `config/` has to start with an letter `[a-zA-Z]` not a digit.

