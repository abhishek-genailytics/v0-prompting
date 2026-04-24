# Vercel Deployment

Deploying v0 output to Vercel and integrating with Vercel's platform features. Sources: Vercel docs, Vercel blog, Vercel MCP docs.

---

## Three deployment paths from v0

| Path | Best for | Command / action |
|---|---|---|
| **v0 in-app Publish** | Quick share with stakeholders, claimable previews | Click "Publish" in v0 |
| **Git-synced deploy** | Continuous development with real PRs | Connect GitHub in v0, then Vercel auto-deploys on push |
| **Export → Vercel CLI** | Full local control, custom CI | `vercel` / `vercel --prod` from a local clone |

---

## Path 1 — In-app Publish + Claim

This is v0's signature shipping flow. It produces a live URL on `*.vercel.app` that can be claimed by the user's Vercel account later.

### How it works

1. Click **Publish** in v0
2. v0 creates a deployment under a Vercel-managed project
3. v0 gives you the preview URL and a claim URL: `https://vercel.com/claim-deployment?code=...`
4. Anyone with the claim URL can transfer ownership to their own Vercel account
5. All connected resources (Postgres, Auth, Blob) transfer atomically with the project

30%+ of Vercel deployments are now agent-initiated via this flow. It's especially useful for:

- Demos with prospects or PMs before the user has a Vercel account
- Transferring client work cleanly (you build, client claims)
- Shipping quick prototypes without touching Git

### When to claim

Claim when you're ready to:

- Add a custom domain
- Enable Vercel Analytics / Speed Insights
- Configure production-grade env vars
- Integrate with other Vercel services (KV, Blob, Postgres via Neon)

---

## Path 2 — Git-synced deploy

v0 → GitHub → Vercel, with v0 writing to a feature branch and Vercel auto-deploying preview URLs per commit.

### Setup

1. In v0, connect your GitHub account (Settings → Integrations)
2. Enable Git for your chat — each chat now corresponds to a branch (`v0/main-<chat-id>`)
3. Connect your repo to Vercel (Vercel → Add New Project → Import Git Repository)
4. Every v0 change commits to the branch; Vercel deploys a preview URL
5. When ready, open a PR (v0's Publish button becomes "Open PR" when Git-connected)

### Merge discipline

- v0 never pushes to `main` directly
- Always review the PR before merging
- If v0 made unrelated changes (it sometimes does), split the PR: cherry-pick the intended changes into a clean branch

---

## Path 3 — Local export + Vercel CLI

For teams that want full control over CI/CD, env var management, and deployment timing.

```bash
# From your local repo after exporting v0 output:
npm install -g vercel
vercel login
vercel link             # link to existing Vercel project or create new
vercel env pull         # pull env vars to .env.local
vercel                  # deploy preview
vercel --prod           # deploy to production
```

---

## Environment variables

### Pulling env vars locally

If your project is Vercel-connected, sync env vars to your local env:

```bash
vercel env pull .env.local
```

This pulls Development env vars by default. For Preview or Production:

```bash
vercel env pull .env.local --environment=preview
vercel env pull .env.local --environment=production
```

### What v0 sets automatically

When you connect a Vercel integration (like Neon or Supabase) from v0's Projects panel, v0 sets:

- `DATABASE_URL`
- `POSTGRES_URL` / `POSTGRES_PRISMA_URL` (for Neon)
- Integration-specific tokens (Supabase keys, Upstash tokens, etc.)

These appear in both v0's environment and Vercel's project settings.

### Manual env vars to set after export

- `AUTH_SECRET` — generate with `openssl rand -base64 32`
- `AUTH_URL` — your production URL
- Provider-specific auth keys (Clerk, Auth0, etc.)
- API keys for AI providers (`OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, or use `AI_GATEWAY_API_KEY` instead)

---

## Vercel integrations (April 2026 status)

**Active and recommended:**

| Service | Purpose | Notes |
|---|---|---|
| Neon | Postgres database | Native integration replaced deprecated Vercel Postgres |
| Upstash Redis | KV / caching | Replaces deprecated Vercel KV |
| Vercel Blob | File storage (images, uploads) | Active, production-ready |
| Edge Config | Low-latency feature flags and config | Active |
| Vercel AI Gateway | Unified AI provider API | GA; use `AI_GATEWAY_API_KEY` + model strings like `anthropic/claude-opus-4.6` |
| Vercel Analytics | Page view and Web Vitals | Free tier available |
| Speed Insights | Core Web Vitals monitoring | Free tier available |

**Deprecated — migrate if still using:**

| Deprecated | Migrate to |
|---|---|
| Vercel KV | Upstash Redis (native integration) |
| Vercel Postgres | Neon (native integration) |

---

## Vercel MCP server

Vercel offers an MCP server at `https://mcp.vercel.com` that lets AI agents (Claude, Cursor, etc.) manage Vercel projects. Public beta as of April 2026.

### Install

For Claude Code:

```bash
claude mcp add --transport http vercel https://mcp.vercel.com
```

For other MCP-compatible clients, use the one-liner:

```bash
npx vercel-add-mcp -y
```

OAuth flow on first use — authenticate your Vercel account.

### What it exposes

| Tool | What it does |
|---|---|
| `list_projects` | List your Vercel projects |
| `list_deployments` | List deployments for a project |
| `get_deployment` | Fetch details of a specific deployment |
| `get_deployment_build_logs` | Read build logs (catches build failures) |
| `get_runtime_logs` | Read runtime logs (catches prod errors) |
| `get_access_to_vercel_url` | 23-hour bypass URL for password-protected previews |
| `deploy_to_vercel` | Trigger a deploy from the current project |
| `search_vercel_documentation` | Semantic search over Vercel docs |

### When it helps

- After a v0 export, use `get_deployment_build_logs` if the first deploy fails — saves you context-switching to the Vercel dashboard
- `get_runtime_logs` to debug prod errors without leaving your editor
- `get_access_to_vercel_url` to share a protected preview with a PM without removing the password

---

## Custom domains

After claiming (or in a Git-synced project):

1. Vercel dashboard → your project → Settings → Domains
2. Add your domain
3. Configure DNS (Vercel shows the exact records to add)
4. Wait for SSL provisioning (usually 1-2 minutes)

For apex domains, use `ALIAS` or `ANAME` records. For subdomains, use `CNAME`.

---

## Production-ready checklist before `--prod`

- [ ] Run `npm run build` locally — no errors
- [ ] Env vars set for Production environment in Vercel dashboard
- [ ] Auth fully wired (not stubs from v0)
- [ ] Placeholder images replaced with real assets
- [ ] `metadata` exports on every page
- [ ] `loading.tsx` and `error.tsx` per route
- [ ] Database migrations run (if using Neon / Supabase)
- [ ] Rate limiting in middleware (if public-facing)
- [ ] Analytics enabled (Vercel Analytics or your choice)
- [ ] Custom domain configured (if not using `*.vercel.app`)
- [ ] Preview deploy tested end-to-end (including auth, payments, email flows)

---

## Rollback

If a production deploy breaks:

```bash
# Via CLI
vercel rollback

# Via dashboard
# Deployments → click the last known-good deploy → Promote to Production
```

Vercel's rollback is instant — the previous deployment's URL becomes production again. This is one of Vercel's strongest features; use it freely when something goes wrong.
