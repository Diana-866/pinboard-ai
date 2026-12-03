const fs = require('fs');
const path = require('path');
const ROOT = path.resolve('backend/test', '..', '..');
const AUDIT = path.join(ROOT, 'docs', 'audits', '2026-11-18-runtime-verification-session.md');
const audit = fs.readFileSync(AUDIT, 'utf8');

const heading = audit.search(/^#{3,4} .*Полная хронология/im);
const body = audit.slice(heading);
const lines = body.split('\n');

// Find lines containing 2cd1e357
for (let i = 0; i < lines.length; i++) {
  if (lines[i].includes('2cd1e357')) {
    console.log(`Line ${i}: "${lines[i]}"`);
  }
}

// Also check the last 20 lines of the table
let inTable = false;
let tableLines = [];
for (const line of lines) {
  if (line.startsWith('| `')) {
    inTable = true;
    tableLines.push(line);
  } else if (inTable && line.trim() === '') {
    break;
  }
}
console.log('Last 10 table lines:');
tableLines.slice(-10).forEach((l, i) => console.log(`${tableLines.length - 10 + i}: ${l}`));