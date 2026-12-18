# Estado atual do projeto

> Movido integralmente de `CLAUDE.md` (seção "Current state (as of 2026-07-16)"), sem reescrita. Texto datado.

> **Desatualizado (verificado em 2026-12-18):** `TODO.md` marca as fases 9 a 14 como concluídas (data rooms, monetização, redesign visual, feed de atividade, inventário global de links, contatos), `infra/migrations/` vai até a 036 e existe a feature `enforce-allow-download` em `.specs/`. O texto abaixo foi mantido como estava, sem reescrever a história.

Completed: user registration, login, session auth middleware, profile get/update,
logout, authorization guards, soft-delete accounts, rate limiting, pre-Phase-3
security hardening, Phase 3 (documents: S3/MinIO-backed upload, validation,
CRUD API), Phase 4 (share links: CRUD, password/expiry/revocation, public
share endpoint), Phase 5 (analytics: view recording with 30-min dedup,
per-link and per-document aggregation), Phase 6 (full frontend: App
Router + Tailwind v4/shadcn foundation, auth forms, dashboard, document
detail/share links, public PDF viewer, analytics visualization, account
settings), Phase 7 (engagement/trust/growth: view notifications, per-page
heatmaps, composite engagement score, NDA gate, watermarking, email
allow-list, custom branding, OG meta tags, duplicate-link-settings), and
Phase 8 (AI features: auto-summarization, summary endpoint, viewer chat
(RAG) with SSE streaming, analytics insights, drop-off suggestions,
AI-drafted follow-up email suggestions — bring-your-own-key model, each
document owner pastes their own Anthropic API key in Settings
(encrypted at rest via `infra/encryption.ts`/`ENCRYPTION_KEY`), and every
AI feature on their documents runs against that key; features degrade
gracefully — fire-and-forget ones (summarization, insights) silently
no-op, synchronous ones (chat, follow-up email) return a clear `503` —
when the owner hasn't configured one).
Next up: Phase 9 (team workspaces & data rooms) or Phase 10
(monetization) — see `TODO.md` for the full phased roadmap and
`user-stories/phase-6-frontend/` for the per-block Phase 6 specs (each has
a 2026-07-13 alignment note reconciling it with the App Router / shadcn
decisions).
