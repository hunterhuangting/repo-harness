---
name: translate-docs
description: Perform an explicitly requested full or broad retranslation of an enabled English-Chinese documentation corpus with pairing records and terminology control.
---

# Translate documentation

## When to use

Use only when the user explicitly requests full-corpus translation or broad retranslation after bilingual synchronization is enabled.

## When not to use

Do not use for routine edits to one paired document. Update its counterpart, terminology, and `.i18n.yaml` directly in the same change instead. Do not use when the project has not enabled bilingual synchronization.

## Required context

Read `docs/i18n/README.md`, `docs/i18n/translation-rules.md`, `docs/i18n/terminology.md`, affected `AGENTS.md`, every named pair, and the current `.i18n.yaml` records.

## Workflow

1. Confirm the requested scope, source side for each update, and translation reviewers.
2. Inventory complete sibling triplets: `foo.md`, `foo.zh.md`, and `foo.i18n.yaml`; report missing artifacts before translating.
3. Apply terminology and preserve headings, lists, tables, semantic link targets, inline code, and code blocks including comments.
4. For an unlisted term, cite a reliable existing Chinese technical source; if none exists, retain English and add a pending term. Never invent a rendering.
5. Update both counterparts, terminology, and each confirmation record with `scripts/verify-i18n-pair.sh --write <stem>`.
6. Run the scoped check, then the corpus-wide check, and give reviewers the changed pairs and residual terminology questions.

## Outputs and acceptance

Deliver complete triplets, matching structure, current blob hashes in every record, terminology updates, verification output, and a review list. Both language files carry equal authority.

## Stop conditions

Stop when bilingual synchronization is disabled, scope is unclear, any pair is incomplete, terminology conflicts, a required reviewer is unavailable, or verification fails.
