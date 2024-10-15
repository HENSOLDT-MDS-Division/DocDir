{ pipeline
, wrapDir
, lib
  # documents to build
, import-jira
}@args:

let
  dname = "FixturesColl";
  # all inputs which have an attribute "fixtureDoc" will be listed here
  deps = lib.mapAttrsToList
    (n: v: v.fixtureDoc)
    (lib.filterAttrs (n: v: v ? fixtureDoc) args);

  self = pipeline.env {
    inherit dname;
    src = wrapDir ./.;
    pipelineOverlays = [
      (pipeline.collectionOverlay deps)
      (old: old // {
        stages = old.stages ++ [ "ext-links" ];
      })
    ];
  };
in
self
