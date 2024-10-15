{ stdenvNoCC, lib, makeWrapper, jq, tree2dir, getopt, curl }:

let
  progs = [
    curl
    getopt
    jq
    tree2dir
  ];
  name = "gather-jira";
in
stdenvNoCC.mkDerivation {
  name = "${name}";
  src = ./.;

  nativeBuildInputs = [
    makeWrapper
  ] ++ progs;

  installPhase = ''
    mkdir -p $out/bin
    cp $src/${name} $out/bin/.
    wrapProgram $out/bin/${name} \
      --prefix PATH ":" ${lib.makeBinPath progs} \
      --set JQFILTER "${./issues.jq}"
  '';
}
