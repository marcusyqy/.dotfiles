#!/usr/bin/env python3
"""Print the messages the user typed in recent Claude Code and pi sessions.

Usage: user-messages.py [--days N] [--max-chars N]
Output: one block per message, oldest first: date, tool, project, text.
"""
import argparse
import glob
import json
import os
from datetime import datetime, timedelta, timezone

HOME = os.path.expanduser("~")


def text_of(content):
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return "\n".join(b.get("text", "") for b in content
                         if isinstance(b, dict) and b.get("type") == "text")
    return ""


def claude(since):
    for path in glob.glob(f"{HOME}/.claude/projects/*/*.jsonl"):
        if os.path.getmtime(path) < since.timestamp():
            continue
        for line in open(path, errors="replace"):
            try:
                d = json.loads(line)
            except ValueError:
                continue
            if d.get("type") != "user" or d.get("isMeta") or d.get("isSidechain"):
                continue
            origin = d.get("origin") or {}
            if origin and origin.get("kind") != "human":
                continue
            text = text_of(d.get("message", {}).get("content")).strip()
            if not text or text.startswith("<"):  # tool results, command wrappers
                continue
            yield d.get("timestamp", ""), "claude", d.get("cwd", path), text


def pi(since):
    for path in glob.glob(f"{HOME}/.pi/agent/sessions/*/*.jsonl"):
        if os.path.getmtime(path) < since.timestamp():
            continue
        cwd = path
        for line in open(path, errors="replace"):
            try:
                d = json.loads(line)
            except ValueError:
                continue
            if d.get("type") == "session":
                cwd = d.get("cwd", cwd)
            msg = d.get("message") or {}
            if d.get("type") != "message" or msg.get("role") != "user":
                continue
            text = text_of(msg.get("content")).strip()
            if text:
                yield d.get("timestamp", ""), "pi", cwd, text


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--days", type=int, default=14)
    ap.add_argument("--max-chars", type=int, default=1500)
    a = ap.parse_args()
    since = datetime.now(timezone.utc) - timedelta(days=a.days)
    rows = sorted(r for r in [*claude(since), *pi(since)] if r[0] >= since.isoformat()[:19])
    for ts, tool, cwd, text in rows:
        if len(text) > a.max_chars:
            text = text[:a.max_chars] + " [...]"
        print(f"=== {ts[:16]} {tool} {cwd.replace(HOME, '~')}\n{text}\n")
    print(f"# {len(rows)} messages from the last {a.days} days")


if __name__ == "__main__":
    main()
