lib:
let
  splitString = sep: s: builtins.filter builtins.isString (builtins.split sep s);
in
rec {
  parseDdUri = uri:
    let
      uri' = builtins.match "dd:(urn:[^?]+)\\?(.*)" uri;
      query = splitString "&" (builtins.head (builtins.tail uri'));
    in
    if uri' != null then {
      path = builtins.head uri';
      query = builtins.listToAttrs (map
        (q:
          let
            q' = splitString "=" q;
          in
          {
            name = builtins.head q';
            value = builtins.head (builtins.tail q');
          })
        query);
    } else
      throw "invalid DocDir relation: ${uri}";

  insertAfter = search: insertion:
    builtins.foldl'
      (acc: i: acc ++ [ i ] ++ (if (i == search) then [ insertion ] else [ ]))
      [ ];

  insertBefore = search: insertion:
    builtins.foldl'
      (acc: i: acc ++ (if (i == search) then [ insertion ] else [ ]) ++ [ i ])
      [ ];

  minSchedulingPriority =
    builtins.foldl'
      (acc: i: if i < acc then i else acc)
      100;

  relativePathFilter = root: fn: path: type:
    let
      relPath = lib.removePrefix (toString root) path;
    in
    fn relPath type;

  cleanSourceRelative = src: filter:
    lib.cleanSourceWith {
      inherit src;
      filter = relativePathFilter src filter;
    };
}
