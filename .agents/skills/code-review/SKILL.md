---
name: code-review
description: Review a proposed or completed change for scope, safety, evidence, documentation, and unresolved risks.
---

# Code review

## When to use

Use when a developer needs to review an Agent's diagnosis, workspace changes, branch changes, or pull request.

## When not to use

Do not use as a substitute for implementing requested changes or for approving changes without evidence.

## Required context

Read the change summary, diff or file list, relevant `AGENTS.md` and docs, related Notes, and actual validation output.

## Workflow

1. Compare the delivered change with the approved mode and stated scope.
2. Check for unintended business, dependency, deployment, CI, secret, ignored-file, or generated-output changes.
3. If bilingual synchronization is enabled, verify each changed document has `foo.md`, `foo.zh.md`, and `foo.i18n.yaml`, terminology is updated, and the pair verifier passed. Verify decision records are updated when required.
4. Evaluate validation evidence and distinguish passed, skipped, and unverified checks.
5. Report blocking findings first, then risks and follow-ups.

## Outputs and acceptance

Return a concise review packet: scope fit, blocking findings, evidence, skipped checks, residual risks, and an approve/request-changes recommendation.

## Stop conditions

Do not approve if the diff is unavailable, validation is fabricated, sensitive material is exposed, or authorization boundaries were crossed.
