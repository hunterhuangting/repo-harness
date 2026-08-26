# AI Collaboration Internalization Playbook

This is the execution contract for adapting an existing open-source repository into an internally maintained, AI-collaborative repository without changing business behavior.

## Modes

Ask the developer to choose one mode before writing: **diagnosis** (read-only), **workspace adaptation** (uncommitted collaboration-layer edits), or **branch PR** (collaboration-layer edits on a new branch). Never commit, push, or create a PR without explicit authorization, remote access, and credentials.

## Discovery and safety

Read repository rules, documentation, build/test configuration, CI, and Git status before designing changes. Report ignored or existing `.agents`, `.claude`, and `.codex` paths and risks only; do not read potentially sensitive content, unignore, overwrite, or track them without explicit approval.

## Required target outcome

In workspace or branch PR mode, create or merge a short `AGENTS.md`, factual architecture/development/document-format documentation, decision-record rules, `scripts/verify-ai-harness.sh`, and the four paired Skills: `documentation-standards`, `pre-change-check`, `code-review`, and `decision-archival`.

Every Skill has an English `SKILL.md` and Chinese `SKILL.zh-CN.md`. When sustained bilingual readers, maintainers, and reviewers exist, enable the optional i18n bundle: each in-scope document becomes sibling `foo.md`, `foo.zh.md`, and `foo.i18n.yaml` files of equal authority. The YAML record stores the last reviewer-confirmed Git blob hashes. Routine changes update both documents, terminology, and the record; use `translate-docs` only for full or broad retranslation. Keep commands, paths, identifiers, API/event names, configuration keys, protocol values, versions, code blocks including comments, filenames, and link destinations unchanged; translate link text only.

## Decisions and handoff

Record non-trivial behavior, architecture, cross-module convention, shared configuration, workflow, test-strategy, data/configuration-format, or decision-rationale changes as Notes. Use stages `proposed`, `implemented`, `rejected`, and `archived`; use types `architecture`, `feature`, `bug-fix`, `simplification`, `process`, and `testing`.

Deliver a review packet with discovered facts, changed files and reasons, untouched material, validation evidence, skipped checks, and residual risks. Read the [Chinese Playbook](PLAYBOOK.md) and [format rules](docs/document-format.md) for the full workflow.
