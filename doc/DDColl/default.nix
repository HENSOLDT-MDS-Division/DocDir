{ lib
, pipeline
, deploy
, doc
, wrapDir
, callPackage
, version
, docdir-old ? {}
}:
let
  dname = builtins.baseNameOf ./.;
  deps = [
    doc.DD
    doc.DDMan
  ];
  self = pipeline.env {
    inherit dname;
    src = wrapDir ./.;
    pipelineOverlays = [
      (pipeline.collectionOverlay deps)
      (old: old // {
        stages = old.stages ++ [
          "ext-links"
        ];
      })
    ];
    passthru.deploy =
      let
        name = "DDMan";
        urn = "urn:uuid:2a32cd46-b578-408c-8aef-eede56e79ff6";
      in
      {
        ${name} = deploy {
          alias = name;
          coll = self;
          inherit urn version;
          scope = [ urn "urn:uuid:511cd3b1-52a0-42bc-8b1a-2954a5ecfd37"];
          attrPath = [ "doc" dname "deploy" name ];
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
