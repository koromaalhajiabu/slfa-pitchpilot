import fs from 'node:fs';
import path from 'node:path';

const root = process.cwd();
const excludedDirectories = new Set(['.git', 'node_modules', 'coverage', 'dist', 'build']);
const excludedFiles = new Set([path.join('.github', 'scripts', 'secret-scan.mjs')]);
const scannedExtensions = new Set(['.html', '.js', '.mjs', '.cjs', '.json', '.webmanifest', '.yml', '.yaml', '.css', '.xml', '.env', '.toml']);
const rules = [
  ['Private-key block', /-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----/g],
  ['GitHub access token', /\b(?:gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{40,})\b/g],
  ['Stripe live secret/restricted key', /\b(?:sk|rk)_live_[A-Za-z0-9]{16,}\b/g],
  ['AWS access-key ID', /\bAKIA[0-9A-Z]{16}\b/g],
  ['Slack access token', /\bxox[baprs]-[A-Za-z0-9-]{10,}\b/g],
  ['Supabase secret key', /\bsb_secret_[A-Za-z0-9_]{20,}\b/g]
];

const findings = [];
let scannedFiles = 0;

function visit(directory) {
  for (const entry of fs.readdirSync(directory, { withFileTypes: true })) {
    const absolute = path.join(directory, entry.name);
    const relative = path.relative(root, absolute);
    if (entry.isDirectory()) {
      if (!excludedDirectories.has(entry.name)) visit(absolute);
      continue;
    }
    if (!entry.isFile() || excludedFiles.has(relative)) continue;
    if (!scannedExtensions.has(path.extname(entry.name).toLowerCase()) && entry.name !== '.env') continue;
    let content;
    try {
      const stat = fs.statSync(absolute);
      if (stat.size > 3 * 1024 * 1024) continue;
      content = fs.readFileSync(absolute, 'utf8');
    } catch {
      continue;
    }
    scannedFiles += 1;
    for (const [label, expression] of rules) {
      expression.lastIndex = 0;
      let match;
      while ((match = expression.exec(content)) !== null) {
        const line = content.slice(0, match.index).split('\n').length;
        findings.push({ file: relative, line, label });
        if (findings.length >= 50) break;
      }
      if (findings.length >= 50) break;
    }
  }
}

visit(root);
if (findings.length) {
  console.error('Potential credentials detected in the current working tree:');
  for (const finding of findings) console.error(`- ${finding.file}:${finding.line} — ${finding.label}`);
  console.error('Treat any real credential as exposed and rotate it at the issuing provider.');
  process.exit(1);
}
console.log(`Credential-pattern baseline passed: scanned ${scannedFiles} source/configuration files.`);
console.log('Scope: current working tree only; this check is not a full Git-history or comprehensive secret audit.');
