#!/usr/bin/env bash
# Copy domain-references/ into every skill that has a references/ folder.
# --check: verify copies match and each SKILL.md name equals its folder; change nothing.
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
for dir in skills/*/; do
  dir=${dir%/}
  name=$(sed -n 's/^name: //p' "$dir/SKILL.md")
  [ "$name" = "${dir##*/}" ] || { echo "NAME MISMATCH: $dir ($name)"; fail=1; }
  [ -d "$dir/references" ] || continue
  if [ "${1:-}" = "--check" ]; then
    diff -r domain-references "$dir/references" >/dev/null || { echo "OUT OF SYNC: $dir/references"; fail=1; }
  else
    rm -rf "$dir/references" && cp -R domain-references "$dir/references"
  fi
done
[ $fail -eq 0 ] && echo OK
exit $fail
