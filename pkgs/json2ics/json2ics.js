#!/usr/bin/env node

const ics = require('ics')

// inspired by:
// https://gist.github.com/kristopherjohnson/5065599

var stdin = process.stdin,
  stdout = process.stdout,
  inputChunks = [];

stdin.resume();
stdin.setEncoding('utf8');

stdin.on('data', function (chunk) {
  inputChunks.push(chunk);
});

stdin.on('end', function () {
  var inputJSON = inputChunks.join(),
    parsedData = JSON.parse(inputJSON);

  ics.createEvents(parsedData, (error, value) => {
    if (error) {
      console.log(error)
      return
    }
    stdout.write(value);
  })
});
