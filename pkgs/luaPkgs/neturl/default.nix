{ lua
, fetchFromGitHub
}: lua.pkgs.buildLuarocksPackage rec {
  pname = "net-url";
  version = "20181012";

  src = fetchFromGitHub {
    owner = "golgote";
    repo = "neturl";
    rev = "1058a3a23a5580c20bbab85467ab95680f6c7f17";
    sha256 = "03irac3hsyrlag26ggdmfd0rp9iapaalr30bj27bcy5g07kzcb3a";
  };

  knownRockspec = src + "/rockspec/${pname}-0.9-1.rockspec";
}
