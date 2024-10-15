{ config, lib, callPackage, wrapDirFrom, pipeline, buildPlantuml, addOrigin, deploy, yaml2json, jqWrapper, jqPkgs, tree2dir }:
let
  evalArgs = lib.attrByPath [ "docdir" "evalArgs" ] { } config;
  configured = (lib.attrByPath [ "docdir" "configured" ] true config) && evalArgs ? self;
  selfOrigin = {
    basePath = ./..;
    url = "https://github.com/ESG-Elektroniksystem-und-Logistik-GmbH/DocDir/blob/${if configured then evalArgs.self.rev else "main"}";
    query = "";
  };
  wrapDir = wrapDirFrom selfOrigin;
  simpleSrcPipeline = path: args:
    let
      dname = builtins.baseNameOf path;
    in
    pipeline.env ({
      inherit dname;
      src = wrapDir path;

      pipelineOverlays = (lib.optionals (args ? pipelineOverlays) args.pipelineOverlays) ++ [
        (old: old // {
          html = pipeline.overrideStage old.html {
            jobsets = { latest = "docdir-integration/nixos-22.05"; configured = "docdir-config/configured"; };
          };
        })
      ];
    } // (builtins.removeAttrs args [ "pipelineOverlays" ]));
  version = if configured then "DD-${toString evalArgs.self.revCount}.${evalArgs.self.shortRev}" else null;
in
{
  DD = simpleSrcPipeline ./DD { };
  DDMan = simpleSrcPipeline ./DDMan { };

  DDColl = callPackage ./DDColl {
    inherit wrapDir version;
  };

  examples = {
    German = simpleSrcPipeline ./examples/German { };
    PDFTmpl = simpleSrcPipeline ./examples/PDFTmpl { };
    WorkingDir = simpleSrcPipeline ./examples/WorkingDir {
      schemas = [
        ./examples/WorkingDir/workingdir.meta.item.rnc
        ./examples/WorkingDir/foobar.meta.annotation.rnc
      ];
      pipelineOverlays = [
        (old: old // {
          store = pipeline.overrideStage old.store {
            nativeBuildInputs = [
              yaml2json
              (jqWrapper.override { plugins = [ jqPkgs.docdir ]; })
              tree2dir
            ];
          };
          pdf = pipeline.overrideStage old.pdf {
            withIdentifierRegister = true;
          };
        })
      ];
    };
    collection = callPackage ./examples/collection {
      inherit wrapDir version;
    };
    PBS = callPackage ./examples/PBS { inherit wrapDir; };
    Fixtures = callPackage ./examples/Fixtures { inherit wrapDir; };
  };

  initialDesign = buildPlantuml ./plantuml/docdir.plantuml;

  pandoc = callPackage ./pandoc { };
}
