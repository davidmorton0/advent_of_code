#!/usr/bin/env node

FILENAME = 'input.txt'
// FILENAME = 'example.txt'

const fs = require('fs');
const text = fs.readFileSync(FILENAME, 'utf8');
const lines = text.trim().split('\n');

ids = {}

for (const line of lines) {
    ids[line] = (ids[line] || 0) + 1
}

ids_array = []
for (key of Object.keys(ids)) {
    ids_array.push([key, ids[key]])
}
ids_array.sort((a, b) => b[1] - a[1])
console.log(ids_array[0][0] * ids_array[1][0] * ids_array[2][0]);

ids_array.sort((a, b) => a[1] - b[1])
console.log(ids_array[0][0] * ids_array[1][0] * ids_array[2][0]);