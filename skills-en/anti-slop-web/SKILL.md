---
name: anti-slop-web
description: "Use when building or reviewing any web UI so it does NOT look AI-generated. Bias-correction engine (AI-tell bans, variance/motion/density dials, mandatory states, performance guardrails) + per-project DESIGN.md generator. Wired to a Next/Tailwind/shadcn/react-bits stack, with no third-party dependencies and no MCP."
category: frontend
risk: safe
source: factory-owned
origin_note: "English translation of factory-anti-slop. Clean-room rewrite of the anti-slop approach reverse-engineered from google-labs-code/stitch-skills (which itself wraps Leonxlnx/taste-skill). Stitch, the Stitch MCP, the Google account and its 350-gen/month ceiling were all dropped. Only the design discipline was kept, rewritten to our stack and our gates."
date_added: "2026-08-23"
tags: [frontend, design, ui, anti-slop, design-system]
tools: [claude]
---

# Anti-Slop Web — so no deliverable looks AI-generated

Single goal: **eliminate the "AI tells"** that give away a generated UI. The problem with
vibecoding is not that it doesn't work, it's that it looks generic (Inter font, neon purple,
3 identical cards, "Elevate your workflow", John Doe). This skill forces deterministic, premium
decisions BEFORE generating, and verifies them at the end.

It is not any vendor's magic: it's 5 bias-correction levers, all native to our stack, zero MCP and
zero external service.

## When to use it

- At the start of the design phase for any web project: generate the client's `DESIGN.md` (Part A)
  before writing components.
- When building or refactoring any screen/section: apply the directives (Part B) as generation rules.
- At the quality/a11y gate before commit: run the pre-flight (Part C).

## When NOT to use it

- It does not replace the client's design system. The `DESIGN.md` it generates is re-tokenized to the
  CLIENT's palette/typography with a design-system tool. This skill gives the DISCIPLINE (what to ban,
  what to force); the client gives the BRAND.
- It does not replace the gates. It complements the a11y gate, the security/code review before commit,
  and the tech-requirements manifest.

## Integration with the stack (the HOW it executes)

This skill assumes and respects what is already sanctioned in `design-resources.md`:

- **Animation by tiers (the lightest that achieves the effect):** `tw-animate-css` (default, 0 JS)
  -> native scroll-reveal (`animation-timeline: view()`) -> `framer-motion` -> `gsap-scrolltrigger`
  -> `react-bits` (per-project) -> `three`/`@react-three/fiber`. Do not add a library that duplicates
  a tier.
- **Components:** customized shadcn/ui (never default) + react-bits for occasional motion (MIT +
  Commons Clause rule: an ingredient, not a product).
- **Icons:** `@phosphor-icons/react` or `@radix-ui/react-icons`. Never emojis. Never the "egg" SVG or
  the generic user-icon as an avatar.
- **Token extraction/audit:** a token grader (`grade <url>`) and a premium-web-design reference.
- **Mandatory re-tokenization:** every output is carried to the client's brand. The client must never
  be able to trace their site back to a template or a recognizable default.

---

# PART A — DESIGN.md generator (per-project source of truth)

Generate a `DESIGN.md` at the project root. It is the single source of truth for the visual identity
and the bans. Every component is generated against this file.

## A.1 Dials (translate "make it nice" into rules)

Fix 3 values 1-10. Baseline: **VARIANCE 7, MOTION 5, DENSITY 4** (more conservative than the original
8/6/4: we prioritize conversion and a11y over showing off). Adjust to the client's brief, not the
other way around.

- **VARIANCE** (symmetry 1 <-> artistic chaos 10): controls layout. >4 bans centered heroes (forces
  split/asymmetric).
- **MOTION** (static 1 <-> cinematic choreography 10): >5 enables perpetual micro-interactions and
  spring physics. Always under `prefers-reduced-motion`.
- **DENSITY** (airy gallery 1 <-> data cockpit 10): >7 bans generic cards (use `border-t`/`divide-y`/
  negative space) and forces `font-mono` on numbers.

## A.2 Palette (color bans)

Each color: **Descriptive name + Hex + Functional role**.

- At most 1 accent. Saturation < 80%.
- BAN "AI Purple/Blue neon": no purple glows, no neon gradients.
- Absolute neutral bases (Zinc/Slate) + a single high-contrast accent (Emerald, Electric Blue, Deep
  Rose, etc.). One single palette; do not fluctuate warm/cool.
- Never pure `#000000`: use off-black / Zinc-950 / charcoal.

## A.3 Typography (font bans)

- Display: track-tight, controlled scale; hierarchy by weight and color, not by giant size. No H1s that
  "shout".
