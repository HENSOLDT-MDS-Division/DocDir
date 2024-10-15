{ lib, callPackage }:
rec {
  env = callPackage ./env.nix { };

  coll-workdir = callPackage ./coll-workdir.nix { };

  mergeSchemas = src: others: lib.unique (lib.flatten ((lib.attrByPath [ "schemas" ] [ ] src) ++ others));

  includeXslt = callPackage ./includeXslt.nix { };

  addStores = deps: {
    buildFn = self: null;
    typeUpdateFn = self: drv: addToType self.type "store" deps;
  };

  addToType = type: name: value:
    let
      old = lib.optionals (builtins.hasAttr name type) (builtins.getAttr name type);
    in
    { "${name}" = (lib.toList value) ++ old; };

  compileStage = typeIn: typeOut: drvFunc:
    let
      buildFn = self:
        let
          src = builtins.head self.type."${typeIn}";
        in
        drvFunc src;
      typeUpdateFn = self: drv: addToType self.type typeOut drv;
    in
    { inherit buildFn typeUpdateFn; };

  collectionOverlay = deps: old:
    let
      depStores = map (d: d.mergedStore) deps;
    in
    old // {
      collectionWorkdir = coll-workdir depStores;
      collectionStore = addStores depStores;
      stages = [ "collectionWorkdir" ] ++ (lib.docdir.insertBefore "mergedStore" "collectionStore" old.stages);
    };

  minimalOverlay = old: old // {
    mergedStore = compileStage "store" "store" (src: src);
    stages = [ "store" "mergedStore" ];
  };

  overrideStage = stage: attr:
    stage // {
      buildFn = pipeline: (stage.buildFn pipeline).override attr;
    };

  overrideAttrsStage = stage: fn:
    stage // {
      buildFn = pipeline: (stage.buildFn pipeline).overrideAttrs fn;
    };
}
