# Documentation and Bilingual Format Rules

Keep one authoritative source per fact: root rules in `AGENTS.md`, architecture facts in `docs/architecture.md`, verified commands in `docs/development.md`, decision history in `.agents/notes/`, and execution workflows in `.agents/skills/`.

`AGENTS.md` contains task entry rules and links; architecture documents contain goal, boundaries, flows, conventions, and unknowns; development documents contain verified commands and skipped-check reasons; Notes contain stage, type, context, decision, impact, alternatives, evidence, follow-up, and links; Skills contain trigger, exclusion, required context, ordered steps, outputs/acceptance, and stop conditions.

Chinese is the default language for project facts. Enable paired `foo.md` and `foo.en.md` only with sustained English readership, maintenance, and review responsibility. Skills always use `SKILL.md` with `SKILL.zh-CN.md`. Translate link text but not destinations. Do not translate commands, flags, paths, identifiers, API/event names, configuration keys, protocol values, versions, code blocks, filenames, environment variables, or link targets.
