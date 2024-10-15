{ html-tidy
}: html-tidy.overrideAttrs (super: {
  patches = [
    ./avoid-clearing-empty-tbody.patch
    ./avoid-newline.patch
  ];
  postPatch = ''
    # needed for avoid-newline.patch since version 5.8.0
    sed -i src/pprint.c \
      -e 's,static void TY_(PFlushLineSmart,void TY_(PFlushLineSmart,'
  '';
})
