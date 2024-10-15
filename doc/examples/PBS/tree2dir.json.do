#shellcheck shell=dash
redo-ifchange db.jq db.yaml.json
jq --arg artifactsRoot "Artfct" --arg configurationItemsRoot "CI" -f db.jq db.yaml.json
