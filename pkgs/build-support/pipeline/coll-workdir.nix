{ lib, libxml2, runCommandLocal, pipeline }:

deps:

let
  inherit (pipeline) addToType mergeSchemas;

  buildFn = self:
    let
      src = builtins.head self.type.workdir;
    in
    runCommandLocal "dd-coll-workdir-${self.dname}"
      {
        meta.schedulingPriority = (lib.docdir.minSchedulingPriority (map (d: d.meta.schedulingPriority) deps)) - 1;
        # TODO: following passthru do not fix custom schemas in collection roots
        passthru = {
          dname = self.dname;
          schemas = mergeSchemas src (map (d: d.schemas) deps);
        };
      }
      (''
        mkdir -p $out
        cp -r --no-preserve=mode ${src}/. $out
        cd $out
      '' +
      lib.concatStrings (lib.imap0
        (i: store: ''
          IDX="${lib.fixedWidthString (builtins.stringLength (toString (builtins.length deps))) "0" (toString i)}"
          mkdir -p ./$IDX
          cp "${store}/HEAD" "./$IDX/fragment.xml"
          # we need the item to ensure unique aliases
          # TODO: remove when alias check is in prepX
          ITEM=$(${libxml2}/bin/xmllint --xpath "//*[local-name() = 'include'][1]/text()" "./$IDX/fragment.xml")
          cp "${store}/entities/$ITEM" ./$IDX/item.xml
        '')
        deps));
  typeUpdateFn = self: drv: addToType self.type "workdir" drv;
in
{
  inherit buildFn typeUpdateFn;
}
