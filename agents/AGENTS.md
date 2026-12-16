# Global agent instructions

<!--
Always-on rules, shared by every coding agent. Linked to:
  ~/.claude/CLAUDE.md     (Claude Code)
  ~/.pi/agent/AGENTS.md   (pi)
Keep this file tool-agnostic: plain markdown, no @imports, no frontmatter.
Claude-only rules belong in ~/.dotfiles/claude/rules/ instead.
-->

## Codify repeated instructions

When I correct you, state a preference, or describe a procedure that I have
likely given before (or that you see in this file and I still had to repeat),
offer at the end of your reply to make it permanent. Suggest one of:
- a line in `~/.dotfiles/agents/AGENTS.md`, for short rules that are always true;
- a skill in `~/.dotfiles/agents/skills/<name>/`, for procedures or reference
  needed only for certain tasks.

Show the exact text and wait for my yes before editing. Keep it to one line
when the case is weak, and don't offer for one-off requests.
