{ lib
, runCommandLocal
, jq
, tree2dir
, pipeline
, ldap2user-db
}:
let
  schemas = [ ./user.meta.item.rnc ];

  gen-user-db = src: runCommandLocal "dd-user-db" { } ''
    ${ldap2user-db}/bin/ldap2user-db ${src}/*.json > $out
  '';

  usersStage = user-db:
    pipeline.compileStage "workdir" "workdir" (src:
      runCommandLocal "dd-users"
        {
          buildInputs = [ jq tree2dir ];
          schemas = pipeline.mergeSchemas src schemas;
          passthru.user-db = user-db;
        } ''
        mkdir -p $out
        cp -r --no-preserve=mode ${src}/. $out
        cd "$out"
        jq -f ${./user2Fragments.jq} ${user-db} \
        | tree2dir
      '');

  pipelineOverlay = user-db:
    (old: old // {
      users = usersStage user-db;
      mergedStore = pipeline.compileStage "store" "store" (src: src);
      stages = [ "users" "store" "mergedStore" ];
    });

  usersNix = src:
    lib.mapAttrs'
      (n: v: {
        name = lib.toLower (builtins.head (lib.splitString "." n));
        value = lib.importJSON (src + "/${n}");
      })
      (builtins.readDir src);
in
{
  inherit schemas gen-user-db usersStage pipelineOverlay usersNix;
}
