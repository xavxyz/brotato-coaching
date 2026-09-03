#!/bin/bash

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

[ -z "$COMMAND" ] && exit 0

# Blank out quoted strings so patterns can't match inside a commit message,
# an echo, or any other quoted argument.
SCRUBBED=$(printf '%s' "$COMMAND" | sed -e "s/'[^']*'/''/g" -e 's/"[^"]*"/""/g')

# A git invocation only counts at the start of a command: line start, or after
# a separator (; & | && || subshell), optionally wrapped in sudo/command.
BOUNDARY='(^|[;&|(])[[:space:]]*(sudo[[:space:]]+|command[[:space:]]+)?git[[:space:]]+'
# Flags that may sit between the subcommand and the dangerous flag/arg.
FLAGS='([^;&|]*[[:space:]])?'

DANGEROUS_PATTERNS=(
  "push"
  "reset[[:space:]]+${FLAGS}--hard"
  "clean[[:space:]]+${FLAGS}-{1,2}[a-zA-Z]*f"
  "branch[[:space:]]+${FLAGS}-{1,2}[a-zA-Z]*D"
  "checkout[[:space:]]+${FLAGS}\.([[:space:]]|$)"
  "restore[[:space:]]+${FLAGS}\.([[:space:]]|$)"
)

for pattern in "${DANGEROUS_PATTERNS[@]}"; do
  if printf '%s' "$SCRUBBED" | grep -qE "${BOUNDARY}${pattern}"; then
    echo "BLOCKED: '$COMMAND' matches dangerous pattern 'git $pattern'. The user has prevented you from doing this." >&2
    exit 2
  fi
done

exit 0
