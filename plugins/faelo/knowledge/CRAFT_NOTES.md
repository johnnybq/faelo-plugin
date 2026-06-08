# Craft notes — the scars that make ads good

Hard-won rules from hundreds of production ads. The engine enforces most of
these via preflight, but knowing them makes you a sharper producer and saves
the user time + money.

## Intake (context)

- **Ingest the whole source — never truncate.** Later shots depend on the brand
  palette, audience, and tone being fully populated; gaps make downstream
  prompts fabricate.
- **If confidence is low after one source, ask a clarifying question** before
  advancing. One sharp question beats a generic ad.
- **Surface any forbidden-vocabulary** the brand sets (e.g. claims to avoid) —
  it propagates into every render prompt and you want the user to confirm it.
- **Brand colors as hex** (e.g. `#2A7C6F`) survive better than color names.

## Planning + script

- **Unique end-phrases per shot.** Each shot is timed to a phrase in the script;
  if a phrase repeats, the timing drifts across shots. Keep them distinct.
- **Shots longer than ~8s are split into multiple clips** and cross-faded — plan
  the duration before committing, or you get a visible reset mid-shot.
- **Respect the word budget** (~2.2 words/sec). Over-long scripts clip in TTS.
- **Archetype drives cost** — a cinematic short is cheap, a long multi-speaker
  piece is not. Confirm before committing.

## Storyboard (reference frames)

- **Reference frames chain sequentially** (each builds on the last) — generating
  a full set takes a little time; that's expected.
- **Pin the best frame per shot; commit only when all are pinned.** No partial
  storyboards.
- For a quick A/B on one shot, regenerate a *triplet* (three variants off the
  same base) — that's the parallel move.
- **Describe styles, never trademarks.** "1990s adult cartoon", not a show name.

## Rendering (video — the expensive step)

- **State the cost and get an explicit OK before rendering.** This is the cliff.
- **Content filter blocks anatomy + horror words** ("unblinking eyes", graphic
  body language). On a block, rewrite the prompt atmospherically and retry once
  before escalating — the softened version usually passes.
- **Portrait person-animation can be finicky** — the engine routes tricky shots
  to a fallback path; let it.

## Music

- **Long ads (>30s) need the long-form music track** — the short-form generator
  caps around ~33s. The engine picks correctly if the duration is set right.

## Assembly / polish

- **Captions sit in the lower-safe zone** so platform UI doesn't cover them.
- **Brand pills stay small + top-corner** — big overlays read as cheap.
- **Keep the CTA card simple** — one gradient, one action.

## The throughline

Cheap iteration before expensive render. Context before creativity. Show the
cost. Describe aesthetics, not brands. Shorter scripts, more pauses.
