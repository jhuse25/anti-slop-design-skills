---
name: anti-slop-docs
description: "Use when writing or reviewing any document (docx, Google Docs, PDF, report, proposal, memo) so it does NOT read or look AI-generated. Bias-correction engine for documents: kills the ChatGPT-essay shape with BLUF/pyramid structure, prunes bold-bombing and connector clichés, sets prose-vs-list discipline, defines real editorial typography, requires a signature element, and generates a per-project DOC.md. Wired to document engines (docx docx-js/OOXML, google-docs, pdf)."
category: design
risk: safe
source: factory-owned
origin_note: "English translation of factory-anti-slop-docs. Extension of anti-slop-web to the document medium. It covers the two layers AI gives away: the STRUCTURE/VOICE (an intro that repeats the prompt, bold everywhere, 'Furthermore', bullets for everything, a conclusion that summarizes) and the EDITORIAL DESIGN (default Calibri 11, box-border tables, zero hierarchy). No MCP; it produces with already-sanctioned engines."
date_added: "2026-08-23"
tags: [design, documents, docx, google-docs, writing, anti-slop, design-system]
tools: [claude]
---

# Anti-Slop Docs — so no document reads or looks AI-generated

Double goal: **eliminate the "AI tells" of the generated document** in its TWO layers. An AI-made
document gives itself away by how it's WRITTEN (an intro that restates the question, everything in
**bold**, "Furthermore/Moreover", bullets for everything, an "In conclusion" that summarizes what was
said) and by how it LOOKS (Calibri 11 single-column, titles without hierarchy, box-border tables, zero
air). This skill forces deterministic structure, voice and editorial design BEFORE writing, and verifies
them at the end.

Same philosophy as `anti-slop-web`: bias correction + signature element, here on the word and the page.
Zero MCP, zero external service.

## When to use it

- At the start of any document (proposal, report, memo, one-pager, whitepaper, draft-contract, case
  study): generate the `DOC.md` (Part A) before writing.
- When writing or refactoring sections: apply the voice directives (Part B1) and the editorial-design
  ones (Part B2).
- At the quality gate before delivery: run the pre-flight (Part C).

## When NOT to use it

- It does not replace substance. A well-laid-out document with no real content is still empty. This skill
  gives form and voice that don't get in the message's way.
- It is not for text that is PRESENTED (lots of titles, little prose, projected): that's a deck, use
  `anti-slop-decks`.
- Legal/regulated documents: the anti-slop VOICE applies, but the structure is dictated by the
  law/legal template; don't impose BLUF on a contract. Coordinate with the corresponding legal
  skill/agent.

## Two style rules by whose text it is

- **Own text (internal memos, STATUS, notes):** respects the author's formatting rules (no em-dashes,
  straight quotes, no decorative unicode, concise).
- **Client text / public deliverable:** applies the anti-slop voice (Part B1). The author's em-dash ban
  is a preference for THEIR output; in a client deliverable the real rule is "no ABUSE of the em-dash as
  an AI crutch", not an absolute zero.

## Integration with the stack (the HOW it executes)

- **docx from scratch -> docx-js.** Build the .docx with real styles.
- **docx over a template / editing someone else's -> redlining/OOXML.** For legal/business documents use
  the redlining workflow (tracked changes).
- **Google Docs -> a Google Docs automation** when the client collaborates in Workspace.
- **Final PDF -> a PDF engine** for the read-only deliverable.
- **Voice (text layer):** lean on avoid-ai-writing, humanizer, proofreading or beautiful-prose helpers
  as the "how" of the writing; this skill gives the discipline (what to prune, what to force).
- **Base discipline:** it inherits from `anti-slop-web` the palette, the emoji ban, credible data and
  re-tokenization to the client's brand.

---

# PART A — DOC.md generator (per-document source of truth)

Generate a `DOC.md` in the project folder. Single source of truth for the document's structure, voice
and design.

## A.1 Dials (translate "make it look professional" into rules)

Fix 3 values 1-10. Baseline for docs: **FORMALITY 6, DENSITY 5, ORNAMENT 2**.

- **FORMALITY** (conversational 1 <-> institutional 10): governs the voice. An internal memo lives at 4;
  a regulatory whitepaper at 8. Don't confuse formal with stiff.
- **DENSITY** (airy one-pager 1 <-> dense technical report 10): governs how much prose per page and how
  many figures. >7 forces an executive summary and navigation (index, headers).
- **ORNAMENT** (sober editorial 1 <-> magazine with resources 10): almost always <= 3 in a business
  document. High ORNAMENT without justification is a tell (Canva template).

