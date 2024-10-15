{ rustPackages
, redo-apenwarr
}: rustPackages.rustPlatform.buildRustPackage {
  name = "yaml2json";
  src = ./.;

  cargoSha256 = "sha256-+aicvB9oL8k1wRxMMZXz1Dqxddhk8qpijAFA1qCT4Ac=";

  postCheck = ''
    redo check
  '';

  nativeBuildInputs = [
    redo-apenwarr
    rustPackages.clippy
    rustPackages.rustfmt
  ];
}
