---
name: resume
description: Resume a ticket after /clear or a new session. Use PROACTIVELY when the user names a ticket key that already has a .work/tickets folder, or says "back to", "continue", "where did we stop", "where were we", "next on the task" (or the same intent in any language).
---
Read `${CLAUDE_PLUGIN_ROOT}/RULES.md` first. In RULES.md, `wk` means `${CLAUDE_PLUGIN_ROOT}/bin/wk`.
1. KEY from args, else `${CLAUDE_PLUGIN_ROOT}/bin/wk key`. If args give KEY: `echo "KEY $(git branch --show-current)" > $(${CLAUDE_PLUGIN_ROOT}/bin/wk root)/.work/current`.
2. Read in ticket dir: state.md, plan.md, decisions.md, review.md (if any), context.md; plus `.work/lessons.md`. Do NOT reread the whole codebase.
3. Branch: follow RULES.md rule 7 (auto switch/create).
4. Reply: ticket title, stage, done/remaining plan steps, `next:` action. Then continue with that action unless user says otherwise.
