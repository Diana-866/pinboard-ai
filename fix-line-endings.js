const fs = require('fs');
const path = require('path');
const ROOT = path.resolve('backend/test', '..', '..');
const AUDIT = path.join(ROOT, 'docs', 'audits', '2026-11-18-runtime-verification-session.md');

// Read the file as binary to preserve exact bytes
const content = fs.readFileSync(AUDIT, 'utf8');

// Normalize line endings to LF
const normalized = content.replace(/\r\n/g, '\n');

// Write back
fs.writeFileSync(AUDIT, normalized, 'utf8');
console.log('Line endings normalized to LF');