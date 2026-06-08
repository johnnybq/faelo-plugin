# Visual styles — what renders reliably

Set the visual style ONCE at plan time — it's prepended to every shot, so
flipping it mid-project wastes reference frames. Some styles render flawlessly;
a couple need the engine's fallback render path (the server handles the fallback
automatically, but plan for the occasional retry).

## Reliability

🟢 **Rock-solid** (renders cleanly, basically always):
- **photorealistic** — realistic cinematic photography, natural light, shallow
  depth of field. The default and the safest.
- **photorealistic_prestige_drama** — dark wood, gold accents, cold shadows;
  prestige-TV look.
- **photorealistic_ted_stage** — warm stage spotlight + audience silhouettes.
- **photorealistic_home_intimate** — soft window light, intimate interiors.
- **photorealistic_exercise_demo** — home gym / outdoor, natural light.
- **photorealistic_with_overlays** — photoreal base + light stylized physics
  overlays.

🟡 **Good, occasional softer retry**:
- **dark_fantasy_magical_realism** — ethereal, cool→warm dawn arc, volumetric
  light, particles. Great for emotional PSAs.
- **anime_classic_film** — soft pastel anime, dreamy.
- **cgi_3d_comedy** — hyperreal 3D, exaggerated cartoon physics.
- **retro_80s_glam_pop** — neon, big hair, glam lighting.

🔴 **Needs the fallback render path** (the realtime model struggles):
- **cartoon_2d** — flat 2D adult-cartoon illustration. The engine routes this to
  the fallback video model automatically; expect it to be a touch slower.

## Practical guidance

- **Default to photorealistic** unless the brief calls for a stylized world —
  it's the most reliable and reads as premium.
- **Match style to archetype**: prestige-drama → prestige look; anime archetype
  → anime style; partner-CGI → 3D comedy; PSA → magical realism.
- **Trademark-safe descriptions**: never name a copyrighted property (e.g. a
  famous cartoon show or character). Describe the *aesthetic* instead
  ("1990s American adult TV cartoon", "80s glam-pop"). The image model blocks
  trademark vocabulary outright.
- **Stylized 2D is the one to flag to the user** — it's the least reliable and a
  bit slower; if they're flexible, a photoreal-with-overlays look is safer.
