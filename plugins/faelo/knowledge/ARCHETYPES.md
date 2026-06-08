# Ad archetypes — pick the format before anything else

The archetype is the single biggest creative decision: it sets the voice,
visual style, script pattern, shot count, duration, and cost. Use
`suggest_archetype` (the server ranks by the brand context), but advise like
someone who knows these cold. Costs/durations below are *typical* — confirm with
the user before committing.

## Quick selector — when the user says… → reach for

| Brief signals | Archetype |
|---|---|
| "podcast", "expert", "studio", "authority" | **authority_podcast** |
| "TED", "stage", "speaker", "my personal story" | **authority_tedstyle** |
| "courtroom", "trial", "on trial", "prestige drama", "dark/cinematic" | **authority_courtroom** |
| "real woman/person", "testimonial", "first person", "before/after" | **ugc_testimonial** |
| "30-day", "14-day", "challenge", "day-by-day transformation" | **ugc_challenge** |
| "husband/partner POV", "love story", retro/80s glam | **partner_pov_retro** |
| "husband/partner POV" + "fun/CGI/animated" | **partner_pov_cgi** |
| "husband/partner", "emotional", "TED-style male" | **partner_pov_ted** |
| "anime", "dreamy", "Ghibli-ish" | **anime_narrative** |
| "cartoon", "edgy/dark comedy", "younger audience" | **cartoon_dark_comedy** |
| "exercise/movement demo", "practical fitness" | **exercise_demo** |
| "intimate", "interview at home", "trust/confessional" | **interview_home** |
| "mental health", "depression/grief/burnout", "metaphor/PSA" | **fantasy_psa** |

## The 13 archetypes

**authority_podcast** — Studio podcast with an expert host. Photoreal studio,
warm lighting, expert-led narrative (~90 wpm). Best for evidence-based /
authority topics. ~60-100s, mid cost.

**authority_tedstyle** — Single speaker on a stage telling a personal story →
frames → data → ask. One anchor person, many chained poses. Best for "personal
story + authority". ~120s, higher cost.

**authority_courtroom** — Prestige-drama "X on trial" reframe; dark, cinematic,
prosecutorial third-person voice. Best for a bold "the real culprit was ___"
angle. ~30-45s, lower cost.

**ugc_testimonial** — Real-person first-person testimonial, handheld/home,
natural light. Conversational "I was ___, I tried everything…". Best for
before/after transformation stories. ~90s, mid cost.

**ugc_challenge** — Day-by-day transformation with on-screen day markers
("DAY 1 / 7 / 14"). Building arc drained→energized. Best for challenge framing.
~75s, mid cost.

**partner_pov_retro** — A partner narrates the other's transformation, rendered
in a bright retro-80s glam-pop aesthetic. Warm male storyteller voice. Love-story
angle, stylized. ~75s, mid cost.

**partner_pov_cgi** — Same love-story narrative, but as playful hyperreal 3D
animation (exaggerated cartoon physics — hearts, lightbulb moments, storm
clouds). ~75s, mid cost.

**partner_pov_ted** — Partner tells *his own* story on a stage about watching a
loved one struggle. Emotional first-person male. ~120s, higher cost.

**anime_narrative** — Classic anime-film look (soft pastels, dreamy light),
transformation arc. Warm female narrator. Best for dreamy, emotional, often
female audience. ~85s, mid cost.

**cartoon_dark_comedy** — 2D adult-cartoon illustration, satirical/edgy humor.
Younger audience, irreverent angle. (Stylized 2D needs the fallback render path
— see `VISUAL_STYLES.md`.) ~70s, mid cost.

**exercise_demo** — Real movement/exercise demonstration, photoreal home gym /
outdoors, warm-instructional voice. Practical, fitness-curious. ~60s, lower cost.

**interview_home** — Intimate home interview / diary confessional, warm window
light, close-ups. Trust-building, sensitive topics. ~85s, mid cost.

**fantasy_psa** — Magical-realism / dark-fantasy PSA with a poetic metaphor core
(cool→warm dawn arc). Best for mental-health / grief / burnout with an emotional
metaphor. Use copyright-safe vocabulary. ~50-60s, lower cost.

## Notes that save ads

- **Confirm the archetype + cost + duration before `commit_plan`** — it drives
  everything downstream.
- **Duration math matters**: longer = more shots = more cost + more chance of a
  shot needing a retry.
- **Match the voice to the archetype** (see `VOICES.md`) — a mismatch reads as
  off instantly.
