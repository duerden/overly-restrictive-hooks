#!/usr/bin/env bash
# Called from prepare-commit-msg (which --no-verify cannot skip).
# Verifies that the pre-commit stage actually ran.

MARKER=".git/hooks/state/.pre-commit-ran"

# Only enforce when running as an agent
if [ "$AGENT" != "1" ]; then
  exit 0
fi

if [ ! -f "$MARKER" ]; then
  echo ""
  echo "BLOCKED: Hello. Do not skip hooks. These are here to stop you from doing anything stupid."
  echo "BLOCKED: Do not use --no-verify. Fix the underlying problem causing these failing hooks instead."
  echo "HELP: If you're unable to solve the problem or theres no easy obvious solution, use your `raise_issue` tool."
  exit 1
fi

rm -f "$MARKER"
