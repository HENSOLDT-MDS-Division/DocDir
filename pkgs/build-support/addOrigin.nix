{ lib, runCommandLocal, writeScript }:
let
  self = runCommandLocal "docdir--add-origin"
    {
      passthru = {
        script = { basePath, url, query ? "" }: path:
          let
            origPath = if path ? _isLibCleanSourceWith then path.origSrc else path;
            pkgRelPath = lib.removePrefix "/" (lib.removePrefix "${toString basePath}" "${toString origPath}/");
          in
          with builtins; writeScript "docdir--gen-origin" ''
            ${self}/bin/docdir--add-origin "${url}" "${pkgRelPath}" "${query}"
          '';
        genAttr = { basePath, url, query ? "" }: path:
          let
            relPath = lib.removePrefix "${basePath}/" (toString path);
          in
          {
            "@xmlns:origin" = "http://docdir.esg-gmbh.de/annotation/origin";
            "origin:relative" = relPath;
            "origin:url" = url + "/" + relPath;
          };
      };
    } ''
    mkdir -p $out/bin
    cp ${./docdir--add-origin} $out/bin/docdir--add-origin
    patchShebangs $out/bin
  '';
in
self
