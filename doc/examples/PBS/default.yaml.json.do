#shellcheck shell=dash
redo-ifchange "$2".yaml
yaml2json <"$2".yaml
