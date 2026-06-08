---
description: Ship a Faelo ad end-to-end in one autonomous pass (single budget approval)
argument-hint: "<fully-specified brief or URL> [budget $]"
---

Ship a complete Faelo ad autonomously. Use the `faelo-ship` skill.

Brief / source: $ARGUMENTS

1. `mcp__faelo__whoami` — confirm credit balance is enough for a full ad ($5-30).
2. Restate the plan in 3-4 lines (product, archetype, duration/aspect, est. cost+time)
   and get ONE explicit "go". This is the only approval gate.
3. `mcp__faelo__create_project` with a `budget_cap_usd` safety net + fresh client_request_id.
4. Then run the full pipeline start→finish without pausing, narrating milestones,
   per the `faelo-ship` skill. Stop only on budget cap or a repeated content-filter failure.
5. End with the final variant URLs + a one-line cost/time summary.
