{ stdenvNoCC
, makeWrapper
, lib
, jq
, file
, yaml2json
}:
stdenvNoCC.mkDerivation rec {
  pname = "gather-object-meta";
  version = "0.1";

  src = ./.;

  buildInputs = [
    jq
    file
    yaml2json
  ];

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    install -D -t $out/bin "${pname}"
    wrapProgram $out/bin/${pname} \
      --prefix PATH ":" ${lib.makeBinPath buildInputs}
  '';
}
