# Anti-Patterns

Common v0 prompting failures, why they fail, and the fix. Use this file when reviewing an existing prompt or debugging a disappointing v0 generation.

---

## 1. One-word prompts

**Example:** `dashboard`

**Why it fails:** No Product Surface specificity, no Context of Use, no Constraints. v0 generates a generic template that looks like every other dashboard.

**Fix:** Expand into the Three-Input Template. At minimum, name the data shape (4 KPIs? which ones?), the user (analyst? executive?), and the moment (daily standup? end-of-quarter review?).

---

## 2. Stack restatement

**Example:** `Build a landing page using Next.js with App Router, TypeScript, Tailwind CSS, shadcn/ui components, and Lucide icons. Use Server Components where possible and make it responsive.`

**Why it fails:** v0 already uses all of this by default. Every word of stack restatement pushes the actually-useful context further down the prompt, where v0 weights it less.

**Fix:** Delete the stack line entirely. Lead with the Product Surface and Context of Use.

---

## 3. Negative-only prompts

**Example:** `Don't use blue, don't use cards, don't make it look generic.`

**Why it fails:** v0 interprets negative instructions weakly. Vercel's own A/B test showed "DO NOT mention Gemini" failed repeatedly in their test; describing positive content worked. The model has to first imagine the forbidden thing, then suppress it — and suppression is unreliable.

**Fix:** Reframe as positive instruction.

- ❌ "Don't use blue" → ✅ "Warm neutral palette with terracotta accent"
- ❌ "Don't use cards" → ✅ "Use a single editorial column with generous whitespace"
- ❌ "Don't make it generic" → ✅ "Visual tone: Linear-inspired — minimal, editorial, tight typography"

---

## 4. Screenshot without text brief

**Example:** User pastes a screenshot of a competitor's page with no text.

**Why it fails:** v0 reads the image but can't infer *intent*. It will try to match visuals without knowing which aspects matter (the layout? the typography? the information density? the tone?).

**Fix:** Pair the image with a Three-Input brief that explicitly calls out what to take from the reference.

```
Here's a reference image. Take from it: [the split-hero layout, the dense feature grid, the muted color palette]. Don't take from it: [the specific copy, the stock photo, the footer pattern].

[Full Three-Input brief follows]
```

---

## 5. Undefined states

**Example:** `Build a data table of customers with columns for name, email, signup date, and status.`

**Why it fails:** v0 renders the happy path only — a table full of rows. When you deploy and a new customer has no data, or the query fails, or the list is empty, there's no UI for it.

**Fix:** Always name the four states for any data surface.

```
STATES:
- Populated: table with rows of data
- Loading: skeleton rows while data is fetching
- Empty: "No customers yet — import your first" with import button
- Error: inline message with retry button
```

---

## 6. Multi-surface prompts

**Example:** `Build the landing page, the pricing page, and the dashboard for our app.`

**Why it fails:** v0 generates all three but each is shallow, they don't share design tokens cleanly, and iterating on one often regresses another.

**Fix:** One surface per prompt. Build the first, lock it, then prompt the next *with a reference to the established design direction*.

```
[Prompt 1: landing page — full Three-Input]

[After it generates, in a follow-up:]
Now build the pricing page. Match the design direction from the landing page: [call out the 2-3 visual choices to carry over — "same editorial tone, same Linear-inspired typography, same warm neutral palette"].

[Pricing Three-Input follows]
```

---

## 7. Fighting the stack

**Example:** `Build this in Vue with Tailwind.` or `Use styled-components instead of Tailwind.` or `Store cart state in localStorage.`

**Why it fails:** v0 is React/Next.js-only, uses Tailwind, and doesn't persist to localStorage in generated apps. Asking for these produces either rejection or awkward workarounds.

**Fix:**
- Non-React framework → route to Bolt.new or Lovable instead
- Non-Tailwind CSS → v0 is the wrong tool
- Client-side persistence → structure the prompt to assume a backend; mention "this will connect to Supabase" and let v0 scaffold the right shape

---

## 8. Vague visual tone

**Example:** `Make it modern and clean.`

**Why it fails:** "Modern and clean" describes ~80% of the UI ever shipped. v0 has no signal to pick a direction, so it defaults to its most common pattern.

**Fix:** Pick 2-3 specific keywords from a named aesthetic. Examples:

