{ lib, runCommandLocal, plantuml, pandoc }:

plantumlFile:

let
  formats = [ "svg" "png" "txt" ];
in
runCommandLocal (baseNameOf plantumlFile)
{
  nativeBuildInputs = [ plantuml pandoc ];
}
  (''
    mkdir -p $out/nix-support
    cd $out
    ln -s ${plantumlFile} out.plantuml
  ''
  + (lib.concatMapStrings
    (format: ''
      plantuml -v -t${format} out.plantuml
      echo "![]($(echo *${format}) \"${format}\")  " >> index.md
    '')
    formats)
  + ''
    echo "doc manual $out" > $out/nix-support/hydra-build-products

    pandoc -f commonmark -s -o index.html index.md
  '')
