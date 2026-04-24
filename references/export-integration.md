# Export & Next.js Integration

The complete checklist for moving v0 output into a production Next.js codebase. Sources: shadcn/ui docs, v0.app docs, and common export-failure community threads.

---

## The canonical export flow

v0 supports three export paths. Use the shadcn CLI for 90% of cases.

### Path 1 — shadcn CLI (recommended)

```bash
# If the repo doesn't have shadcn yet:
pnpm dlx shadcn@latest init

# Then, for each v0 block you want to add:
npx shadcn@latest add "https://v0.app/chat/b/<BLOCK_ID>?token=..."
```

You get the block ID + token from v0's "Add to Codebase" button.

### Path 2 — GitHub sync (for continuous development)

If your Vercel account is connected and your v0 chat has Git enabled (Feb 2026 release), each chat lives on a branch (`v0/main-abc123`). To merge:

```bash
git fetch origin
git checkout v0/main-abc123
# review
git checkout main
git merge v0/main-abc123
```

v0 auto-commits every change on the branch but never pushes to main. Merging requires an explicit PR.

### Path 3 — Download as ZIP

For one-off exports or when you don't want to connect anything:

1. In v0, click the download icon in the top-right
2. Extract the ZIP
3. Copy relevant files into your existing project (usually `components/`, `app/`, `lib/`)

---

## Pre-export checklist

Before running the shadcn CLI:

- [ ] Commit or stash current work in the target repo
- [ ] Run `git status` — clean working tree preferred
- [ ] Note your existing React, Next.js, and shadcn versions (`package.json`)
- [ ] Note your existing Tailwind version (v3 or v4 — different migration paths)

---

## The 18-step integration checklist

After running the shadcn CLI command:

1. **Verify `components.json`** was created/updated with `"rsc": true`, correct `aliases`, and matching `baseColor`.
2. **Check `tsconfig.json`** has `"@/*"` path alias (shadcn expects this).
3. **Install any new dependencies** — the CLI prompts; review before accepting.
4. **Resolve peer dependency warnings** — on React 19, use `npm install --legacy-peer-deps` if npm complains. pnpm handles it more gracefully.
5. **Move misplaced files** — shadcn CLI places everything under `components/`. Page-level blocks belong in `app/`:
   - `components/login-page.tsx` → `app/login/page.tsx`
   - `components/dashboard.tsx` → `app/dashboard/page.tsx`
6. **Replace mock data with real fetches** — v0 hardcodes arrays like `const customers = [{...}, {...}]`. Move to `lib/data.ts` with a cached fetcher:
   ```ts
   import { cache } from 'react'
   export const getCustomers = cache(async () => {
     // real fetch
   })
   ```
7. **Audit `"use client"` directives** — v0 over-uses these. If the component has no hooks, remove `"use client"` to keep it a Server Component. Split interactive bits into small client-wrapper components.
8. **Add `loading.tsx` per route** — v0 rarely scaffolds these.
9. **Add `error.tsx` per route** — same.
10. **Add `metadata` exports** — v0 skips SEO metadata. Add `title`, `description`, `openGraph` to each page.
11. **Swap fonts to `next/font/google`** — v0 uses Geist by default, which may not match your brand. If swapping, update `app/layout.tsx`:
    ```ts
    import { Inter } from 'next/font/google'
    const inter = Inter({ subsets: ['latin'] })
    ```
12. **Wire real auth** — v0 stubs auth. Integrate Clerk, Supabase Auth, or Auth.js:
    - Wrap server components with `auth()` checks
    - Wrap client components with auth context
    - Redirect unauthenticated users at the middleware level
13. **Replace placeholder images** — swap `/placeholder.svg?...` with real assets in `public/` or your CDN.
14. **Set up env vars** — `vercel env pull .env.local` if Vercel-connected, or manually create `.env.local` with:
    ```
    DATABASE_URL=
    AUTH_SECRET=
    # ... etc
    ```
15. **Check for deprecated packages:**
    - `tailwindcss-animate` → swap to `tw-animate-css`
    - `toast` (old shadcn) → swap to `sonner`
16. **Run `tsc --noEmit`** — catch type errors the v0 editor didn't show.
17. **Run `next build` locally** — catches RSC/client boundary issues, missing env vars, and Next.js-specific errors before deploy.
18. **Commit with a descriptive message** — `feat: add dashboard from v0 [chat-abc123]` — future-you will want the v0 chat reference.

