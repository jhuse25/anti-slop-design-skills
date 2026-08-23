---
name: anti-slop-decks
description: "Use when designing or reviewing any slide deck (pptx, Google Slides, HTML/reveal) so it does NOT look AI-generated. Bias-correction engine for decks: kills the bullet soup with assertion-evidence structure, sets dials (density/motion/variance), bans the tells of a generated deck, requires a signature element, and generates a per-project DECK.md. Wired to deck engines (pptx html2pptx/OOXML, google-slides, frontend-slides) and to the anti-slop-web discipline."
category: design
risk: safe
source: factory-owned
origin_note: "English translation of factory-anti-slop-decks. Extension of anti-slop-web to the presentation medium. Same philosophy (5 bias-correction levers + signature element), rewritten for the language of the slide: one idea per slide, assertion-evidence (Alley) instead of title + bullets, and data-ink in charts. No third-party dependencies and no MCP; it produces with already-sanctioned engines."
date_added: "2026-08-23"
tags: [design, presentations, decks, pptx, google-slides, anti-slop, design-system]
tools: [claude]
---

# Anti-Slop Decks — so no presentation looks AI-generated

Single goal: **eliminate the "AI tells" of the generated deck**. An AI-made presentation gives itself
away: every slide is a title + 4 bullets, a cover with a blue gradient and a giant centered title, the
same layout 20 times, emoji-icons, charts in the Excel rainbow palette, an empty "Thanks / Questions?"
slide. It works, but it screams "template". This skill forces deterministic, premium decisions BEFORE
generating, and verifies them at the end.

It is not any vendor's magic: it's the same 5 levers as `anti-slop-web`, translated to the language of
the slide, zero MCP and zero external service.

## When to use it

- At the start of any deck (pitch, proposal, report, keynote, onboarding): generate the `DECK.md`
  (Part A) before touching a slide.
- When building or refactoring slides: apply the directives (Part B) as generation rules, whether the
  engine is pptx, Google Slides or HTML.
- At the quality gate before delivery: run the pre-flight (Part C).

## When NOT to use it

- It does not replace the client's brand. The `DECK.md` is re-tokenized to the client's
  palette/typography (if the project already has a web `DESIGN.md`, it INHERITS from there: the deck is
  the same brand in another medium, not a new identity).
- It does not replace content. A deck with impeccable structure and zero substance is still bad. This
  skill gives the FORM that doesn't get in the message's way, not the message.
- A "document read aloud" presentation (a lot of text per slide, to be sent and not presented) is a
  separate anti-pattern: if the deliverable is to be READ, it is a document; use `anti-slop-docs`.

## Integration with the stack (the HOW it executes)

- **pptx engine (default for a .pptx deliverable):** the pptx workflow **html2pptx** to build from
  scratch (exact positioning via HTML), or OOXML/unpack when editing a client template.
- **Google Slides:** a Google Slides automation when the client lives in Google Workspace and wants to
  edit/collaborate.
- **HTML/scrollytelling (web deck, not a file):** a slides framework (reveal.js) or the stack
  (Next/Tailwind) if it's a deck-as-page. Also apply `anti-slop-web` and, if there's a cinematic hero,
  a scroll-world engine.
- **Base discipline:** it inherits ALL of `anti-slop-web` in palette, typography, color, motion and
  credible data. What follows are only the rules SPECIFIC to the deck.

---

# PART A — DECK.md generator (per-presentation source of truth)

Generate a `DECK.md` in the project folder. Single source of truth for the deck's identity and bans.
Every slide is generated against this file.

## A.1 Dials (translate "make it nice" into rules)

Fix 3 values 1-10. Baseline for decks: **DENSITY 3, MOTION 4, VARIANCE 6**. The deck is AIRIER than the
web (one idea per slide), with less motion (the transition must not compete with the speaker) and
medium-high variance (break the single template).

