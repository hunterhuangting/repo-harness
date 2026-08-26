---
guide_version: 1.0.0
language: en
---

# AI Collaboration Repository Guide

> A reusable team method for helping human contributors and AI collaborators find project facts, engineering boundaries, repeatable workflows, and important decisions quickly.

## Goals and Non-Goals

The goal is a lightweight, maintainable, and verifiable collaboration structure. Keep one authoritative source for each fact; every directory, document, and workflow needs a stated audience, responsibility, boundary, and verification method.

This method does not require copying any product's directories, commands, toolchain, or testing strategy. It does not create empty directories, placeholder documents, unnecessary bilingual systems, or automation without a real need.

## Start with Read-Only Discovery

Before writing, read repository rules, the README, configuration, source code, tests, CI/CD, and existing documentation. Identify the project goal, users, module boundaries, external dependencies, execution paths, existing quality commands, and long-lived decisions.

Do not read, print, or commit secrets, tokens, real environment configuration, or production data. When credentials are unavailable, record skipped integration checks and their reason; never fabricate results.

## Minimal Collaboration Structure

| Location | Responsibility | When to create it |
| --- | --- | --- |
| `AGENTS.md` | Rules and entry points required for every task | Always; keep it short |
| `docs/architecture.md` | System boundaries, module relationships, and key data flows | When architecture facts need to be shared over time |
| `docs/development.md` | Local run, build, test, and troubleshooting commands | When a real, verifiable development workflow exists |
| `.agents/notes/` | Context, alternatives, and evidence for important decisions | When a non-trivial decision exists |
| `.agents/skills/` | Stable, repeatable Agent workflows | When a workflow merits shared acceptance |

Add a nested `AGENTS.md` only where genuinely necessary local rules differ. Organize, link, or move existing documents to their clear owner rather than copying them in parallel.

## Decision Records and Repeatable Workflows

Create or update an Agent Note in the same change when behavior, architecture, cross-module conventions, shared configuration, tooling workflow, test strategy, data, or configuration formats change. Each Note states context, decision and impact, considered alternatives, verification results, follow-up work, and related links.

Create a Skill only for workflows that recur, have stable steps, and are easy to miss. A Skill describes its trigger, exclusions, required context, ordered operations, inputs and outputs, acceptance criteria, and stop conditions. Project facts remain in `docs/` or `AGENTS.md`.

## Quality Loop Proportionate to Change

Run the smallest relevant check first, then expand by risk. Behavior changes need relevant tests; visible outputs need reproducible evidence; documentation changes need link, format, and source checks; build or release path changes need a real build or pre-deployment check.

For every command that cannot run, record the command, reason, and residual risk. Never report an unrun check as passing.

## Documentation and Bilingual Governance

Keep root rules short and separate architecture facts, development commands, and historical decisions. Enable bilingual content only when sustained Chinese and English readers, maintainers, and reviewers exist. Each in-scope document then uses sibling `foo.md`, `foo.zh.md`, and `foo.i18n.yaml` files of equal authority; the YAML is the source of truth for synchronization status. Routine changes update both languages, terminology, and the record in one change. Use an explicit translation Skill only for full or broad retranslation; do not create these files or checks otherwise.

Keep commands, flags, paths, identifiers, API/event names, configuration keys, protocol values, versions, and code blocks including comments unchanged. Keep link targets unchanged and translate link text only. For an unlisted term, cite a reliable existing Chinese technical source; without one, retain English and list it as pending rather than inventing a translation.

## Delivery and Adoption Checklist

1. Create a new repository from the template and retain `AGENTS.md`, `docs/`, `.agents/`, and validation scripts.
2. Replace architecture and development documents with real project facts; remove irrelevant examples.
3. Run the collaboration-structure check and the project's actual quality commands.
4. In the PR, state the change, related Note, actual validation results, and checks not run.
5. Publish the template, guide, and licenses only after review approval.

## Sources, License, and Review Status

This guide draws on DeepSeek-Harness classification and verification ideas. It does not copy its product structure, commands, tests, or tooling constraints, and it does not imply an official affiliation. Before public release, maintainers must verify permissions for every citation, trademark use, and third-party material.

Documentation is licensed under CC BY 4.0; code and executable template material are licensed under MIT. See `NOTICE.md` and the license files in the repository root.
