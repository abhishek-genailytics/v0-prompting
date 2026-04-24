# v0-prompting

> A Claude Agent Skill for writing high-quality prompts for **Vercel v0** — from brief to prompt to export to deploy.

Built on Vercel's official [three-input prompting framework](https://vercel.com/blog/how-to-prompt-v0). Bakes in v0's system-prompt defaults so prompts don't waste tokens restating what v0 already knows. Covers the full lifecycle: **prompt → iterate → export → deploy**.

---

## Install

Using the [Vercel skills CLI](https://github.com/vercel-labs/skills):

```bash
npx skills add abhishek-genailytics/v0-prompting
```

Or install manually by copying this repo into your agent's skills directory:

- **Claude Code:** `~/.claude/skills/v0-prompting/`
- **Cursor:** `.cursor/skills/v0-prompting/`
- **Claude Desktop:** `~/Library/Application Support/Claude/skills/v0-prompting/` (macOS)

---

## What this skill does

When you ask Claude anything v0-related, this skill activates and:

1. Classifies your request (new page, new component, improve prompt, fix regression, export, deploy)
2. Asks at most 3 clarifying questions focused on the Context of Use
3. Applies Vercel's **Three-Input Template** or the **Component Brief** format
4. Strips stack restatement and negative prompts (documented anti-patterns)
5. Returns a copy-paste-ready prompt with a strategy note and next-step suggestions

---

## Why this skill exists

As of April 2026, v0 is used by 6M+ developers and ~6% of all Vercel deployments are initiated by agents like v0 and Lovable. Despite this, no skill on [skills.sh](https://skills.sh) codifies Vercel's official three-input prompting framework published in December 2025. This is that skill.

The framework (Esteban Suárez, [How to prompt v0](https://vercel.com/blog/how-to-prompt-v0)):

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

Vercel's A/B tests show specific prompts produce **30–40% faster generation, fewer credits, and more functional output** versus vague prompts — but the framework remains underused. This skill operationalizes it.

---

## What's in the box

```
v0-prompting/
├── SKILL.md                          # Direction — the workflow Claude follows
├── references/                       # Blueprints — loaded on demand
│   ├── prompt-templates.md           # Three-Input + Component Brief templates
│   ├── prompt-library.md             # 25+ tested prompts by use case
│   ├── v0-defaults.md                # Stack & conventions; don't restate
│   ├── anti-patterns.md              # 15 common failures + fixes
│   ├── iteration-playbook.md         # Fork / Design Mode / rollback rules
│   ├── export-integration.md         # 18-step shadcn-CLI-to-production checklist
│   ├── vercel-deploy.md              # Publish, claim, MCP, env vars, integrations
│   └── evals.json                    # Trigger-accuracy eval set
└── scripts/                          # Solutions — deterministic formatting
    └── format-prompt.sh
```

Built using the **DBS framework** (Direction / Blueprints / Solutions) — see [AI Foundations](https://aifoundations.io) for the methodology.

---

## Usage examples

**Ask:** "Write me a v0 prompt for a SaaS pricing page."

The skill asks one or two clarifying questions about the user and their moment, then returns:

````
## Prompt

```
Build a pricing page with three tiers (Starter, Pro, Business), monthly/annual toggle, feature comparison table, and FAQ section.

Used by a finance lead at a 50-person startup,
in the moment right after a successful 14-day trial,
to decide whether Pro covers the team or book a sales call.

Constraints:
- Platform: desktop-first, responsive
- Visual tone: confident, editorial, not salesy
- Layout: three-column card grid, middle tier elevated, FAQ below
```

## Strategy

Led with a specific Context of Use because "pricing page" alone produces generic output. The moment (post-trial) drives v0 toward an evaluation-focused layout with comparison, not a marketing-focused one.

## After first generation

- If the comparison table is too dense: use Design Mode to adjust row spacing
- If the middle tier doesn't feel elevated: add a "Most popular" badge via scoped edit prompt
- When ready to add the FAQ: scoped prompt referencing the established design direction
````

---

**Ask:** "Here's a messy v0 prompt I wrote — can you clean it up?" *[pastes a paragraph]*

The skill enters **Decompile Mode**: identifies which of the three inputs is missing, flags any anti-patterns, rewrites in the canonical template, and shows the before/after.

---

## Coverage

| Use case | Covered? |
|---|---|
| Writing new v0 prompts | ✅ Three-Input Template |
| Writing component prompts | ✅ Component Brief |
| Improving existing prompts | ✅ Decompile Mode |
| Debugging v0 regressions | ✅ Iteration playbook |
| Forking / Design Mode / rollback guidance | ✅ Iteration playbook |
| shadcn CLI export | ✅ Export checklist |
| Next.js integration (App Router, RSC, metadata) | ✅ Export checklist |
| Vercel deployment (Publish, claim, Git-sync, CLI) | ✅ Deploy guide |
| Vercel MCP setup | ✅ Deploy guide |
| Current Vercel integrations (Neon, Upstash, Blob, AI Gateway) | ✅ Deploy guide |

---

## Related skills

Install alongside these for a complete workflow:

- [`frontend-design`](https://github.com/anthropics/skills) (Anthropic) — production-grade UI design principles
- [`react-best-practices`](https://github.com/vercel-labs/agent-skills) (Vercel) — performance-first React patterns
- [`web-design-guidelines`](https://github.com/vercel-labs/agent-skills) (Vercel) — accessibility and UX standards

---

## Contributing

PRs welcome. If you have a prompt pattern that consistently produces great v0 output, add it to `references/prompt-library.md` with a source link.

To test changes to the skill description, run queries from `references/evals.json` and verify the skill triggers (or doesn't) as expected.

---

## License

MIT — see [LICENSE](./LICENSE).

## Credits

- **Three-Input Framework** — Vercel, [How to prompt v0](https://vercel.com/blog/how-to-prompt-v0) by Esteban Suárez
- **Component Brief** — [SurePrompts v0 Guide](https://sureprompts.com/blog/v0-prompting-guide)
- **Iteration playbook** — Jacob Paris's Vercel Community guide
- **v0 system-prompt defaults** — [2-fly-4-ai/V0-system-prompt](https://github.com/2-fly-4-ai/V0-system-prompt)
- **DBS framework** — AI Foundations community
- **Skill structure** — [Anthropic Agent Skills spec](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)
