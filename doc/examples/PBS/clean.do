#shellcheck shell=dash
exec>&2
redo-targets | xargs rm -f
rm -rf .redo
