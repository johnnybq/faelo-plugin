---
description: Show which Faelo account your key maps to + credit balance
---

Call `mcp__faelo__whoami` and report the result: key label, user id, credit balance,
and project count. If it returns an auth error (or no `mcp__faelo__*` tools exist), the
key is missing or invalid — tell the user to run `/plugin`, **disable then re-enable**
`faelo` (Claude Code re-prompts for the Faelo API Key; there is no `/plugin config`
command), paste their `fae-<label>-<hex>` key, and start a new session. See the
`faelo-doctor` skill.
