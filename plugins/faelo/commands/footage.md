---
description: Make an ad by cutting the user's OWN footage (Kinescope course videos)
---

Build an ad from the user's existing video footage (not AI-generated). Follow the
`faelo-footage` skill. Argument (if given): a Kinescope API key, video URL(s)/ID(s),
or a brief.

1. `mcp__faelo__whoami` → confirm key + balance. `mcp__faelo__create_project`
   (aspect_ratio, duration_s, fresh client_request_id).
2. **Footage in.** If the user gave a Kinescope **API key**: `mcp__faelo__connect_kinescope`
   (fresh client_request_id) → `mcp__faelo__list_kinescope_videos` → show titles, let them
   pick. If they gave specific **video URLs/IDs**: use those directly.
3. `mcp__faelo__ingest_source` (`kind="kinescope"`, `source_url`, `analyze_highlights=true`,
   fresh client_request_id) for each chosen video → collect the `source_id`s.
4. `mcp__faelo__score_clip_highlights` (per source, optional `intent_prompt`) → present the
   top hook/peak/closing windows.
5. `mcp__faelo__timeline_from_prose` (picked `source_clip_ids`, prose brief, total_duration_s,
   aspect_ratio) → read the drafted cut back; iterate on the prose (cheap, no render).
6. **Gate spend (~$1-3), get an explicit OK**, then `mcp__faelo__suggest_pipelines`
   (`archetype="user_supplied_footage"`) → take the returned pipeline's `id` (UUID) →
   `mcp__faelo__apply_pipeline` (`pipeline_id=<UUID>`, `applied_params={"timeline_script": …}`,
   fresh client_request_id). Hand the user the final URL and Read it so they see the promo.

Cheaper than a generative ad — this cuts real footage (no video model). The key is stored
encrypted and never shown back. Gate only the final `apply_pipeline` step.
