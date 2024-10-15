exec>&2

install -D -t $out/bin docdir-*
mkdir -p $out/lib/docdir-core
cp -r -t $out/lib/docdir-core lib/*
