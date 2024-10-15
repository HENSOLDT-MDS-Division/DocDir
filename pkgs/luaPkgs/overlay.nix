self: super: with self; {
  amalg = callPackage ./amalg { };
  dd-uri-c14n = callPackage ./dd-uri-c14n { };
  neturl = callPackage ./neturl { };
}
