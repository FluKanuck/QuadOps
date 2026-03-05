---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8]
inputDocuments:
  - _bmad-output/planning-artifacts/product-brief-QuadOps-2025-03-04.md
  - _bmad-output/planning-artifacts/prd.md
  - _bmad-output/planning-artifacts/ux-design-specification.md
workflowType: 'architecture'
project_name: 'QuadOps'
user_name: 'BMad'
date: '2025-03-04'
lastStep: 8
status: 'complete'
completedAt: '2025-03-04'
---

# Architecture Decision Document

_This document builds collaboratively through step-by-step discovery. Sections are appended as we work through each architectural decision together._

---

## Project Context Analysis

### Requirements Overview

**Functional Requirements:**

Forty FRs span: Fleet (create/view/update/search, repairs, status, location); Equipment (same plus links to personnel/projects/clients); Personnel (records, safety training with expiry dates, HR items, availability); CRM (contacts, accounts, client site rules linked to personnel); Cost Estimates (create, link to entities, PDF export, status tracking); Field Report Integration (view, filter, assign follow-up from desktop); Notifications (renewal alerts, configurable lead time); Multi-User & Offline (simultaneous use, offline cache, sync, conflict resolution, record history); App Lifecycle (version check, update notification); Access (dashboards, role-based visibility).

**Non-Functional Requirements:**

- **Performance:** Actions within 3 seconds; 4 concurrent users; offline cache load within 5 seconds; sync within 60 seconds for typical daily change volume.
- **Security:** Encryption at rest and in transit; RBAC (GM, Operations Manager, Scheduler, admin); no plain-text credentials or local cache.
- **Integration:** Reliable PWA integration with clear error handling and retry behavior.
- **Reliability:** Regular backups, documented recovery; user-facing conflict resolution; graceful handling when version check fails at startup.
- **Usability:** Core tasks completable in under 5 steps; clear renewal notification and conflict resolution flows.

**Scale & Complexity:**

- Primary domain: Full-stack desktop application (Windows client + self-hosted backend + database)
- Complexity level: Medium
- Estimated architectural components: Desktop client (Windows), backend API/server, database, offline sync engine, PWA integration layer, PDF generation

### Technical Constraints & Dependencies

- **Platform:** Windows desktop only for MVP; Mac/Linux out of scope.
- **Hosting:** Self-hosted, on-premises; no per-seat SaaS.
- **Cost constraint:** Low cost or no cost — prioritize free/open-source tools, libraries, and services.
- **Integration:** fieldops-reporting PWA (integration approach flexible per PRD).
- **Export:** PDF export for cost estimates.
- **Offline:** Data cached locally; attachments not available offline; sync and conflict resolution required.

### Cross-Cutting Concerns Identified

1. **Offline sync & conflict resolution** — Affects data model, sync protocol, and conflict-resolution strategy.
2. **Multi-user concurrency** — Single source of truth; real-time visibility of changes; optimistic locking or similar patterns.
3. **Role-based access control** — GM, Operations Manager, Scheduler, admin with distinct permissions.
4. **Audit trail** — Track changes across entities for traceability.
5. **PWA integration** — Shared backend; API/sync for field reports; future scheduling and safety PWAs.
6. **Cost-sensitive technology choices** — All stack decisions must honor the low/no-cost constraint.

---

## Starter Template Evaluation

### Primary Technology Domain

**Desktop application** (Windows client) — based on project requirements analysis.

### Starter Options Considered

- **create-tauri-app (Tauri + React + TypeScript):** Official Tauri starter; React + TypeScript; uses system WebView2 on Windows (small binaries, no bundled Chromium); actively maintained.
- **Electron + Vite + React:** Mature ecosystem; bundles Chromium (larger binaries, higher memory); less aligned with low-cost, lightweight constraint.
- **Community Tauri templates (e.g. project-wind, tauri-react-boilerplate):** Add shadcn, TanStack Router, etc.; less canonical; can layer on after base.

### Selected Starter: create-tauri-app (React + TypeScript)

**Rationale for Selection:** Official, maintained starter; lightweight (system WebView2, no bundled Chromium) aligns with low-cost and self-hosted deployment; React + TypeScript aligns with UX spec (design system TBD in patterns step); strong documentation for AI-assisted development. Backend stack (Node, .NET, etc.) is decided in the next step.

