# v0 Defaults — What v0 Already Knows

v0 operates with a detailed system prompt and a fixed stack. Restating these defaults in a user prompt wastes tokens. Fighting them produces worse output than accepting them and working around.

Source: v0 official documentation (`v0.app/docs/faqs`) and the reverse-engineered system prompt at `github.com/2-fly-4-ai/V0-system-prompt`.

## Stack (fixed — cannot be changed by prompting)

- **Framework:** Next.js 16 with App Router
- **Language:** TypeScript
- **Styling:** Tailwind CSS v4 (uses `@theme` in `globals.css`, not `tailwind.config.ts`)
- **Component library:** shadcn/ui (Radix UI primitives + Tailwind)
- **Icon library:** Lucide (`lucide-react`)
- **Font loading:** `next/font` (Geist / Geist Mono by default)
- **React version:** 19

**Implication:** Don't ask for Vue, Svelte, Angular, or Solid. Don't ask for CSS-in-JS, Emotion, or styled-components. Don't ask for Chakra, MUI, or Ant Design. If the user needs non-React output, v0 is the wrong tool — route them to Bolt.new or Lovable.

## Conventions (built into the system prompt)

| Area | v0 default | Don't restate; only override when needed |
|---|---|---|
| File naming | kebab-case (`user-profile.tsx`, `use-cart.ts`) | Don't say "name files like this" — just let v0 do it |
| Component naming | PascalCase inside files | n/a |
| Component location | `components/` or `components/ui/` for primitives | n/a |
| Page routing | App Router (`app/[route]/page.tsx`) | n/a |
| Client vs server | Server Components by default; `"use client"` only when interactive hooks are needed | v0 often over-uses `"use client"` — flag on review |
| Icons | Lucide only, imported as named components | Don't ask for inline SVG unless you have a specific icon not in Lucide |
| Images | `<Image>` from `next/image` with `/placeholder.svg?height=&width=` for mocks | Don't paste image URLs unless you have real assets |
| Colors | Tailwind CSS variables from the theme | See color rules below |
| Responsive | Mobile-first via Tailwind breakpoints | Tell v0 the target device — it will make it responsive either way |
| Dark mode | Supported but requires explicit class toggling via `next-themes` | Dark by default needs explicit ask; default is light |
| Accessibility | semantic HTML, aria attributes, keyboard-operable | n/a |

## Color rules

- v0 **avoids indigo and blue by default** unless asked. Its default palette leans neutral (gray, slate, stone, zinc) with one accent color.
- Ask for a **palette**, not individual colors. "Warm palette with terracotta accent" works; "blue buttons" doesn't.
- Use Tailwind CSS variables (`bg-background`, `text-foreground`, `bg-primary`) rather than raw hex codes when possible.
- If you need brand colors, give v0 hex codes *with* semantic names:

```
Palette:
- Background: #FAFAF9
- Foreground: #0C0A09
- Primary: #EA580C (terracotta — use for primary CTAs)
- Accent: #0891B2 (teal — use for links and secondary CTAs)
```

## What v0 won't do via prompting alone

| Request | Reality | Workaround |
|---|---|---|
| Persist data across sessions | v0 doesn't do localStorage persistence in generated apps | Connect Supabase/Neon via Project integration |
| Real authentication | v0 stubs auth; doesn't wire real providers | Export + wire Clerk, Supabase Auth, or Auth.js locally |
| Backend APIs | v0 creates route handlers and Server Actions but not real backends | Connect Neon/Supabase/Upstash as project resources |
| Email | No built-in email sending | Add Resend or similar in the Project's env vars |
| Payments | No Stripe integration via prompting | Export + wire Stripe locally |
| Tests | Rarely generates tests | Write tests locally after export |

## Deprecated / replaced packages to watch for

v0 is usually current but edge cases slip through:

- `tailwindcss-animate` is deprecated → swap to `tw-animate-css` during export
- `toast` from shadcn is deprecated → swap to `sonner`
- Old `tailwind.config.ts` patterns → Tailwind v4 uses `@theme` directive in `globals.css`

## The "don't restate" list

When drafting a prompt, leave these out — v0 already knows:

- ❌ "Use Next.js with the App Router"
- ❌ "Use TypeScript"
- ❌ "Use Tailwind CSS"
- ❌ "Use shadcn/ui components"
- ❌ "Use Lucide icons"
- ❌ "Name files with kebab-case"
- ❌ "Use Server Components where possible"
- ❌ "Make it responsive"
- ❌ "Use semantic HTML"
- ❌ "Follow accessibility best practices"

Every one of these is in v0's system prompt. Saying them again:
1. Wastes your token budget
2. Signals to v0 that you're a novice, which sometimes triggers more verbose (worse) output
3. Makes your actual intent harder to surface

## The "do mention" list

These v0 does *not* default to — mention them when needed:

- ✅ Dark mode as the default (v0 defaults to light)
- ✅ A specific color palette (otherwise v0 picks neutrals)
- ✅ Specific fonts other than Geist
- ✅ Non-standard aspect ratios or layout grids
- ✅ Data shape and API contract (v0 invents plausible mocks otherwise)
- ✅ Auth requirements (logged-in vs logged-out states)
- ✅ All four states for components (populated/loading/empty/error)
- ✅ Target device if it differs from "responsive" (mobile-only, kiosk, TV, embed)

## Model selection defaults

In the v0.app product:

- **v0 Mini** — fast, cheap, small edits
- **v0 Pro** — default, most tasks
- **v0 Max** — architectural changes, complex reasoning, multi-file refactors
- **Auto** (March 2026) — v0 picks the model for each turn

Use Mini for cosmetic tweaks. Use Max for "restructure the data model" or "redesign the whole information architecture." Default to Pro.
