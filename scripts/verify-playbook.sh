#!/usr/bin/env sh
set -eu

required_files="
README.md
PLAYBOOK.md
PLAYBOOK.en.md
prompts/bootstrap.md
docs/document-format.md
docs/document-format.en.md
templates/target-root/AGENTS.md
templates/target-root/scripts/verify-ai-harness.sh
templates/i18n/docs/i18n/README.md
templates/i18n/docs/i18n/translation-rules.md
templates/i18n/docs/i18n/terminology.md
templates/i18n/scripts/verify-i18n-pair.sh
"
required_skills="documentation-standards pre-change-check code-review decision-archival translate-docs"

for path in $required_files; do
  if [ ! -f "$path" ]; then
    printf 'Missing Playbook file: %s\n' "$path" >&2
    exit 1
  fi
done

for skill in $required_skills; do
  english=".agents/skills/$skill/SKILL.md"
  chinese=".agents/skills/$skill/SKILL.zh-CN.md"
  if [ ! -f "$english" ] || [ ! -f "$chinese" ]; then
    printf 'Missing bilingual base Skill: %s\n' "$skill" >&2
    exit 1
  fi
  grep -Fq "name: $skill" "$english"
  grep -Fq 'description:' "$english"
  grep -Fq "name: $skill" "$chinese"
  grep -Fq 'description:' "$chinese"
  grep -Fq '## When to use' "$english"
  grep -Fq '## Stop conditions' "$english"
  grep -Fq '## 何时触发' "$chinese"
  grep -Fq '## 失败与停止条件' "$chinese"
done

printf 'Internalization Playbook structure check passed.\n'
