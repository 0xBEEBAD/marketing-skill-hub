#!/usr/bin/env bash
# Validates every skill and plugin manifest:
# - SKILL.md exists, has valid frontmatter, matching name, reasonable description & line count
# - SKILL.zh.md exists
# - Every references/*.md mentioned in SKILL.md resolves to this skill (or an explicitly named other skill)
# - Every file in references/ is referenced in SKILL.md (no orphan references)
# - .claude-plugin/*.json files are valid JSON
set -u
cd "$(dirname "$0")/.."

fail=0

for dir in skills/*/; do
  s=$(basename "$dir")
  f="$dir/SKILL.md"
  skill_fail=0

  if [ ! -f "$f" ]; then
    echo "✗ $s: missing SKILL.md"
    fail=1
    continue
  fi

  if ! head -1 "$f" | grep -q '^---$'; then
    echo "✗ $s: missing frontmatter"
    skill_fail=1
  fi

  name=$(grep -m1 '^name:' "$f" | sed 's/^name: *//')
  if [ "$name" != "$s" ]; then
    echo "✗ $s: name '$name' does not match folder"
    skill_fail=1
  fi

  desc=$(grep -m1 '^description:' "$f" | sed 's/^description: *//')
  desc_len=${#desc}
  if [ "$desc_len" -lt 40 ] || [ "$desc_len" -gt 600 ]; then
    echo "✗ $s: description length ($desc_len chars) should be between 40 and 600"
    skill_fail=1
  fi

  lines=$(wc -l < "$f" | tr -d ' ')
  if [ "$lines" -gt 85 ]; then
    echo "✗ $s: SKILL.md is $lines lines (keep under ~80 lines; move detail to references/)"
    skill_fail=1
  fi

  if [ ! -f "$dir/SKILL.zh.md" ]; then
    echo "✗ $s: missing SKILL.zh.md"
    skill_fail=1
  fi

  # Check references mentioned in SKILL.md (and other files in the skill folder)
  while IFS= read -r ref; do
    [ -z "$ref" ] && continue
    if [ ! -f "$dir/$ref" ]; then
      # Allow cross-skill references only if the target file exists in another skill
      found=$(ls skills/*/"$ref" 2>/dev/null | head -1)
      if [ -z "$found" ]; then
        echo "✗ $s: broken link $ref"
        skill_fail=1
      elif ! grep -qE "\`[a-z0-9-]+\`[[:space:]]*(→|\()[[:space:]]*\`$ref\`" "$dir/SKILL.md" "$dir"/references/*.md 2>/dev/null; then
        echo "✗ $s: $ref not in $dir and not explicitly qualified with another skill name"
        skill_fail=1
      fi
    fi
  done < <(grep -rhoE 'references/[a-z0-9-]+\.md' "$dir" | sort -u)

  # Check for orphan files in references/
  if [ -d "$dir/references" ]; then
    for rfile in "$dir"/references/*.md; do
      [ -f "$rfile" ] || continue
      rbase="references/$(basename "$rfile")"
      if ! grep -q "$rbase" "$f"; then
        echo "✗ $s: orphan reference $rbase not linked in SKILL.md"
        skill_fail=1
      fi
    done
  fi

  if [ "$skill_fail" -eq 0 ]; then
    echo "✓ $s ($lines lines, desc $desc_len chars)"
  else
    fail=1
  fi
done

# Validate plugin manifests if python3 is available
if command -v python3 >/dev/null 2>&1; then
  for jf in .claude-plugin/*.json; do
    [ -f "$jf" ] || continue
    if ! python3 -m json.tool "$jf" >/dev/null 2>&1; then
      echo "✗ invalid JSON: $jf"
      fail=1
    fi
  done
fi

exit "$fail"
