#!/usr/bin/env bash
# Gate for master: CLAUDE.md must exist, stay short, carry its verified date,
# describe the CI it is guarded by, and hold no secret-looking values.
# Usage: scripts/check-claude-md.sh [path-to-CLAUDE.md]
set -euo pipefail
f=${1:-CLAUDE.md}
fail() { echo "check-claude-md: $*" >&2; exit 1; }
[ -f "$f" ] || fail "$f is missing"
lines=$(wc -l < "$f")
[ "$lines" -le 60 ] || fail "$f has $lines lines; keep it at 60 or fewer"
grep -qE '^_Last verified: [0-9]{4}-[0-9]{2}-[0-9]{2}\._$' "$f" || fail "$f needs a '_Last verified: YYYY-MM-DD._' line"
grep -q 'check:claude-md' "$f" || fail "$f must name the check:claude-md gate on master"
[ ! -e "$(dirname "$f")/AGENTS.md" ] || fail "AGENTS.md must not exist; CLAUDE.md is the only agent file"
if grep -nEi '(password|passwd|secret|token|api[_-]?key)[[:space:]]*[:=][[:space:]]*[^[:space:]]{6,}|-----BEGIN [A-Z ]*PRIVATE KEY|glpat-[A-Za-z0-9_-]{10,}|AKIA[0-9A-Z]{16}' "$f" >/dev/null; then
  fail "$f contains a secret-looking value"
fi
echo "check-claude-md: $f ok ($lines lines)"
