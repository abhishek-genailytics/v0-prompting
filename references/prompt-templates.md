# Prompt Templates

Fillable templates for v0 prompts. Use the Three-Input Template for pages and full surfaces; use the Component Brief for single components.

---

## The Three-Input Template (for pages)

Source: Vercel Blog, "How to prompt v0" — Esteban Suárez, December 2025.

### Fillable version

```
Build [product surface: what to render + what data + what actions].

Used by [who: role, seniority, expertise level],
in [what moment: where they are in their workflow, what just happened, what's next],
to [what decision or outcome: the single thing they need to do or decide].

Constraints:
- Platform: [mobile / desktop / responsive]
- Visual tone: [2-3 keywords max]
- Layout: [assumptions — split view, sidebar, full-bleed hero, table-first, etc.]
```

### Vague vs. specific — documented A/B test

**Vague prompt** (Vercel's test):

```
Create a user profile page
```

v0 generated a 450-line page with generic fields, no hierarchy, no actions.

**Specific prompt** (Vercel's test):

```
Build a user profile page with avatar, name, role, bio, and an edit button.

Used by a product manager reviewing their own public profile before sharing the link with a candidate,
in the moment right before they post the link in an email,
to quickly verify the bio is current and the avatar is professional.

Constraints:
- Platform: desktop-first, responsive
- Visual tone: minimal, editorial
- Layout: left-aligned, single column, max-w-2xl
```

v0 generated 298 lines, tight hierarchy, edit affordance wired up, faster generation (1m 19s vs 1m 38s), and 0.013 fewer credits used.

### Filled example — SaaS pricing page

```
Build a pricing page with three tiers (Starter, Pro, Business), monthly/annual toggle, feature comparison, and a "Talk to sales" CTA for Business tier.

Used by a finance lead at a 50-person startup evaluating tools during their annual budget review,
in the moment right after a free trial has shown the product works,
to decide whether the Pro tier covers their team or they need to talk to sales.

Constraints:
- Platform: desktop-first, responsive
- Visual tone: confident, editorial, not salesy
- Layout: three-column card grid, middle tier elevated, FAQ below the fold
```

### Filled example — data dashboard

```
Build a revenue dashboard with four KPI cards (MRR, ARR, Churn, New Logos), a 12-month revenue chart, a table of top 10 accounts by ACV, and a date-range filter.

Used by a VP of Sales at a B2B SaaS company preparing for a Monday morning pipeline review,
in the moment right before they join a 15-minute stand-up with the CEO,
to spot the single number that moved the most last week and explain it.

Constraints:
- Platform: desktop
- Visual tone: dense, analytical, Linear-inspired
- Layout: sidebar nav, KPI row top, chart middle, table bottom
```

---

## The Component Brief (for components)

Source: SurePrompts v0 Prompting Guide, April 2026.

### Fillable version

```
COMPONENT: [one-line identity]

BEHAVIOR:
- [interaction 1]
- [interaction 2]
- [keyboard flow if relevant]
- [async behavior if relevant]

STATES:
- Populated: [what data looks like]
- Loading: [skeleton / spinner / optimistic]
- Empty: [first-run state, copy and affordance]
- Error: [what went wrong, how to recover]

PROPS: [shape in plain English, not TypeScript types]

VISUAL INTENT: [2-3 tone keywords]
```

### Filled example — async user-picker combobox

```
COMPONENT: Async combobox for assigning a user to a ticket

BEHAVIOR:
- Typing filters candidates via debounced async search (300ms)
- Arrow keys navigate, Enter selects, Esc closes
- Shows recently-assigned users at top when field is focused but empty
- Selected user renders as a removable chip in the trigger

STATES:
- Populated: list of up to 50 users with avatar, name, team
- Loading: skeleton rows (5) while query is in flight
- Empty: "No matches — invite someone new" with an invite action
- Error: inline message "Couldn't load users. Retry" with a retry button

PROPS:
- currently selected user (nullable)
- array of recent user IDs
- onSelect callback
- onInvite callback

VISUAL INTENT: minimal, utilitarian, Notion-style
```

### Filled example — pricing toggle

```
COMPONENT: Monthly/annual billing toggle for a pricing page

BEHAVIOR:
- Two segmented options: "Monthly" and "Annual"
- Annual option shows a small badge: "Save 20%"
- Clicking animates prices in the pricing cards (fade + count)
- State is client-side only, no persistence needed

STATES:
- Populated: both options visible, one active
- Loading: n/a (client-only, synchronous)
- Empty: n/a
- Error: n/a

PROPS:
- current period ("monthly" or "annual")
- onChange callback

VISUAL INTENT: minimal, editorial, subtle
```

---

## Output format the skill should deliver

```
## Prompt

<fenced code block with the prompt>

## Strategy

<1-2 sentences on the key framing choice>

## After first generation

- If [likely outcome A]: [iteration prompt or Design Mode action]
- If [likely outcome B]: [fallback]
```

---

## Edit prompts (for iterating on existing generations)

When iterating, do not paste the whole prompt back. Use a scoped edit prompt:

```
In [specific component or section], [replace/update/adjust] [specific element] to [specific new state]. Keep [what should not change].
```

### Good edit prompt

```
In the pricing cards, replace the "Start Free" CTA on the Starter tier with "Get Started — Free 14 days". Keep the other two CTAs and the card layout unchanged.
```

### Bad edit prompt

```
Make the pricing page better
```

---

## Variants and A/B prompts

If the user wants multiple takes on the same surface, use this structure — same inputs, varied constraints:

```
Generate three variants of [surface] for the same user context.

Shared context:
Used by [who], in [moment], to [decision].

Variants:
1. [Tone/layout variant A]
2. [Tone/layout variant B]
3. [Tone/layout variant C]
```

### Filled example — three hero takes

```
Generate three variants of a SaaS landing hero for the same user context.

Shared context:
Used by a developer evaluating an observability tool during a 10-minute lunch break, in the moment they clicked through from a Hacker News comment, to decide whether to sign up for a trial in the next 2 minutes.

Variants:
1. Minimal: headline + subhead + one CTA, no image, centered, Linear-style
2. Demo-led: split hero with code snippet on the right, dark mode by default
3. Proof-led: headline + subhead + logo strip + one-line metric ("Teams at Vercel, Linear, and Cal.com ship 40% faster")
```
