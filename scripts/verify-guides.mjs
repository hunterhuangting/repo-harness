import { createHash } from 'node:crypto';
import { readFile, stat } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const manifest = JSON.parse(await readFile(path.join(root, 'docs/guide/guide-manifest.json'), 'utf8'));
const expectedLanguages = ['zh-CN', 'en'];

function sha256(content) {
  return createHash('sha256').update(content).digest('hex');
}

function metadata(markdown) {
  return {
    version: markdown.match(/^guide_version:\s*([^\n]+)$/m)?.[1]?.trim(),
    sectionCount: [...markdown.matchAll(/^##\s+(.+)$/gm)].length,
  };
}

if (manifest.schema_version !== 1) throw new Error('Unsupported guide manifest schema.');

const versions = new Set();
const sectionCounts = new Set();
for (const language of expectedLanguages) {
  const entry = manifest.guides?.[language];
  if (!entry) throw new Error(`Missing ${language} entry in guide manifest.`);
  const markdown = await readFile(path.join(root, entry.source), 'utf8');
  const info = metadata(markdown);
  const pdfPath = path.join(root, entry.pdf);
  const pdf = await readFile(pdfPath);

  if (!info.version || info.version !== entry.guide_version) {
    throw new Error(`${language} guide version does not match manifest.`);
  }
  if (info.sectionCount === 0 || info.sectionCount !== entry.section_count) {
    throw new Error(`${language} guide section count does not match manifest.`);
  }
  if (sha256(markdown) !== entry.source_sha256) {
    throw new Error(`${language} guide changed; run npm run build:guides.`);
  }
  if ((await stat(pdfPath)).size < 1024 || pdf.subarray(0, 4).toString() !== '%PDF') {
    throw new Error(`${language} PDF is missing or invalid.`);
  }
  versions.add(info.version);
  sectionCounts.add(info.sectionCount);
}

if (versions.size !== 1 || sectionCounts.size !== 1) {
  throw new Error('Bilingual guides are out of sync.');
}
console.log('Bilingual guide manifest and PDFs are in sync.');
