source "$DOCDIR_CORE_LIB"/docdir.bash

function docdir--md2html {
  # dd:urn:uuid:87bee25e-5595-42c4-a74d-a41c2e9cb68e?rel=implement
  pandoc -r markdown_strict+strikeout+definition_lists+table_captions+pipe_tables+backtick_code_blocks+fenced_code_attributes+footnotes+multiline_tables+grid_tables+intraword_underscores+markdown_in_html_blocks+fancy_lists \
    --lua-filter "$DOCDIR_COMPILE_WORKDIR_LIB/pandoc-dd-auto-label.lua" \
    --lua-filter "$DOCDIR_COMPILE_WORKDIR_LIB/pandoc-dd-uri-c14n.lua" \
    --lua-filter "$DOCDIR_COMPILE_WORKDIR_LIB/pandoc-code-include.lua" \
    -t "$DOCDIR_COMPILE_WORKDIR_LIB/pandoc-writer.lua" "$@"
}

function docdir--jira2html {
  pandoc -r jira  \
      --lua-filter "$DOCDIR_COMPILE_WORKDIR_LIB/pandoc-dd-auto-label.lua" \
      --lua-filter "$DOCDIR_COMPILE_WORKDIR_LIB/pandoc-dd-uri-c14n.lua" \
      -t "$DOCDIR_COMPILE_WORKDIR_LIB/pandoc-writer.lua" "$@"
}

function docdir-tidy {
  tidy -config "$DOCDIR_COMPILE_WORKDIR_LIB/tidy.conf" "$@"
}
