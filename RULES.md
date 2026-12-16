# wk rules (every wk skill follows these)

State: `<repo>/.work/` (ignored via .git/info/exclude, never committed).
- `project.md` base branch, lint/types/test commands, conventions. User edits.
- `lessons.md` project-wide mistakes to never repeat. Read before plan and review.
- `tickets/KEY/` ticket.md · context.md · plan.md · state.md · decisions.md · review.md · review-blind.md · reviewed-HASH.patch (the diff of each review loop)
Helper: `wk key|dir|base|hash|patch|size|wait user|wait reviewers|init|start KEY|root`. `wk` is `bin/wk` in the plugin folder; each skill gives its full path.

Stages: research -> plan -> execute -> verify -> done. Stage lives in state.md `stage:` line.

Always:
1. Update `state.md` (stage, updated date, `next:` one concrete action, files touched) at the end of every wk step. Record choices + why in decisions.md.
2. wk never commits: the user owns git history. Do not run `git commit/push/stash/reset` unless the user asks for it in their current message. At done, suggest a commit message.
3. Never claim done without a PASS review.md whose diff-hash equals `wk hash`. A Stop hook enforces it. To end a reply in execute or verify while you wait, run `wk wait user` (you asked a question) or `wk wait reviewers` (agents still run) first. It is valid only until the code changes or the user writes the next message.
4. At each stage boundary end the reply with this line, in the user's language: "State saved in .work. You can /clear now, then type KEY to come back." Context is disposable, files are the memory.
5. Subagents only for research (wk:researcher) and review (wk:reviewer + wk:blind-reviewer on the first verify loop). Coding happens in main chat.
6. wk keeps its state only in `.work/`. Do not read or write the state of other workflow tools (for example `.planning/`).
7. Branch, automatic, no asking. If the current branch does not contain KEY:
   - `git status --porcelain` not empty → STOP: name the dirty files, ask what to do (do not stash on your own, see rule 2).
   - A local or `origin/` branch contains KEY → `git switch` to it (one match only; several → ask).
   - None → `git fetch origin` and `git switch -c {type}/KEY/{short-kebab-slug} $(wk base)`; type = feat|fix|chore from the ticket kind (repo skill `create-branch` if present).
   - After a switch, write `KEY <branch>` to `.work/current` and tell the user the branch in one line.
8. Status while work runs: ONLY which agents run now (name + task, one line each), problems at this stage, real risks (can break prod/other pages or block the ticket; no theoretical risks). No recap of finished steps, no file lists, no "nothing to do".
9. Write for a reader with ADHD (same as skill i-have-adhd): first line = next action or answer; multi-step work as a numbered list of single actions; max 5 items per list; concrete time estimates (no overestimate); state where we are ("step 2 of 4"); no preamble, recap or closing phrases; one question at the end at most; end with one next action under 2 minutes.
10. Language: reply in the language the user writes in. Quoted phrases in wk files are English examples. Show them to the user in the user's language. File content (plan.md, review.md, decisions.md, lessons.md) stays in English so the whole team can read it.
11. Scope: the ticket decides the diff, not the reviewers. "AC" here means: the ticket ACs, the PR review comments in ticket.md, and requests of the user recorded in decisions.md.
   - An AC can be read in a narrow and a wide way → use the narrow one and show the wide one to the user in the plan.
   - Every changed source line serves an AC, or fixes a bug that this diff causes. No AC → it is not in the diff.
   - A bug that also exists on base and does not block an AC → one line under "Out of scope" in decisions.md. Show it once at done. Do not fix it.
   - Use the smallest fix that meets the AC. No extra safeguards for rare cases, no refactoring, no "while I am here" changes.
   - Tests: one test per new behaviour. Use a table test for many values. Do not test behaviour that did not change, except one flag OFF test when the ticket adds a flag.
   - A fix that causes a new bug → first remove that fix or make it smaller. Do not put a second fix on top of it.

## Auto-routing (user does not remember commands)
Infer the step from what the user writes; never ask them to type a /wk command.
Trigger words below are examples. Match the same intent in any language.
- Jira link / new ticket text → wk:start · known key or "back to/resume" → wk:resume
- research done → wk:plan · "ok/go/do it" after plan → wk:exec
- about to say done, "check/done?/ready for PR" → wk:verify · pasted PR review bugs → wk:lesson
