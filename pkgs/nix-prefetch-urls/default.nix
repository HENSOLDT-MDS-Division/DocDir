{ stdenvNoCC
, makeWrapper
, lib
, jq
, yaml2json
, coreutils
, file
, pandoc
, gnused
}: stdenvNoCC.mkDerivation rec {
  pname = "nix-prefetch-urls";
  version = "0.1";

  src = ./.;

  buildInputs = [
    jq
    yaml2json
    coreutils
    file
    pandoc
    gnused
  ];

  nativeBuildInputs = [
    makeWrapper
  ];

  installPhase = ''
    install -D -t $out/bin "${pname}"
    wrapProgram $out/bin/${pname} \
      --prefix PATH ":" ${lib.makeBinPath buildInputs}
  '';
}
