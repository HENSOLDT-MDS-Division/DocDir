#!/usr/bin/env node

const xlsx = require('xlsx');
var program = require('commander');
program.usage('output');
program.parse(process.argv);

const wb = xlsx.read(require('fs').readFileSync(0));

var out = {};
wb.SheetNames.forEach(name => {
  const jsa = xlsx.utils.sheet_to_json(wb.Sheets[name], { header: 1 });
  out[name] = jsa;
})

require('fs').writeFileSync(program.args[0], JSON.stringify(out))
