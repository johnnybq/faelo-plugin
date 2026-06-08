# Call-to-action card — the close

Every ad ends on a CTA card (~3s). It's generated as part of assembly
(`generate_cta_card`). Get the fields right and pick a theme that matches the
ad's emotional register.

## Fields

- **headline** — the hero line. Short, emotional. Use a line break for two-line
  punch ("Come back / to yourself.").
- **subtitle** — the offer in one line ("14 days · clear price · simple promise").
- **subtitle2** *(optional)* — a small italic credit/attribution line.
- **button** — the action, with a forward arrow ("Start now →").
- **url** — where to go (kept subtle).
- **duration** — seconds on screen (default 3).

## Themes (match the mood)

- **calm green** *(default)* — warm, reassuring, wellness register. Safe default.
- **warm dark** — brown-gold, intimate; for emotional / PSA / magical-realism ads.
- **cool clinical** — slate-blue; for medical / evidence-led topics.
- Plus stylized one-offs that match a stylized archetype (e.g. a neon close for
  a retro-glam ad, a bright playful close for a CGI-comedy ad).

## Craft notes

- **Headline = the feeling, not the feature.** "Feel like yourself again" beats
  "Our 14-day program."
- **One offer, one action.** Don't stack multiple asks on the card.
- **Keep the URL quiet** — it's a reference, not the hero.
- Pre-generate a custom card only when the brand needs something off-template;
  otherwise the premium default looks great.
