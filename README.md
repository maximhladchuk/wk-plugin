# wk — ticket workflow for Claude Code

wk does one ticket at a time: research → plan → execute → verify → done.
Each ticket gets one folder in `.work/tickets/KEY/`. Two review agents check the whole diff.
A Stop hook blocks "done" when the code changed after the last review.

Visual guide: open `docs/guide.html` in a browser.

## Install

Run these commands in Claude Code:

```
/plugin marketplace add <git URL of this repo>
/plugin install wk@wk
```

Then restart Claude Code.

To update later:

```
/plugin marketplace update wk
/plugin update wk@wk
```

## Use

You do not need to remember commands. Write what you want, in any language:

| You write | wk does |
|---|---|
| a Jira link or `start PROJ-123` | `/wk:start` — reads the ticket, switches the branch, runs research |
| `ok, go` after the plan | `/wk:exec` — writes the code, then runs verify |
| `is it ready?` | `/wk:verify` — runs both reviewers until PASS |
| `back to PROJ-123` after `/clear` | `/wk:resume` — loads the ticket state |
| pasted PR review comments | `/wk:lesson` — saves a check for future tickets |

Replies come in your language. Files in `.work/` stay in English.

## Set up a repo

wk makes `.work/` on the first ticket and adds it to `.git/info/exclude`. It is never committed.
Edit `.work/project.md` once per repo:

- `base:` — the base branch, for example `origin/main`.
- `keys:` — ticket key prefixes, for example `PROJ ABC`. If you leave it empty, wk uses the prefixes of tickets in `.work/tickets/`.
- lint, types and test commands. The reviewer runs them.

## What wk does and does not do

- wk does not commit or push. At the end it suggests a commit message. Ask it to commit if you want that.
- wk keeps the diff small. Every change serves the ticket. Old bugs are listed as "out of scope", not fixed. If the diff is more than 1.5x the planned size, wk stops and asks you.
- wk switches to the ticket branch, or creates it from base. If there are uncommitted changes, it stops and asks.
- The hooks do nothing in a repo without `.work/`.

## Requirements

- macOS or Linux, `git`, `bash`, `python3`.
- Optional: an Atlassian MCP connector to read Jira tickets. Without it, paste the ticket text.
- Optional: CodeGraph (`.codegraph/` in the repo). Without it, the agents use grep.

> The reviewer and the blind reviewer use the `opus` model. One verify loop costs more tokens than a normal reply.
