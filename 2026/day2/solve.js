#!/usr/bin/env node

FILENAME = 'input.txt'
FILENAME = 'example.txt'

const fs = require('fs');
const text = fs.readFileSync(FILENAME, 'utf8');
const lines = text.trim().split('\n');


for (const line of lines) {
    console.log(line)
}