- ✅ "Linear-inspired — minimal, editorial, tight typography, cool neutrals"
- ✅ "Warm minimal — cream background, terracotta accent, rounded but not playful"
- ✅ "Developer-tool — dark mode default, monospace accents, technical, no stock imagery"

See `references/prompt-library.md` for the aesthetic anchor list.

---

## 9. Placeholder copy

**Example:** `Hero section with headline "Your Awesome Product" and subtext "The best thing ever" and CTA "Click here".`

**Why it fails:** v0 produces generic spacing, generic hierarchy, and you learn nothing about how the real copy will behave in the layout. Two-line headlines break. Long CTAs wrap. Real content reveals these before you ship.

**Fix:** Use real (or realistic draft) copy.

- ❌ "Hero with headline, subtext, CTA"
- ✅ "Headline: 'Ship interfaces in minutes, not days.' Subtext: 'Generate production-ready React components from a single prompt.' CTA: 'Try for free — no card.'"

---

## 10. Kitchen-sink follow-ups

**Example after a first generation:**

```
Change the headline, make the CTA bigger, add a video to the hero, move the pricing section above the features, change the color palette to be more vibrant, add testimonials, make it dark mode, and add a mobile menu.
```

**Why it fails:** v0 attempts all of it, does some well, regresses on others, and you can't tell which instruction caused which problem.

**Fix:** One logic change per prompt. Batch cosmetic stuff in Design Mode. If you *must* make multiple changes in one prompt, number them and keep it to 2-3:

```
Make these three changes, in order:
1. Replace the hero headline with "Ship interfaces in minutes"
2. Add a 4-item logo strip directly below the hero
3. Change the primary button color to terracotta (#EA580C)

Keep everything else unchanged.
```

---

## 11. Asking for 15 components in one prompt

**Example:** `Build a SaaS app with auth, onboarding, dashboard, settings, billing, team management, and admin panel.`

**Why it fails:** Same as #6 — multi-surface prompts. v0 might generate a stub of each but none will be deep enough to use.

**Fix:** Sequence. Start with the most important single surface. Get it right. Then add the next. For full apps, consider starting with v0's Auto mode and a high-level brief, then forking into focused prompts for each surface.

---

## 12. Fighting v0 on color

**Example:** `Make all the primary buttons bright indigo.`

**Why it fails:** v0's system prompt explicitly avoids indigo and blue by default. When you insist, you sometimes get it; sometimes you get a compromise; sometimes you get neutrals back. Results are unreliable.

**Fix:** Provide a complete palette with semantic roles, not just one color.

```
Palette:
- Background: #FAFAF9
- Foreground: #0C0A09
- Primary: #4F46E5 (indigo — use for primary CTAs)
- Secondary: #F4F4F5
- Accent: #06B6D4

Apply Primary to all primary CTAs and active nav states.
```

---

## 13. Over-specifying implementation

**Example:** `Use useState with a useEffect that fetches from /api/users with fetch() and then parses with .json() and sets loading state to false in a finally block.`

**Why it fails:** You're describing code, not intent. v0 is a code generator — let it generate. Over-specification produces awkward, verbose output that fights v0's own preferred patterns.

**Fix:** Describe behavior, not implementation.

- ❌ "Use useState with useEffect..."
- ✅ "Fetch users from an API on mount; show a loading skeleton while fetching; show an error with retry if the fetch fails."

---

## 14. Assuming v0 remembers earlier decisions

**Example:** After 8 iterations, prompting `Make the headline match the others.`

**Why it fails:** v0's context window is finite. After ~20 versions, earlier decisions get squeezed out. "The others" may not mean what you think.

**Fix:** Re-ground with specifics. Copy the desired headline pattern directly into the prompt.

```
Change the CTA headline on the pricing page to match the hero headline pattern: sentence case, no period, 6-9 words. Current hero headline: "Ship interfaces in minutes, not days."
```

---

## 15. Skipping the Context of Use

**Example:** `Build a settings page with profile, notifications, and billing sections.`

**Why it fails:** You've nailed Product Surface and implied Constraints, but with no Context of Use, v0 produces a generic settings page. It can't know whether to optimize for fast-editing (advanced user) or careful explanation (new user).

**Fix:** Always include the "Used by ... in the moment ... to ..." block.

```
[Product surface...]

Used by an established user updating their notification preferences after getting annoyed by too many emails, in the moment they are in settings for the first time in 3 months, to turn off weekly digest emails without disabling critical alerts.

[Constraints...]
```

The Context of Use is the single biggest lever. Never skip it.
