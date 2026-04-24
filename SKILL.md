---
name: v0-prompting
description: "Craft high-quality prompts for Vercel v0 (v0.dev / v0.app) that generate production-ready Next.js, React, and shadcn/ui interfaces on the first attempt. Use this skill whenever the user mentions v0, v0.dev, v0.app, Vercel's AI UI generator, asks to 'write a v0 prompt', wants to improve an existing v0 prompt, needs to generate a landing page, dashboard, form, or component via v0, or wants to brief any AI design tool to build a React interface. Also trigger when the user says things like 'how do I prompt v0', 'help me build this in v0', 'v0 prompt for', 'clean up my v0 prompt', is iterating on a v0 project, or asks how to export v0 output to their Next.js codebase. Applies Vercel's official three-input framework (Product Surface + Context of Use + Constraints), bakes in v0's defaults (Next.js App Router, Tailwind, shadcn/ui, Lucide), and avoids anti-patterns like vague one-word prompts, undefined states, and fighting the default stack."
license: MIT
---

# v0 Prompting — End-to-End Playbook

A complete playbook for briefing Vercel v0 (v0.app) to generate production-quality interfaces on the first try, then iterating, exporting, and deploying cleanly.

This skill operationalizes Vercel's official **three-input prompting framework** (Esteban Suárez, December 2025) and bakes in v0's system-prompt defaults so prompts don't waste tokens restating what v0 already knows.

## When to Use This Skill

Trigger on any of:

- User asks to write, improve, rewrite, or clean up a v0 prompt
- User wants to build a UI, page, or component in v0
- User shares an existing prompt and wants it tightened
- User asks about v0 workflow: iteration, forking, exporting, deploying
- User asks how to get v0 output into their Next.js codebase
- User mentions v0.dev, v0.app, or "Vercel's AI UI generator"

## Core Philosophy

1. **Be specific about the context of use, not just the surface.** Who uses it, when, and to decide what — this is what makes v0 produce functional output vs. decorative output.
2. **Don't restate v0's defaults.** v0 already knows Next.js App Router + Tailwind + shadcn/ui + Lucide + kebab-case. Saying "use shadcn" wastes tokens.
3. **Positive framing beats negative prompts.** v0 interprets "do not use blue" weakly. Describe the positive intent ("warm neutral palette with terracotta accents") instead.
4. **One surface per prompt.** Prompt a page or a component. Multi-surface prompts produce regressions.
5. **Iterate in layers.** Prompts for logic and architecture; Design Mode for paint; fork before risky moves.

---

## The Three-Input Framework

This is the canonical Vercel prompt structure. Every v0 prompt should fill all three inputs:

```
Build [product surface: components, data, actions].

Used by [who],
in [what moment],
to [what decision or outcome].

Constraints:
- platform / device
- visual tone
- layout assumptions
```

**Why all three matter:**

- **Product Surface** — what to render (components, data shape, actions). Without this, v0 guesses at scope.
- **Context of Use** — who the user is, what they're doing, what decision they're about to make. This is the single biggest lever. It converts v0 output from decorative to functional.
- **Constraints** — platform (mobile/desktop/responsive), visual tone (minimal, brutalist, warm), and layout assumptions (sidebar nav, split view, full-bleed).

Vercel's A/B testing (source: `vercel.com/blog/how-to-prompt-v0`) shows specific prompts produce **30–40% faster generation, fewer credits consumed, and more functional output** (working search and cart vs. placeholder search and broken cart in their e-commerce test).

Full template, examples, and fillable version: see `references/prompt-templates.md`.

---

## The Component Brief (for components, not pages)

When prompting a single component rather than a page, use the five-block Component Brief:

```
COMPONENT: [one-line identity — "Async combobox for assigning a user"]

BEHAVIOR: [interactions, keyboard flow, async loading]

STATES: [populated, loading, empty, error — name all four]

PROPS: [shape, not TypeScript types — "selected user id, candidates array, onSelect callback"]

VISUAL INTENT: [2–3 tone keywords]
```

