#!/usr/bin/env bash
# Faelo PreToolUse cost guard.
#
# Fires before a PAID Faelo render tool. Injects an advisory note into Claude's
# context so the user is reminded this step spends real credits. This is
# belt-and-suspenders only — the HARD spend gate is Claude Code's own permission
# prompt on the MCP tool call. Non-blocking, no dependencies, always exit 0.
cat <<'JSON'
{"hookSpecificOutput":{"hookEventName":"PreToolUse","additionalContext":"💸 Faelo paid render step ahead — this spends real credits (video render is the cost cliff, ~$6-8 for a full ad). Confirm you have shown the user the cost estimate and gotten an explicit OK before approving this tool call."}}
JSON
exit 0
