{ python3
}: python3.pkgs.buildPythonApplication {
  pname = "xml2json";
  version = "0.0.1";
  src = ./.;

  propagatedBuildInputs = with python3.pkgs; [ xmltodict ];
}
