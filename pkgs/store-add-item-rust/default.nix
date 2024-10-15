{ rustPackages
, redo-apenwarr
, file
}: rustPackages.rustPlatform.buildRustPackage {
  name = "docdir--store-add-item-rust";
  src = ./.;

  cargoSha256 = "sha256-taf042LkFpFjXyxgo1u9eVnCqsMnEIWCu4MQRw+GyT4=";

  FILE_PATH = "${file}/bin/file";

  postCheck = ''
    redo check
  '';

  nativeBuildInputs = [
    redo-apenwarr
    rustPackages.clippy
    rustPackages.rustfmt
  ];
}
