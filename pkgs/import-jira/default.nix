{ stdenvNoCC
, lib
, makeWrapper
, jq
, tree2dir
, rsync
, getopt
, pipeline
, wrapDirFrom
, json2rnc
, jira
}:

let
  progs = [
    getopt
    jq
    tree2dir
  ];
  name = "docdir-import-jira";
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
        --prefix PATH ":" ${lib.makeBinPath progs} \
        --set META_ATTR "${./meta.json}" \
        --set JQFILTER "${./issue2fragment.jq}"
    '';

    passthru.ddMetaJson = ./meta.json;

    passthru.mkDerivation = { dname, jql, jiraurl, buildInputs ? [ ], ... } @args:
      stdenvNoCC.mkDerivation ({
        name = "dd-jira-${dname}";
        buildInputs = [
          rsync
          self
        ] ++ buildInputs;
        phases = [ "buildPhase" "installPhase" ];
        buildPhase = ''
          runHook preBuild

          mkdir build && cd build
          docdir-import-jira '${jql}' '${jiraurl}' $srcs
          cd ..

          runHook postBuild
        '';
        installPhase = ''
          runHook preInstall
          mkdir -p $out
          rsync -a build/ $out
          runHook postInstall
        '';
      } // removeAttrs args [ "buildInputs" ]);
  };
in
self
