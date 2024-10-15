{ runCommandLocal, addOrigin }:

origin:
path:

runCommandLocal "dd-wrap-workdir" { } ''
  mkdir -p $out
  cp -r -t $out ${path}/*
  chmod a+w -R $out/*
  cd $out
  ${addOrigin.script origin path}
''
