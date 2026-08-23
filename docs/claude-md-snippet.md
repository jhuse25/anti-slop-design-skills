# CLAUDE.md snippet

Paste this into your `CLAUDE.md` (project or global) to wire the kit into how the model works.
It is optional: the skills and agents work without it, but this makes the workflow automatic.

```markdown
## Anti-slop design, decks and documents

Use the Anti-Slop Design Skills for any design, presentation or document work.

- **Web/app UI** -> invoke the `antislop-web` skill. Generate `DESIGN.md` first, build
  against it, run its pre-flight before commit.
- **Presentations** (pptx, Google Slides, HTML) -> dispatch the **Presentation Architect**
  agent, or invoke `antislop-decks` directly. One idea per slide, assertion-evidence titles,
  never bullet soup.
- **Documents** (docx, Google Docs, PDF) -> dispatch the **Document Architect** agent, or
  invoke `antislop-docs` directly. BLUF (thesis first), prose by default, no bold-bombing.

Non-negotiables:
- `DESIGN.md` is the single source of truth per client. Decks and documents INHERIT it (same
  brand, other medium), they do not invent a new identity.
- Every deliverable declares exactly ONE signature element and passes its pre-flight. Any
  unwaived AI tell = not shippable.
- Design direction is best done on your most design-capable model; building and auditing can
  run on a strong general/coding model.
```

## Where things install

- Skills: `~/.claude/skills/<name>/SKILL.md`
- Agents: `~/.claude/agents/<name>.md`

The installer (or the plugin) puts them there. Skills are discovered by name; agents become
dispatchable as subagent types on the next session.
