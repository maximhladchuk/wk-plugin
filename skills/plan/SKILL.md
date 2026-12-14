---
name: plan
description: Write and approve plan.md for the current ticket. Use PROACTIVELY right after research finishes, or when the user says "plan it", "what is the plan", "how do we do it", "list the steps" (or the same intent in any language). Never start coding a wk ticket without an approved plan.
---
Read `${CLAUDE_PLUGIN_ROOT}/RULES.md` first. In RULES.md, `wk` means `${CLAUDE_PLUGIN_ROOT}/bin/wk`. Ticket dir: `${CLAUDE_PLUGIN_ROOT}/bin/wk dir`.
1. Read ticket.md, context.md, decisions.md, `.work/lessons.md`.
2. Write plan.md:
   - `## Steps` — checkboxes `- [ ]`, each one bounded change with file paths. Max ~8.
   - `## AC → step map` — every AC maps to a step.
   - `## Affected usages to re-check` — copied from context.md.
   - `## Verify` — commands + manual checks (pages, breakpoints, flags).
3. Show plan, ask approval. Record approval/changes in decisions.md.
4. state.md `stage: execute`, `next: /wk:exec`. End the reply with the RULES.md rule 4 line.
