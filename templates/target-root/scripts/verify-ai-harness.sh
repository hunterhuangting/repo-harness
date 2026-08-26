#!/usr/bin/env sh
set -eu

required_files="
AGENTS.md
docs/architecture.md
docs/development.md
docs/document-format.md
.agents/notes/README.md
"

required_skills="documentation-standards pre-change-check code-review decision-archival"

for path in $required_files; do
  if [ ! -f "$path" ]; then
    printf 'Missing required file: %s\n' "$path" >&2
    exit 1
  fi
done

for skill in $required_skills; do
  english=".agents/skills/$skill/SKILL.md"
  chinese=".agents/skills/$skill/SKILL.zh-CN.md"
  if [ ! -f "$english" ] || [ ! -f "$chinese" ]; then
    printf 'Missing bilingual Skill files for: %s\n' "$skill" >&2
    exit 1
  fi
  if ! grep -Fq "name: $skill" "$english" || ! grep -Fq 'description:' "$english"; then
    printf 'Skill %s has invalid English frontmatter.\n' "$skill" >&2
    exit 1
  fi
  if ! grep -Fq "name: $skill" "$chinese" || ! grep -Fq 'description:' "$chinese"; then
    printf 'Skill %s has invalid Chinese frontmatter.\n' "$skill" >&2
    exit 1
  fi
  for heading in '## When to use' '## When not to use' '## Required context' '## Workflow' '## Outputs and acceptance' '## Stop conditions'; do
    if ! grep -Fq "$heading" "$english"; then
      printf 'Skill %s is missing required English section: %s\n' "$skill" "$heading" >&2
      exit 1
    fi
  done
done

if [ -e docs/i18n/README.md ]; then
  [ -f docs/i18n/translation-rules.md ] || { printf 'Missing i18n translation rules.\n' >&2; exit 1; }
  [ -f docs/i18n/terminology.md ] || { printf 'Missing i18n terminology.\n' >&2; exit 1; }
  [ -f scripts/verify-i18n-pair.sh ] || { printf 'Missing i18n pair verifier.\n' >&2; exit 1; }
  [ -f .agents/skills/translate-docs/SKILL.md ] || { printf 'Missing translate-docs Skill.\n' >&2; exit 1; }
  [ -f .agents/skills/translate-docs/SKILL.zh-CN.md ] || { printf 'Missing Chinese translate-docs Skill.\n' >&2; exit 1; }
  sh scripts/verify-i18n-pair.sh --all
fi

printf 'AI collaboration Harness structure check passed.\n'
