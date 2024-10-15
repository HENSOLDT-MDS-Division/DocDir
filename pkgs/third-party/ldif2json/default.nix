{ stdenvNoCC, fetchzip, lib }:
stdenvNoCC.mkDerivation {
  name = "ldif2json";
  src = fetchzip {
    url = "https://gist.github.com/Xophmeister/33e6abe5e055e122f5093f1acbc91793/archive/71b9634a13652befa3c53b096c9aa8ab90117fa2.zip";
    sha256 = "17flq1587hh83ly4zzxfmfmfcv3zi56q4yh4g2v6vfyvwlxgm0ck";
  };
  phases = [ "unpackPhase" "patchPhase" "installPhase" "fixupPhase" ];
  patches = [
    ./fix-escaped-strings.patch # https://gist.github.com/Xophmeister/33e6abe5e055e122f5093f1acbc91793#gistcomment-2855912
    ./mark-base64-values.patch
  ];
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp ldif2json $out/bin
    chmod +x $out/bin/ldif2json
    runHook postInstall
  '';
  meta = with lib; {
    description = "Convert LDIF into JSON";
    license = licenses.mit;
    platforms = platforms.all;
  };
}
