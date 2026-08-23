# Anti-Slop Design Skills

**Portable design-discipline skills that stop AI-generated work from looking like AI made it.**

"AI slop" is the generic look that gives away machine-made work: the Inter font, the neon-purple
gradient, three identical cards in a row, "Elevate your workflow", a chart in Excel's rainbow
palette, a slide that's just a title and four bullets, a document opening with "In today's
fast-paced world...". The output *works*. It just screams *template*.

These skills fix that. They are model-agnostic instruction sets that force premium, deterministic
design decisions **before** generation and verify them **after** — across three media:

| Skill | Medium | What it kills |
|---|---|---|
| [`anti-slop-web`](skills-en/anti-slop-web/SKILL.md) | Web UI / landing pages / apps | AI font, neon glow, identical cards, centered-hero cliché, fake round numbers, filler copy |
| [`anti-slop-decks`](skills-en/anti-slop-decks/SKILL.md) | Slide decks (PPTX, Google Slides, HTML/reveal) | Title + 4 bullets, bullet soup, one repeated layout, rainbow charts, empty "Thanks / Questions?" slide |
| [`anti-slop-docs`](skills-en/anti-slop-docs/SKILL.md) | Documents (DOCX, Google Docs, PDF) | Essay-that-repeats-the-prompt, bold-bombing, "Furthermore/Moreover", bullets for everything, Calibri 11 |

They work with **any LLM or coding agent** — Claude Code, Cursor, Windsurf, Copilot, or a raw
system prompt. See [INSTALL.md](INSTALL.md).

> **Languages.** English skills live in [`skills-en/`](skills-en/) and are the primary versions. The
> original Spanish skills (`factory-anti-slop*`, the canonical source) live in [`skills/`](skills/).
> Both are equivalent; use whichever your team reads best.

---

## The method: 5 bias-correction levers + one affirmative rule

Anti-slop is not a theme or a component library. It is **bias correction**: a set of levers that
counteract the defaults an image/text/code model reaches for.

1. **Dials, not adjectives.** "Make it nice" becomes three numbers 1–10 — VARIANCE, MOTION,
   DENSITY (web); DENSITY, MOTION, VARIANCE (decks); FORMALITY, DENSITY, ORNAMENT (docs). The dials
   translate into concrete rules (e.g. VARIANCE > 4 bans the centered hero).
2. **Explicit bans (the "AI tells").** Every skill codifies a list of `NEVER` — the specific tics
   that mark generated work — so the model can't fall back on them.
3. **Mandatory states / structure.** Web: loading / empty / error states are required, not
   optional. Decks: assertion-evidence titles, not label + bullets. Docs: BLUF / pyramid, thesis
   first.
4. **Credible data.** No "John Doe", no `99.99%`. Real names, organic numbers, cited sources.
5. **Performance / production guardrails.** Animate only `transform`/`opacity`, respect
   `prefers-reduced-motion`, put detail in speaker notes, use real type styles.

**The one affirmative rule — the Signature Element.** Passing every ban makes work that is correct
but forgettable. Absence of tells is not presence of character. So each project/deck/document
declares **exactly one** signature element: the thing it is remembered by, that a viewer can
describe from memory a week later, that is born from the actual business (not a catalog of
effects), and that is sustained throughout. One signature. Two signatures = none.

---

## Quick start

```bash
git clone https://github.com/jhuse25/anti-slop-design-skills.git
```

Then point your agent at the skill for the medium you're producing. Full per-tool instructions
(Claude Code, Cursor/Windsurf, generic LLM, subagents) are in [INSTALL.md](INSTALL.md).

The short version: a skill is a single `SKILL.md`. Load its contents into the model's context
before you generate, generate against **Part A** (build a `DESIGN.md` / `DECK.md` / `DOC.md`
source-of-truth), follow **Part B** while producing, and gate the result on the **Part C**
pre-flight checklist before you ship.

---

## What's inside each skill

Every skill follows the same three-part shape:

- **Part A — Generator.** Produces a per-project source-of-truth (`DESIGN.md`, `DECK.md`, or
  `DOC.md`): dials, palette/typography bans, component/structure rules, and the declared signature
  element. You generate against this file, not against vibes.
- **Part B — Production directives.** The rules applied while writing the actual code / slides /
  prose, wired to concrete engines (Next + Tailwind + shadcn for web; PPTX / Google Slides / reveal
  for decks; DOCX / Google Docs / PDF for docs).
- **Part C — Pre-flight.** A checklist run before shipping. Any failure = not shippable until fixed.
  This is where the signature element and every ban get verified.

---

## Origin & scope

These are the **factory-owned** anti-slop skills of a freelance web/design practice — a clean-room
rewrite of the anti-slop *discipline* (reverse-engineered from the taste-skill / Stitch lineage),
rebuilt with zero third-party dependencies, zero MCP, and no external service or vendor ceiling.

The skills occasionally reference the practice's internal companion docs (e.g.
`design-resources.md`, an internal `WORKFLOW`, quality gates). Those internal files are **not**
included and are not needed: the design discipline in each `SKILL.md` is self-contained. Treat those
references as "wire this into your own stack's equivalent."

## License

MIT — see [LICENSE](LICENSE). Use them, fork them, adapt them to your stack.
