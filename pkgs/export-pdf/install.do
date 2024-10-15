redo-ifchange figures.tex

install -D -t $out/bin docdir-export-pdf
mkdir $out/lib
cp -t $out/lib document.xslt preamble.tex docdir.tex figures.tex setup_dddefault.tex
