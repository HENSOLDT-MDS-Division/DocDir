{ stdenvNoCC
, lib
, makeWrapper
, jq
, tree2dir
, wine-doors
, xorg
, xvfb-run
}:

let
  progs = [
    jq
    tree2dir
    wine-doors
    xorg.xhost
  ];
in
stdenvNoCC.mkDerivation {
  name = "gather-doors";
  src = ./.;

  nativeBuildInputs = [
    makeWrapper
    xvfb-run # needed only for interactive development
  ] ++ progs;

  installPhase = ''
    mkdir -p $out/bin
    cp $src/gather-doors $out/bin/.
    wrapProgram $out/bin/gather-doors \
      --prefix PATH ":" ${lib.makeBinPath progs} \
      --set FILTER "${./doors.jq}" \
      --set DXL "${./export.dxl}"
  '';
}