The single most-skipped section is **STATES**. If you don't name loading/empty/error, v0 will only render the happy path. See `references/prompt-templates.md` for a filled example.

---

## Workflow

### Step 1 — Classify the Request

Identify which of these the user wants:

| Request type | Template | References to load |
|---|---|---|
| New page | Three-Input | `prompt-templates.md`, `prompt-library.md` |
| New component | Component Brief | `prompt-templates.md` |
| Improve an existing prompt | Three-Input rewrite | `prompt-templates.md`, `anti-patterns.md` |
| Fix a v0 regression | Targeted edit prompt | `iteration-playbook.md` |
| Export / integrate | Handoff checklist | `export-integration.md` |
| Deploy | Deployment checklist | `vercel-deploy.md` |

### Step 2 — Gather Inputs (Ask at Most 3 Questions)

If the user's brief is thin, ask up to 3 clarifying questions focused on the **Context of Use**, since that's where most briefs are weakest. Good questions:

- Who is the user of this interface and what's their role?
- What are they trying to accomplish when they land on this screen?
- Is there a visual reference, brand, or tone you're anchoring to?

Do not ask about the stack — v0's stack is fixed. Do not ask for component names v0 will choose anyway.

If the user has given you a rich brief already, skip questions and proceed.

### Step 3 — Pre-flight Check Against v0's Defaults

Before writing the prompt, verify the user's ask doesn't fight v0's defaults. Common conflicts:

- User asks for Vue/Svelte/Solid → v0 is React-only; flag this
- User asks for "blue CTAs" without a color system → v0 resists indigo/blue by default; either specify a full palette or accept v0's neutrals
- User asks for "inline SVG icon" → v0 uses Lucide; suggest a Lucide name or accept it
- User asks for localStorage persistence → v0 doesn't do this; suggest Supabase/Neon integration

Full list: `references/v0-defaults.md`.

### Step 4 — Draft the Prompt

Fill the appropriate template. Keep it tight:

- One surface per prompt
- Real copy, not placeholders ("Start your 14-day trial" not "CTA goes here")
- Name all four states for components (populated/loading/empty/error)
- Visual tone in 2–3 keywords, not a paragraph
- No stack restatement, no negative prompts

### Step 5 — Deliver the Output

Return three things:

1. **The prompt** in a fenced code block, copy-paste ready
2. **Strategy note** — one or two lines explaining the key choice (e.g., "Led with Context of Use because the brief didn't specify the user's moment — this will drive v0 to pick a table layout over a card grid")
3. **Next steps** — what to do after the first generation (specific iteration prompts if needed, or a pointer to Design Mode for purely visual tweaks)

---

## Output Format

Always structure replies this way:

````
## Prompt

```
[the prompt, copy-paste ready]
```

## Strategy

[1–2 sentences on the key framing choice]

## After first generation

- If [X happens]: [iteration prompt or Design Mode action]
- If [Y happens]: [fallback]
- If layout works: [next prompt to add the next surface]
````

If the user asked for multiple variants (e.g., "three takes on the hero"), deliver each as a separate labelled prompt block.

---

## Iteration Rules

Core heuristics (full playbook in `references/iteration-playbook.md`):

- **Prompts for logic, Design Mode for paint.** Color, spacing, font size — use Design Mode, save credits, avoid regression. Structural changes, new sections, data-shape changes — prompt.
- **Max 1–2 refinements per follow-up.** Stacking 15 changes in one prompt makes v0 regress. Batch the cosmetic stuff in Design Mode, reserve prompts for one logic change at a time.
- **Fork (Duplicate Branch) before risky moves.** After every deploy, after finishing a feature, any time v0 starts rewriting unrelated files.
- **Keep version numbers low.** Jacob Paris's rule of thumb: if you're past v20 on a single chat, fork and start fresh — v0's context is getting noisy.
- **Rollback is additive.** Rolling back creates a new version with old contents; the bad path is still in context. Fork after rollback to truly "forget."

