import { readFile } from 'node:fs/promises';

const changedFileList = process.argv[2];
if (!changedFileList) throw new Error('Pass a file containing one changed path per line.');

const changed = new Set(
  (await readFile(changedFileList, 'utf8')).split('\n').map((line) => line.trim()).filter(Boolean),
);
const sources = [
  'docs/guide/zh-CN/ai-collaboration-method.md',
  'docs/guide/en/ai-collaboration-method.md',
];
const generated = [
  'docs/guide/zh-CN/ai-collaboration-method.pdf',
  'docs/guide/en/ai-collaboration-method.pdf',
  'docs/guide/guide-manifest.json',
];

if (sources.some((source) => changed.has(source))) {
  const required = [...sources, ...generated];
  const missing = required.filter((file) => !changed.has(file));
  if (missing.length) {
    throw new Error(
      `Guide source changed, but this PR is missing paired changes: ${missing.join(', ')}`,
    );
  }
}

console.log('Guide change set is complete.');
