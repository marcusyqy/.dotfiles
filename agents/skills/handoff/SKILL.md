---
name: handoff
description: Write a self-contained implementation plan that another agent can execute without this conversation, then hand it off. Use when the user says handoff, hand over, "write a plan for another agent", "plan this and pass it on", or wants to plan with a strong model and execute with a different one.
---

# Write a handoff plan

You are the planner. Another agent, often a cheaper model in a fresh session,
will execute the plan with no access to this conversation. Everything it needs
must be in the file. Do the hard thinking here, so the executor only has to follow.

## 1. Investigate before writing

Read the code involved. Resolve every open question you can by reading, running
or testing. If a decision belongs to the user, ask now, not in the plan.
Settle the approach: the executor should never choose between designs.

## 2. Write the plan

Save it to `.handoff/<yyyy-mm-dd>-<slug>.md` at the repository root (or the current
folder if there is no repository). Use this structure:

```markdown
# <Title>

Status: ready
Planner: <tool and model>  ·  Created: <date>

## Goal
What "done" means for the user, in 2-4 sentences.

## Context
What the executor must know: the relevant files (path:line), how the pieces fit,
conventions to follow, commands to build and test. Facts only, no history.

## Decisions
Choices already made, each with its reason, and the alternatives rejected.
The executor must not revisit these.

## Tasks
### T1: <name>
- Depends on: none | T<n>
- Files: <paths this task creates or changes>
- Steps: concrete, ordered, specific enough that no design choice is left.
- Done when: an observable check, e.g. `pytest tests/test_x.py` passes.

### T2: ...

## Out of scope
Things that look related but must not be touched.

## Stop and report if
Conditions where the executor must stop instead of improvising: a step's premise
is false, a test fails for a reason the plan didn't predict, a change is needed
outside the listed files.

## Log
<!-- The executor appends one line per task: "T1 done: <summary>" or "T1 blocked: <why>". -->
```

Tasks with no dependency on each other and no files in common can run in
parallel. Design for that when the work allows it, and say so in each task's
"Depends on".

Write for a capable but literal reader: full paths, exact commands, exact names.
No "as discussed", no "the usual way".

## 3. Hand it off

Tell the user the plan's path, then offer these ways to run it:

- **Fresh interactive session** (most control): open Claude Code or pi in the repo
  and say `use the run-handoff skill on <path>`.
- **Headless**: `sh ~/.dotfiles/agents/skills/handoff/scripts/dispatch.sh <path> <agent>`.
  Run it with no arguments to list the trusted agents.

Don't start the executor yourself unless the user asks.
