#!/usr/bin/env bash
# Blocks commits that introduce debug logging statements (print, console.log, etc.)
# Only active when AGENT=1.
#
# Paths can be excluded via NO_DEBUG_LOG_EXCLUDE (colon-separated globs).
# Example: NO_DEBUG_LOG_EXCLUDE="tests/*:scripts/debug_*.py"

if [ "$AGENT" != "1" ]; then
  exit 0
fi

# Language-specific debug patterns.
# Each entry: "file_glob|regex|label"
PATTERNS=(
  '*.py|^\+.*\bprint\s*\(|Python print()'
  '*.py|^\+.*\bbreakpoint\s*\(|Python breakpoint()'
  '*.py|^\+.*\bpdb\.set_trace|Python pdb.set_trace()'
  '*.py|^\+.*\bicecream\b|Python icecream debugger'
  '*.js|^\+.*\bconsole\.(log|debug|info|warn|error)\s*\(|JavaScript console.log/debug/etc'
  '*.ts|^\+.*\bconsole\.(log|debug|info|warn|error)\s*\(|TypeScript console.log/debug/etc'
  '*.jsx|^\+.*\bconsole\.(log|debug|info|warn|error)\s*\(|JSX console.log/debug/etc'
  '*.tsx|^\+.*\bconsole\.(log|debug|info|warn|error)\s*\(|TSX console.log/debug/etc'
  '*.rb|^\+.*\bputs\s|Ruby puts'
  '*.rb|^\+.*\bpp\s|Ruby pp'
  '*.rb|^\+.*\bbinding\.pry|Ruby binding.pry'
  '*.go|^\+.*\bfmt\.Print|Go fmt.Print/Println/Printf'
  '*.rs|^\+.*\bprintln!\s*\(|Rust println!()'
  '*.rs|^\+.*\bdbg!\s*\(|Rust dbg!()'
)

# Parse exclude globs into an array
IFS=':' read -ra EXCLUDES <<< "${NO_DEBUG_LOG_EXCLUDE:-}"

is_excluded() {
  local file="$1"
  for pattern in "${EXCLUDES[@]}"; do
    [[ -z "$pattern" ]] && continue
    # Use bash pattern matching
    if [[ "$file" == $pattern ]]; then
      return 0
    fi
  done
  return 1
}

FAILED=0

# Get list of staged files
STAGED_FILES=$(git diff --cached --name-only --diff-filter=ACMR)

for entry in "${PATTERNS[@]}"; do
  FILE_GLOB="${entry%%|*}"
  REST="${entry#*|}"
  REGEX="${REST%%|*}"
  LABEL="${REST#*|}"

  # Filter staged files by glob and exclusions
  while IFS= read -r file; do
    [[ -z "$file" ]] && continue
    
    # Check file matches the glob pattern
    case "$file" in
      $FILE_GLOB) ;;
      *) continue ;;
    esac

    # Check exclusions
    if is_excluded "$file"; then
      continue
    fi

    # Check staged diff for this specific file
    MATCHES=$(git diff --cached -U0 -- "$file" | grep -P "$REGEX" || true)

    if [ -n "$MATCHES" ]; then
      if [ "$FAILED" -eq 0 ]; then
        echo ""
        echo "BLOCKED: Debug logging statements found in staged changes."
        echo ""
      fi
      echo "  [$LABEL] in $file"
      echo "$MATCHES" | head -3 | sed 's/^/    /'
      COUNT=$(echo "$MATCHES" | wc -l)
      if [ "$COUNT" -gt 3 ]; then
        echo "    ... and $((COUNT - 3)) more"
      fi
      echo ""
      FAILED=1
    fi
  done <<< "$STAGED_FILES"
done

if [ "$FAILED" -eq 1 ]; then
  echo "FIX: Remove debug logging before committing. Use proper logging frameworks instead."
  echo "HELP: If you're unable to solve the problem, use your \`raise_issue\` tool."
  echo ""
  exit 1
fi