**Initialization Command:**

```bash
npm create tauri-app@latest quadops -- --template react-ts
```

(Or run `npm create tauri-app@latest` interactively and choose TypeScript/JavaScript → npm → React → TypeScript.)

**Architectural Decisions Provided by Starter:**

- **Language & Runtime:** TypeScript frontend; Rust shell for desktop; Node for tooling.
- **Styling:** Plain CSS out of the box; Tailwind/shadcn to be added in implementation.
- **Build Tooling:** Vite for frontend; Tauri CLI for desktop build.
- **Testing:** No test framework included; add Vitest or similar as needed.
- **Code Organization:** Standard Vite + React layout; `src-tauri/` for Rust.
- **Development Experience:** `npm run tauri dev` for hot reload; Tauri CLI for window lifecycle.

**Note:** Project initialization using this command should be the first implementation story.

---

## Tech Stack

| Layer | Technology |
|-------|------------|
| **Desktop client** | Tauri 2.x, React 18+, TypeScript, Vite |
| **Desktop shell** | Rust (Cargo); system WebView2 on Windows |
| **Frontend UI** | Tailwind CSS, shadcn/ui; React Router; TanStack Query |
| **Backend** | Node.js LTS (22.x or 24.x), TypeScript, Express or Fastify |
| **Database** | PostgreSQL 17.x or 18.x, self-hosted |
| **Auth** | Session-based, server-side store; RBAC (GM, Operations Manager, Scheduler, admin) |
| **API** | REST over HTTPS; OpenAPI-style documentation |

---

## Core Architectural Decisions

### Decision Priority Analysis

**Critical Decisions (Block Implementation):**
- Desktop client: Tauri + React + TypeScript (create-tauri-app)
- Backend: Node.js (LTS 22.x or 24.x) + TypeScript; Express or Fastify
- Database: PostgreSQL (17.x or 18.x), self-hosted
- Auth: Session-based, server-side store; RBAC (GM, Operations Manager, Scheduler, admin)
- API: REST over HTTPS; OpenAPI-style documentation
- Frontend: Tailwind + shadcn/ui; React Router; TanStack Query; offline/sync layer (design in patterns)

**Important Decisions (Shape Architecture):**
- Data access: ORM or query builder (e.g. Drizzle or Prisma) with versioned migrations
- Hosting: Self-hosted on-prem (backend + PostgreSQL)
- Desktop updates: Tauri updater (version check on start, notify when update available)

**Deferred Decisions (Post-MVP):**
- Server-side caching (in-memory or Redis) — add if needed
- CI/CD (e.g. GitHub Actions) — optional for solo dev

### Data Architecture

- **Database:** PostgreSQL (stable 17.x or 18.x), self-hosted. Rationale: Free, robust, multi-user and future PWA; fits relational model.
- **Data access:** ORM or query builder (Drizzle or Prisma) for migrations and type-safe access; exact choice at implementation.
- **Migrations:** Versioned migrations (tool follows ORM choice).
- **Caching:** Client-side offline cache in Tauri (per PRD); server-side caching deferred.

### Authentication & Security

- **Auth:** Session-based; server-side session store (DB or in-memory for MVP). No third-party SaaS.
- **Authorization:** RBAC in backend (GM, Operations Manager, Scheduler, admin).
- **Secrets:** Env-based config; no secrets in repo; hashed passwords in DB.
- **Transport:** TLS for all client–server traffic; encryption at rest via OS/DB.

### API & Communication Patterns

- **API:** REST over HTTPS for desktop and future PWA.
- **Documentation:** OpenAPI (Swagger)-style spec (tool TBD).
- **Desktop ↔ backend:** Tauri calls REST API; offline queue and sync when online (sync design in patterns).
- **Errors:** Consistent JSON error shape and HTTP status codes; clear messages for UI.

### Concurrency & Conflict Resolution (PRD/UX alignment)

- **Concurrent edit (online, same record):** Last-write-wins with audit trail. When another user saves the same record, the UI shall show "Saved by [user] at [time]" or a prompt to refresh so users are never surprised by overwrites (per PRD Technical Constraint and UX spec).
- **Offline conflict:** Already specified in Implementation Patterns: last-write-wins per entity with optional user resolution; when sync detects conflicts, surface affected records and let user choose which to keep or merge; no silent overwrites.

