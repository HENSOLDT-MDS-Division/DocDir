{ stdenv, redo-c, lib
, jq, tree2dir, yaml2json
, wrapDir, pipeline
}: let
  pbs = stdenv.mkDerivation rec {
    name = "PBS";
    src = ./.;

    ddenv = wrapDir ./ddenv;

    preBuild = ''
      patchShebangs .
    '';

    nativeBuildInputs = [
      jq
      yaml2json
      redo-c
      tree2dir
    ];
  };

  docdir = pipeline.env {
    dname = "PBS";
    src = pbs;
    schemas = [./pbs.meta.item.rnc];
  };
in docdir
