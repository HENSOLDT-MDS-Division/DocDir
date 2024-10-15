{ rustPackages
, redo-apenwarr
}: rustPackages.rustPlatform.buildRustPackage {
  name = "yaml2xml";
  src = ./.;

  cargoSha256 = "sha256-Z21t27DcaX3f48j4nXmDxnKflCN70sOJ+GzJudSS+NQ=";

  postCheck = ''
    redo check
  '';

  nativeBuildInputs = [
    redo-apenwarr
    rustPackages.clippy
    rustPackages.rustfmt
  ];
}
