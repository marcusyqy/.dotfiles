#!/bin/sh
# Link shared agent rules and skills into Claude Code and pi.
# Safe to re-run: only replaces symlinks, never real files.
# Re-run after adding or removing a skill (Claude links skills one by one).

AGENTS_DIR="$(cd "$(dirname "$0")" && pwd)"

# Point $2 at $1, refusing to clobber a real file or directory.
link() {
    if [ -e "$2" ] && [ ! -L "$2" ]; then
        echo "skip: $2 exists and is not a symlink" >&2
        return
    fi
    rm -f "$2"
    ln -s "$1" "$2"
}

mkdir -p "$HOME/.claude/skills" "$HOME/.pi/agent" "$HOME/.agents"

# Rules: one AGENTS.md read by both tools.
link "$AGENTS_DIR/AGENTS.md" "$HOME/.claude/CLAUDE.md"
link "$AGENTS_DIR/AGENTS.md" "$HOME/.pi/agent/AGENTS.md"

# Skills for pi (and other Agent Skills clients): the whole folder.
link "$AGENTS_DIR/skills" "$HOME/.agents/skills"

# Skills for Claude Code: one link per skill, since ~/.claude/skills
# also holds Claude-managed skills (e.g. synced/).
for old in "$HOME"/.claude/skills/*; do
    case "$(readlink "$old")" in
        "$AGENTS_DIR"/skills/*) [ -e "$old" ] || rm -f "$old" ;;  # drop dead links
    esac
done
for skill in "$AGENTS_DIR"/skills/*/; do
    [ -f "$skill/SKILL.md" ] || continue
    name="$(basename "$skill")"
    link "$AGENTS_DIR/skills/$name" "$HOME/.claude/skills/$name"
done