### Frontend Architecture

- **Server state:** TanStack Query (React Query) for API data, caching, refetch.
- **Offline/sync:** Dedicated sync layer (design in patterns): local SQLite or structured storage in Tauri, sync with backend; conflict resolution per PRD.
- **UI:** Tailwind CSS + shadcn/ui (themeable, per UX spec).
- **Routing:** React Router (or equivalent) for in-app navigation.
- **State:** React state + TanStack Query; no global store for MVP unless needed.
- **Sidebar nav:** Includes Fleet, Equipment, Personnel, CRM, Estimates, and **Field reports** as first-class items so office staff access PWA field reports from the desktop in one place (per UX spec).
- **Global search:** In scope (UX): jump to any record from one search box or Ctrl+K/Cmd+K; scope all sections (Fleet, Equipment, Personnel, CRM, Estimates, Field reports); keyboard navigable. Implement via `GET /api/search?q=` (backend) or client-side aggregation; decide at implementation.

### Infrastructure & Deployment

- **Backend:** Node.js (LTS 22.x or 24.x), TypeScript; Express or Fastify.
- **Hosting:** Self-hosted on-prem; one machine for backend + PostgreSQL or separate DB server.
- **Desktop updates:** Tauri updater (version check on start, notify, user can update or defer).
- **CI/CD:** Optional for MVP; GitHub Actions (free) later if desired.

### Decision Impact Analysis

**Implementation Sequence:**
1. Scaffold desktop app with create-tauri-app (quadops, react-ts).
2. Init backend: Node + TypeScript + Express/Fastify; add PostgreSQL and migrations.
3. Implement session-based auth and RBAC.
4. Define and implement REST resources (fleet, equipment, personnel, CRM, quotes, field reports); document API.
5. Desktop: Add Tailwind + shadcn, React Router, TanStack Query; API client and offline/sync design; sidebar with Field reports; global search (Ctrl+K) when in scope.
6. PWA integration: API/sync for fieldops-reporting (and future PWAs).
7. PDF export for quotes (server- or client-side).

**Cross-Component Dependencies:**
- Backend API and RBAC must be in place before desktop can move beyond mock data.
- Offline/sync design depends on API contract and conflict-resolution strategy.
- PWA integration shares backend and API with desktop.

---

## Implementation Patterns & Consistency Rules

### Pattern Categories Defined

**Critical Conflict Points Identified:** Naming (DB, API, code), project layout, API response shapes, error handling, loading/sync behavior — plus refinements from multi-perspective review (offline/sync, validation, test placement, error codes, IDs).

### Naming Patterns

**Database Naming Conventions:**
- Tables and columns: `snake_case` (e.g. `fleet_vehicles`, `created_at`). Foreign keys: `{table_singular}_id` (e.g. `person_id`). Indexes: `idx_{table}_{columns}` (e.g. `idx_personnel_expiry_date`).
- Entity IDs: Use opaque IDs (e.g. UUIDs) for all entity IDs in API and DB for stable E2E and sync.

**API Naming Conventions:**
- Plural nouns: `/fleet/vehicles`, `/personnel`, `/crm/contacts`. Route params: `:id` or `{id}`. Query and JSON body: `camelCase` (e.g. `userId`, `expiryDate`).
- No URL versioning for MVP; single API. Revisit versioning only when introducing breaking changes.

**Code Naming Conventions:**
- TypeScript/React: `PascalCase` for components and types, `camelCase` for functions and variables. Files: `PascalCase.tsx` for components, `camelCase.ts` for utilities/hooks. Constants: `UPPER_SNAKE` when truly constant.

### Structure Patterns

**Project Organization:**
- **Desktop (Tauri):** `src/` for React app; `src-tauri/` for Rust. Under `src/`: `components/`, `pages/` or `routes/`, `hooks/`, `lib/` (API client, utils), `stores/` if needed.
- **Backend (Node):** By layer: `routes/`, `services/`, `db/` (or `repositories/`), `middleware/`. Config: `config/` or root `*.config.ts`; env: `.env` (not committed).
- **Tests:** Co-locate unit tests (`*.test.ts` / `*.test.tsx`) next to the unit under test; E2E in `e2e/` or `tests/e2e/`.

