exec>&2

install -D -t $out/bin scripts/docdir-*
mkdir -p $out/lib/docdir-compile-workdir
cp -r -t $out/lib/docdir-compile-workdir lib/*

for l in $out/lib/docdir-compile-workdir/pandoc-*.lua; do
  luac -o "$l.luac" "$l"
  mv "$l.luac" "$l"
done

for l in $out/lib/docdir-compile-workdir/do-*.lua; do
  echo '["dd:urn:"]' | luajit -lamalg "$l" > /dev/null
  amalg.lua -o out.lua -s "$l" -c
  luajit -b out.lua "$l"
  rm out.lua
done
