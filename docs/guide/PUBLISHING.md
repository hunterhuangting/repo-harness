# Publishing checklist

This repository starts private. A repository administrator may make it public and enable **Template repository** only after every item in [NOTICE.md](../../NOTICE.md) has been checked.

## Before public release

1. Run `npm ci && npm run verify` on the release commit. For guide changes, the PR must also contain both Markdown files, both PDFs, and the manifest.
2. Review both PDFs at normal zoom for CJK glyphs, tables, links, margins, headers, and page numbers.
3. Check external links, source attribution, trademarks, licenses, secrets, and personal data.
4. Ask designated maintainers to approve the pull request and configure branch protection requiring their review.

## GitHub settings

After approval, set repository visibility to public, enable **Template repository**, and protect the default branch with required pull-request review and the `Guide validation` status check. Attach the two generated PDFs to a versioned release if a downloadable release bundle is desired.

Do not publish the original source PDF unless the separate rights review explicitly approves it.
