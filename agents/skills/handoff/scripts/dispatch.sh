#!/bin/sh
# Run a handoff plan headless with a trusted agent.
# Usage: dispatch.sh <plan.md> <agent>
# The agent's final report is written to <plan>.report.md next to the plan.
#
# Trusted agents: edit this list. Each entry is a name and a command that takes
# the prompt as its last argument.

agent_cmd() {
    case "$1" in
        sonnet)   echo "claude -p --model sonnet --permission-mode auto" ;;
        haiku)    echo "claude -p --model haiku --permission-mode auto" ;;
        pi-qwen)  echo "pi -p --model blade2:Qwen3.8-Flash-Next" ;;
        pi-kimi)  echo "pi -p --model moonshotai/kimi-k3.1-pro" ;;
        *) return 1 ;;
    esac
}
AGENTS="sonnet haiku pi-qwen pi-kimi"

usage() {
    echo "usage: $0 <plan.md> <agent>" >&2
    echo "trusted agents:" >&2
    for a in $AGENTS; do echo "  $a: $(agent_cmd "$a")" >&2; done
    exit 1
}

[ $# -eq 2 ] || usage
plan="$(realpath "$1" 2>/dev/null)" && [ -f "$plan" ] || { echo "no such plan: $1" >&2; exit 1; }
cmd="$(agent_cmd "$2")" || { echo "unknown agent: $2" >&2; usage; }

# Run from the plan's repository, so the agent sees the project.
cd "$(git -C "$(dirname "$plan")" rev-parse --show-toplevel 2>/dev/null || dirname "$plan")" || exit 1

report="${plan%.md}.report.md"
echo "running $2 on $plan" >&2
echo "report: $report" >&2
$cmd "Use the run-handoff skill to execute the plan at $plan." < /dev/null | tee "$report"
