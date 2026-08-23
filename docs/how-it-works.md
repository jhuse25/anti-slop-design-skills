# How it works

Anti-Slop Design Skills is a small, opinionated system that stops AI-generated design, decks and
documents from looking AI-generated. It is discipline, not decoration: a set of bans, dials
and one affirmative rule (a signature element) that you apply before you generate and verify
before you ship.

## The mental model

```
                      +------------------------+
                      |  DESIGN.md (per client)|  <- one source of truth for the brand
                      +-----------+------------+
                                  | inherits
        +-------------------------+-------------------------+
        |                         |                         |
   antislop-web             antislop-decks            antislop-docs
   (screens, UI)          (pptx/slides/HTML)       (docx/gdocs/pdf)
        |                         |                         |
        |                    Presentation             Document
        |                     Architect                Architect
        |                    (agent: builds)         (agent: builds)
        +-------------------------+-------------------------+
                                  |
                          Pre-flight gate
                    (no AI tells, one signature)
```

- **Skills carry the discipline.** Each of the three skills is a rulebook: what to ban, what
  to force, and how to verify. They share the same shape (dials, palette/voice, anti-patterns,
  a mandatory signature element, a pre-flight checklist).
- **Agents apply and produce.** The two agents (Presentation Architect, Document Architect)
  load the matching skill, generate the per-project spec, build the real file with the right
  engine, and run the pre-flight. There is no dedicated agent for the web skill: you apply it
  directly while building the UI.
- **DESIGN.md is the source of truth.** Generate it once per client from `antislop-web`. Decks
  and documents inherit it: the same brand in another medium, not a new identity.

## The two rules that do the work

1. **Ban the tells, then add one signature.** The bans remove what makes output look generated
   (Inter, neon, bullet soup, the ChatGPT-essay shape). But absence of tells is not presence of
   character. So every deliverable declares exactly one signature element: the thing it is
   remembered for. One, or none. Two signatures = none.

2. **The pre-flight is a gate, not a suggestion.** Each skill ends with a checklist. Any
   unwaived failure means not shippable. Wire it into whatever review step you already run.

## Model-directs-design

Design direction (identity, layout, signature) benefits from your most design-capable model;
implementing the file, code and audit can run on a strong general/coding model. If your setup
has a dedicated design or vision model, switch to it when you direct visual design, then switch
back to build. Writing prose and passing the pre-flight do not need the switch.

## Medium routing

- To be **presented** (little text, projected) -> a deck -> `antislop-decks`.
- To be **read** (prose, sections) -> a document -> `antislop-docs`.
- A **screen/app UI** -> `antislop-web`.

A "deck" full of paragraphs is a document done wrong, and vice versa. The agents redirect you
if the deliverable does not match the medium.

## What this is not

- Not a theme or a component library. It does not ship colors or components; it ships the
  discipline that makes yours look intentional.
- Not a guarantee of conversion or of a correct argument. Content and brief still rule.
- Not tied to any vendor, MCP or paid service. Everything runs on tools you already have.
