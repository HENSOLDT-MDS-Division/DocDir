{ runCommandLocal
, lib
, makeWrapper
, file
, parallel
, coreutils
}: runCommandLocal "docdir--store-add-item-sh"
{
  buildInputs = [ makeWrapper ];
} ''
  mkdir -p "$out/bin"
  script="$out/bin/docdir--store-add-item"
  cp ${./docdir--store-add-item} "$script"
  patchShebangs "$script"
  wrapProgram "$script" --set PATH ${lib.makeBinPath [ file parallel coreutils ]}
''