**File Structure Patterns:**
- One consistent layout for all new modules; document where shared types (e.g. API DTOs) live if duplicated.

### Format Patterns

**API Response Formats:**
- No global wrapper by default; return resource or array directly. Errors: JSON `{ message: string, code?: string }` with appropriate HTTP status. Use stable `code` for known cases (e.g. `VALIDATION_ERROR`, `UNAUTHORIZED`) for tests and UI. Use `application/json`; dates as ISO 8601 strings.

**Data Exchange Formats:**
- JSON `camelCase` for request/response bodies. Booleans: `true`/`false`. Omit nulls or use `null` consistently (choose one and document).

### Communication Patterns

**Offline & Sync:**
- Conflict resolution: last-write-wins per entity, with optional user resolution when the same entity was changed offline and online. When sync detects conflicts, surface affected records and let user choose which to keep or merge; no silent overwrites (per UX spec).

**State Management Patterns:**
- React: Immutable updates; TanStack Query for server state. No ad-hoc global store unless justified; same pattern for loading/error (e.g. `isLoading`, `error` from Query or local state).
- Events (if used): `domain.entity.action` (e.g. `fleet.vehicle.updated`). Payload: small, typed objects.
- Logging: Structured (e.g. `{ level, message, ...meta }`); levels: error, warn, info, debug. Same pattern in backend and Tauri Rust layer where applicable.

### Process Patterns

**Validation:**
- Validate in one place per boundary: API request validation at route/middleware (e.g. Zod); domain rules in services. No duplicate validation in both UI and API.

**Error Handling Patterns:**
- Backend: Centralized error middleware; map to HTTP status and JSON shape above. Frontend: TanStack Query `onError` or error boundaries; show user-facing message from `message`; log full error for dev.

**Loading State Patterns:**
- Use TanStack Query `isLoading`/`isFetching` for API; local `isPending` for mutations. List/table views use skeleton loaders; buttons and forms use spinner or disabled state.

**Auth:**
- Session cookie or token in header; 401 → redirect to login or show login UI; one flow for "session expired" and retry.

**Concurrent-edit feedback (online):** When another user has saved the same record, show "Saved by [user] at [time]" or prompt to refresh so users are never surprised by overwrites (per PRD and UX).

### Enforcement Guidelines

**All AI Agents MUST:**
- Follow DB naming in migrations and queries; use the same API base URL and error shape; use the chosen project layout for new code; use Tailwind + shadcn for new UI; use TanStack Query for API calls (no raw fetch in components unless wrapped).
- Co-locate unit tests; put E2E in `e2e/` or `tests/e2e/`. Use opaque IDs (e.g. UUIDs) for entities in API and DB.

**Pattern Enforcement:**
- Lint/format (ESLint, Prettier) and typecheck (TypeScript); API contract tests or OpenAPI check; optional pattern checklist in PR/implementation story.

### Pattern Examples

**Good:** Table `fleet_vehicles`, endpoint `GET /fleet/vehicles`, component `FleetVehicleList.tsx`, hook `useFleetVehicles()` using TanStack Query; error `{ message, code: 'VALIDATION_ERROR' }`; co-located `FleetVehicleList.test.tsx`.

**Anti-Patterns:** Table `FleetVehicles`; endpoint `GET /vehicle`; file `fleetVehicleList.tsx`; ad-hoc `useState` + `fetch` for list data; duplicate validation in UI and API; integer sequence IDs for entities.

---

## Project Structure & Boundaries

### Complete Project Directory Structure

