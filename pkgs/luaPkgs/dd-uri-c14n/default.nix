{ lua
, neturl
}: lua.pkgs.toLuaModule (lua.stdenv.mkDerivation {
  pname = "dd-uri-c14n";
  version = "0.0.1";
  src = ./.;
  installPhase = ''
    DEST="$out/share/lua/${lua.luaversion}"
    mkdir -p "$DEST"
    cp -r lib/* "$DEST"
    LUA_PATH="$LUA_PATH;$(pwd)/lib/?.lua" lua test.lua
  '';
  propagatedBuildInputs = [ neturl ];
})
