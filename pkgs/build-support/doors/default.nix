{ lib }:
rec {
  metaName = file: builtins.head (lib.splitString "." (builtins.baseNameOf file));

  mergeMeta = files: builtins.toFile "meta.json" (
    builtins.toJSON
      (
        builtins.listToAttrs
          (
            map
              (file: lib.nameValuePair (metaName file) (lib.importJSON file))
              files
          )
      )
  );

  buildMetaXmlAttrs = files: builtins.toFile "default.xml.attrs.do" (
    lib.concatStrings (
      map
        (
          i:
          let
            name = metaName i;
          in
          ''
            echo 'xmlns:${name}="http://docdir.esg-gmbh.de/${name}"'
          ''
        )
        files
    )
  );
}