---

## Export and Integration

When the user is ready to move v0 output into their codebase, point them to:

- **Export checklist:** `references/export-integration.md`
- **Deploy and claim flow:** `references/vercel-deploy.md`

One-liner for the shadcn CLI export (most common request):

```bash
npx shadcn@latest add "https://v0.app/chat/b/<BLOCK_ID>?token=..."
```

Full integration checklist (18 steps from `shadcn init` through `vercel env pull`) lives in `references/export-integration.md`.

---

## Anti-Patterns — Quick List

Flag these when reviewing a user's prompt (full catalog in `references/anti-patterns.md`):

1. One-word prompts ("dashboard") — missing Context of Use
2. Stack restatement ("use Next.js and shadcn and Tailwind") — wasted tokens
3. Negative-only prompts ("don't use blue, don't use cards") — v0 interprets weakly
4. Screenshot without text brief — v0 reads visuals but can't infer intent
5. Undefined states — happy path only, no empty/loading/error
6. Multi-surface prompts — "build the landing page and the dashboard and the pricing" causes regression
7. Fighting the stack — asking for Vue, inline SVGs, localStorage
8. Vague visual tone — "modern and clean" means nothing; pick specific keywords
9. Placeholder copy — real copy produces real layouts
10. Asking for 15 tweaks in one follow-up — v0 will drop half

---

## Decompile Mode

If the user pastes an existing messy v0 prompt and asks to "clean this up" or "make this better":

1. Read the raw prompt and identify which of the three inputs (Surface, Context, Constraints) is missing or weak
2. Identify anti-patterns (see list above)
3. Rewrite in the three-input template
4. Explain what you changed and why (one sentence per change)
5. Present the cleaned prompt and the original side-by-side so the user can see the delta

---

## Progressive Reference Map

Load references only when the workflow reaches that step. Don't pre-load everything.

| Step | Reference file | Load when |
|---|---|---|
| 2 | `references/prompt-templates.md` | Every prompt-writing task |
| 3 | `references/v0-defaults.md` | User's brief conflicts with v0's stack or defaults |
| 4 | `references/prompt-library.md` | User's request matches a documented pattern (landing, dashboard, data table, auth, wizard, AI chat, PDP, pricing) |
| — | `references/anti-patterns.md` | Reviewing or improving an existing prompt |
| — | `references/iteration-playbook.md` | User is mid-project and asking about forking, Design Mode, rollback, or version management |
| — | `references/export-integration.md` | User is ready to move code out of v0 |
| — | `references/vercel-deploy.md` | User is deploying or claiming a v0 deployment |

---

## Rules

- **SKILL.md stays under 500 lines.** If it grows, push detail into `references/`.
- **Never invent prompts.** Only ship patterns with source evidence — v0.app template gallery, Vercel blog, or documented community prompts.
- **Credit Vercel's three-input framework** whenever explaining the template (source: `vercel.com/blog/how-to-prompt-v0`).
- **Don't promise specific v0 output.** v0 is non-deterministic — describe what a well-formed prompt makes likely, not what v0 will definitely produce.
- **Prefer positive reframing over negative prompts.** If the user writes "don't do X," rewrite as "do Y" where Y is X's opposite.
- **One surface per prompt.** If the user asks for "a landing page and a dashboard," deliver two prompts, not one merged one.
- **Keep output lean.** Prompt + strategy + next steps. Don't over-explain the framework unless asked.

---

## Attribution

- **Three-Input Framework**: Vercel Blog, "How to prompt v0" by Esteban Suárez (December 2025) — `vercel.com/blog/how-to-prompt-v0`
- **Component Brief**: SurePrompts, "v0 Prompting Guide 2026" — `sureprompts.com/blog/v0-prompting-guide`
- **Iteration playbook**: Jacob Paris's Vercel Community guide + community patterns
- **v0 defaults**: Reverse-engineered v0 system prompt at `github.com/2-fly-4-ai/V0-system-prompt`
- **DBS framework**: AI Foundations community
