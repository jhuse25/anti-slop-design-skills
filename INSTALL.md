# Install & use — for any model or agent

A skill here is a single self-contained `SKILL.md` file. "Installing" it means making sure the model
reads that file into its context **before** it generates, and then applying the file's three parts
(A: build the source-of-truth, B: produce against it, C: pre-flight before shipping).

There is nothing to compile and no runtime. Below are the paths for the common tools; the last
section is the universal fallback that works with any LLM.

---

## Claude Code

Claude Code auto-discovers skills placed in a `skills/` directory under `.claude/`.

Use `skills-en/` for the English versions (or `skills/` for the Spanish originals).

**Project scope** (this repo's skills available inside one project):

```bash
mkdir -p .claude/skills
cp -r anti-slop-design-skills/skills-en/* .claude/skills/
```

**User scope** (available in every project on your machine):

```bash
# macOS / Linux
cp -r anti-slop-design-skills/skills-en/* ~/.claude/skills/

# Windows (PowerShell)
Copy-Item -Recurse anti-slop-design-skills\skills-en\* $HOME\.claude\skills\
```

Then invoke by name, e.g. `anti-slop-web` when building a UI, `anti-slop-decks` for a deck,
`anti-slop-docs` for a document. Claude reads the `description:` in each file's frontmatter to decide
relevance, so it will also surface them on its own during design work.

---

## Cursor / Windsurf / Copilot (and other IDE agents)

These tools don't have a skills loader, so wire the file in as a rule / context document:

- **Cursor** — add the `SKILL.md` content to a `.cursor/rules/*.mdc` file (or paste it into
  `.cursorrules`), scoped to the file globs where you build UI / decks / docs.
- **Windsurf** — add it to `.windsurfrules`.
- **GitHub Copilot** — put the content in `.github/copilot-instructions.md`.

In all three, the mechanism is the same: the file's text becomes standing context the model reads
before generating. You can trim to the parts you need (e.g. only the Part A dials + Part C
checklist) if the rules budget is tight.

---

## Generic LLM (ChatGPT, Gemini, local model, API)

1. Open the `SKILL.md` for the medium you're producing.
2. Paste its full contents as a **system prompt** (or the first message) before your task.
3. Ask the model to first produce the Part A source-of-truth (`DESIGN.md` / `DECK.md` / `DOC.md`),
   confirm it, then generate against it.
4. Before accepting the output, paste **Part C** back and ask the model to self-audit line by line.

For API use, the `SKILL.md` body is your `system` message; the design brief is the `user` message.

---

## Subagents / multi-agent orchestration

When you dispatch a design task to a subagent, pass the relevant `SKILL.md` content in the
subagent's prompt (subagents don't inherit the parent's loaded skills automatically in most
frameworks). The Part C checklist doubles as the acceptance contract you verify the subagent's
output against.

---

## The workflow, in one screen

```
1. Pick the skill for your medium:
     web UI ............ anti-slop-web
     slide deck ........ anti-slop-decks
     document .......... anti-slop-docs

2. PART A — generate the source-of-truth (DESIGN.md / DECK.md / DOC.md):
     - set the 3 dials (1-10)
     - fix palette / typography / structure and the ban list
     - declare ONE signature element (the thing it's remembered by)

3. PART B — produce against that file, not against vibes.

4. PART C — run the pre-flight checklist. Any failure = not shippable.
     - the signature element must be nameable in one sentence
     - zero AI tells from the ban list
```

## Adapting to your stack

The skills name a specific stack (Next / Tailwind / shadcn for web; PPTX / Google Slides for decks;
DOCX / Google Docs for docs) and reference some internal companion files that are not shipped here.
None of that is load-bearing for the discipline. Keep the dials, the bans, the mandatory
states/structure, the credible-data rule, and the signature element; swap the engine names for your
own stack's equivalents.
