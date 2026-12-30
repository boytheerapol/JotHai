#!/bin/bash
# SessionStart hook: inject docs/PRD.md (Problem Statement + User Stories) into Claude's context.
# The design system is too long to inject; AGENTS.md says when to open it.
#
# Never exits non-zero and never blocks: a broken hook must not break session start.

set -u

PRD_FILE="docs/PRD.md"
MAX_BYTES=12288

cat >/dev/null 2>&1 || true

emit_noop() { printf '{}\n'; exit 0; }

command -v jq >/dev/null 2>&1 || emit_noop
[ -s "$PRD_FILE" ] || emit_noop

# From the start up to (not including) "## Implementation Decisions"
prd="$(awk '/^## Implementation Decisions/{exit} {print}' "$PRD_FILE")"
[ "${#prd}" -gt "$MAX_BYTES" ] && prd="${prd:0:$MAX_BYTES}"$'\n\n'"...(truncated — open $PRD_FILE for the rest)"

jq -n --arg ctx "Product requirements (from $PRD_FILE) — read before working:"$'\n\n'"$prd" \
  '{hookSpecificOutput: {hookEventName: "SessionStart", additionalContext: $ctx}}' \
  2>/dev/null || emit_noop