```
quadops/
├── README.md
├── package.json
├── tsconfig.json
├── vite.config.ts
├── tailwind.config.js
├── components.json
├── .env
├── .env.example
├── .gitignore
├── src/                          # React frontend (Tauri)
│   ├── main.tsx
│   ├── App.tsx
│   ├── index.css
│   ├── components/
│   │   ├── ui/                   # shadcn primitives
│   │   ├── layout/               # AppSidebar, breadcrumbs, shell
│   │   └── features/             # Feature-specific components
│   │       ├── fleet/
│   │       ├── equipment/
│   │       ├── personnel/
│   │       ├── crm/
│   │       ├── estimates/
│   │       └── field-reports/
│   ├── routes/                   # Route definitions (React Router)
│   ├── hooks/                    # useFleetVehicles, usePersonnel, etc.
│   ├── lib/
│   │   ├── api.ts                # Base client, fetch wrapper
│   │   ├── auth.ts               # Session / token handling
│   │   └── sync/                 # Offline queue, conflict resolution
│   ├── types/
│   └── stores/                   # Optional; prefer TanStack Query
├── src-tauri/                    # Tauri Rust shell
│   ├── Cargo.toml
│   ├── tauri.conf.json
│   └── src/
│       └── main.rs
├── server/                       # Node backend
│   ├── package.json
│   ├── tsconfig.json
│   ├── .env
│   ├── .env.example
│   └── src/
│       ├── index.ts              # Entry; mounts routes and middleware (only server entry)
│       ├── config/
│       │   └── index.ts
│       ├── routes/
│       │   ├── index.ts          # Aggregates and exports all route modules; app mounts here
│       │   ├── fleet.ts
│       │   ├── equipment.ts
│       │   ├── personnel.ts
│       │   ├── crm.ts
│       │   ├── estimates.ts
│       │   ├── field-reports.ts
│       │   ├── auth.ts
│       │   └── ...
│       ├── services/
│       │   ├── fleet.ts
│       │   ├── equipment.ts
│       │   ├── personnel.ts
│       │   ├── crm.ts
│       │   ├── estimates.ts
│       │   ├── field-reports.ts
│       │   └── pdf.ts
│       ├── db/                   # Repositories + migrations
│       │   ├── index.ts
│       │   ├── migrations/
│       │   ├── seeds/            # Seed data for dev/test
│       │   └── repositories/     # Optional; or inline in services
│       ├── middleware/
│       │   ├── auth.ts
│       │   ├── validate.ts       # Request validation (e.g. Zod)
│       │   └── error.ts
│       └── test/
│           └── fixtures/          # Test data for API/integration tests
├── e2e/                          # E2E tests (Playwright or similar); run via npm run e2e
│   ├── playwright.config.ts       # Or equivalent; base URL from env
│   └── ...
├── public/
└── docs/                         # Optional; product_knowledge
```

### Architectural Boundaries

**API Boundaries:**
- All REST endpoints live under **`/api`** (e.g. `/api/fleet/vehicles`, `/api/personnel`). Health: `/api/health` or `/health`. Single API for MVP; no URL versioning.
- External: HTTPS, base URL from env (e.g. `VITE_API_URL`). Auth: session cookie or `Authorization` header; 401 for unauthenticated.
- Internal: Routes call services; services use db. No direct DB access from routes. Validation at route/middleware; business rules in services.

**Component Boundaries:**
- Desktop: Routes compose feature components; features use `components/ui` and hooks; hooks use `lib/api` and TanStack Query. Sync in `lib/sync/`.
- Backend: Routes → middleware (auth, validate) → services → db. Single entry: `server/src/index.ts`; no other server entry points. New routes registered in `server/src/routes/index.ts`.

**Service Boundaries:**
- One service per domain (fleet, equipment, personnel, crm, estimates, field-reports). Shared concerns (auth, PDF) in dedicated services or middleware. No cross-service direct DB access.

**Data Boundaries:**
- PostgreSQL single source of truth. Desktop: local cache for offline; sync via REST. Schema and migrations in `server/src/db`. Opaque IDs (e.g. UUIDs) for all entities. **Shared types:** No shared package for MVP; duplicate DTOs in desktop and server. Revisit a shared types package only if drift becomes a problem.

### Requirements to Structure Mapping