---

## Tailwind version gotchas

### If your target repo is Tailwind v3 and v0 output is v4

v0 defaults to Tailwind v4 which uses `@theme` directive in `globals.css`. If you merge v4-flavored output into a v3 project, colors and sizing will break.

**Fix:** Upgrade the target repo first:

```bash
pnpm dlx @tailwindcss/upgrade
```

Review the diff carefully. The upgrade tool handles most of it but check custom plugin configs.

### If your target repo is Tailwind v4 and v0 output matches

Straightforward — theme tokens defined in `globals.css` `@theme { ... }` block carry over cleanly.

---

## `components.json` conflicts

The `cssVariables` and `baseColor` values in `components.json` cannot be changed after init without reinstalling every shadcn component. If v0's exported config disagrees with your existing one, pick one and commit:

**Keep your existing config:** don't overwrite `components.json`; add v0's components one-by-one and manually adjust color tokens to match.

**Adopt v0's config:** back up your existing components, overwrite `components.json`, reinstall all shadcn components via the CLI. Rebuild and retest.

---

## Refactoring v0 output to production patterns

v0 generates working React, but it's prototype-grade. Before shipping, pass each file through this lens:

### Client components → Server components

```tsx
// v0 output (over-clients)
"use client"
export default function PricingCards({ plans }: { plans: Plan[] }) {
  return <div>{plans.map(...)}</div>
}

// Refactored — plain Server Component
export default function PricingCards({ plans }: { plans: Plan[] }) {
  return <div>{plans.map(...)}</div>
}
```

Only keep `"use client"` on components that actually use hooks (`useState`, `useEffect`, event handlers).

### Hardcoded data → fetched data

```tsx
// v0 output
const customers = [
  { id: 1, name: "Acme" },
  { id: 2, name: "Globex" },
]

// Refactored
import { getCustomers } from '@/lib/data'
export default async function CustomersPage() {
  const customers = await getCustomers()
  return <Table data={customers} />
}
```

### Client-side loading → Suspense boundaries

```tsx
// v0 output (client-side loading)
"use client"
export default function Page() {
  const [data, setData] = useState(null)
  useEffect(() => { fetch(...).then(setData) }, [])
  if (!data) return <Skeleton />
  return <List items={data} />
}

// Refactored (server + Suspense)
export default function Page() {
  return (
    <Suspense fallback={<Skeleton />}>
      <List />
    </Suspense>
  )
}

async function List() {
  const data = await getData()
  return <ul>{data.map(...)}</ul>
}
```

---

## Things v0 struggles with — write these locally

Categories where v0 output is unreliable or missing entirely:

- **Parallel Routes** (`@modal`, `@auth`) — rare in v0 output, usually needs manual construction
- **Intercepting Routes** (`(.)photo/[id]`) — v0 doesn't scaffold these correctly
- **Middleware** (`middleware.ts`) — write locally for auth, rate limiting, geolocation
- **Server Actions with complex validation** — v0 generates the shell; wire Zod + error handling locally
- **Streaming UI with custom loading states** — v0 does basic Suspense; custom streaming UX is manual
- **Internationalization** — v0 doesn't scaffold i18n routing or translation hooks
- **Testing** — Playwright/Vitest setup is local work

Plan your architecture accordingly: brief v0 for the visible surface, then layer these capabilities locally.

---

## Post-export troubleshooting

### "Module not found: @/components/ui/button"

Path alias not set. Check `tsconfig.json` has `"@/*": ["./*"]` under `compilerOptions.paths`.

### "Cannot find module 'tailwindcss-animate'"

Deprecated. Swap to `tw-animate-css` in `package.json` and re-run install.

### Styles look broken after export

Usually a Tailwind version mismatch. Run `@tailwindcss/upgrade` on the target repo, or manually align versions.

### Server components throwing "useState is not a function"

v0 added `"use client"` somewhere you removed it, or vice versa. Audit every file for correct client/server boundaries.

### Peer dependency errors on install

React 19 + older shadcn components. Use `--legacy-peer-deps` with npm, or switch to pnpm, which handles peer deps more gracefully.
