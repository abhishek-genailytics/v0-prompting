# Iteration Playbook

How to iterate on v0 generations without burning credits, regressing features, or losing your place. Source: Vercel Community guides (esp. Jacob Paris), v0 docs, and community best practices.

---

## The three iteration surfaces

v0 has three places you can make changes. Using the right one for the right job saves credits and avoids regression.

| Surface | What it's for | Cost |
|---|---|---|
| **Chat prompt** | Architectural changes, new sections, data-shape changes, logic rewrites | Full credit cost |
| **Design Mode** | Visual tweaks: colors, spacing, font size, alignment, borders, shadows | Free (uses Quick Edit sub-model) |
| **VS Code editor** | Direct code fixes when you know exactly what's wrong | Free (it's just editing) |

**Heuristic: prompts for logic, Design Mode for paint, editor for precision.**

---

## When to iterate in v0 vs. export and iterate locally

| Situation | Where to iterate |
|---|---|
| Visual tweaks (spacing, color) | v0 Design Mode |
| Adding a section or component | v0 chat prompt |
| Changing the data shape | v0 chat prompt with v0 Max |
| Cross-file refactor | Export → Cursor/Claude Code |
| Writing tests | Export → local |
| Performance profiling | Export → local |
| Showing to a PM or non-technical stakeholder | Stay in v0 (preview URL is shareable) |
| Making the code production-ready | Export → harden locally |

---

## Forking (Duplicate Branch)

v0 renamed "Fork" to "Duplicate Branch" in the February 2026 release. Same function: creates a new chat from the current version, preserving context up to that point. Access from the chat header menu.

### Fork triggers — always fork when:

1. **After every deploy.** Deploys are natural checkpoints. Fork so your next experiments don't pollute the live branch.
2. **After finishing a feature.** Locks the feature in; explorations happen in the fork.
3. **When v0 starts rewriting unrelated files.** If you asked to change the pricing page and v0 also rewrote the landing hero, fork before you do anything else — v0's context is drifting.
4. **Before risky changes.** "Redesign the whole information architecture" — fork first.
5. **At version 20+.** Jacob Paris's rule: if you're past v20 on a single chat, context is getting noisy. Fork and continue fresh.

### Fork etiquette

- Rename the new branch immediately (e.g., "landing-v2-terracotta-experiment")
- Don't delete the original — it's your backup
- If the fork works, merge back by pulling changes into the original via a new prompt that references the fork's output

---

## Rollback — what it actually does

Rolling back in v0 is **additive**, not destructive. It creates a *new* version (v18) with the contents of an older version (v14). The bad versions (v15, v16, v17) are still in v0's context.

**Implication:** rollback alone doesn't make v0 "forget" the bad path. To truly reset:

1. Roll back to the last good version
2. Immediately fork (Duplicate Branch)
3. Continue in the fork

The original chat keeps all versions for reference, but the fork starts with clean context.

---

## Iteration loops

### Loop A — Visual refinement

Used when the generation is structurally correct but needs polish.

1. Open Design Mode
2. Click the element you want to tweak
3. Adjust color/spacing/size via the panel
4. Repeat for 2-5 elements
5. Commit (Design Mode saves to a new version)

No credits, no regression risk, fast.

### Loop B — Targeted content change

Used for copy swaps, renaming, content updates.

1. Open the VS Code editor
2. Find the literal string or component
3. Edit it directly
4. Save

Or, if you prefer prompting:

```
In [specific component], replace "[exact old text]" with "[exact new text]". Keep everything else unchanged.
```

### Loop C — Structural change

Used when you need a new section, a different layout, or a data-shape change.

1. Write a scoped prompt (one change, specific location, explicit "keep other things unchanged")
2. Review the diff
3. If it worked, continue; if it regressed, revert and narrow the prompt further

Example of a well-scoped structural prompt:

```
Add a logo strip directly below the hero section. Show 6 logos in a single row with muted gray fills and hover effect that brightens them to full color. Use placeholder logos for now. Keep the hero section, the feature grid, and the footer unchanged.
```

### Loop D — "This is getting weird"

Used when v0 has started doing strange things — rewriting unrelated files, changing the design direction mid-flow, inventing features you didn't ask for.

1. **Stop prompting.**
2. Fork to isolate the weirdness
3. In the fork, roll back to the last good version
4. Re-read the chat — where did v0 lose the thread? Usually it's a vague or multi-part prompt
5. Start the next step with a tightly scoped prompt from that clean state

---

## Credit management

Paid v0 users get $2/day of free credits, rolling over monthly. Common drains:

- **Multi-part prompts burn more credits.** "Make these 8 changes" costs more than a sequence of single-change prompts, and produces worse results.
- **v0 Max costs more per turn than v0 Pro.** Use Pro for most work; reserve Max for architectural thinking.
- **Design Mode is free.** Use it generously for cosmetic iteration.
- **Forking is free.** Don't hesitate.

### Credit-saving heuristics

- Open Design Mode before reaching for a prompt for any visual change
- Use Mini for trivial edits (typo, single-word swap, color hex change)
- Use Max only when you know you need architectural reasoning
- Batch prompts thoughtfully: one logic change + several cosmetic directions tends to produce cleaner output than 15 scattered changes

---

## Version hygiene

- Name versions. Default names like "v7" are useless after 20 versions.
- Fork at natural checkpoints (after feature completion, before deploy, after deploy).
- Keep a scratch note of what each version was meant to accomplish — v0 shows version history but doesn't remind you *why* each version exists.
- If you're past v15 and don't remember the last 5 changes, that's a signal to fork and start fresh.

---

## When to abandon and restart

Sometimes the best iteration is a clean restart. Signs you should:

- You've been iterating for 30+ minutes on a single surface and it's getting worse
- v0 is contradicting earlier decisions in subtle ways
- The chat title no longer reflects what you're actually building
- You've rolled back more than twice in a row

Restart in a fresh chat with a tighter brief. You'll often finish in 10 minutes what the old chat couldn't do in 60.

---

## Cheatsheet

| You want to... | Do this |
|---|---|
| Change color of one button | Design Mode |
| Change the copy in a headline | VS Code editor or scoped prompt |
| Add a new section | Scoped prompt with "keep the rest unchanged" |
| Reorganize the information architecture | Fork, then prompt with v0 Max |
| Fix a broken generation | Fork, roll back in the fork, re-prompt with tighter scope |
| Try three different hero variants | Fork twice, prompt each fork with its own variant |
| Show progress to a PM | Use the preview URL; no need to commit anything |
| Export to your codebase | See `references/export-integration.md` |
