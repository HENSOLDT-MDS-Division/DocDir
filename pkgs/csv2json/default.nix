{ rustPackages
, redo-apenwarr
}: rustPackages.rustPlatform.buildRustPackage {
  name = "csv2json";
  src = ./.;

  cargoSha256 = "sha256-rpQn31TQ+8MvDtDdQ8M61/cqsRFneSrPdR/t+f4gy7Q=";

  postCheck = ''
    redo check
  '';

  nativeBuildInputs = [
    redo-apenwarr
    rustPackages.clippy
    rustPackages.rustfmt
  ];
}