| FR Category | Desktop | Backend |
|-------------|---------|---------|
| Fleet | `src/components/features/fleet/`, `src/hooks/useFleet*.ts` | `server/src/routes/fleet.ts`, `services/fleet.ts`, `db` |
| Equipment | `src/components/features/equipment/`, hooks | `server/src/routes/equipment.ts`, `services/equipment.ts` |
| Personnel | `src/components/features/personnel/`, hooks | `server/src/routes/personnel.ts`, `services/personnel.ts` |
| CRM | `src/components/features/crm/`, hooks | `server/src/routes/crm.ts`, `services/crm.ts` |
| Cost estimates / quotes | `src/components/features/estimates/`, hooks | `server/src/routes/estimates.ts`, `services/estimates.ts`, `services/pdf.ts` |
| Field reports | `src/components/features/field-reports/`, hooks | `server/src/routes/field-reports.ts`, `services/field-reports.ts` |
| Auth & RBAC | `src/lib/auth.ts`, layout | `server/src/middleware/auth.ts`, `routes/auth.ts` |
| Notifications / renewals | Feature components + hooks | services (e.g. personnel); cron/job if needed |
| Offline / sync | `src/lib/sync/` | API contract and conflict handling in services |
| Global search | `src/components/layout/` or shared component; Ctrl+K | Optional `server/src/routes/search.ts` + `services/search.ts` or client-side aggregation |

**Cross-cutting:** Auth in `server/src/middleware/auth.ts`, `server/src/routes/auth.ts`; desktop `src/lib/auth.ts`. Validation in `server/src/middleware/validate.ts`; domain rules in services. Errors in `server/src/middleware/error.ts`; desktop: TanStack Query + error boundaries; same JSON shape and codes.

### Integration Points

**Internal:** Desktop → backend via HTTPS REST from `src/lib/api.ts`; TanStack Query in hooks. Offline: queue in `src/lib/sync/`, sync when online. Backend: routes → middleware → services → db.

**External:** fieldops-reporting PWA uses same backend API (e.g. `/api/field-reports`); auth TBD. PDF export: server-side in `services/pdf.ts` or client-side; document choice.

**Data flow:** User action → React → hook (TanStack Query mutation) → `lib/api` → REST → backend route → service → db. Reads: Query → api → REST → route → service → db. Offline: read from local cache; writes queued and synced with conflict resolution.

### File Organization Patterns

**Configuration:** Root: `package.json`, `tsconfig.json`, `vite.config.ts`, `tailwind.config.js`, `components.json`. Env: `.env`, `.env.example` at root and under `server/`. Tauri: `src-tauri/tauri.conf.json`, `Cargo.toml`.

**Source:** Desktop by feature under `src/components/features/<domain>`; shared UI in `components/ui`, `components/layout`. Backend by layer under `server/src/` (routes, services, db, middleware, config).

**Tests:** Co-located unit tests: `*.test.ts` / `*.test.tsx` next to source. Backend API/integration tests: co-located `*.test.ts` next to the route or service they test (e.g. `fleet.test.ts` beside `fleet.ts`). E2E: `e2e/` at repo root; config in `e2e/playwright.config.ts` (or equivalent) with base URL from env; run via `npm run e2e`. Test data: `server/src/db/seeds/` for seeds; `server/src/test/fixtures/` for API/test fixtures.

**Assets:** `public/` for static assets; build output per Tauri/Vite and server build.

### Development Workflow Integration

**Development:** Desktop: `npm run tauri dev`. Backend: `cd server && npm run dev`. Run both for full-stack; backend URL via env. DB: PostgreSQL local or Docker; migrations from `server/src/db/migrations`.

**Build:** Desktop: `npm run tauri build`. Backend: `cd server && npm run build`; run with `node dist/index.js` or equivalent.

**Deployment:** Backend + DB on-prem; desktop via Tauri updater or installers. No URL versioning in MVP.

---

## Architecture Validation Results

### Coherence Validation ✅

**Decision Compatibility:** Technology choices are consistent: Tauri + React + TypeScript (desktop), Node + Express/Fastify + PostgreSQL (backend), REST under `/api`, session-based auth and RBAC, Tailwind + shadcn, TanStack Query, and offline/sync are compatible. Versions (Node LTS, PostgreSQL 17.x/18.x, create-tauri-app) are compatible.

**Pattern Consistency:** Naming (DB snake_case, API camelCase, code PascalCase/camelCase), structure (backend by layer, desktop by feature, co-located tests, E2E in `e2e/`), API formats (no wrapper, error `{ message, code }`), and process (validation at boundary, loading/skeleton rules) align with the stack and with each other.