## A.2 Structure (lever #1 of the document)

The biggest tell is the **model-essay shape**: an intro that reformulates the assignment, N sections with
a bold lead-in, a "Conclusion" that repeats. It's killed with architecture.

- **BLUF / pyramid (Minto), by default:** the conclusion and the recommendation GO FIRST. The busy
  reader understands the what and the "so what" in the first paragraph; the detail supports afterward.
  You don't make the thesis wait until the end.
- **BAN intro-that-repeats-the-prompt:** no "In today's world...", "This document aims to...". First
  sentence = the most important assertion.
- **BAN conclusion-summary:** the close brings an implication or a next action, doesn't repackage what
  was already said.
- **Titles that inform:** a title says the section's point ("The migration recovers its cost in 7
  months"), not a label ("Cost analysis"). Sentence case, not Title Case everywhere, not ALL CAPS.
- **Each section earns its place:** if a section doesn't change the reader's decision, it's cut.

## A.3 Voice (anti-slop writing) — the tell that is READ

- **BAN bold-bombing:** bold only for real, scarce signaling (a key term the first time, a critical
  figure). If half a page is bold, nothing is bold.
- **BAN AI connector clichés:** "Furthermore", "Moreover", "Additionally", "It is important to note",
  "In today's fast-paced world", "Delve", "Leverage", "Robust", "Seamless", "Elevate". Concrete
  subject-verb-object sentences.
