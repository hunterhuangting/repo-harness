---
name: pre-change-check
description: Perform read-only repository discovery and produce a minimal, reviewable design before a non-trivial change.
---

# Pre-change check

## When to use

Use before changing behavior, architecture, shared conventions/configuration, workflows, test strategy, data/configuration formats, or decision rationale.

## When not to use

Do not use for an already-approved, strictly mechanical local edit that changes none of those areas.

## Required context

Read `AGENTS.md`, relevant documentation, Git status, build/test configuration, CI, the affected code, and existing verification commands.

## Workflow

1. Discover facts without writing files or reading secrets.
2. Identify the target, affected boundaries, existing rules, commands, and untracked/ignored risks.
3. Propose the smallest reversible change with file ownership and validation for each item.
4. Separate required, conditional, and excluded work.
5. Present the diagnosis and design for review before write-mode work.

## Outputs and acceptance

Produce facts, unknowns, proposed files and reasons, untouched material, validation plan, authorization needs, and residual risks. Do not claim a command passed unless it ran.

## Stop conditions

Stop if requested authority exceeds the chosen mode, target facts are unavailable, credentials are needed, or existing rules conflict.
