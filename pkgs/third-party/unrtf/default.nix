{ unrtf, fetchurl }:
unrtf.overrideAttrs (o: rec {
  version = "0.21.10";
  name = "unrtf-${version}";
  src = fetchurl {
    url = "http://ftp.gnu.org/gnu/unrtf/${name}.tar.gz";
    sha256 = "1bil6z4niydz9gqm2j861dkxmqnpc8m7hvidsjbzz7x63whj17xl";
  };
  patches = [
    ./0001-Preserve-multiple-spaces.patch
    ./fix_tab.patch
  ];
})
