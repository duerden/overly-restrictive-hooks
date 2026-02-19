#!/usr/bin/env bash
# Blocks commits that add NEW markdown files. Modifications to existing
# markdown files are fine. Only active when AGENT=1.

if [ "$AGENT" != "1" ]; then
  exit 0
fi

# --diff-filter=A means only "Added" files
NEW_MD=$(git diff --cached --name-only --diff-filter=A -- '*.md' '*.MD' '*.markdown')

if [ -n "$NEW_MD" ]; then
  echo ""
  echo "BLOCKED: You are not allowed to create new markdown files."
  echo ""
  echo "  New files detected:"
  echo "$NEW_MD" | sed 's/^/    /'
  echo ""
  echo "FIX: Remove these files from your commit. You may edit existing markdown files, but not create new ones."
  echo "HELP: If you believe a new markdown file is genuinely required, use your \`raise_issue\` tool."
  echo ""
  exit 1
fi
