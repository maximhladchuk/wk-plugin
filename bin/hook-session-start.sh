#!/usr/bin/env bash
# SessionStart: if repo has .work and a ticket for current branch, inject short state.
WK_HOME="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
R="$(git rev-parse --show-toplevel 2>/dev/null)" || exit 0
[ -d "$R/.work" ] || exit 0
D="$("$WK_HOME/bin/wk" dir 2>/dev/null)"; [ -n "$D" ] && [ -f "$D/state.md" ] || exit 0
echo "[wk] Active ticket: $(basename "$D"). State file: $D/state.md"
sed -n '1,25p' "$D/state.md"
[ -f "$R/.work/lessons.md" ] && echo "[wk] Project lessons: $R/.work/lessons.md (read before planning/review)"
echo "[wk] Continue with /wk:resume, or ignore if unrelated."
