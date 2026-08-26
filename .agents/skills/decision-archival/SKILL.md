---
name: decision-archival
description: Record, update, and archive non-trivial repository decisions without replacing current rules or falsifying history.
---

# Decision archival

## When to use

Use for non-trivial changes to behavior, architecture, cross-module conventions, shared configuration, workflows, test strategy, data/configuration formats, or decision rationale.

## When not to use

Do not use for a mechanical or local edit that changes none of these areas; state the exemption in the handoff.

## Required context

Read `.agents/notes/README.md`, current authoritative documentation, the relevant diff or design, and validation evidence.

## Workflow

1. Select a stage: `proposed`, `implemented`, `rejected`, or `archived`.
2. Select one type: `architecture`, `feature`, `bug-fix`, `simplification`, `process`, or `testing`.
3. Record background, decision, impact, alternatives, validation, follow-up, and links.
4. Update current rules separately; a Note is historical evidence, not the sole source of current policy.
5. Archive completed or rejected history without rewriting it.

## Outputs and acceptance

Create or update a dated Note in the correct stage/type location with all required fields and working links.

## Stop conditions

Stop if the decision is not understood, the stage/type is ambiguous, or validation evidence is unavailable; report what is missing.
