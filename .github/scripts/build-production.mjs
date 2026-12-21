import fs from 'node:fs/promises';
import path from 'node:path';
import { transformSync } from '@babel/core';
import presetReact from '@babel/preset-react';
import { minify } from 'terser';
import { parse } from '@babel/parser';

const root = process.cwd();
const outputDirectory = path.join(root, 'dist');
const sourcePath = path.join(root, 'index.html');
const sourceHtml = await fs.readFile(sourcePath, 'utf8');

const babelScripts = [...sourceHtml.matchAll(/<script\b(?=[^>]*\btype=["']text\/babel["'])[^>]*>([\s\S]*?)<\/script>/gi)];
if (babelScripts.length !== 1) {
  throw new Error('Expected exactly one inline JSX script; found ' + babelScripts.length + '.');
}

const babelScript = babelScripts[0];
const jsxSource = babelScript[1];
const transformed = transformSync(jsxSource, {
  babelrc: false,
  configFile: false,
  sourceType: 'script',
  comments: false,
  compact: false,
  presets: [[presetReact, { runtime: 'classic', development: false }]]
});

if (!transformed || !transformed.code) throw new Error('Babel did not produce application JavaScript.');

const minified = await minify(transformed.code, {
  compress: { passes: 2, drop_debugger: true },
  mangle: true,
  format: { comments: false }
});
if (!minified.code) throw new Error('Terser did not produce a production bundle.');

// Escape any closing-script sequence so HTML raw-text parsing cannot terminate the bundle early.
const safeBundle = minified.code.replace(/<\/script/gi, '<\\/script');
parse(safeBundle, { sourceType: 'script' });

let productionHtml =
  sourceHtml.slice(0, babelScript.index) +
  '<script>\n' + safeBundle + '\n</script>' +
  sourceHtml.slice(babelScript.index + babelScript[0].length);

const babelRuntimeTag = /\s*<script\s+crossorigin\s+src=["']https:\/\/unpkg\.com\/@babel\/standalone\/babel\.min\.js["']><\/script>\s*/i;
if (!babelRuntimeTag.test(productionHtml)) {
  throw new Error('Could not locate the Babel Standalone CDN tag for removal.');
}
productionHtml = productionHtml.replace(babelRuntimeTag, '\n');
if (/type=["']text\/babel["']|@babel\/standalone\/babel\.min\.js/i.test(productionHtml)) {
  throw new Error('Production HTML still contains a runtime Babel dependency.');
}

const assets = ['manifest.webmanifest', 'service-worker.js', 'icon-192.png', 'icon-512.png'];
await fs.rm(outputDirectory, { recursive: true, force: true });
await fs.mkdir(outputDirectory, { recursive: true });
await fs.writeFile(path.join(outputDirectory, 'index.html'), productionHtml, 'utf8');

for (const asset of assets) {
  await fs.copyFile(path.join(root, asset), path.join(outputDirectory, asset));
}
await fs.writeFile(path.join(outputDirectory, '.nojekyll'), '');

const manifest = JSON.parse(await fs.readFile(path.join(outputDirectory, 'manifest.webmanifest'), 'utf8'));
if (!manifest.name || !manifest.start_url || !manifest.scope) {
  throw new Error('Production PWA manifest is missing required fields.');
}
for (const asset of ['index.html', ...assets, '.nojekyll']) {
  await fs.access(path.join(outputDirectory, asset));
}

const originalBytes = Buffer.byteLength(sourceHtml);
const productionBytes = Buffer.byteLength(productionHtml);
console.log('PitchPilot production build passed.');
console.log('Inline JSX compiled and minified: ' + originalBytes.toLocaleString() + ' → ' + productionBytes.toLocaleString() + ' HTML bytes.');
console.log('Babel Standalone was removed from the production page.');
console.log('Published allow-list: index.html, manifest.webmanifest, service-worker.js, icon-192.png, icon-512.png, .nojekyll.');
console.log('Note: minification reduces source readability; client-side application logic remains inspectable in a browser.');
