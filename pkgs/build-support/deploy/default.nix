{ lib
, runCommandLocal
, pipeline
, transform-full
}:

{ docdir-env ? pipeline.env
, coll
, attrPath
, version
, urn
, scope ? [ urn ]
, alias
, old ? { }
, extraPipelineOverlays ? [ ]
}:

let
  inherit (pipeline) compileStage overrideStage;

  attrPathStr = lib.concatStringsSep "." attrPath;

  oldPath = attrPath ++ [ "deploy2" ];
  oldAvailable = lib.hasAttrByPath oldPath old;
  oldDeploy = lib.getAttrFromPath oldPath old;
  diff = compileStage "prep4" "prep4" (src:
    # TODO: add mkDerivation function to docdir-diff
    runCommandLocal "dd-diff-${alias}-${if version == null then "unknown" else version}"
      {
        passthru = {
          inherit dname;
          inherit (src) schemas;
        };
        meta.schedulingPriority = src.meta.schedulingPriority - 1;
      } ''
      mkdir -p $out
      # TODO: call docdir-diff
      echo ${src} ${oldDeploy}
      ln -s ${src}/* $out/.
    '');

  # dd:urn:uuid:8ff11f37-65fb-42ef-ac40-80d9ce5e1258?rel=implement
  buildId = lib.optionalString (version != null)
    (lib.concatStringsSep "_" [ attrPathStr (toString version) ]);
  fileName =
    if buildId != ""
    then buildId
    else attrPathStr;
  dname = lib.concatStringsSep "-" [ coll.store.dname alias "dply" ];
  env = docdir-env rec {
    inherit dname;
    srcType = "prep3";
    src = coll.${srcType};
    pipelineOverlays = [
      (old: old // {
        deploy1 = compileStage srcType srcType (src:
          transform-full.mkDerivationDeploy1 {
            inherit src;
            urns = lib.concatStringsSep " " scope;
          });
        deploy2 = compileStage "prep4" "prep4" (src:
          transform-full.mkDerivationDeploy2 {
            inherit dname src urn;
          });
        inherit diff;
        pdf = overrideStage old.pdf {
          inherit buildId;
          deploy = true;
        };
        html = overrideStage old.html {
          inherit version buildId;
          deploy = true;
        };
        stages = [ "deploy1" "prep4" "deploy2" ]
          ++ (lib.optional oldAvailable "diff")
          ++ [ "html" "pdf" "list" ];
      })
    ] ++ extraPipelineOverlays;
  };
  entries = { inherit (env) deploy1 prep4 deploy2 pdf html list; }
    // lib.optionalAttrs oldAvailable { inherit diff; };
in
lib.makeOverridable
  (args: runCommandLocal "dd-deploy-${alias}-${if version == null then "unknown" else version}" args ''
    mkdir -p $out/nix-support
    ln -s ${env.pdf}/*.pdf $out/${fileName}.pdf
    ln -s ${env.html.archive}/archive.zip $out/${fileName}.zip
    ln -s ${env.html} $out/${fileName}
    ln -s ${env.list}/*.xlsx $out/${fileName}.xlsx
    echo "doc-pdf pdf $out ${fileName}.pdf" > $out/nix-support/hydra-build-products
    echo "doc html $out ${fileName}" >> $out/nix-support/hydra-build-products
    echo "doc html-archive $out ${fileName}.zip" >> $out/nix-support/hydra-build-products
    echo "doc xlsx $out ${fileName}.xlsx" >> $out/nix-support/hydra-build-products
  '')
{
  passthru = entries;
  meta.schedulingPriority = env.pdf.meta.schedulingPriority - 1;
}
