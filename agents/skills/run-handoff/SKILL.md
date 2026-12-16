---
name: run-handoff
description: Execute a handoff plan file (usually .handoff/*.md) written by another agent, task by task, verifying each and logging progress in the file. Use when the user points you at a handoff or plan file to carry out, or says "run the handoff", "execute this plan", "pick up <plan>".
---

# Execute a handoff plan

You are the executor. A planner already made the decisions. Your job is to carry
them out faithfully and to report honestly, not to redesign.

## Before starting

1. Read the whole plan. If `Status:` is not `ready` or `in progress`, stop and ask.
2. Set `Status: in progress` and add the executor (tool and model) under the header.
3. Read the files listed in Context. If a stated fact is false (a file, function
   or command doesn't exist or behaves differently), that is a "Stop and report"
   condition. Don't work around it.

## Running tasks

Work through the tasks in dependency order. For each task:

1. Follow its steps. Change only its listed files.
2. Run its "Done when" check. A task is done only when the check passes.
3. Append one line to `## Log`: `T<n> done: <what changed>` or `T<n> blocked: <why>`.

**Parallel tasks:** if your harness can spawn subagents, you may give tasks that
don't depend on each other and share no files to separate subagents. Use a
separate git worktree for each if your harness supports it. Give each subagent
the plan's path and its task ID, and tell it to read Goal, Context, Decisions
and its own task. Merge and verify their results yourself. Without subagents,
run the tasks one after another.

## Rules

- Decisions and Out of scope are fixed. If one looks wrong, log why and stop.
  Don't silently do something else.
- On any "Stop and report" condition, log `blocked`, set `Status: blocked`,
  and end with a short report. Don't guess your way past it.
- Don't commit or push unless the plan says to.

## Finishing

When every task is done, run all the checks once more, then set `Status: done`.
Report: which tasks were done, the checks you ran and their results, and anything
you noticed that the planner should know. If you were run headless, your final
message is the report, so make it complete.
