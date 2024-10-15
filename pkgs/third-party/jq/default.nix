{ jq
, autoreconfHook
, openssl
, fetchFromGitHub
}: jq.overrideAttrs (super: rec {
  pname = "jq";
  version = "1.6";

  src = fetchFromGitHub {
    owner = "stedolan";
    repo = pname;
    rev = "${pname}-${version}";
    sha256 = "1fnf2m46ya7r7afkcb8ba2j0sc4a85m749sh9jz64g4hx6z3r088";
  };
  patches = [
    ./sha256-1.6.patch
    ./pretty-1.6.patch
  ];

  postPatch = ''
    cat ${./basic.jq} >> src/builtin.jq
  '';

  configureFlags = super.configureFlags ++ [ "--disable-docs" ];

  buildInputs = super.buildInputs ++ [ openssl ];
  nativeBuildInputs = [ autoreconfHook ];
})
