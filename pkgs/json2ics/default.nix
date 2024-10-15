{ mkYarnPackage }:
mkYarnPackage {
  name = "json2ics";
  src = ./.;
  yarnLock = ./yarn.lock;
  yarnNix = ./yarn.nix;
  distPhase = ":"; # disable useless $out/tarballs directory
}
