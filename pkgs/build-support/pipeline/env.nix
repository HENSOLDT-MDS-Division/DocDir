{ lib
, runCommandLocal
, buildEnv
, pipeline
, compile-workdir
, transform-full
, export-pdf
, export-html
, export-metric
, export-simple
, version ? null
, defaultSchemas ? [ ]
, defaultOverlays ? [ ]
}:
({ dname
 , src
 , srcType ? "workdir"
 , schemas ? [ ]
 , pipelineOverlays ? [ ]
 , passthru ? { }
 }:
let
  inherit (lib.docdir) minSchedulingPriority;
  inherit (pipeline) compileStage mergeSchemas;
  # TODO: Provide example howto override existing stage
  defaultPipeline = {
    store = compileStage "workdir" "store"
      (src: compile-workdir.mkDerivation {
        inherit src dname;
        schemas = mergeSchemas src (defaultSchemas ++ schemas);
        enableParallelBuilding = true;
        doCheck = true;
      });
    mergedStore =
      let
        buildFn = self:
          let
            src = lib.reverseList self.type.store;
          in
          buildEnv {
            name = "dd-merged-store-${dname}";
            meta = {
              schedulingPriority = (minSchedulingPriority (map (d: d.meta.schedulingPriority) src)) - 1;
            };
            passthru = {
              dname = dname;
              schemas = lib.unique (lib.flatten (map (d: d.schemas) src));
            };
            paths = src;
            ignoreCollisions = true;
          };
      in
      { inherit buildFn; typeUpdateFn = self: drv: { store = [ drv ]; }; };
    full = compileStage "store" "full" (src: compile-workdir.mkDerivationFull { inherit src; doCheck = true; });
    prep1 = compileStage "full" "prep1" (src: transform-full.mkDerivationStage1 { inherit src; });
    prep2 = compileStage "prep1" "prep2" (src: transform-full.mkDerivationStage2 { inherit src; });
    prep3 = compileStage "prep2" "prep3" (src: transform-full.mkDerivationStage3 { inherit src; });
    prep4 = compileStage "prep3" "prep4" (src: transform-full.mkDerivationStage4 { inherit src; });
    pdf = compileStage "prep4" "pdf" (src: export-pdf.mkDerivation { inherit src; });
    html = compileStage "prep4" "html" (src: export-html.mkDerivation { inherit src version; });
    html-one = compileStage "prep4" "html-one" (src: export-html.mkDerivation { inherit src version; htmlOutputs = "single"; });
    metric = compileStage "prep4" "metric" export-metric;

    # prepare exporter for easy activation via stages
    ext-links = compileStage "prep2" "ext-links" export-simple.ext-links;
    summary = compileStage "prep4" "summary" export-simple.summary;
    code-insights = compileStage "prep4" "code-insights" export-simple.code-insights;
    DDLinks = compileStage "prep2" "DDLinks" export-simple.DDLinks;
    list = compileStage "prep4" "list" export-simple.list;
    log-annotations = compileStage "prep3" "lgAnnttns" export-simple.log-annotations;
    todos = compileStage "prep2" "todos" export-simple.todos;
    gexf = compileStage "prep4" "gexf" export-simple.gexf;
    glossary = compileStage "prep2" "glossary" export-simple.glossary;

    # default states
    stages = [ "store" "mergedStore" "full" "prep1" "prep2" "prep3" "prep4" "pdf" "html" "html-one" "metric" ];
  };
  finalPipeline = lib.foldl (acc: i: i acc) defaultPipeline (defaultOverlays ++ pipelineOverlays);
  entries = lib.foldl
    (acc: i:
      let
        stage = finalPipeline."${i}";
        drv = stage.buildFn acc;
      in
      lib.recursiveUpdate acc { stage = { "${i}" = drv; }; type = stage.typeUpdateFn acc drv; }
    )
    { inherit dname; type = { "${srcType}" = [ src ]; }; stage = { }; }
    finalPipeline.stages;
in
runCommandLocal "dd-env-${dname}"
{
  passthru = { recurseForDerivations = true; } // passthru // entries.stage;
  meta.schedulingPriority = (minSchedulingPriority (map (lib.attrByPath [ "meta" "schedulingPriority" ] 100) (lib.attrValues entries.stage))) - 1;
} ''
  # inspired by lib.linkFarm
  mkdir -p $out/nix-support
  cd $out
  ${lib.concatMapStrings (x: ''
      mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
      ln -s ${lib.escapeShellArg x.path} ${lib.escapeShellArg x.name}
      if [ -f ${x.path}/nix-support/hydra-build-products ]; then
        sed "s#${x.path}#$out ${x.name}#" ${x.path}/nix-support/hydra-build-products >> $out/nix-support/hydra-build-products
      fi
  '') (lib.mapAttrsToList (n: v: { name = n; path = v; }) (lib.filterAttrs (n: v: n != "dname" && v != null) entries.stage))}
'')