- **Prose as default, list as exception (A.4).**
- **Concrete over vague:** real names, figures, dates and examples. Zero filler ("several", "diverse
  benefits", "numerous advantages") without the data behind it.
- **Varied sentence rhythm:** not every sentence the same length and mold. Syntactic monotony is a tell.
- **No em-dash as a crutch** (abuse), no emojis, no decorative unicode. Quotes and dashes consistent with
  the document's config.

## A.4 Prose vs list (discipline, the structural tell)

- **Prose is the default.** An argument, an explanation or a narrative go in paragraphs, not bullets. AI
  chops everything into lists because it's easy; it reads like notes.
- **The list earns its place** only when the items are genuinely parallel and scannable (steps,
  requirements, criteria). 3-7 items; if it's 12, it's a table or two groups.
- **BAN single-line bullets chained as a chopped-up paragraph.** If the bullets form a running sentence,
  it was a paragraph.
- **Lists parallel in form:** all items the same grammatical structure (all start with a verb, or all
  with a noun). Mixing is a tell.

## A.5 Editorial design (the tell that is SEEN)

- **Real typography, not default.** A serif/sans pair with character (inherit from the client's
  `DESIGN.md` if it exists). BAN Calibri 11 / Times New Roman 12 without a decision. Body with generous
  leading (1.4-1.5), line measure 60-75 characters (not full page width).
- **Hierarchy by scale AND weight, consistent.** H1/H2/H3 with clear jumps and top spacing greater than
  bottom (the title belongs to the text that follows). No hierarchy by underline or by ALL CAPS.
- **Margins and air:** generous margins; text glued to the edge is a default-template tell. Line spacing
  and paragraph spacing that breathe.
- **Designed tables and figures:** no per-cell box borders; use horizontal rules (`border-t`) and
  alignment (numbers to the right, in mono if they're data). Every figure with a number, an affirmative
  title and a source. Never a pixelated screenshot.
- **Cover/header with the client's brand,** not the vendor's default cover. Footer with pagination and a
  discreet metadata line.
- **No emojis, no clipart, no decorative bullet icons** (inherited).

## A.6 Data, citations and credibility (inherited + doc)

- Organic, real figures (no 99.9% filler). Every factual assertion with its source; no inventing
  quotes or numbers. Contextual names and examples, not "Acme"/"John Doe".

## A.7 Anti-patterns (the AI tells of the document — codify as "NEVER" in the DOC.md)

No intro that reformulates the assignment. No "In conclusion" that summarizes. No bold-bombing. No
"Furthermore/Moreover/It is important to note". No bullets for everything. No chopped-up bullet-paragraph.
No Title Case or ALL CAPS in headers. No default Calibri/Times. No box-border tables. No emojis or
clipart. No vague filler without data. No sentences all the same length. No AI copy clichés. No fake round
numbers. No vendor default cover.

## A.8 Signature element (the only AFFIRMATIVE rule — mandatory)

Passing all the bans makes a document that is correct but forgettable. **Each document declares ONE
signature element**: the resource it's remembered by. Just one.

Criteria (all three): **memorable**, **own** (born from the content/business, not from a template) and
**sustained** (coherent throughout the document). It can live in:

- **Data/structure:** an own way of opening every document for the client (a board of key figures at the
  top, a "state in one sentence") that no one in the sector uses.
- **Typographic system:** a display with character in the headers, a recurring margin note, an own
  callout treatment.
- **Voice:** a radical clarity (short sentences, zero jargon) sustained as a house mark.
- **Figure:** an own type of chart or diagram that repeats and becomes recognizable.

Guard: it's declared in the `DOC.md` BEFORE writing and verified in the pre-flight. If it can't be named
in one sentence, it doesn't exist.

## A.9 Output template (DOC.md)

```markdown
# Doc: [Title] — Client [X] — [type: proposal/report/memo/whitepaper]

## 0. Dials
FORMALITY: n | DENSITY: n | ORNAMENT: n   (baseline doc 6/5/2)

## 1. Format and engine
Deliverable: docx / Google Docs / PDF | Engine: docx-js / google-docs / pdf
Inherits brand from: [client DESIGN.md | identity declared below]
Text: [own (author rules) | client (anti-slop voice)]

## 2. Structure (BLUF)
[The thesis/recommendation in one sentence (goes first). Then the skeleton of sections,
each with its title-that-informs. Mark whether it has an executive summary and index.]

## 3. Signature element (mandatory, only one)
**[Name in one sentence]** — [what it is, which layer it lives in, why it's born from this content.]
Sustained in: [where it reappears].

## 4. Voice
FORMALITY n; prose by default; connector/bold bans; list only for [cases].

## 5. Typography and layout
Display: [font] | Body: [font] serif/sans | Mono: [data]
Measure 60-75ch, leading 1.4-1.5, generous margins, tables with H rules.

## 6. Figures and data
[Figure type, numbering, cited source, palette derived from the accent]

## 7. Anti-patterns (BANNED)
[List from A.7 adapted to this document]
```

---

# PART B — Production directives

## B1. Voice (when writing)

1. First sentence = the most important assertion (BLUF). Never windup.
2. Prose by default; list only if the items are parallel and scannable.
3. Bold rare and deliberate; zero bold-bombing.
4. Prune cliché connectors and vague filler; every sentence contributes or is deleted.
5. Vary sentence length and mold. Reading aloud catches the monotony.
6. Writing support: avoid-ai-writing / humanizer / proofreading helpers as the "how"; this skill fixes
   the "what".

## B2. Layout (when building the file)

1. **docx from scratch -> docx-js:** define real STYLES (heading 1/2/3, body, caption, quote) once and
   apply them; don't hand-format each paragraph. Font, leading, measure and margins per the `DOC.md`.
2. **docx editing someone else's or legal/business -> redlining:** tracked changes; don't rebuild the
   client's document, propose changes.
3. **Google Docs -> a Google Docs automation:** native paragraph styles; a font available in Google
   Fonts.
4. **PDF -> a PDF engine** for the final read-only deliverable.
5. **Verify the font is available** before fixing it (inherited): if it isn't, it falls back to default
   and breaks the brand.
6. **Re-tokenization:** if a client `DESIGN.md` exists, inherit its typography, accent and signature
   element in document-key. The client must not be able to trace their doc to a template.

---

# PART C — Pre-flight (quality gate before delivery)

Any failure = not shippable until fixed.

- [ ] **BLUF:** the thesis/recommendation is in the first paragraph, not at the end (A.2).
- [ ] No intro-that-repeats-the-assignment; no conclusion-summary.
- [ ] Titles that inform, in sentence case (no Title Case/ALL CAPS everywhere).
- [ ] Prose by default; lists only where they earn their place and are parallel (A.4).
- [ ] No bold-bombing; bold scarce and deliberate (A.3).
- [ ] No AI connector clichés or vague filler without data.
- [ ] Varied sentence rhythm (read a random paragraph aloud).
- [ ] Real typography (not default Calibri/Times), measure 60-75ch, generous leading (A.5).
- [ ] Consistent header hierarchy; margins and air; tables with H rules, not boxes.
- [ ] Figures numbered with an affirmative title and a source; organic, cited data.
- [ ] **Signature element (A.8) present, unique and sustained.** Name it in one sentence.
- [ ] No emojis/clipart; cover with the client's brand, not the vendor default.
- [ ] Own text respects the author's rules; client text passes the anti-slop voice.

## Limitations

- It gives structure, voice and layout; it does not guarantee the argument is correct: substance rules.
- In legal/regulated documents the structure is set by the law; apply only the voice and layout layer
  that doesn't contradict the legal requirement.
- The defaults (dials, typography) are 2026; check against the project's brand and accessibility before
  fixing them.
