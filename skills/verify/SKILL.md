---
name: verify
description: Mandatory review gate for the current ticket. Use PROACTIVELY, always, before saying a task is done, and when the user says "check", "done?", "can I push", "let's make a PR", "is everything ok", "review", "final" (or the same intent in any language). Spawns wk:reviewer and wk:blind-reviewer on the full branch diff and loops until PASS.
---
Read `${CLAUDE_PLUGIN_ROOT}/RULES.md` first. In RULES.md, `wk` means `${CLAUDE_PLUGIN_ROOT}/bin/wk`.
1. `D=$(${CLAUDE_PLUGIN_ROOT}/bin/wk dir)`, `B=$(${CLAUDE_PLUGIN_ROOT}/bin/wk base)`, `H=$(${CLAUDE_PLUGIN_ROOT}/bin/wk hash)`. state.md `stage: verify`.
2. First loop: spawn `wk:reviewer` AND `wk:blind-reviewer` in ONE message (parallel), both with: ticket dir D, repo root, base B, diff-hash H. Give the blind one nothing else — no summary, no plan, no hints. Later loops: only `wk:reviewer`, and add to its prompt: "also confirm every blocker/major in D/review-blind.md is fixed". Never skip, never review yourself instead.
3. FAIL in either review → fix blockers/majors from both files in main chat (a blind finding you think is wrong: record why in decisions.md, do not silently skip), then repeat step 1–2 (new hash). Max 3 loops, then stop and show remaining findings to user.
4. Minors (from review.md AND review-blind.md) are never ignored. For each minor:
   - fix it now in main chat if the fix is small (< ~15 lines, no new behaviour, no product decision), then re-run step 1–2;
   - otherwise show it to the user in one line with a recommendation ("fix" / "keep, because ...", in the user's language) and wait for the answer. Record each user decision in decisions.md.
   Do not go to step 5 while any finding (any severity, both files) has no status: fixed / rejected with reason / user decided.
5. PASS (review.md PASS, every blind blocker/major fixed or rejected with reason, every minor handled per step 4) → state.md `stage: done`, `next: commit + PR`. Show: verdict, AC table, every finding with its status (fixed / rejected / user decided), suggested commit message (no trailers). End the reply with the RULES.md rule 4 line.
6. Ask user: any finding worth adding to lessons.md? (/wk:lesson)
