# Voice personas — match the voice to the story

Three proven voice personas cover almost every ad. (The server holds the actual
voice settings; you just pick the right persona and the word budget.) You can
also design a new voice from a description or clone one from audio when a brand
needs its own.

## The three workhorses

### Warm conversational (female)
The default. Approachable, natural, "real friend" energy.
- **Best for**: first-person UGC testimonials, TED-style personal stories, warm
  educational, interviews, exercise/movement demos, dreamy/anime narration,
  light comedy.
- **Avoid for**: cold clinical authority, high-drama prestige, male POV.
- **Pace**: ~145-170 wpm. **60s ≈ 135-155 words.**

### Mature authoritative (female)
Cinematic storyteller with gravitas — slower, controlled, commanding.
- **Best for**: expert/authority pieces, prestige-drama ("on trial") narration,
  poetic PSAs with emotional weight.
- **Avoid for**: casual UGC (too formal).
- **Pace**: slower, ~70-90 wpm for poetic/dramatic reads.

### Warm male storyteller
Steady, sincere, emotionally honest.
- **Best for**: partner/husband-POV love stories (retro, CGI, or TED-style),
  any first-person male narrative.
- **Pace**: ~90-100 wpm for emotional reads.

## Word-budget rule (don't overwrite the script)

Scripts that run long get silently clipped in TTS. Keep to the budget:
**≈ 2.2 words/second** at a relaxed pace. So a 60s ad ≈ ~130 words; a 90s ad ≈
~200; a 120s ad ≈ ~260. When in doubt, write shorter — pauses sell.

## Custom voices

- `design_voice_from_description` → get a few candidates from a text description
  (e.g. "warm, mid-30s, slight rasp, unhurried"), then `commit_voice_preview`.
- `clone_voice_from_audio` → clone a real voice the brand owns (only use audio
  you have the rights to).
- `list_project_voices` to see what's available; `preview_tts` to hear a take on
  the actual script before committing.

## Picking, fast

- Real-person / testimonial / educational → **warm conversational (female)**.
- Expert / prestige / poetic-heavy → **mature authoritative (female)**.
- Partner-POV / male first-person → **warm male storyteller**.
- Brand wants its own signature voice → design or clone one.
