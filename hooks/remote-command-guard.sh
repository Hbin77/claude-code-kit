#!/bin/bash
# Blocks dangerous bash commands before execution
# Trigger: PreToolUse (Bash)

INPUT=$(cat)

if ! command -v jq &>/dev/null; then
  # Fail closed: without jq we cannot inspect the command, so block.
  echo '{"decision":"block","reason":"jq not available - failing closed"}'
  exit 0
fi

COMMAND=$(printf '%s' "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

if [ -z "$COMMAND" ]; then
  echo '{"decision":"allow"}'
  exit 0
fi

# rm targeting a bare root-level path. Only the FULL target counts (a trailing
# boundary is required), so deep subpaths like /private/tmp/foo or ~/proj/dist
# are allowed. Catches sudo prefix, flag reorderings, and --recursive.
RM_RE='(^|;|&&|\|)[[:space:]]*(sudo[[:space:]]+)?rm[[:space:]]+([-][a-zA-Z]+[[:space:]]+)*([-][a-zA-Z]*[rR][a-zA-Z]*|--recursive)[[:space:]]+([-][a-zA-Z]+[[:space:]]+)*("|'"'"')?(/\*|/Users|/home|/etc|/var|/usr|~/|\$HOME|/|~)("|'"'"')?([[:space:]]|;|#|$)'

# Dangerous patterns
BLOCKED_PATTERNS=(
  "$RM_RE"
  # pipe curl/wget straight into a shell
  '(curl|wget)[^|;]*\|[[:space:]]*(sudo[[:space:]]+)?(ba|z)?sh([[:space:]]|$|-)'
  # process substitution / command substitution into a shell
  '(ba|z)?sh[[:space:]]+<\([[:space:]]*(curl|wget)'
  '(ba|z)?sh[[:space:]]+-c[[:space:]]+["'"'"']?\$\((curl|wget)'
  # dd writing to a raw device
  'dd[[:space:]][^|;]*of=/dev/'
  # classic destroyers
  ':\(\)[[:space:]]*\{[[:space:]]*:[[:space:]]*\|[[:space:]]*:'
  'mkfs\.'
  '> */dev/sd'
  'chmod -R 777 /'
  # force push to a protected branch (flag form, either order)
  'git[[:space:]]+push[[:space:]].*(-f|--force).*(main|master|develop)'
  'git[[:space:]]+push[[:space:]].*(main|master|develop).*(-f|--force)'
  # force push via + refspec to a protected branch
  'git[[:space:]]+push[[:space:]]+[^[:space:]]+[[:space:]]+\+(main|master|develop)'
  'git reset --hard.*origin'
  # command-only matches (start of line or after a separator)
  '(^|;|&&|\|\|)[[:space:]]*npm[[:space:]]+publish([[:space:]]|$)'
  '(^|;|&&|\|\|)[[:space:]]*eval([[:space:]]|$)'
  # SQL destroyers (matched even inside psql/mysql -e quotes)
  'drop[[:space:]]+(table|database)([[:space:]]|;|"|'"'"'|$)'
  'truncate[[:space:]]+(table[[:space:]]+)?[a-z_]'
  # DELETE FROM <table> with no WHERE clause
  'delete[[:space:]]+from[[:space:]]+[a-z_][a-z0-9_]*[[:space:]]*(;|"|'"'"'|$)'
)

for pattern in "${BLOCKED_PATTERNS[@]}"; do
  if printf '%s\n' "$COMMAND" | grep -qiE "$pattern"; then
    echo "{\"decision\":\"block\",\"reason\":\"Blocked dangerous command matching pattern: $pattern\"}"
    exit 0
  fi
done

echo '{"decision":"allow"}'
