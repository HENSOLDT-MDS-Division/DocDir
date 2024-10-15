{ stdenvNoCC, makeWrapper, unrtf, lua }:
stdenvNoCC.mkDerivation {
  name = "doors-unrtf";
  src = ./.;

  nativeBuildInputs = [
    makeWrapper
    lua
  ];

  installPhase = ''
    install -Dt $out/share/doors-unrtf *.conf SYMBOL.charmap
    mkdir -p $out/bin
    makeWrapper ${unrtf}/bin/unrtf $out/bin/doors-unrtf \
      --add-flags "-P $out/share/doors-unrtf"
  '';
}
