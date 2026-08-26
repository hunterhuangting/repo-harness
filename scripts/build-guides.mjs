import { createHash } from 'node:crypto';
import { mkdir, readFile, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { mdToPdf } from 'md-to-pdf';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const guides = [
  { language: 'zh-CN', source: 'docs/guide/zh-CN/ai-collaboration-method.md' },
  { language: 'en', source: 'docs/guide/en/ai-collaboration-method.md' },
];
const stylesheet = path.join(root, 'docs/guide/assets/guide.css');

function sha256(content) {
  return createHash('sha256').update(content).digest('hex');
}

function metadata(markdown) {
  const version = markdown.match(/^guide_version:\s*([^\n]+)$/m)?.[1]?.trim();
  const headings = [...markdown.matchAll(/^##\s+(.+)$/gm)].map((match) => match[1].trim());
  if (!version || headings.length === 0) {
    throw new Error('Guide must declare guide_version and contain level-2 sections.');
  }
  return { version, headings };
}

await mkdir(path.join(root, 'docs/guide'), { recursive: true });
const manifest = { schema_version: 1, guides: {} };

for (const guide of guides) {
  const sourcePath = path.join(root, guide.source);
  const markdown = await readFile(sourcePath, 'utf8');
  const info = metadata(markdown);
  const destination = sourcePath.replace(/\.md$/, '.pdf');

  await mdToPdf(
    { path: sourcePath },
    {
      dest: destination,
      stylesheet,
      pdf_options: {
        format: 'A4',
        margin: { top: '18mm', right: '17mm', bottom: '18mm', left: '17mm' },
        printBackground: true,
        displayHeaderFooter: true,
        headerTemplate: '<span></span>',
        footerTemplate: '<div style="width:100%; text-align:center; font:8px sans-serif; color:#64748b;"><span class="title"></span> · <span class="pageNumber"></span> / <span class="totalPages"></span></div>',
      },
    },
  );

  manifest.guides[guide.language] = {
    source: guide.source,
    pdf: guide.source.replace(/\.md$/, '.pdf'),
    guide_version: info.version,
    section_count: info.headings.length,
    source_sha256: sha256(markdown),
  };
}

const versions = new Set(Object.values(manifest.guides).map((guide) => guide.guide_version));
const sectionCounts = new Set(Object.values(manifest.guides).map((guide) => guide.section_count));
if (versions.size !== 1 || sectionCounts.size !== 1) {
  throw new Error('Chinese and English guides must use the same version and section count.');
}

await writeFile(
  path.join(root, 'docs/guide/guide-manifest.json'),
  `${JSON.stringify(manifest, null, 2)}\n`,
);
console.log(`Built bilingual guide PDFs (version ${[...versions][0]}).`);
