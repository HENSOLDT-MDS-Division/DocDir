{ callPackage }:
{
  array2tbl = callPackage ./array2tbl { };

  docdir = callPackage ./docdir { };

  doors = callPackage ./doors { };

  json2xml = callPackage ./json2xml { };

  url = callPackage ./url { };

  xml = callPackage ./xml { };
}
