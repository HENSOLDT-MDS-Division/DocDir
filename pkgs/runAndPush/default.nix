{ runCommandLocal
, makeWrapper
, lib
, git
, coreutils
}: runCommandLocal "runAndPush"
{
  buildInputs = [ makeWrapper ];
} ''
  mkdir -p $out/bin
  cp ${./runAndPush} $out/bin/runAndPush
  wrapProgram $out/bin/runAndPush \
    --prefix PATH ":" ${lib.makeBinPath [ git coreutils ]}
''
