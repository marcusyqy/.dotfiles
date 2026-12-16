# agents

Rules and skills shared by Claude Code and pi. Run `./link.sh` (also run by `install.sh`).

| Source | Claude Code | pi |
|---|---|---|
| `AGENTS.md` | `~/.claude/CLAUDE.md` | `~/.pi/agent/AGENTS.md` |
| `skills/<name>/` | `~/.claude/skills/<name>` (one link per skill) | `~/.agents/skills` (whole folder) |

## Rules

`AGENTS.md` is loaded into every session by both tools. Keep it plain markdown:
no `@imports`, no `paths:` frontmatter. Those only work in Claude Code, so
Claude-only rules go in `../claude/rules/`.

## Skills

One folder per skill, following the [Agent Skills spec](https://agentskills.io/specification):

```
skills/my-skill/
├── SKILL.md
├── scripts/      (optional)
└── references/   (optional)
```

```markdown
---
name: my-skill            # lowercase-hyphens, same as the folder name
description: What it does and when to use it. This is what triggers it.
---

Instructions. Refer to bundled files by paths relative to this folder.
```

Portable frontmatter: `name`, `description`, `license`, `compatibility`,
`metadata`, `disable-model-invocation`. Pi parses `allowed-tools` but ignores it.

After adding or removing a skill, re-run `./link.sh` so Claude Code picks it up.
Pi sees new skills automatically. Use `/reload` in pi, or start a new Claude session.
