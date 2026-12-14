---
name: exec
description: Implement the approved plan for the current ticket. Use PROACTIVELY when the plan is approved or the user says "ok", "go", "do it", "implement", "start coding" (or the same intent in any language). Ends by running wk:verify automatically.
---
Read `${CLAUDE_PLUGIN_ROOT}/RULES.md` first. In RULES.md, `wk` means `${CLAUDE_PLUGIN_ROOT}/bin/wk`. Ticket dir: `${CLAUDE_PLUGIN_ROOT}/bin/wk dir`.
1. Read plan.md, state.md, decisions.md. Start at first `- [ ]`.
2. For each step: make the change, tick `- [x]`, add file to state.md "Files touched". Deviation from plan → note in decisions.md with why.
3. After the last step: do NOT report done. Immediately follow /wk:verify (Skill `wk:verify`). This is mandatory.