- **DENSITY** (one idea per slide 1 <-> data cockpit 10): in a presented deck, almost always <= 4. >6
  only in a deck-to-read (and there, question whether it isn't a document). Governs the word ceiling
  (A.4).
- **MOTION** (static 1 <-> cinematic build 10): >5 enables per-fragment builds (appearing point by
  point) and continuity transitions. Never vendor transitions (cube, gratuitous morph, page-curl).
  Always respects `prefers-reduced-motion` in HTML.
- **VARIANCE** (one template 1 <-> every slide different 10): >4 BANS the single repeated layout;
  forces rotating among the A.5 archetypes. >7 starts to cost coherence: raise only in editorial/keynote
  decks.

## A.2 Narrative structure (lever #1 of the deck, the one the web doesn't have)

The biggest tell is NOT visual, it's structural: **generic title + list of bullets**. It's killed with
an architecture decision, not a color one.

- **Assertion-evidence (Alley), mandatory:** the slide title is a COMPLETE SENTENCE that asserts the
  point ("Sales fell 18% because of the inventory cut"), not a label ("Sales"). The body is the VISUAL
  EVIDENCE of that sentence (a chart, an image, a big number), not the same sentence chopped into
  bullets.
- **One idea per slide.** If a slide has two assertions, they're two slides.
- **Arc, not stack:** the deck tells something (situation -> tension -> resolution / question ->
  answer -> implication). It's not a dump of sections. The sequence of titles, read alone, must already
  tell the story (the "title-only" test).
- **BAN bullet soup:** lists of bullets as the slide's primary content. A bullet is allowed only when
  the items are GENUINELY parallel and scannable (3-5 max), never as a chopped-up paragraph nor as
  filler.
- **BAN shell slides:** an "Agenda" that only lists what's coming, an empty "Thanks/Questions?", an
  "Introduction" that asserts nothing. The close carries ONE concrete action (A.5).

## A.3 Color, typography, materiality (inherited, with deck nuances)

- **Inherits `anti-slop-web`:** 1 accent (sat < 80%), neutral bases, no purple/neon, never pure `#000`,
  no emojis, no `Inter` in a premium context, hierarchy by weight and color. If there's a client
  `DESIGN.md`, the deck uses THAT palette and typography.
- **Deck scale:** the text reads from 3 meters away. A truly large slide title; a generous minimum body
  (never a 12pt filler). Hierarchy by size HERE if it's legitimate (unlike the web): title >> subtitle
  >> note.
- **AA contrast over the real projection background.** Text over a full-bleed photo only with a solid
  veil/scrim that guarantees contrast; never light text floating over an image with light zones.
- **Icons:** phosphor/radix with consistent stroke, or none. Never emojis as bullets. Never clipart or
  the vendor's default icon set.

## A.4 Content ceiling per slide (hard rule)

- DENSITY <= 4: at most ~1 assertion (title) + 1 evidence element. If the title goes past ~15 words,
  it's two ideas.
- No paragraphs on the presented slide. The detail goes to the SPEAKER NOTES, not the slide. The engines
  support notes: use them.
- Numbers as protagonist: a big number (`font-mono`, high contrast) is worth more than a sentence
  describing it. Organic, real figures (inherited: no 99.9%).

## A.5 Slide archetypes (break the single template)

Define a system of 5-8 archetypes and ROTATE among them. A one-mold deck is the VARIANCE 1 tell. Base
archetypes:

- **Cover:** affirmative title + one real sub-line (not a generic "Presented by"), an own visual anchor.
  No vendor gradient.
- **Section divider:** a color/slide change that marks a chapter; short, it breathes.
- **Assertion-evidence:** title-sentence + 1 chart/image/diagram. The workhorse.
- **Big number / stat:** one dominant number on screen, with its source in a small footer.
- **Quote / testimonial:** a real quote attributed to a real person. No giant decorative quotation
  marks.
- **Comparison:** before/after, A vs B, in two clean zones (not "3 identical cards").
- **Diagram / flow:** made by hand with own boxes and connectors; NEVER SmartArt.
- **Close with action:** ONE concrete next action (what the audience does now), not "Thanks". Real
  contact details if applicable.

## A.6 Charts and tables (data-ink, the deck's technical tell)

- **No chartjunk:** no 3D, shadows, 3D pie, gradients in bars, thick gridlines, legends when you can
  label the series directly.
- **Data palette = the deck's** (sequential/categorical derived from the accent), NOT the default
  rainbow of Excel/Sheets/Chart.js.
- **Direct labeling** on the series/bar; the eye should not jump to a legend.
- **One chart says one thing:** the slide title already says WHAT to see in the chart.
- **Tables:** no per-cell box borders; use `border-t`/dividers, right-align numbers in mono, highlight
  only the row/cell that matters.

## A.7 Motion (under the correct tier)

- Default transition: cut or short fade. Per-fragment builds only to reveal in the order of the
  discourse (the point appears when the speaker says it), not for adornment.
- No vendor transitions (cube, automatic morph, page-curl, "sparkle").
- In an HTML deck: inherit A.7 from `anti-slop-web` (only `transform`/`opacity`,
  `prefers-reduced-motion`, lightest tier).

## A.8 Anti-patterns (the AI tells of the deck — codify as "NEVER" in the DECK.md)

No title + 4 bullets as a mold. No bullet soup. No same slide repeated. No blue-gradient cover with a
giant centered title. No empty "Agenda"/"Thanks"/"Questions?". No emoji bullets. No SmartArt or clipart.
No 3D charts or rainbow palette. No generic stock photo with illegible text on top. No paragraphs on the
slide (they go to notes). No default `Inter`/Calibri/Arial. No fake round numbers. No AI copy clichés
("Elevate", "Seamless", "Unlock", "Next-Gen", "In today's world"). No untransformed vendor default
template. No "Team" slide with stock avatars and "John Doe".

## A.9 Signature element (the only AFFIRMATIVE rule — mandatory)

Same as on the web: passing all the bans keeps the deck from looking generated, but doesn't make it
memorable. **Each deck declares ONE signature element**: the resource the presentation is remembered by.
Just one. Two signatures = none.

Criteria (all three): **memorable** (described from memory a week later), **own** (born from the
content/business, not from a catalog of effects) and **sustained** (appears coherently throughout the
deck, not a firework on the cover).

It can live in any layer:
- **Data:** a real business figure presented like no one else in the sector presents it (the best kind:
  it can't be copied without the business).
- **Visual system:** a slide treatment, a graphic motif or an own grid that threads the whole deck.
- **Typography:** a display with character used structurally in every divider.
- **Sequence:** a narrative device that returns (a counter, a map that completes, a "before" that
  resolves slide by slide).

Guard: it's declared in the `DECK.md` BEFORE building and verified in the pre-flight. If it can't be
named in one sentence, it doesn't exist.

## A.10 Output template (DECK.md)

```markdown
# Deck: [Title] — Client [X] — [purpose: pitch/proposal/report]

## 0. Dials
DENSITY: n | MOTION: n | VARIANCE: n   (baseline deck 3/4/6)

## 1. Format and engine
Aspect: 16:9 | Engine: pptx (html2pptx) / Google Slides / HTML(reveal)
Inherits brand from: [client DESIGN.md | new identity declared below]

## 2. Narrative arc (title-only test)
[The sequence of title-sentences, read alone, tells the story. List the titles.]

## 3. Signature element (mandatory, only one)
**[Name in one sentence]** — [what it is, which layer it lives in, why it's born from this content.]
Sustained in: [where it reappears throughout the deck].

## 4. Palette and typography
- Accent (#XXXXXX) + neutrals | Display: [font] | Body: [font] | Mono: [font]
- Data palette derived from the accent (not rainbow)

## 5. Archetype system
[The 5-8 archetypes to be used and when; the rotation rule]

## 6. Charts
[Type by data, direct labeling, no chartjunk, data palette]

## 7. Anti-patterns (BANNED)
[List from A.8 adapted to this deck]
```

---

# PART B — Production directives (by engine)

Rules when generating the real deck. Choose the engine by the requested deliverable.

1. **pptx from scratch -> html2pptx.** Lay out each slide in HTML with exact positioning and convert.
   Declare the design approach BEFORE coding (the workflow itself asks for it). 16:9, safe margins,
   content inside the usable area.
2. **pptx over a client template -> OOXML/unpack.** Read `ppt/theme/theme1.xml` (colors/fonts) and
   respect the brand; never a foreign theme on top. Edit the XML, don't rebuild.
3. **Google Slides -> a Google Slides automation.** When the client collaborates in Workspace. Same
   A.2-A.9 rules; make sure the font exists in Google Fonts.
4. **HTML/reveal -> a slides framework + `anti-slop-web`.** Deck-as-page or to project from a browser.
   Only `transform`/`opacity`, `prefers-reduced-motion`.
5. **Speaker notes ALWAYS:** the detail that doesn't fit on the slide goes to speaker notes, not the
   slide. All three engines support it.
6. **Verify fonts/deps before using** (inherited): if the font isn't embedded or available in the
   engine, it falls back to the system one and breaks the brand. Confirm availability.
7. **Credible data** (inherited): organic figures, real names, sources cited in the footer.
8. **Re-tokenization:** if a client `DESIGN.md` exists, the deck uses that palette, typography and
   signature element in deck-key. The client must not be able to trace their deck to a template or a
   recognizable vendor default.

---

# PART C — Pre-flight (quality gate before delivery)

Any failure = not shippable until fixed.

- [ ] **Title-only test:** read in a row, the title-sentences tell the story (A.2).
- [ ] Zero title + bullets as a mold; zero bullet soup; one idea per slide.
- [ ] Zero shell slides (empty Agenda, Thanks/Questions, Intro without an assertion).
- [ ] **Signature element (A.9) present, unique and sustained.** Name it in one sentence.
- [ ] VARIANCE met: it rotates among archetypes, there's no repeated template.
- [ ] Content ceiling per slide respected; the detail is in speaker notes.
- [ ] Charts without chartjunk, with the deck's data palette and direct labeling (A.6).
- [ ] AA contrast over the real background; text over a photo with a scrim; never illegible.
- [ ] Zero AI tells from A.8 (cover, icons, SmartArt, copy, stock, numbers).
- [ ] Close with ONE concrete action, not "Thanks".
- [ ] Everything re-tokenized to the client's brand (not the vendor default).

## Limitations

- It gives form discipline, it does not guarantee the argument convinces: the content rules.
- One idea per slide can raise the slide count; that's fine, a dense-to-read deck is not a good
  deck-to-present. If the deliverable is to be READ, it is a document.
- The defaults (archetypes, tiers) are 2026; check against the project's brand and accessibility before
  fixing them.
