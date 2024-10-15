# dd:urn:uuid:d71c1cff-667b-451d-b903-0548f1fe5ffd?rel=implement
{ config, pkgs, lib, ... }:
let
  inherit (lib) mkOption types;
  inherit (import ../common.nix { inherit lib pkgs; }) commonEnv commonOptions commonServiceConfig netrcOptions netrcEnv;
  jiraOptions = {
    options = {
      jira.url = mkOption {
        type = types.str;
        example = "https://my-server.local/jira";
      };
      jira.jql = mkOption {
        type = types.str;
        example = "\"project in (MYPROJ)\"";
      };
    };
  };
in
{
  options.services.docdir.gather-jira = lib.mkOption {
    type = types.attrsOf (types.submodule [ commonOptions netrcOptions jiraOptions ]);
    description = "Gather JIRA service";
    default = { };
  };
  options.services.docdir.enable.gather-jira = lib.mkOption {
    type = types.attrsOf types.bool;
    description = "Enable gather JIRA service";
    default = { };
  };

  config.warnings = lib.flatten (lib.mapAttrsToList
    (n: v:
      if (lib.hasAttr n config.services.docdir.enable.gather-jira)
      then [ ]
      else [ "Gather JIRA service `${n}` defined, but no `services.docdir.enable.gather-jira.${n}` defined!" ]
    )
    config.services.docdir.gather-jira);
  config.systemd = lib.mkMerge (lib.mapAttrsToList
    (n: enable:
      let
        name = "docdir-gather-jira-${n}";
        cfg = config.services.docdir.gather-jira.${n};
      in
      lib.mkIf enable {
        services.${name} = {
          description = "Update ${name}";
          restartIfChanged = false;
          environment = (commonEnv cfg) // (netrcEnv cfg);
          serviceConfig = commonServiceConfig cfg;
          path = with pkgs; [ docdir.gather-jira docdir.runAndPush ];
          script = ''
            function gather() {
              gather-jira -s '${cfg.jira.url}' '${cfg.jira.jql}'
              echo '${builtins.toJSON cfg.jira}' > inputs.json
              printf "update ${name} ${cfg.jira.jql}"
            }
            export -f gather
            runAndPush '${cfg.git.url}' ${cfg.git.ref} gather
          '';
        };

        timers.${name} = {
          description = "Update timer for ${name}";
          wantedBy = [ "timers.target" ];
          timerConfig.OnCalendar = cfg.interval;
        };
      })
    config.services.docdir.enable.gather-jira);
}
