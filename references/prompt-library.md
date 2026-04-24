# Prompt Library

Categorized v0 prompts for common surfaces. All patterns are derived from documented sources — Vercel's template gallery, Vercel's own blog examples, SurePrompts, and community guides. Copy, fill the bracketed slots, paste into v0.

**How to use:** each prompt is a *starting point*. Swap the bracketed Context of Use to match the user's actual situation — that's the lever that produces functional output.

---

## SaaS landing pages

### Minimal hero + proof + CTA

```
Build a SaaS landing page with a hero, logo strip, feature grid of six items, testimonial row, and a footer CTA.

Used by [a senior engineer evaluating an observability tool during a 10-minute break],
in the moment they clicked through from a [Hacker News discussion],
to decide whether to start a free trial in the next 2 minutes.

Constraints:
- Platform: desktop-first, responsive
- Visual tone: minimal, editorial, Linear-inspired
- Layout: centered hero, full-width logo strip, 2x3 feature grid
```

### Bold / expressive landing page

```
Build a SaaS landing page for [a budgeting app for Gen Z freelancers] with a hero, a "how it works" three-step section, a screenshot showcase, and a pricing preview.

Used by [a 24-year-old freelance designer checking out the product on their phone at a coffee shop],
in the moment they [saw an Instagram ad and tapped through],
to decide whether the product is for someone like them.

Constraints:
- Platform: mobile-first, responsive
- Visual tone: bold, expressive, high-saturation
- Layout: full-bleed hero, alternating left/right sections, prominent CTAs
```

### Developer-tool landing page

```
Build a developer-tool landing page with a hero showing a code snippet, a four-feature technical grid, a "Get started in 30 seconds" code block, and a footer.

Used by [a platform engineer evaluating a new CI tool],
in the moment they [are comparing three options in open browser tabs],
to decide whether to spend 15 minutes trying the quickstart.

Constraints:
- Platform: desktop-first, responsive
- Visual tone: technical, dark-mode default, monospace accents
- Layout: split hero (copy left, code right), no stock photos
```

---

## Dashboards

### Analytics dashboard with KPIs and charts

```
Build an analytics dashboard with four KPI cards (MRR, ARR, Churn, New Signups), a 12-month revenue line chart, a traffic-source bar chart, and a recent-activity feed.

Used by [a VP of Growth at a Series B SaaS company],
in the moment they [are prepping for a weekly leadership standup],
to spot the single metric that moved most last week and explain why.

Constraints:
- Platform: desktop
- Visual tone: dense, analytical, Linear-inspired
- Layout: sidebar nav, KPI row top, two charts side-by-side, activity feed right rail
```

### Admin / operations dashboard

```
Build an admin dashboard for [content moderation] with a queue of pending items, filter chips (type, priority, submitted date), bulk actions (approve, reject, escalate), and a quick-preview drawer on row click.

Used by [a trust & safety operator on their second-week shift],
in the moment they [are working through the morning backlog],
to process 50 items in under 30 minutes with keyboard shortcuts.

Constraints:
- Platform: desktop
- Visual tone: utilitarian, high-information-density, keyboard-first
- Layout: sidebar nav, filter bar top, virtualized table, right-side drawer for previews
```

---

## Data tables

### Full-featured data table (shadcn/TanStack pattern)

```
Build a data table of [customer accounts] with column sorting, faceted filters (status, segment, owner), a global search, bulk select with actions, pagination, and column visibility toggle.

Used by [a customer success lead reviewing at-risk accounts],
in the moment they [are preparing for a weekly CSM sync],
to identify the 5 accounts that need intervention this week.

Constraints:
- Platform: desktop
- Visual tone: utilitarian, Linear/Retool-style
- Layout: filter bar top, table fills remaining space, row actions in an overflow menu, URL state for filters
```

### Lightweight read-only table

