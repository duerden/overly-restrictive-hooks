#!/usr/bin/env bash
# Blocks commits that introduce forbidden patterns into staged files.
# Only active when AGENT=1.
#
# Patterns are aimed at suppression shortcuts that dumb models reach for
# instead of fixing the actual problem.

if [ "$AGENT" != "1" ]; then
  exit 0
fi

# Each entry: "regex|human-readable label"
PATTERNS=(
  'TODO|TODO comment'
  'FIXME|FIXME comment'
  'HACK|HACK comment'
  'XXX|XXX comment'
  '#\s*type:\s*ignore|Python type: ignore'
  '#\s*noqa|Python noqa suppression'
  '#\s*pragma:\s*no\s*cover|Python pragma: no cover'
  '@ts-ignore|TypeScript @ts-ignore'
  '@ts-expect-error|TypeScript @ts-expect-error'
  '@ts-nocheck|TypeScript @ts-nocheck'
  'as\s+any|TypeScript "as any" cast'
  ':\s*any\b|TypeScript ": any" type'
  'eslint-disable|ESLint disable comment'
  'noinspection|JetBrains noinspection'
)

FAILED=0

# Only check lines being added (starting with +), skip diff headers (+++).
for entry in "${PATTERNS[@]}"; do
  REGEX="${entry%%|*}"
  LABEL="${entry##*|}"

  # Search staged diff for added lines matching the pattern
  MATCHES=$(git diff --cached --diff-filter=ACMR -U0 | grep -P '^\+(?!\+\+)' | grep -Pi "$REGEX" || true)

  if [ -n "$MATCHES" ]; then
    if [ "$FAILED" -eq 0 ]; then
      echo ""
      echo "BLOCKED: Forbidden patterns found in staged changes."
      echo ""
    fi
    echo "  [$LABEL]"
    echo "$MATCHES" | head -5 | sed 's/^/    /'
    COUNT=$(echo "$MATCHES" | wc -l)
    if [ "$COUNT" -gt 5 ]; then
      echo "    ... and $((COUNT - 5)) more"
    fi
    echo ""
    FAILED=1
  fi
done

if [ "$FAILED" -eq 1 ]; then
  echo "FIX: Remove or resolve these patterns. Do not suppress warnings - fix the underlying issue."
  echo "HELP: If you're unable to solve the problem, use your \`raise_issue\` tool."
  echo ""
  exit 1
fi
