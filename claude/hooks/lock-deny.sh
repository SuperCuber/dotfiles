#!/bin/bash
# PermissionRequest hook: denies every prompt while ~/.claude/lock-<session_id> exists.
set -euo pipefail

session_id=$(jq -r '.session_id')

if [[ ! -e "$HOME/.claude/lock-$session_id" ]]; then
  exit 0
fi

approved_tools=$(jq -r '(.permissions.allow // []) | join(", ")' "$HOME/.claude/settings.json" 2>/dev/null || true)
if [[ -z "$approved_tools" ]]; then
  approved_tools="(none configured)"
fi

message="Auto-rejected: the session is locked, so only pre-approved commands run. This
command didn't match the allowlist below. Matching is against the whole command
string, so pipes (|), redirects (>), &&, ;, loops, \$(...) and env-var prefixes
all cause a miss, even when the base command is allowed.

Before giving up, retry once in the simplest form:
- Run the allowed command on its own with no piping or redirection. Large output is automatically saved to a file you can Read.
- Split compound commands into separate calls.
- Post-process with Read, or in your reasoning, instead of in the shell.

Allowed: ${approved_tools}

Stop and explain only if no allowed command can do the step even in its simplest form.
Never write a script file to get around the allowlist.

If an Edit or Write tool call to a file in the repository was refused, stop right now and ask the user to enable 'Accept all changes' mode as they probably forgot."

jq -n --arg msg "$message" \
  '{hookSpecificOutput: {hookEventName: "PermissionRequest", decision: {behavior: "deny", message: $msg}}}'