**Structure Alignment:** The project tree supports the decisions: single backend entry, route aggregation, `/api` prefix, seeds and fixtures, and feature/layer layout match the patterns.

### Requirements Coverage Validation ✅

**Functional Requirements Coverage:** All FR categories have a clear place: Fleet, Equipment, Personnel, CRM, Estimates, Field Reports → `src/components/features/<domain>/` and `server/src/routes/` + `services/`. Notifications/renewals → services + hooks. Multi-user/offline/sync → `lib/sync/` and backend API. App lifecycle → Tauri updater. Access/RBAC → middleware and desktop auth. No FR category is missing architectural support.

**Non-Functional Requirements Coverage:** Performance (TanStack Query, sync limits, NFR targets), security (TLS, RBAC, session store, no plain-text secrets), reliability (backups, conflict resolution, error handling), usability (patterns and UX spec), and integration (PWA, PDF) are addressed.

### Implementation Readiness Validation ✅

**Decision Completeness:** Critical and important decisions are documented with versions where applicable. ORM choice (Drizzle or Prisma) is intentionally deferred to implementation.

**Structure Completeness:** Directory tree is concrete; API prefix, single entry, and route aggregation are specified; integration points and data flow are described.

**Pattern Completeness:** Naming, structure, format, communication, and process patterns are defined; conflict points (offline/sync, validation, error codes, IDs, loading) are addressed; examples and anti-patterns are included.

### Gap Analysis Results

**Critical Gaps:** None. No blocking issues.

**Important Gaps (resolve during implementation):** ORM choice (Drizzle or Prisma) when implementing first server story; PDF library (server- or client-side) when implementing estimates; fieldops-reporting auth scheme when integrating.

**Nice-to-Have:** CI/CD (e.g. GitHub Actions), OpenAPI codegen, shared types package if DTO drift appears.

### Validation Issues Addressed

No blocking issues. Important gaps are implementation-time choices and are called out.

### Architecture Completeness Checklist

**✅ Requirements Analysis:** Project context analyzed; scale and complexity assessed; technical constraints identified; cross-cutting concerns mapped.

**✅ Architectural Decisions:** Critical decisions documented with versions; technology stack specified; integration patterns defined; performance considered.

**✅ Implementation Patterns:** Naming conventions set; structure patterns defined; communication patterns specified; process patterns documented.

**✅ Project Structure:** Directory structure defined; component boundaries set; integration points mapped; requirements-to-structure mapping complete.

### Architecture Readiness Assessment

**Overall Status:** READY FOR IMPLEMENTATION

**Confidence Level:** High — coherence, coverage, and readiness checks pass; no critical gaps.

**Key Strengths:** Clear stack and boundaries; low/no-cost and self-hosted respected; patterns and structure aligned; Party Mode refinements integrated; first implementation step explicit.

**Areas for Future Enhancement:** ORM and PDF library choice; PWA auth scheme; optional CI/CD and shared types.

### Implementation Handoff

**AI Agent Guidelines:**
- Follow this document for all technical decisions. Use implementation patterns consistently. Respect project structure and boundaries. This document is the single source of truth for architecture.
- **Story vs architecture:** Story files are the task authority; this architecture is the technical authority. When a story says "add route X," use this doc for where it lives (`server/src/routes/index.ts`), naming (`/api/...`), and patterns. File paths and AC IDs in the story override generic instructions if there is conflict.
- **Epics and Stories:** Before coding features, ensure Epics and Stories exist and reference this architecture. If not, run the Create Epics & Stories workflow (or equivalent) so implementation agents have ordered work with acceptance criteria.

**First Implementation Priority:**
1. Scaffold desktop app: `npm create tauri-app@latest quadops -- --template react-ts`
2. **Second story:** Add `server/` with `src/index.ts`, config, and one health route (`GET /api/health`). Then proceed to auth and domain routes.

**Test Stack:** Decide and document in the first test-related story: desktop unit/integration (e.g. Vitest), E2E (e.g. Playwright), backend tests (Vitest or Node test runner). Document in this architecture or the project README.

**Run Commands:** Document in README: `npm run tauri dev` (desktop), `cd server && npm run dev` (backend), and how to run unit vs E2E (e.g. `npm run test`, `npm run e2e`).
