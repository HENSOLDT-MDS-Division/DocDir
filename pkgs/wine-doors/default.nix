{ runCommand
, wineWowPackages
, xvfb-run
, win-doors-installer
, coreutils
, runtimeShell
, lib
}:

let
  name = "wine-doors";

  path = [
    coreutils
    wineWowPackages.minimal
    xvfb-run
  ];

  doorsPrefix = "C:\\Program Files\\IBM\\Rational\\DOORS\\9.6";

  installation = runCommand "${name}-dotwine" {
    nativeBuildInputs = path;
    meta = {
      license = lib.licenses.unfree;
      desciption = "DOORS client installer";
    };
  } ''
    # Wine won't initialize $out because of permissions.
    export WINEPREFIX=$PWD/wine

    # The installation process tries and create files in $HOME.
    export HOME=$PWD/home

    mkdir -p $WINEPREFIX $HOME

    # KLUDGE: Make sure Wine is initialized.  Note that we do this
    # *without* an X display to avoid silly blocking popups (such as
    # the Gecko download request).
    wine winver

    # Doors installation.
    xvfb-run \
        wine ${win-doors-installer}/setup.exe \
            /s '/v/l*v .\install.log /qn INSTALLDIR="${doorsPrefix}\" LAPAGREE="Yes"'

    # Wait for wineserver shutdown, so that registry entries are written.
    wineserver -w

    cp -r $WINEPREFIX $out
  '';

  wrapper = runCommand name {
    passthru = { inherit installation; };
    meta = {
      license = lib.licenses.unfree;
      desciption = "DOORS client";
    };
  } ''
    mkdir -p $out/bin

    cat >$out/bin/${name} <<'EOF'
    #!${runtimeShell}

    set -eu -o pipefail

    export PATH=${lib.makeBinPath path}

    tmp="$(mktemp -d)"
    trap 'chmod -R +w "$tmp"; rm -rf "$tmp"' EXIT

    # Wine is sad if its state directory read-only.
    mkdir -p "$tmp/wine"
    cp -r ${installation}/. "$tmp/wine"
    chmod -R +w "$tmp/wine"
    export WINEPREFIX=$tmp/wine

    # Override $HOME to prevent Wine from polluting it
    # (icons, starters, etc.), but make sure it can still
    # find the relevant X11 credentials.
    if [ -r "''${XAUTHORITY:-$HOME/.Xauthority}" ]; then
        export XAUTHORITY="''${XAUTHORITY:-$HOME/.Xauthority}"
    fi
    export HOME=$tmp

    wine '${doorsPrefix}\bin\doors.exe' "$@"

    # Wait for wineserver shutdown, to avoid updates to .
    wineserver -w
    EOF

    chmod 755 $out/bin/${name}
  '';

in
wrapper
