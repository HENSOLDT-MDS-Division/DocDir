# Symbolic Link

A symbolic link within a WorkDir pointing to a different DocDir tree is always interpreted as already build DocDir tree.
The build process will not traverse into the symbolic link but the store (CAS) will collect fragments from it.

Be aware that a custom `subfragments.xml` has to be created if it shall contain the symbolic linked fragments.
