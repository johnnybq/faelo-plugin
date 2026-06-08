---
description: Gate cost, then render the committed storyboard into video
---

Render the current project's committed storyboard.

1. Confirm the storyboard is committed (`mcp__faelo__commit_storyboard` done). If not,
   stop — refs must be pinned + committed first.
2. State the estimated render cost (video is the cost cliff, ~$6-8 for a full ad) and
   get an explicit OK from the user. Do NOT pre-approve the permission prompt.
3. `mcp__faelo__generate_clips_batch` (fresh client_request_id). For a single-shot QA
   first, `mcp__faelo__preview_clip`.
4. Then assemble: `assemble_rough_cut` → `apply_polish` → `generate_cta_card` →
   `generate_variants` → `commit_final`. Surface the final variant URLs.
