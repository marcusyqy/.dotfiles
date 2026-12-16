---
name: codify
description: Review the user's recent Claude Code and pi sessions for instructions, corrections and workflows they keep repeating, and propose turning each into an always-on rule in AGENTS.md or a reusable skill. Use when the user asks to codify, distill or retro their sessions, asks "what do I keep telling you", or wants to turn repeated habits into rules or skills.
---

# Codify repeated instructions

Find what the user keeps saying, and propose a permanent home for it, so they
never have to say it again.

## 1. Gather

Run `python3 scripts/user-messages.py --days 14` from this skill's folder. It prints
every message the user typed in Claude Code and pi over that period. Use a
different number of days if the user asks for one. If the output is long, save it
to a temporary file and read it in parts.

Also read the current rules (`~/.dotfiles/agents/AGENTS.md`) and list the existing
skills (`~/.dotfiles/agents/skills/`), so you don't propose something that is
already covered.

## 2. Find patterns

Look for these, across different sessions and projects:

- **Corrections**: "no, use X", "don't do Y", "I told you...", "always/never ...".
- **Preferences stated more than once**: tools, style, tone, output format.
- **Repeated multi-step requests**: the same procedure asked for again and again
  (e.g. "make a worktree in ../worktrees, then...").
- **Repeated context**: facts the user keeps re-explaining (paths, services, conventions).

A pattern needs at least 2 occurrences in separate sessions. A rule already in
AGENTS.md that the user still had to repeat means that rule is unclear or too
easy to miss: propose a rewrite, not a duplicate.

## 3. Classify each pattern

| Goes to | When |
|---|---|
| `AGENTS.md` | Short, always true, applies in any project. One or two lines. |
| A new skill | A procedure, checklist or reference material needed only for certain tasks. |
| A project's `AGENTS.md` | True only in one repository. Name that repository. |
| Nowhere | A one-off, or already handled. Say so briefly. |

## 4. Propose and wait for approval

Present a numbered list. For each item give: the evidence (2-3 short quotes with
dates), where it goes, and the exact text to add. Write rules as direct
instructions with the reason, e.g. "Use pnpm, not npm: the lockfiles are pnpm."

Change nothing until the user approves. Then:

- Edit `~/.dotfiles/agents/AGENTS.md` (or the project's AGENTS.md). Keep it plain
  markdown: no `@imports`, no frontmatter, since both Claude Code and pi read it.
- Create skills as `~/.dotfiles/agents/skills/<name>/SKILL.md` with `name` and
  `description` frontmatter (see `~/.dotfiles/agents/README.md`), then run
  `sh ~/.dotfiles/agents/link.sh` so Claude Code picks it up.
- Don't commit. Tell the user which files changed.
