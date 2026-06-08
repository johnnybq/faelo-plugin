---
description: Start a new Faelo video ad (storyboard-first, iterative)
argument-hint: "<brief, product URL, or description>"
---

Start a new Faelo ad. Use the `faelo-orchestrate` skill.

Brief / source from the user: $ARGUMENTS

Steps:
1. `mcp__faelo__whoami` to confirm the key + credit balance (if it errors, run `faelo-doctor`).
2. `mcp__faelo__create_project` with a name derived from the brief, the brief text,
   a sensible aspect_ratio (default 9:16), duration_s, and a fresh client_request_id.
3. If `$ARGUMENTS` is a URL → `mcp__faelo__ingest_url`; if it's pasted text → `ingest_text`.
4. Then follow the `faelo-orchestrate` phase flow: plan → script → refs (iterate cheaply)
   → commit storyboard → (gate cost) → render → assemble → export.

Keep it conversational. Show refs as they land. Confirm cost before any video render.
