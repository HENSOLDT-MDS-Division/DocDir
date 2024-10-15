{ pkgs, config, lib, ... }:
let
  inherit (lib) mkOption types;
  inherit (import ../common.nix { inherit lib pkgs; }) commonEnv commonOptions commonServiceConfig netrcOptions netrcEnv;
  extObjsOptions = {
    options = {
      ext-links = mkOption {
        type = types.str;
        description = "The url providing a JSON with the external objects data.";
        example = "\"http://127.0.0.1:3000/job/my/json/endpoint\"";
      };
      git.skip-until = mkOption {
        type = types.ints.u32;
        description = "Skip committing until the last commit is the given seconds old.";
        example = "86400";
      };
    };
  };
in
{
  options.services.docdir.gather-external-objects = lib.mkOption {
    type = types.attrsOf (types.submodule [ commonOptions netrcOptions extObjsOptions ]);
    description = "Gather external objects service";
    default = { };
  };
  options.services.docdir.enable.gather-external-objects = lib.mkOption {
    type = types.attrsOf types.bool;
    description = "Enable gather external objects service";
    default = { };
  };

  config.warnings = lib.flatten (lib.mapAttrsToList
    (n: v:
      if (lib.hasAttr n config.services.docdir.enable.gather-external-objects)
      then [ ]
      else [ "Gather external objects service `${n}` defined, but no `services.docdir.enable.gather-external-objects.${n}` defined!" ]
    )
    config.services.docdir.gather-external-objects);
  config.systemd = lib.mkMerge (lib.mapAttrsToList
    (n: enable:
      let
        name = "docdir-gather-external-objects-${n}";
        cfg = config.services.docdir.gather-external-objects.${n};
      in
      lib.mkIf enable {
        services."${name}" = {
          description = "Update ${name}";
          restartIfChanged = false;
          environment = (commonEnv cfg) // (netrcEnv cfg);
          serviceConfig = commonServiceConfig cfg;
          path = with pkgs; [
            config.nix.package
            docdir.nix-prefetch-urls
            curl
            docdir.runAndPush
            docdir.jq
            docdir.tree2dir
          ];
          script = ''
            function timeSinceLastCommit() {
              local LAST=$(git log --pretty=format:%at -1 || date +%s)
              local NOW=$(date +%s)
              echo $((NOW-LAST))
            }
            function gather() {
              local URL
              URL=$(curl --fail -L '${cfg.ext-links}' -o in.json --write-out '%{url_effective}')
              if ! git diff --quiet in.json || [ "$(timeSinceLastCommit)" -gt ${toString cfg.git.skip-until} ] ; then
                nix-prefetch-urls < in.json \
                | jq 'group_by(.dname)|map({key:"\(first.dname).json",value:@base64})|from_entries' \
                | tree2dir
              else
                git checkout .
              fi
              printf "updated external objects\n\n$URL"
            }
            export -f timeSinceLastCommit gather
            runAndPush '${cfg.git.url}' ${cfg.git.ref} gather
          '';
        };

        timers."${name}" = {
          description = "Update timer for ${name}";
          wantedBy = [ "timers.target" ];
          timerConfig.OnCalendar = cfg.interval;
        };
      })
    config.services.docdir.enable.gather-external-objects);
}
