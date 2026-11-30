#!/bin/bash
# UserPromptSubmit hook: `::lock` toggles ~/.claude/lock-<session_id> and blocks the prompt.
set -euo pipefail

input=$(cat)

if [[ $(jq -r '.prompt' <<<"$input") != "::lock" ]]; then
  exit 0
fi

flag="$HOME/.claude/lock-$(jq -r '.session_id' <<<"$input")"

if [[ -e "$flag" ]]; then
  rm -f "$flag"
  reason="Lock OFF: prompts are back"
else
  touch "$flag"
  reason="Lock ON: anything that would prompt is denied"
fi

jq -n --arg reason "$reason" \
  '{decision: "block", reason: $reason, hookSpecificOutput: {hookEventName: "UserPromptSubmit", suppressOriginalPrompt: true}}'
