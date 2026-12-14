---
name: start
description: Start work on a ticket. Use PROACTIVELY, without the user typing a command, whenever they give a Jira link or ticket key for a task not yet in .work/tickets, paste a task description, or say things like "start the task", "new task", "take the ticket", "let's do it", "here is the ticket", "we need to do" (or the same intent in any language). Fetches Jira/text/PR into .work/tickets/KEY, runs wk:researcher, then moves to planning.
---
Read `${CLAUDE_PLUGIN_ROOT}/RULES.md` first. In RULES.md, `wk` means `${CLAUDE_PLUGIN_ROOT}/bin/wk`.

0. If `$(${CLAUDE_PLUGIN_ROOT}/bin/wk root)/.work/tickets/KEY` already exists → STOP, follow wk:resume instead (tell the user, in their language: "this ticket is already in work, stage X").
1. Key: from args or Jira link. No key (plain text task) → ask for a short slug like `LOCAL-<word>`.
2. Branch: follow RULES.md rule 7 (auto switch/create). Then `${CLAUDE_PLUGIN_ROOT}/bin/wk start KEY` → ticket dir.
3. Fill `ticket.md`:
   - Jira: ToolSearch `getJiraIssue` (+ `getJiraIssueRemoteIssueLinks`, `getConfluencePage`), fetch issue, parent/epic, linked issues one level. Save summary, description, acceptance criteria verbatim, links, Figma URLs.
   - Text from user: save as-is, extract ACs as a numbered list, confirm with user.
   - PR link (Bitbucket, GitHub): ToolSearch `pull request`; if no tool, ask user to paste the PR comments. Save comments under "## PR feedback".
4. If `.work/project.md` still has empty commands, fill lint/types/test from package.json scripts and show user.
5. Spawn agent `wk:researcher` with: ticket dir, repo root, base (`${CLAUDE_PLUGIN_ROOT}/bin/wk base`). Wait.
6. state.md: `stage: plan`, `next: /wk:plan`. Show 5-line summary + open questions. End the reply with the RULES.md rule 4 line.
