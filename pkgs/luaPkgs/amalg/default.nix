{ lua
, fetchFromGitHub
}: lua.pkgs.buildLuarocksPackage rec {
  pname = "amalg";
  version = "0.5";

  src = fetchFromGitHub {
    owner = "siffiejoe";
    repo = "lua-${pname}";
    rev = "v${version}";
    sha256 = "07sx0i6zfl5pxw9i9gahmmwsl49phndvyksnidi6myd1lxrmjbdw";
  };

  knownRockspec = src + "/amalg-scm-0.rockspec";
}
