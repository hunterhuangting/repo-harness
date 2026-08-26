---
name: documentation-standards
description: Create or revise repository documentation when facts, ownership, links, or bilingual pairs need to remain maintainable.
---

# Documentation standards

## When to use

Use for new or changed repository rules, architecture facts, development commands, user-facing documentation, or paired translations.

## When not to use

Do not use for a purely mechanical edit that does not change facts, links, structure, terminology, or reader-facing meaning.

## Required context

Read root and nearest `AGENTS.md`, affected `docs/` files, existing source-of-truth links, and the actual command/configuration being documented.

## Workflow

1. Identify the single authoritative location for each fact; link to it instead of duplicating it.
2. Record only verified facts. Mark an unknown with its owner or source rather than guessing.
3. Follow `docs/document-format.md` when it exists.
4. If bilingual synchronization is enabled, update sibling `foo.md`, `foo.zh.md`, `foo.i18n.yaml`, and `docs/i18n/terminology.md` in the same change.
5. Keep paired headings, lists, tables, semantic link targets, and code blocks including comments aligned. Translate link text only.
6. Check links, commands, paths, code blocks, and generated-source relationships.

## Outputs and acceptance

Deliver changed documents, their authoritative source, paired-language status, and validation evidence. Commands, paths, identifiers, API/event names, configuration keys, protocol values, versions, code blocks, filenames, and link targets remain unchanged.

## Stop conditions

Stop and report if a fact cannot be verified, a source conflicts, translation ownership is absent, or a required external document cannot be accessed.
