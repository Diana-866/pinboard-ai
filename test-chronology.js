const fs = require('fs');
const path = require('path');
const ROOT = path.resolve('backend/test', '..', '..');
const AUDIT = path.join(ROOT, 'docs', 'audits', '2026-11-18-runtime-verification-session.md');
const audit = fs.readFileSync(AUDIT, 'utf8');

function chronologyRows(source) {
  const heading = source.search(/^#{3,4} .*Полная хронология/im);
  if (heading === -1) return [];
  const body = source.slice(heading);
  const rows = [];
  const regex = /^\| `([0-9a-f]{7,40})` \| (\d{4}-\d{2}-\d{2}) \| (.+?) \| (.+?) \|$/;
  for (const line of body.split('\n')) {
    const match = regex.exec(line);
    if (match) rows.push({ hash: match[1], date: match[2], subject: match[3], address: match[4].trim() });
  }
  return rows;
}

const rows = chronologyRows(audit);
const found = rows.find(r => r.hash === '2cd1e357');
console.log('Found:', found);
console.log('Total rows:', rows.length);
console.log('Last 5 rows:', rows.slice(-5).map(r => r.hash));