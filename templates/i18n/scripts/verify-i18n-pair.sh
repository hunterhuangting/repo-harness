#!/usr/bin/env sh
set -eu

usage() {
  printf 'Usage: %s --check <stem> [<stem> ...] | --write <stem> [<stem> ...] | --all\n' "$0" >&2
  exit 2
}

hash_file() {
  git hash-object "$1"
}

verify_pair() {
  stem=$1
  english="$stem.md"
  chinese="$stem.zh.md"
  record="$stem.i18n.yaml"
  [ -f "$english" ] && [ -f "$chinese" ] && [ -f "$record" ] || {
    printf 'Incomplete bilingual triplet: %s\n' "$stem" >&2
    return 1
  }
  english_hash=$(hash_file "$english")
  chinese_hash=$(hash_file "$chinese")
  grep -Fxq "$(basename "$english"): $english_hash" "$record"
  grep -Fxq "$(basename "$chinese"): $chinese_hash" "$record"
}

write_pair() {
  stem=$1
  english="$stem.md"
  chinese="$stem.zh.md"
  [ -f "$english" ] && [ -f "$chinese" ] || {
    printf 'Incomplete bilingual triplet: %s\n' "$stem" >&2
    return 1
  }
  {
    printf '%s: %s\n' "$(basename "$english")" "$(hash_file "$english")"
    printf '%s: %s\n' "$(basename "$chinese")" "$(hash_file "$chinese")"
  } > "$stem.i18n.yaml"
  printf 'Recorded bilingual confirmation: %s\n' "$stem"
}

[ $# -ge 1 ] || usage
mode=$1
shift
case "$mode" in
  --check|--write)
    [ $# -ge 1 ] || usage
    for stem in "$@"; do
      case "$stem" in
        *.i18n.yaml) stem=${stem%.i18n.yaml} ;;
        *.zh.md) stem=${stem%.zh.md} ;;
        *.md) stem=${stem%.md} ;;
      esac
      if [ "$mode" = --check ]; then verify_pair "$stem"; else write_pair "$stem"; fi
    done
    ;;
  --all)
    found=false
    for record in $(find docs -name '*.i18n.yaml' -type f 2>/dev/null); do
      found=true
      verify_pair "${record%.i18n.yaml}"
    done
    "$found" || printf 'No bilingual pairs are enabled.\n'
    ;;
  *) usage ;;
esac
