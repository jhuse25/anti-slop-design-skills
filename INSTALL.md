# Install & use — any model, any tool

[README.md](README.md) covers the Claude Code plugin and the install script. This file covers
everything else: other coding agents and raw LLMs. A skill here is a single self-contained
`SKILL.md`; "installing" it means making the model read that file into context before it generates,
then applying the file's three parts (A: build the source-of-truth, B: produce against it, C:
pre-flight before shipping). There is nothing to compile and no runtime.

The three skills:

| Skill | Medium |
|---|---|
| `antislop-web` | web UI / landing pages / apps |
| `antislop-decks` | slide decks (PPTX, Google Slides, HTML/reveal) |
| `antislop-docs` | documents (DOCX, Google Docs, PDF) |

The two agents (`presentation-architect`, `document-architect`) live in `agents/`; they direct,
audit and **build** the real deck/document end-to-end by loading the matching skill.

---

## Claude Code (manual, without the plugin)

If you don't want the plugin from the README, copy the files straight in:

```bash
# macOS / Linux / Git Bash
cp -r anti-slop-design-skills/skills/* ~/.claude/skills/
cp -r anti-slop-design-skills/agents/* ~/.claude/agents/
```

```powershell
# Windows PowerShell
Copy-Item -Recurse anti-slop-design-skills\skills\* $HOME\.claude\skills\
Copy-Item -Recurse anti-slop-design-skills\agents\* $HOME\.claude\agents\
```

Invoke by name — `antislop-web`, `antislop-decks`, `antislop-docs`. Claude reads each file's
`description:` frontmatter to surface them on its own during design work.

---

## Cursor / Windsurf / Copilot (and other IDE agents)

These have no skills loader, so wire the file in as a rule / context document:

- **Cursor** — add the `SKILL.md` content to a `.cursor/rules/*.mdc` file (or `.cursorrules`), scoped
  to the globs where you build UI / decks / docs.
- **Windsurf** — add it to `.windsurfrules`.
- **GitHub Copilot** — add it to `.github/copilot-instructions.md`.

In all three the mechanism is the same: the file's text becomes standing context the model reads
before generating. Trim to the parts you need (e.g. the Part A dials + Part C checklist) if the
rules budget is tight.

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
frameworks). The Part C checklist doubles as the acceptance contract you verify the output against.

---

## The workflow, in one screen

```
1. Pick the skill for your medium:
     web UI ............ antislop-web
     slide deck ........ antislop-decks
     document .......... antislop-docs

2. PART A — generate the source-of-truth (DESIGN.md / DECK.md / DOC.md):
     - set the 3 dials (1-10)
     - fix palette / typography / structure and the ban list
     - declare ONE signature element (the thing it's remembered by)

3. PART B — produce against that file, not against vibes.

4. PART C — run the pre-flight checklist. Any failure = not shippable.
     - the signature element must be nameable in one sentence
     - zero AI tells from the ban list
```

Decks and documents **inherit** the client's `DESIGN.md` (same brand, other medium), so generate the
web design system first when a project spans several media.
