{ lib, pkgs, ... }:
let
  inherit (lib) mkOption types;
  default = dflt: v: if (v != null) then v else dflt;
in
{
  commonOptions = { lib, ... }:
    {
      options = {
        version = mkOption { type = types.str; };
        user = mkOption {
          default = null;
          type = types.str;
          description = "User of the service.";
        };
        group = mkOption {
          default = null;
          type = types.str;
          description = "Group of the service.";
        };
        interval = mkOption {
          type = types.str;
          description = ''
            Service trigger interval.
            The format is described in man systemd.time(7)
          '';
        };
        git.name = mkOption { type = types.str; };
        git.email = mkOption {
          type = types.str;
          default = "<>";
        };
        git.url = mkOption { type = types.str; };
        git.ref = mkOption { type = types.str; };
        git.identity = mkOption {
          default = null;
          type = types.nullOr types.str;
          description = "SSH private key";
        };
      };
    };

  commonEnv = cfg: {
    GIT_AUTHOR_NAME = cfg.git.name;
    GIT_AUTHOR_EMAIL = cfg.git.email;
    GIT_COMMITTER_NAME = cfg.git.name;
    GIT_COMMITTER_EMAIL = cfg.git.email;
    VERSION = cfg.version;
  } // lib.optionalAttrs (cfg.git.identity != null) {
    GIT_SSH_COMMAND = "${pkgs.openssh}/bin/ssh -i ${cfg.git.identity}";
  };

  commonServiceConfig = cfg: {
    User = cfg.user;
    Group = cfg.group;
    PrivateTmp = true;
    Type = "oneshot";
    PermissionsStartOnly = true;
  };

  netrcOptions = {
    options = {
      netrc = mkOption {
        default = null;
        type = types.nullOr types.str;
        description = "path to netrc file";
      };
    };
  };

  netrcEnv = cfg: lib.optionalAttrs (cfg.netrc != null) {
    NETRC = cfg.netrc;
  };
}
