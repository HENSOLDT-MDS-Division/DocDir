install -D -t $out/bin docdir-export-html
install -D -t $out/lib *.xslt
mkdir -p $out/www
cp -r -t $out/www style.css script.js "$FONTAWESOME"
cp "$DOCDIR_LOGO" $out/www/docdir.svg
