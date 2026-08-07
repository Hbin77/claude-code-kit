#!/bin/bash
# Warns about secrets in tool output
# Trigger: PostToolUse

INPUT=$(cat)

if ! command -v jq &>/dev/null; then
  exit 0
fi

# PostToolUse payload carries the result under .tool_response, which may be an
# object ({stdout, stderr, ...}) or a plain string. Normalize both to text.
OUTPUT=$(printf '%s' "$INPUT" | jq -r '(.tool_response // "") | if type=="object" then ((.stdout // "") + "\n" + (.stderr // "")) else tostring end' 2>/dev/null)

if [ -z "$OUTPUT" ]; then
  exit 0
fi

# Cap scanning of very large output to stay fast.
OUTPUT=$(printf '%s' "$OUTPUT" | head -c 200000)

# High-signal secret patterns. One grep -E with alternation.
SECRET_RE='(api[_-]?key|secret[_-]?key|password|token|bearer)[[:space:]]*[:=][[:space:]]*["'"'"']?[A-Za-z0-9+/=_-]{16,}'
SECRET_RE="$SECRET_RE"'|AKIA[0-9A-Z]{16}'
SECRET_RE="$SECRET_RE"'|ghp_[A-Za-z0-9]{36}'
SECRET_RE="$SECRET_RE"'|github_pat_[A-Za-z0-9_]{22,}'
SECRET_RE="$SECRET_RE"'|xox[baprs]-[A-Za-z0-9-]{10,}'
SECRET_RE="$SECRET_RE"'|sk_live_[A-Za-z0-9]{20,}'
SECRET_RE="$SECRET_RE"'|AIza[A-Za-z0-9_-]{35}'
SECRET_RE="$SECRET_RE"'|-----BEGIN [A-Z ]*PRIVATE KEY-----'
SECRET_RE="$SECRET_RE"'|[a-z]+://[^/[:space:]:]+:[^@[:space:]]+@'
SECRET_RE="$SECRET_RE"'|Authorization:[[:space:]]*Bearer[[:space:]]+[A-Za-z0-9._-]{20,}'

if printf '%s' "$OUTPUT" | grep -qiE "$SECRET_RE"; then
  # PostToolUse exit 2 is non-blocking; stderr is surfaced to Claude.
  echo "WARNING: Potential secret detected in tool output. Review carefully before sharing or committing." >&2
  exit 2
fi

exit 0
