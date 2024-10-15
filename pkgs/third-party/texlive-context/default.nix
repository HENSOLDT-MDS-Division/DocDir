{ texlive, lib }:
(texlive.combine {
  inherit (texlive) collection-context;
}).overrideAttrs (old: {
  # Patch tex packages
  # texlive.combine is basically a buildEnv,
  # to patch files from context package, we have to replace the symlinks
  # that need to be patched with the actual file first.
  postBuild = old.postBuild + ''
    # resolve symlink for patches
    MY_TEXMF="$out"/share/texmf
    MY_MKIV=tex/context/base/mkiv
    if [ -L "$MY_TEXMF" ]; then
      # build procedure since nixos-23.05
      rm "$MY_TEXMF"
      cp -rLs --no-preserve=mode,ownership "$TEXMFDIST" "$MY_TEXMF"
    else
      # build procedure before nixos-23.05
      OLD=$(readlink -f "$MY_TEXMF"/"$MY_MKIV")
      rm "$MY_TEXMF"/"$MY_MKIV"
      cp -rLs --no-preserve=mode,ownership "$OLD" "$MY_TEXMF"/tex/context/base/.
    fi
    cd "$MY_TEXMF"

    cp --remove-destination $(readlink -f ./"$MY_MKIV"/typo-brk.lua) ./"$MY_MKIV"/typo-brk.lua
    patch -p1 <${./is-letter.patch}

    cd "$MY_MKIV"
    cp --remove-destination $(readlink -f ./tabl-xtb.lua) ./tabl-xtb.lua
    patch -p1 <${./0001-WIP-Do-not-consider-non-vertical-spans-for-table-spl.patch}
  '';

  meta = {
    license = with lib.licenses; [ bsd2 bsd3 cc-by-sa-40 gpl1Only ];
    desciption = "Texlive ConTeXt";
  };
})
