{ mkYarnPackage }:
mkYarnPackage {
  name = "csf2x";
  src = ./.;
  yarnLock = ./yarn.lock;
  yarnNix = ./yarn.nix;
  distPhase = ":"; # disable useless $out/tarballs directory
}
