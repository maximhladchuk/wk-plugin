---
name: lesson
description: Save a project lesson to .work/lessons.md so the reviewer checks it on every future ticket. Use PROACTIVELY when the user pastes PR review comments (from people or a PR bot, for example Rovo) or bugs found by others, or says "remember this", "never do this again", "the bot found", "the reviewer said" (or the same intent in any language).
---
1. Input: user text or pasted PR review comments.
2. Turn each into one line: `- [YYYY-MM-DD] [KEY] what went wrong -> what to check next time (how to detect: grep/command)`. Generalize: the check must apply to future tickets, not only this one.
3. Append to `$(${CLAUDE_PLUGIN_ROOT}/bin/wk root)/.work/lessons.md`. Show added lines.
