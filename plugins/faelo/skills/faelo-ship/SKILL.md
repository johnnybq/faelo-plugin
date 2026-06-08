---
name: faelo-ship
description: >-
  Ship a finished ad in ONE autonomous pass — minimal back-and-forth. Use when the
  user wants the whole ad done end-to-end now ("just make it", "ship it", "I trust
  you, go", "one-shot this"), or hands a fully-specified brief and a budget. Runs the
  full pipeline with a SINGLE upfront budget approval instead of per-step gating. Use
  faelo-orchestrate instead when they want to iterate on the storyboard.
---

# Faelo ship — one-shot, autonomous

Same engine as `faelo-orchestrate`, but optimized for "make the whole thing now". You
get ONE budget approval up front, then drive all phases start → finish without pausing
at each step. Use only when the brief is clear and the user explicitly wants autonomy.

## Pre-flight (do this before spending)

1. `whoami` — confirm key + **credit balance** is enough for a full ad (typical $5-30;
   budget ~$12-15).
2. Restate the plan in 3-4 lines: product, archetype, duration/aspect, est. cost,
   est. time (~15-25 min). **Get ONE explicit "go".** This is the only gate.
3. `create_project` with a `budget_cap_usd` so the engine hard-stops if cost runs over
   (the cap is your safety net for autonomy). Fresh `client_request_id`.

## A note on "autonomous"

Claude Code still shows its own **per-tool permission prompt** for each
`mcp__faelo__*` call (that's the OS-level spend gate, by design). So "autonomous"
here means **one creative-decision approval up front** — not zero clicks. The
user will still confirm tool calls unless they've pre-allowlisted the cheap ones
in their settings. Don't promise a fully hands-off run; promise "I won't stop to
ask you creative questions — just approve the tool prompts as they appear, and
I'll pause for real only on the paid render and on errors."

## Then run autonomously

Drive the full chain without further approval (creative-wise), narrating milestones:

`ingest_*` → `suggest_archetype`/`draft_plan`/`commit_plan` → `draft_script`/
`approve_script` → `generate_ref_batch` (auto-`pin_ref` the best of each
`regenerate_ref_triplet` if quality is borderline) → `commit_storyboard` →
`generate_clips_batch` → `assemble_rough_cut`/`apply_polish`/`generate_cta_card`/
`generate_variants` → `commit_final` → `qa_delivered_ad`.

Rules while autonomous:
- Still a **fresh `client_request_id` per mutating call**.
- If `budget_cap_usd` is hit, STOP and report — don't try to route around it.
- On a Veo content-filter failure, auto-`regenerate_segment` ONCE with a softened
  prompt; if it fails again, stop and ask.
- Surface each finished artifact (refs, then final variants) so the user can watch
  progress; Read image URLs so they render (mock mode → `mock://`, won't render).
- End with the final variant URLs + a one-line cost/time summary, and offer
  `rate_delivered_ad` to capture their verdict.

## Operator path (only if running Faelo locally with the repo)

If you (the operator) are inside the Faelo repo on a machine with FAL/ElevenLabs keys +
ffmpeg, the deterministic one-shot is the local engine, NOT the remote MCP:

```bash
# validate + cost estimate (no spend)
python3 scripts/ship_ad.py config/<ad>.json --dry-run
# full 9-phase run
python3 scripts/ship_ad.py config/<ad>.json
# resume from a phase
python3 scripts/ship_ad.py config/<ad>.json --from-phase 5
```

Remote plugin users do NOT have this — for them, the autonomous MCP flow above IS the
one-shot. Only mention the script path when the user clearly has the repo checked out.
