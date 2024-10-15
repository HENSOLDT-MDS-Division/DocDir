exec>&2
export PATH="$out/bin:$PATH"
cd test
docdir-install
redo all
mkdir ../install
find . \( -name '*.xml' -or -name object \) -exec cp --parents -t ../install {} +
find . -name '*.xml' -exec jing -c $DOCDIR_CORE_LIB/docdir.rnc {} +
diff -r ../install ../fixtures
