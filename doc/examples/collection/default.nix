{ lib
, pipeline
, deploy
, doc
, wrapDir
, callPackage
, version
, docdir-old ? { }
}:
let
  dname = builtins.baseNameOf ./.;
  deps = with doc; [
    examples.German
    examples.PDFTmpl
    examples.WorkingDir
    examples.PBS
  ];
  self = pipeline.env {
    inherit dname;
    src = wrapDir ./.;
    pipelineOverlays = [
      (pipeline.collectionOverlay deps)
      (old: old // {
        stages = old.stages ++ [
          "ext-links"
          "summary"
        ];
      })
    ];
    passthru.deploy =
      let
        name = "PDFTmpl";
        urn = "urn:uuid:4a1c5c9d-726b-4d50-808e-cc3da00c9eac";
      in
      {
        ${name} = deploy {
          alias = name;
          coll = self;
          inherit urn version;
          attrPath = [ "doc" "examples" dname "deploy" name ];
          old = docdir-old;
          extraPipelineOverlays = [
            (old: old // {
              pdf = pipeline.overrideStage old.pdf {
                withIdentifierRegister = true;
              };
            })
          ];
        };
      };
  };
in
self
