---
description: Diagnose Faelo plugin connection / key problems
---

Run the `faelo-doctor` skill: check that `mcp__faelo__*` tools are present, call
`mcp__faelo__ping` (liveness) then `mcp__faelo__whoami` (auth), and report a ✅/❌
checklist with the single next action to fix any failure.
