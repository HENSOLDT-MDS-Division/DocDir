{ stdenv
, fetchFromGitHub
, fetchpatch
, dash
, lib
}: stdenv.mkDerivation rec {

  pname = "redo-c";
  version = "20230626";

  patches = [
    (fetchpatch {
      url = "https://github.com/leahneukirchen/redo-c/commit/83fce1a0d8ae8c9d80ad424a41fca8567d8c8e23.patch";
      sha256 = "sha256-w8hlywMiKryq1IQRvSfXWfVStvM8DVlhPOz8apg2WkI=";
    })
    (fetchpatch {
      url = "https://github.com/leahneukirchen/redo-c/commit/8609ed860f00e20974f5b1bc8de4d85de9be4d4a.patch";
      sha256 = "sha256-jb96Nznbgk87idKOSxVvFAVujK4qbuWAQysw8o6Yydw=";
    })
    (fetchpatch {
      url = "https://github.com/leahneukirchen/redo-c/commit/2a5dd6922d0c38f59f4b9415bd670d8c52bf2352.patch";
      sha256 = "sha256-5r/csmRmchhpJMVNHkUq5IgAxgte/k8IBIiUFe2kPaw=";
    })
    ./skipDir.patch
  ];

  postPatch = ''
    cp '${./Makefile}' Makefile
    substituteInPlace redo.c \
      --replace /bin/sh "${dash}/bin/dash"
    sed -i redo.c \
      -e 's,"-e,"-eu,g'
  '';

  src = fetchFromGitHub {
    owner = "leahneukirchen";
    repo = pname;
    rev = "1be4d13ed24538d1117964d62ae8b5aaa5783d0d";
    sha256 = "sha256-9C6k8kqVRWbfpRMhOBgF+cUexikPaBbuI4cpbbsG96k=";
  };

  # COPY: https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/tools/build-managers/redo-c/default.nix#L17C3-L23C5
  meta = with lib; {
    description = "An implementation of the redo build system in portable C with zero dependencies";
    homepage = "https://github.com/leahneukirchen/redo-c";
    license = licenses.cc0;
    platforms = platforms.all;
    maintainers = with maintainers; [ ck3d ];
  };
}
