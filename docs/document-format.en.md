# Documentation and Bilingual Format Rules

Keep one authoritative source per fact: root rules in `AGENTS.md`, architecture facts in `docs/architecture.md`, verified commands in `docs/development.md`, decision history in `.agents/notes/`, and execution workflows in `.agents/skills/`.

`AGENTS.md` contains task entry rules and links; architecture documents contain goal, boundaries, flows, conventions, and unknowns; development documents contain verified commands and skipped-check reasons; Notes contain stage, type, context, decision, impact, alternatives, evidence, follow-up, and links; Skills contain trigger, exclusion, required context, ordered steps, outputs/acceptance, and stop conditions.

Chinese is the default language for project facts. Enable bilingual synchronization only when sustained Chinese and English readership, maintenance, and review responsibility exist. Each in-scope document then uses sibling English `foo.md`, Chinese `foo.zh.md`, and status record `foo.i18n.yaml`; both languages have equal authority and the record stores reviewer-confirmed Git blob hashes. Skills always use `SKILL.md` with `SKILL.zh-CN.md`.

Create `docs/i18n/README.md`, `translation-rules.md`, and `terminology.md`. The terminology table records English, Chinese, first occurrence, forbidden renderings, and pending terms; English in the Chinese cell means it must remain English in Chinese prose. Routine changes update both documents, terminology, and the record. Use `translate-docs` only for full or broad retranslation. Do not create any of these files, the Skill, or checks when bilingual synchronization is disabled.

Keep headings, lists, tables, semantic link targets, and code blocks aligned. Translate link text only. Do not translate commands, flags, paths, identifiers, API/event names, configuration keys, protocol values, versions, inline code, code blocks including comments, filenames, environment variables, or link targets. An unlisted term needs a cited, reliable Chinese technical precedent; otherwise retain English and list it as pending.
