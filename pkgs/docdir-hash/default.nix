{ rustPackages
, redo-apenwarr
}: rustPackages.rustPlatform.buildRustPackage {
  name = "docdir-hash";
  src = ./.;

  cargoSha256 = "sha256-9Cw4I7pBFtqKXcteL8s0lwAYnqq7iEZj/lsZFjpP4xw=";

  postCheck = ''
    redo check
  '';

  nativeBuildInputs = [
    redo-apenwarr
    rustPackages.clippy
    rustPackages.rustfmt
  ];
}
