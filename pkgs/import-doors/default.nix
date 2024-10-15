{ stdenvNoCC
, lib
, makeWrapper
, rsync
, tree2dir
, doors-unrtf
, parallel
, dos2unix
, jqWrapper
, jqPkgs
, yaml2json
, jq
}:

let
  progs = [
    (jqWrapper.override { plugins = with jqPkgs; [ doors ]; })
    dos2unix
    parallel
    tree2dir
    doors-unrtf
  ];
  name = "docdir-import-doors";

  self = stdenvNoCC.mkDerivation {
    name = "${name}";
    src = ./.;

    nativeBuildInputs = [
      makeWrapper
    ] ++ progs;

    installPhase = ''
      mkdir -p $out/bin
      cp $src/${name} $out/bin/.
      wrapProgram $out/bin/${name} \
        --set LIB "${./lib}" \
        --set FILTER1 "${./doors.jq}" \
        --set FILTER2 "${./doorsModule.jq}"
    '';

    passthru.mkDerivation = { dname, ... } @args:
      stdenvNoCC.mkDerivation ({
        name = "dd-doors-${dname}";
        nativeBuildInputs = [
          rsync
          self
        ] ++ progs;
        propagatedNativeBuildInputs = [
          jq
          yaml2json
        ];
        buildPhase = ''
          runHook preBuild
          docdir-import-doors "$DOORS_META"
          runHook postBuild
        '';
        installPhase = ''
          runHook preInstall
          mkdir -p $out/nix-support
          rsync -a build/ $out
          touch $out/nix-support/.docdir.ignore
          runHook postInstall
        '';
      } // args);
  };
in
self
