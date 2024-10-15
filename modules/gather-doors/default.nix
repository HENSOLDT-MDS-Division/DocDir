{ config, pkgs, lib, ... }:
let
  inherit (lib) mkOption types;
  inherit (import ../common.nix { inherit lib pkgs; }) commonEnv commonOptions commonServiceConfig;

  doorsOptions = {
    options = {
      doors.modules = mkOption {
        type = types.attrsOf (types.attrsOf types.str);
        example = ''{ DxMYPROJ.MYMOD = "012e3f21"; }'';
        description = ''
          DOORS Modules to gather.
          First name represents the project, second the name of the module.
        '';
      };
      doors.dataserver = mkOption {
        type = types.str;
        example = "user@mydoorsdata.local";
        description = "DOORS data server";
      };
      doors.licenseserver = mkOption {
        type = types.str;
        example = "user@mydoorslicense.local";
        description = "DOORS license server (TELELOGIC_LICENSE_FILE)";
      };
      doors.user = mkOption {
        type = types.str;
        description = "DOORS user for login";
      };
      doors.passwordFile = mkOption {
        type = types.str;
        description = "Path to a file containing the DOORS user's password for login";
        example = "~/password.txt";
      };
    };
  };

  modules2csv = modules: builtins.concatStringsSep "\n"
    (builtins.concatMap
      (project:
        (map
          (name: builtins.concatStringsSep "," [ modules.${project}.${name} "/${project}" name ])
          (builtins.attrNames modules.${project})))
      (builtins.attrNames modules));
in
{
  options.services.docdir.gather-doors = lib.mkOption {
    type = types.attrsOf (types.submodule [ commonOptions doorsOptions ]);
    description = "Gather DOORS service";
    default = { };
  };
  options.services.docdir.enable.gather-doors = lib.mkOption {
    type = types.attrsOf types.bool;
    description = "Enable gather DOORS services";
    default = { };
  };

  config.warnings = lib.flatten (lib.mapAttrsToList
    (n: v:
      if (lib.hasAttr n config.services.docdir.enable.gather-doors)
      then [ ]
      else [ "Gather DOORS service `${n}` defined, but no `services.docdir.enable.gather-doors.${n}` defined!" ]
    )
    config.services.docdir.gather-doors);
  config.systemd = lib.mkMerge (lib.mapAttrsToList
    (n: enable:
      let
        namePrefix = "docdir-gather-doors";
        name = "${namePrefix}-${n}";
        cfg = config.services.docdir.gather-doors.${n};
      in
      lib.mkIf enable {
        services.${name} = {
          description = "Run ${name}";
          restartIfChanged = false;
          environment = commonEnv cfg;
          serviceConfig = (commonServiceConfig cfg) // {
            # common state for lock file, see lockfile-create below
            StateDirectory = namePrefix;
          };
          path = with pkgs; with pkgs.docdir; [
            gather-doors
            runAndPush
            xvfb-run
            lockfileProgs
          ];
          script =
            let
              mods_csv = pkgs.writeTextFile {
                name = "${name}-mods";
                text = modules2csv cfg.doors.modules;
                destination = "/mods.csv";
              };
            in
            ''
              # FIXME: multiple instances of gather doors are unreliable
              # They sometimes fail with invalid username and password, but
              # the values given to doors are always the same.
              # Maybe a doors client OR dxl script bug?
              # Can the user only be logged in once?
              # Never the less, the exec times seem like the actual dxl script
              # runs as expected, but no JSON files are written.
              #
              # For now we have to limit the parallel instances to one at a time.
              # The script will try to get the lock for round about 30 min
              # before failing.
              lockfile-create -p -r 36 -l "$1/lock"

              function gather {
                # redirect xvfb-run output. BUG: https://bugs.launchpad.net/ubuntu/+source/xorg-server/+bug/1059947
                >&2 xvfb-run -d gather-doors '${cfg.doors.user}' "${cfg.doors.passwordFile}" "${mods_csv}/mods.csv" '${cfg.doors.dataserver}' '${cfg.doors.licenseserver}'
                printf "export DOORS\n\n"
              }
              export -f gather
              runAndPush '${cfg.git.url}' ${cfg.git.ref} gather

              # release lock, since we use -p in lockfile-create stall locks
              # are recognized
              lockfile-remove -l "$1/lock"
            '';
          scriptArgs = "%S/${namePrefix}";
        };

        timers.${name} = {
          wantedBy = [ "timers.target" ];
          timerConfig.OnCalendar = cfg.interval;
        };
      }
    )
    config.services.docdir.enable.gather-doors);
}
