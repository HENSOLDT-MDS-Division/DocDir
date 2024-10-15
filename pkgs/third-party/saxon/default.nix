{ stdenv, fetchurl, unzip, jre8_headless, lib }:
let
  jar = "saxon8";
in
stdenv.mkDerivation rec {
  pname = "saxonb";
  version = "8.8";

  src = fetchurl {
    url = mirror://sourceforge/saxon/saxonb8-8j.zip;
    sha256 = "15bzrfyd2f1045rsp9dp4znyhmizh1pm97q8ji2bc0b43q23xsb8";
  };

  nativeBuildInputs = [ unzip ];

  buildCommand = ''
    unzip $src -d $out
    mkdir -p $out/bin $out/share $out/share/java
    cp -s "$out"/*.jar "$out/share/java/"
    rm -rf $out/notices
    mv $out/doc $out/share
    cat > $out/bin/${pname} <<EOF
    #! $shell
    export JAVA_HOME=${jre8_headless}
    exec ${jre8_headless}/bin/java -Xmx3g -jar $out/${jar}.jar "\$@"
    EOF
    chmod a+x $out/bin/${pname}
  '';

  # COPY: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/libraries/java/saxon/default.nix#L29
  meta = with lib; {
    description = "Complete and conformant processor of XSLT 2.0, XQuery 1.0, and XPath 2.0";
    license = licenses.mpl20;
    homepage = "https://saxon.sourceforge.net/";
    sourceProvenance = with sourceTypes; [ binaryBytecode ];
    maintainers = with maintainers; [ rvl ];
    platforms = platforms.all;
  };
}
