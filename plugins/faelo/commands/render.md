---
description: Gate cost, then render the committed storyboard into video
---

Render the current project's committed storyboard.

1. Confirm the storyboard is committed (`mcp__faelo__commit_storyboard` done). If not,
   stop — refs must be pinned + committed first.
2. State the estimated render cost (video is the cost cliff, ~$6-8 for a full ad) and
   get an explicit OK from the user. Do NOT pre-approve the permission prompt.
3. `mcp__faelo__generate_clips_batch` (fresh client_request_id) — renders the COMPLETE
   ad (per-shot Veo + voiceover + lipsync + captions + CTA), reaching `assembled`.
4. `mcp__faelo__publish_clips_batch_final` (`project_id`, fresh client_request_id) —
   uploads + ships (`assembled → shipped`). Hand the user `meta.final_url` (the signed
   downloadable MP4) and Read it so they see the finished ad.