```
Build a read-only table of [shipping orders] with filter chips, sortable columns, and a simple pagination footer. No bulk actions.

Used by [a logistics coordinator auditing yesterday's shipments],
in the moment they [are pulling data for an EOD report],
to quickly find and export the 3-5 orders that were delayed.

Constraints:
- Platform: desktop
- Visual tone: minimal, print-friendly
- Layout: full-width table, export button top-right
```

---

## Forms and wizards

### Multi-step onboarding wizard

```
Build a 4-step onboarding wizard for [a team collaboration tool] with progress indicator, a step for workspace name, a step for inviting teammates (email chips), a step for picking a template, and a summary/confirm step.

Used by [a first-time user who just signed up],
in the moment they [are setting up the product for their 8-person team for the first time],
to get to the first "aha" moment in under 3 minutes.

Constraints:
- Platform: responsive
- Visual tone: welcoming, minimal, confidence-building
- Layout: centered card max-w-xl, progress bar top, back/next buttons bottom, summary review on final step
```

### Settings form with sections

```
Build a settings page for [user account preferences] with a left sidebar navigation (Profile, Notifications, Billing, Security, Team), and right-side form sections. Each section has a "Save changes" button that's only enabled when the form is dirty.

Used by [an established user updating their notification preferences after getting annoyed by too many emails],
in the moment they [are in settings for the first time in 3 months],
to turn off weekly digest emails without disabling critical alerts.

Constraints:
- Platform: desktop-first, responsive
- Visual tone: minimal, utilitarian, Notion-style
- Layout: left sidebar nav, right scrollable form, save button per section
```

---

## Auth UIs

### Login with social + email

```
Build a login page with Google OAuth button, GitHub OAuth button, divider, then email + password fields with a "Forgot password?" link and a "Create account" link below.

Used by [a returning user on their work laptop],
in the moment they [clicked a protected link in an email],
to sign in quickly and get back to whatever they were doing.

Constraints:
- Platform: responsive
- Visual tone: minimal, trustworthy
- Layout: centered card max-w-sm on full-height background, product logo above card
```

### Sign-up with validation

```
Build a sign-up page with email, password (with strength meter), confirm password, checkbox for terms, and a "Create account" button. Include inline validation messages for each field and a success state that redirects to onboarding.

Used by [a new user who clicked "Start free" from the landing page],
in the moment they [are 30 seconds from their first product interaction],
to create an account without friction or confusion.

Constraints:
- Platform: responsive
- Visual tone: minimal, encouraging
- Layout: centered card, error messages below fields in subtle red, success toast on completion
```

---

## AI chat interfaces

### Streaming chat with AI SDK

```
Build an AI chat interface with a message list (user and assistant bubbles), a streaming indicator while the assistant is thinking, a multi-line input at the bottom with a send button, and a "Stop generating" button that appears during streaming. Use AI SDK v6 useChat hook patterns.

Used by [a knowledge worker querying their internal wiki via an AI assistant],
in the moment they [are trying to find an answer to a procedural question],
to get a cited answer in under 10 seconds.

Constraints:
- Platform: desktop-first, responsive
- Visual tone: minimal, ChatGPT-style
- Layout: full-height chat column, input pinned bottom, optional right-side citation panel
```

### Chat with tool calls

```
Build an AI chat interface that shows tool calls inline. When the assistant invokes a tool, show an expandable card with the tool name, inputs, and results. Use AI SDK v6 patterns with message parts for reasoning, text, and tool-ui.

Used by [a developer debugging an AI agent's behavior],
in the moment they [are reviewing how the agent solved a user request],
to trace which tools were called and what they returned.

Constraints:
- Platform: desktop
- Visual tone: technical, dense, dev-tool aesthetic
- Layout: single-column chat with nested tool cards, monospace font for tool inputs/outputs
```

---

## E-commerce

### Product detail page (PDP)

