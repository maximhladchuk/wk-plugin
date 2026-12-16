#!/usr/bin/env bash
# UserPromptSubmit: if prompt names a ticket key, switch wk to it and inject its state.
WK_HOME="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IN="$(cat)"
R="$(git rev-parse --show-toplevel 2>/dev/null)" || exit 0
P="$(printf '%s' "$IN" | python3 -c 'import json,sys;print(json.load(sys.stdin).get("prompt",""))' 2>/dev/null)"
case "$P" in /wk:start*) exit 0;; esac
[ -d "$R/.work" ] || exit 0   # repo does not use wk: stay silent
# The user wrote something, so a "wk wait user" pause is over.
A="$(cd "$R" && "$WK_HOME/bin/wk" dir 2>/dev/null)/state.md"
[ -f "$A" ] && grep -q '^waiting: user' "$A" && { grep -v '^waiting: user' "$A" > "$A.tmp" && mv "$A.tmp" "$A"; }
# Ticket prefixes: "keys:" line in .work/project.md (e.g. "keys: ABC PROJ"), else prefixes of existing ticket dirs.
PFX="$(grep -E '^keys:' "$R/.work/project.md" 2>/dev/null | head -1 | sed 's/^keys:[[:space:]]*//' | tr -s ' ,' '\n' | grep -E '^[A-Z][A-Z0-9]+$' || true)"
[ -z "$PFX" ] && PFX="$(ls "$R/.work/tickets" 2>/dev/null | grep -oE '^[A-Z][A-Z0-9]+' | sort -u || true)"
K=""
for c in $(printf '%s' "$P" | grep -oE '\b[A-Z][A-Z0-9]+-[0-9]+\b'); do
  if [ -d "$R/.work/tickets/$c" ] || printf '%s\n' "$PFX" | grep -qxF "${c%%-*}"; then K="$c"; break; fi
done
if [ -z "$K" ]; then
  L="$(printf '%s' "$P" | tr '[:upper:]' '[:lower:]')"
  case "$L" in
    # Keyword hints only. Claude also routes by intent in any language (RULES.md "Auto-routing").
    *перевір*|*готово*|*пушити*|*" пр"*|*review*|*ревʼю*|*"рев'ю"*|*"ready for pr"*|*"can i push"*|*"is it done"*) echo "[wk] Looks like verify step: use skill wk:verify (wk:reviewer) before claiming done.";;
    *погнали*|*поїхали*|*імплемент*|*кодь*|*implement*|*"go ahead"*|*"start coding"*) echo "[wk] Looks like execute step: use skill wk:exec if plan.md is approved.";;
    *запамʼятай*|*"запам'ятай"*|*"бот знайшов"*|*rovo*|*"remember this"*|*"bot found"*|*"never again"*) echo "[wk] Looks like a lesson: use skill wk:lesson.";;
  esac
  exit 0
fi
D="$R/.work/tickets/$K"
BR="$(git -C "$R" branch --show-current)"
if [ -d "$D" ]; then
  echo "$K $BR" > "$R/.work/current"
  echo "[wk] Ticket $K is ALREADY IN WORK. Do not start it again: follow skill wk:resume for $K (tell user it is in progress, stage + next step). Files:"
  for f in state plan decisions context review; do [ -f "$D/$f.md" ] && echo "  $D/$f.md"; done
  echo "  $R/.work/lessons.md"
  printf '%s' "$BR" | grep -q "$K" || echo "[wk] Current branch '$BR' does not contain $K. Switch or create the branch per $WK_HOME/RULES.md rule 7."
  echo "[wk] State summary:"; sed -n '1,15p' "$D/state.md"
else
  echo "[wk] Ticket $K is NEW (no .work/tickets/$K). If the user wants to work on it, follow skill wk:start $K: fetch Jira, create folder, run wk:researcher."
fi
