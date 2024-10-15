{ lib
, compile-workdir
, import-jira
, libxml2
, redo-files
, writeScript
, pipeline
, jq
, runCommandLocal
}:
let
  splitIntoChunks = chunkSize: list:
    let
      len = builtins.length list;
      numBuckets = (len / chunkSize) + (lib.min 1 (lib.mod len chunkSize));
    in
    lib.genList (n: lib.sublist (n * chunkSize) chunkSize list) numBuckets;

  chunkDirs = jql: jiraurl: input: lib.imap1
    (i: v: compile-workdir.mkDerivation {
      dname = "jira-chunk-${builtins.baseNameOf (toString i)}";
      src = import-jira.mkDerivation {
        dname = "jira-chunk-src-${builtins.baseNameOf (toString i)}";
        srcs = map (f: input + "/${f}") v;
        inherit jql jiraurl;
      };
      enableParallelBuilding = true;
    });

  mergeChunkDirsScript = chunks: writeScript "docdir-jira-merge-chunks" ''
    ${lib.concatStringsSep "\n" (map (d: ''
      for d in ${d.dir}/*/; do
        PROJ=$(basename "$d")
        if [ ! -e ./"$PROJ" ]; then
          mkdir ./"$PROJ"
          # create name.txt to let build system recurse into this folder
          ${libxml2}/bin/xmllint --xpath "//*[local-name() = 'name']/text()" "$d/item.xml" > ./"$PROJ"/name.txt
          # compile-workdir cannot operate on symlinks thus we have to copy the file
          cp "$d"/item.xml ./"$PROJ"
          cp --no-preserve=mode -r "$d"/@@* ./"$PROJ"
          cp ${redo-files}/no-recurse-subfragments.xml.do ./"$PROJ"/subfragments.xml.do
        fi
        ln -sf $d/[^@]*/ ./"$PROJ"/
      done
    '') chunks)}
  '';

  mergeIssuesStage = inputs: chunks:
    pipeline.compileStage "workdir" "workdir" (src:
      runCommandLocal "dd-jira-merge-issues"
        {
          buildInputs = [ jq ];
        }
        ''
          mkdir "$out"
          cp -r --no-preserve=mode -t "$out" ${src}/.
          cd "$out"
          # fill out top level template
          # Note: '&' is a special char in sed
          JQL=$(jq -n -r --arg jql '${inputs.jql}' '$jql | @html | gsub("&";"\\&")')
          ORI=$(jq -n -r --arg jql '${inputs.jql}' '"${inputs.url}/issues/?jql=\($jql | @uri)"')
          sed "s/@@JQL@@/$JQL/g" text.md.in > text.md
          sed "s,@@URL@@,$ORI,g" @origin/meta.json.in > @origin/meta.json

          # merge issues into top level fragment
          ${mergeChunkDirsScript chunks}
        '');

  pipelineOverlay = inputs: chunks:
    (old: old // {
      mergeIssues = mergeIssuesStage inputs chunks;

      chunksStore = pipeline.addStores chunks;

      stages = [ "mergeIssues" "store" "chunksStore" "mergedStore" ];
    });
in
{
  inherit splitIntoChunks chunkDirs mergeChunkDirsScript mergeIssuesStage pipelineOverlay;
}