```
Build a product detail page for [a piece of apparel] with a gallery (main image + 4 thumbnails), product title, price with strike-through original price, size selector, color swatches, "Add to cart" button, expandable description, and a "You might also like" row of 4 products below.

Used by [a shopper comparing two similar items on mobile],
in the moment they [tapped a result from a search page],
to decide if this is the right size and color to buy.

Constraints:
- Platform: mobile-first, responsive
- Visual tone: editorial, fashion-catalog
- Layout: gallery top, details below on mobile; side-by-side on desktop; sticky "Add to cart" on mobile scroll
```

### Cart with line items

```
Build a shopping cart page with a list of line items (thumbnail, name, variant, qty selector, unit price, line total, remove button), an order summary card on the right (subtotal, shipping, tax, total, promo code input, checkout button), and an empty state.

Used by [a shopper reviewing their cart before checkout],
in the moment they [are about to make a $200 purchase],
to confirm items and totals before committing.

Constraints:
- Platform: responsive
- Visual tone: clean, trustworthy, retail-standard
- Layout: two-column on desktop (items left, summary right), stacked on mobile with summary sticky bottom
```

---

## Pricing

### Three-tier pricing with toggle

```
Build a pricing page with three tiers (Starter free, Pro $29/mo, Business custom), a monthly/annual toggle (20% off annual), a feature comparison table below the cards, and an FAQ section at the bottom.

Used by [a finance lead at a 50-person startup],
in the moment they [are evaluating the product after a successful 14-day trial],
to decide whether Pro covers the team or they need to book a sales call.

Constraints:
- Platform: desktop-first, responsive
- Visual tone: confident, editorial, not salesy
- Layout: three-column card grid with middle tier elevated, comparison table below, FAQ accordion at bottom
```

---

## Empty / loading / error states

### Empty state for a first-run list

```
Build an empty state for [a project list] that appears when the user has no projects yet. Show an illustration or icon, a headline ("No projects yet"), a one-sentence description of what a project is, and a primary "Create your first project" button with a secondary "Import from GitHub" button.

Used by [a new user who just completed onboarding],
in the moment they [are seeing the main app view for the first time],
to take their first real action inside the product.

Constraints:
- Platform: responsive
- Visual tone: welcoming, encouraging
- Layout: centered content, max-w-md, primary CTA prominent
```

### Loading skeleton for a dashboard

```
Build a loading skeleton for a dashboard that has four KPI cards, a chart, and a data table. The skeleton should match the final layout exactly so nothing shifts when data loads.

Used by [a returning user on a slow connection],
in the moment they [just clicked into the dashboard],
to have visual confirmation that the page is loading.

Constraints:
- Platform: desktop-first, responsive
- Visual tone: subtle, non-distracting
- Layout: exact match of the final dashboard layout, gray pulse animation
```

---

## Aesthetic anchors (style direction snippets)

Swap these into the Visual Tone constraint when the user names a specific aesthetic. Source: `fabricioctelles/vibe-styles` community collection.

| Aesthetic | Keyword set |
|---|---|
| Linear-inspired | minimal, editorial, tight typography, cool neutrals, subtle motion |
| Notion-style | utilitarian, paper-white, system font, generous line-height, no shadows |
| Vercel / Geist | minimal, black and white, geometric, mono accents |
| Apple / iOS | soft shadows, rounded corners (xl+), SF-like typography, layered translucency |
| Brutalist | thick borders, black and white, raw type, no rounding, confrontational |
| Glassmorphism | frosted blur, translucent surfaces, gradient backgrounds, soft glow |
| Vaporwave | pastel pink + cyan + purple, retro grids, chrome text, 80s grid horizon |
| CLI / terminal | monospace, dark background, green-on-black or amber, scanline texture |
| Editorial / magazine | serif display fonts, wide margins, drop caps, asymmetric layout |
| Warm minimal | cream backgrounds, terracotta accents, rounded but not playful, soft shadows |

### Using aesthetic anchors in prompts

```
Visual tone: [aesthetic name] — [2-3 keyword expansion]
```

Example:

```
Visual tone: Linear-inspired — minimal, editorial, tight typography, cool neutrals
```
