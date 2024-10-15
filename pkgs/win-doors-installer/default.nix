{ linkFarm, requireFile, lib }:
let
  setup = requireFile {
    name = "setup_doors_9.6.1.11_64Bit.exe";
    sha256 = "1bh1r2f59nm15x6zdw9mdv63jznqdpcg5w6vvas58xjnx4li10hd";
  };
in
(linkFarm "img-doors-installer" [
  { name = "setup.exe"; path = setup; }
]).overrideAttrs (o: {
    meta = {
      license = lib.licenses.unfree;
      desciption = "DOORS client installer";
    };
})
