{ rustPackages
, redo-apenwarr
}: rustPackages.rustPlatform.buildRustPackage {
  name = "tree2dir";
  src = ./.;

  cargoSha256 = "sha256-dRHqb8/ZVnDAFEF5ojjx8Yis/zdu7dYNhOoJ5g5X9PI=";

  postCheck = ''
    redo check
  '';

  nativeBuildInputs = [
    redo-apenwarr
    rustPackages.clippy
    rustPackages.rustfmt
  ];
}