- Body: relaxed leading, max 65ch.
- BAN `Inter` for premium/creative contexts. Force character: `Geist`, `Outfit`, `Cabinet Grotesk`,
  `Satoshi`.
- Serif: forbidden in dashboards/software UI. If it's editorial and needed, only modern distinctive
  serifs (`Fraunces`, `Instrument Serif`, `Editorial New`).
- Dashboard: only sans pairs (`Geist` + `Geist Mono`, or `Satoshi` + `JetBrains Mono`).
- DENSITY > 7: all numbers in monospace.

## A.4 Components (states and materiality)

- Buttons: tactile feedback on `:active` (`-translate-y-[1px]` or `scale-[0.98]`). No external glow.
  No custom cursors.
- Cards: only when elevation communicates hierarchy; tinted shadow to the background. At high density,
  replace with `border-t` dividers or negative space.
- Inputs: label ABOVE, optional helper in markup, error BELOW. `gap-2`. Focus ring in the accent. No
  floating labels.
- Loaders: skeleton with the real dimensions of the layout. Never a generic circular spinner.
- Empty states: a composition that indicates how to populate the data, not "No data".
- Error states: clear inline reporting.

## A.5 Layout

- No overlapping elements: each one in its clean zone. No absolute stacking.
- VARIANCE > 4: centered hero BANNED -> split 50/50, left-aligned + asset, or asymmetric whitespace.
- BAN "3 identical cards in a row": use a zig-zag 2-column, an asymmetric grid, or horizontal scroll.
- CSS Grid over flex-math (`w-[calc(33%-1rem)]` forbidden). Contain with `max-w-[1400px] mx-auto` or
  `max-w-7xl`.
- Full-height: `min-h-[100dvh]`, NEVER `h-screen` (catastrophic jump in iOS Safari).

## A.6 Responsive (non-negotiable)

- Mobile-first collapse < 768px: everything multi-column collapses to a single column. Zero horizontal
  scroll (critical failure).
- Headlines with `clamp()`. Body min `1rem`. Tap targets min 44px.
- Proportional section gaps: `clamp(3rem, 8vw, 6rem)`.

## A.7 Motion (under the correct tier)

- Choose the lightest tier from `design-resources.md`. Spring physics by default when framer applies
  (`type:"spring", stiffness:100, damping:20`); no linear easing.
- Animate ONLY `transform` and `opacity`. Never `top/left/width/height`. Grain/noise only in
  pseudo-elements `fixed pointer-events-none`.
- Cascading (staggered) reveals, do not mount lists all at once. Everything wrapped in
  `prefers-reduced-motion: no-preference` with content visible by default.

## A.8 Anti-patterns (the AI tells — codify as "NEVER" in the DESIGN.md)

