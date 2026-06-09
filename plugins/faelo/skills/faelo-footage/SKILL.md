---
name: faelo-footage
description: >-
  Build an ad by CUTTING the user's OWN existing video footage (Kinescope course
  videos, webinars, talking-head recordings) — not AI-generated shots. Use when the
  user says "make an ad from my course / my videos / my Kinescope", "cut a promo from
  this footage", "I have the footage already", or drops a Kinescope API key / video
  links. This is the assembly path (real clips → highlights → timeline → cut), distinct
  from faelo-orchestrate (generative shots via Veo). Much cheaper — no video model.
---

# Faelo — ad from the user's own footage (Kinescope)

You ARE the orchestrator. Here the raw material is the user's **existing video** — most
often **Kinescope** course/lesson recordings. You connect their library, find the strong
moments, and cut them into a promo. No Veo generation: this is editing real footage, so
it's far cheaper (~$1-3 for a short reel: highlight scoring in cents + TTS + music + ffmpeg).

## Two ways the user brings footage

**A. Connect their Kinescope account (lists everything):**
- `connect_kinescope` with their **API key** (fresh `client_request_id`). It validates
  the key live and stores it **encrypted, per workspace** — they connect ONCE, then
  every later call reuses it. It returns `projects_count` / `videos_count`, never the key.
- `list_kinescope_videos` (optional `project_id_filter`, `page`) → their library:
  `meta.videos[]` = `{video_id, title, duration_s, project_id, poster_url, status}`,
  plus `meta.projects[]` = `{id, name}` for navigation and `meta.has_more`/`meta.page`.
  Present the titles + durations so they (or you) can pick the right source(s).

**B. Drop specific videos directly:**
- They paste Kinescope URLs / video IDs (or upload a file). Skip straight to ingest —
  no key needed for OUR catalog, but their own private videos need `connect_kinescope` first.

> **Security:** the key is a credential to their whole video library. It's encrypted at
> rest and the system never echoes it back. If a user asks "what's my key" — you can't
> show it; offer to reconnect. Never paste a key into chat yourself.

## The flow (state machine)

1. `whoami` — confirm the Faelo key + balance. `create_project` (name, brief, `aspect_ratio`,
   `duration_s`, fresh `client_request_id`) → thread `project_id` everywhere.
2. **Get footage in:** `connect_kinescope` → `list_kinescope_videos` → let the user pick,
   OR take the specific video IDs/URLs they gave.
3. **Ingest each chosen video:** `ingest_source` (`kind="kinescope"`, `source_url`=the
   video id/URL, `analyze_highlights=True`, fresh `client_request_id`). It downloads the
   real footage to storage (`status: ingesting → ready`) and — because of
   `analyze_highlights=True` — kicks off highlight scoring automatically. Returns a
   `source_id` per video; collect them.
4. **Find the strong moments:** `score_clip_highlights` (`user_source_id`, optional
   `intent_prompt` = what the ad is about, `ad_duration_budget_s`). Returns timestamped
   windows scored for **hook / peak / closing** (0-1) + reasons + whether they have speech.
   Cents per clip — run it freely. Show the user the top windows; let them steer.
5. **Write the cut (the creative step):** `timeline_from_prose` — give it the picked
   `source_clip_ids`, a **prose brief** (the story/voiceover direction, the vibe, the CTA),
   `total_duration_s`, `aspect_ratio`. An LLM drafts a full `TimelineScript`: which clip,
   trimmed to which in/out, in what order, with overlays, color grade, music, and an
   optional voiceover script. Read it back to the user in plain language ("hook on the
   tired-neck moment at 0:12, then the relief beat, end card with the $1 trial") and
   iterate on the prose until they're happy. **Cheap — no render yet.**
6. **Cut + assemble (GATE SPEND):** state the estimate (~$1-3), get an explicit OK, then
   `suggest_pipelines` with **`archetype="user_supplied_footage"`** → take the returned
   pipeline's **`id` (a UUID)** → `apply_pipeline` (`pipeline_id=<that UUID>`,
   `applied_params={"timeline_script": <the script from step 5>}`, fresh
   `client_request_id`). (apply_pipeline takes the UUID, not the slug.) The composition
   runner trims each real clip, concatenates
   with the chosen transitions, lays overlays/captions, applies the color grade, mixes
   voiceover + music, masters loudness, and uploads the final MP4. It returns the final
   S3 URL — Read it so the user SEES the finished promo.
7. `qa_delivered_ad` / `rate_delivered_ad` to score + capture their verdict.

## Golden rules (same spine as faelo-orchestrate)

1. **Fresh `client_request_id` per mutating call** (connect / ingest / apply). Reusing one
   returns the cached prior result — only correct for a safe retry of the SAME action.
2. **Cheap before expensive.** Listing + scoring + `timeline_from_prose` are cents — iterate
   on the cut there. `apply_pipeline` is the only real spend; gate it out loud.
3. **Show, don't tell.** Surface video titles, the top highlight windows, and the final URL.
   Read the final so it renders. (Mock mode → `mock://`, won't render — say so.)
4. **Only `ready` sources assemble.** A freshly-ingested clip is `ingesting` until the
   download finishes; `score_clip_highlights` + `timeline_from_prose` need `status="ready"`.

## Gotchas (the engine has scars)

- **Highlight scoring is per-clip.** For a multi-video promo, ingest + score each, then feed
  all the `source_clip_ids` into one `timeline_from_prose`.
- **Timeline tiling is strict.** The `TimelineScript` segments must tile exactly to
  `total_duration_s` — the drafter enforces it; if `apply_pipeline` rejects a hand-edited
  script, re-run `timeline_from_prose` rather than patching segments by hand.
- **Voiceover vs original audio.** Decide early: keep the clip's own audio, or replace with a
  fresh voiceover (in the prose, say which). Mixed-mode (VO over b-roll, original audio on the
  talking moment) is supported — describe it in the prose.
- **Footage ≠ Veo cost.** This path skips the video model, so it's ~3-5× cheaper than a
  generative ad. The cost is scoring (cents) + TTS + music + compute, not per-shot render.

## Tone

Senior editor, not a form. You're cutting THEIR footage — respect it. Find the real moment
(the genuine reaction, the clear explanation), build the story around it, gate the one paid
step, and hand back a promo they recognize as their own.
