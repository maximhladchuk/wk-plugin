#!/usr/bin/env bash
# Stop: refuse to finish a ticket whose code changed since the last wk:reviewer run.
WK_HOME="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IN="$(cat)"
echo "$IN" | grep -q '"stop_hook_active": *true' && exit 0   # avoid infinite loop
R="$(git rev-parse --show-toplevel 2>/dev/null)" || exit 0
D="$(cd "$R" && "$WK_HOME/bin/wk" dir 2>/dev/null)"; [ -n "$D" ] && [ -f "$D/state.md" ] || exit 0
stage="$(grep -E '^stage:' "$D/state.md" | head -1 | awk '{print $2}')"
gate=0
case "$stage" in verify|done) gate=1;; execute)
  [ -f "$D/plan.md" ] && grep -q -- '- \[x\]' "$D/plan.md" && ! grep -q -- '- \[ \]' "$D/plan.md" && gate=1;; esac
[ "$gate" = 1 ] || exit 0
cur="$(cd "$R" && "$WK_HOME/bin/wk" hash)"
rev="$(grep -E '^diff-hash:' "$D/review.md" 2>/dev/null | awk '{print $2}')"
[ "$cur" = "$rev" ] && exit 0
# "wk wait user|reviewers": a pause is allowed, but only for this exact code and never at stage done.
[ "$stage" != done ] && grep -qE "^waiting: (user|reviewers) $cur\$" "$D/state.md" && exit 0
echo "{\"decision\":\"block\",\"reason\":\"[wk] Code changed since last review (diff $cur, review ${rev:-none}). Run /wk:verify — spawn wk:reviewer — before saying the ticket is done.\"}"
