---
name: exec
description: Implement the approved plan for the current ticket. Use PROACTIVELY when the plan is approved or the user says "ok", "go", "do it", "implement", "start coding" (or the same intent in any language). Ends by running wk:verify automatically.
---
Read `${CLAUDE_PLUGIN_ROOT}/RULES.md` first. In RULES.md, `wk` means `${CLAUDE_PLUGIN_ROOT}/bin/wk`. Ticket dir: `${CLAUDE_PLUGIN_ROOT}/bin/wk dir`.
1. Read plan.md, state.md, decisions.md. Start at first `- [ ]`.
2. For each step: make the change, tick `- [x]`, add file to state.md "Files touched". Deviation from plan → note in decisions.md with why.
   A new file or new behaviour that is not in the plan: an AC needs it → add a step with its AC. No AC needs it → do not write it (RULES.md rule 11).
3. Before review, compare `${CLAUDE_PLUGIN_ROOT}/bin/wk size` (it counts new files too) with `## Size`. Remove every change that no AC needs. Source or test lines still more than 1.5x the plan → STOP, show the user planned and real size with the reason in one line, run `${CLAUDE_PLUGIN_ROOT}/bin/wk wait user`, and ask. Record an accepted size in decisions.md as `Accepted size: source N, tests N`. No `## Size` in plan.md (older ticket) → skip this check.
4. After the last step: do NOT report done. Immediately follow /wk:verify (Skill `wk:verify`). This is mandatory.