No emojis. No `Inter`. No generic serif. No `#000`. No glows/neon. No oversaturated accents. No text
gradient on large headers. No custom cursors. No overlaps. No 3 identical cards. No generic names
("John Doe", "Acme", "Nexus"). No fake round numbers (`99.99%`, `50%`) -> organic data (`47.2%`,
`+57 312 847 1928`). No AI copy clichés ("Elevate", "Seamless", "Unleash", "Next-Gen") -> concrete
verbs. No broken Unsplash -> `picsum.photos/seed/<str>/800/600` or SVG avatars. No filler ("Scroll to
explore", bouncing chevrons).

## A.9 Signature element (the only AFFIRMATIVE rule — mandatory)

Everything above is prohibition: it prevents the UI from looking generated. But a page can pass ALL the
bans and still be forgettable. Absence of tells != presence of character.

**Each project declares ONE signature element**: the thing the page is remembered by, and by which a
visitor describes it without saying "a landing page". Just one. Two signatures = none.

Criteria (all three, or it isn't a signature):
- **Memorable:** the visitor can describe it from memory a week later.
- **Own:** it is born from the client's brand/business, not from a catalog of effects. A
  `spotlight-border` added because it was on the list is NOT a signature; it's decoration.
- **Sustained:** it appears coherently (not a firework in the hero and nothing else).

It can live in any layer — it doesn't have to be motion:
- **Motion/scene:** scroll-scrub hero (a scroll-world engine), kinetic type, physical reveal.
- **Materiality:** an own photo treatment, grain/print, an anomalous border or radius.
- **Typography:** a display with character used structurally, not decoratively.
- **Data/content:** a real piece of business information presented like no one else in the sector
  presents it (the best kind of signature: it can't be copied without the business).
- **Interaction:** a unique gesture that does something useful, not a trick.

Guard: the signature is declared BEFORE building (it goes in the `DESIGN.md`) and is verified in the
pre-flight. If it can't be named in one sentence, it doesn't exist. If it contradicts the brief (a
product that asks for sobriety), the signature is that sobriety executed with rigor — state it
explicitly.

## A.10 Output template (DESIGN.md)

```markdown
# Design System: [Project] — Client [X]

## 0. Dials
VARIANCE: n | MOTION: n | DENSITY: n   (baseline 7/5/4)

## 1. Atmosphere
[Mood, density, variance and motion in evocative but precise language.]

## 1b. Signature element (mandatory, only one)
**[Name in one sentence]** — [what it is, which layer it lives in (motion/materiality/typography/
data/interaction), and WHY it's born from this business and not a catalog of effects.]
Sustained in: [where it appears throughout the site].

## 2. Palette and roles
- **[Name]** (#XXXXXX) — [role]   (max 1 accent, sat < 80%, no neon, no #000)

## 3. Typography
- Display: [font] — track-tight, hierarchy by weight
- Body: [font] — relaxed leading, 65ch
- Mono: [font] — numbers/metadata
- Banned: Inter (premium), serif in dashboards

## 4. Components
[Buttons / cards / inputs / loaders / empty / error — shape, shadow, states]

## 5. Layout
[Grid-first, asymmetric splits, collapse < 768px, max-width, min-h-[100dvh]]

## 6. Motion
[Chosen tier, spring, stagger, prefers-reduced-motion, transform/opacity only]

## 7. Anti-patterns (BANNED)
[Explicit list from A.8, adapted to the client]
```

---

# PART B — Engineering directives (bias correction while generating code)

Rules when writing real components. They complement a design-vocabulary reference (the HOW of Tailwind)
and a product-type UX reference (the WHAT by product type).

1. **Verify dependencies [mandatory]:** before importing any lib (`framer-motion`, icons, etc.) check
   `package.json`. If it's missing, emit the install command. Never assume it exists. Respect the
   TAILWIND VERSION LOCK (no v4 syntax in a v3 project; in v4 use `@tailwindcss/postcss`, not the old
   plugin).
2. **RSC by default, interactivity isolated:** Server Components for static layout. All
   animation/global state lives in a leaf Client Component with `'use client'` at the top. Global state
   only to avoid deep prop-drilling, not arbitrarily.
3. **Deterministic typography:** display `text-4xl md:text-6xl tracking-tighter leading-none`; body
   `text-base leading-relaxed max-w-[65ch]` in a secondary color.
4. **Performance:** animate only `transform`/`opacity`; `will-change` in moderation; z-index only for
   systemic contexts (sticky navbars, modals, overlays), not `z-50` spam. Perpetual animations
   memoized (`React.memo`) and isolated in their own microscopic Client Component; never re-render the
   parent.
5. **Credible data (the anti-"Jane Doe" effect):** realistic, contextual names, credible avatars
   (stable placeholder photo or own styling), organic numbers.
6. **External resources:** shadcn/ui ALWAYS customized (radii, colors, shadows); `picsum.photos` or SVG
   instead of Unsplash; phosphor/radix icons with a consistent global `strokeWidth` (1.5 or 2.0).
7. **Creative arsenal (avoid the generic default):** when the brief asks for character, pull from
   premium patterns — asymmetric hero with image fade, bento 2.0, magnetic button, split-screen scroll,
   kinetic type, spotlight-border card, sticky scroll stack. Hard rule: never mix GSAP/Three with
   framer in the same component tree; framer for UI/bento, GSAP/Three isolated for scrollytelling/canvas
   with strict cleanup in `useEffect`.

---

# PART C — Pre-flight (hooks into the quality/a11y gate before commit)

Before calling a UI ready, verify. Any failure = not shippable until fixed.

- [ ] Zero AI tells from A.8 (font, color, layout, copy, data, images).
- [ ] **Signature element (A.9) present, unique and sustained.** Name it in one sentence without
      looking at the code. If it doesn't come out, or if two come out, not shippable: the UI is correct
      but forgettable.
- [ ] Mobile collapse guaranteed (`w-full px-4`, `max-w-7xl mx-auto`); zero horizontal scroll.
- [ ] Full-height with `min-h-[100dvh]`, not `h-screen`.
- [ ] Loading / empty / error states present.
- [ ] Animations under `prefers-reduced-motion`, content visible by default, only `transform`/`opacity`,
      and in the lightest possible tier.
- [ ] Animation `useEffect` with cleanup; perpetual ones isolated and memoized.
- [ ] Everything re-tokenized to the CLIENT's brand (not the shadcn/react-bits default).
- [ ] Source/license of any template or component recorded in the feature's spec / ADR.

## Limitations

- It gives design discipline, it does not guarantee conversion: the client's brief and content rule.
  "Premium" misapplied to a product that asks for sobriety is also a tell.
- The values (fonts, patterns) are 2026 defaults; check against the project's brand and a11y before
  fixing them.
