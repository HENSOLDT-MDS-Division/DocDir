# dd:urn:uuid:a8ccfd01-5214-4a9c-b674-3af0b9f3e3e3?rel=implement
{ stdenvNoCC
, lib
, makeWrapper
, rsync
, findutils
, gnugrep
, coreutils
, luajit
, addOrigin
}:

let
  progs = [
    coreutils
    findutils
    gnugrep
    (luajit.withPackages (ps: with ps; [ dd-uri-c14n ]))
  ];
  name = "docdir-import-files";
  self = stdenvNoCC.mkDerivation {
    name = "${name}";
    src = ./.;

    nativeBuildInputs = [
      makeWrapper
    ] ++ progs;

    doCheck = true;
    checkPhase = "./test";

    installPhase = ''
      mkdir -p $out/bin
      cp $src/${name} $out/bin/.
      wrapProgram $out/bin/${name} \
        --set PATH ${lib.makeBinPath progs} \
        --set GREP2DD_LUA ${./grep2dd.lua}
    '';

    passthru.mkDerivation = { src, dname, files, originUrl, originQuery, nativeBuildInputs ? [ ], ... } @args:
      stdenvNoCC.mkDerivation ({
        name = "dd-files-${dname}";
        nativeBuildInputs = [
          rsync
          self
        ] ++ nativeBuildInputs;
        phases = [ "unpackPhase" "buildPhase" "installPhase" ];
        buildPhase =
          let
            removeOutPath = path: with lib; let
              storeRel = removePrefix builtins.storeDir path;
              rel = concatStringsSep "/" (tail (tail (splitString "/" storeRel)));
            in
            optionalString (hasPrefix builtins.storeDir path) rel;
          in
          lib.concatStrings [
            ''
              runHook preBuild
              docdir-import-files ${files}
              ${addOrigin}/bin/docdir--add-origin \
                '${originUrl}' \
                '${removeOutPath (toString files)}' \
                '${originQuery}'
              runHook postBuild
            ''
          ];
        installPhase = ''
          runHook preInstall
          mkdir -p $out
          rsync -a . $out
          runHook postInstall
        '';
      } // removeAttrs args [ "nativeBuildInputs" "originUrl" "originQuery" ]);
  };
in
self
