# Override

**This method is not recommended for authors.**

The DocDir developer can override existing `.do` files by providing a custom `.do` file, that matches one of the build targets (XML files).

Be aware that this method requires a detailed understanding of DocDir and the existing build scripts.
Also changes on existing build scripts may lead to broken builds, when the overwritten script is no longer compatible.

This method can be used for very special use-cases with support from the development team.
