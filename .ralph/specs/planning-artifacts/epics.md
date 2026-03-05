---
stepsCompleted: ['step-01-validate-prerequisites', 'step-02-design-epics', 'step-03-create-stories']
inputDocuments:
  - _bmad-output/planning-artifacts/prd.md
  - _bmad-output/planning-artifacts/architecture.md
  - _bmad-output/planning-artifacts/ux-design-specification.md
---

# QuadOps - Epic Breakdown

## Overview

This document provides the complete epic and story breakdown for QuadOps, decomposing the requirements from the PRD, UX Design if it exists, and Architecture requirements into implementable stories. **Acceptance criteria in this document are the source of truth for story acceptance; implementation story files will reference these AC.**

## Requirements Inventory

### Functional Requirements

- FR1: Office staff can create, view, update, and search fleet records.
- FR2: Office staff can log repairs and maintenance for fleet items and link them to invoices.
- FR3: Office staff can view fleet status (e.g. available, in use, under repair).
- FR4: Office staff can track fleet location/assignment where relevant.
- FR5: Office staff can create, view, update, and search equipment records.
- FR6: Office staff can log repairs and maintenance for equipment and link them to invoices.
- FR7: Office staff can view equipment status (e.g. available, in use, under repair).
- FR8: Office staff can link equipment to personnel, projects, or clients where relevant.
- FR9: Office staff can create, view, update, and search personnel records.
- FR10: Office staff can record safety training and certifications with expiry dates.
- FR11: Office staff can view personnel training/certification status and upcoming expiries.
- FR12: Office staff can record HR-related items and track them to resolution.
- FR13: Office staff can view personnel availability or status where applicable.
- FR14: Office staff can create, view, update, and search contacts and accounts.
- FR15: Office staff can store client-specific site rules (training, PPE, orientations) per client/account.
- FR16: Office staff can link client site rules to personnel for compliance matching.
- FR17: Office staff can link contacts/accounts to quotes, equipment, or projects.
- FR18: Office staff can create cost estimates and quotes.
- FR19: Office staff can link quotes to fleet, equipment, personnel, or CRM contacts.
- FR20: Office staff can export quotes to PDF.
- FR21: Office staff can view and manage quote status (e.g. draft, sent, accepted).
- FR22: Office staff can view field reports submitted via the existing PWA from within QuadOps.
- FR23: Office staff can filter or search field reports (e.g. by date, site, status).
- FR24: Office staff can note or assign follow-up actions on field reports.
- FR25: Office staff can see field report status (e.g. submitted, reviewed, requires action).
- FR26: The system notifies users when training/certifications are approaching expiry (e.g. 30 days before expiry; lead time configurable per cert type).
- FR27: Office staff can view upcoming renewals and track them to completion.
- FR28: Office staff can configure notification preferences for renewal alerts (where applicable).
- FR29: Multiple office staff can use QuadOps simultaneously against shared data.
- FR30: Office staff can work offline with cached data within space limits.
- FR31: The system stores changes made offline and syncs when connectivity is restored.
- FR32: The system resolves conflicts when the same data was changed offline and online.
- FR33: Office staff can view or correct record history where needed for traceability.
- FR34: Office staff can add notes to records for team context.
- FR35: The application checks for a new version on start.
- FR36: The application notifies the user when an update is available.
- FR37: The user can choose to update or defer when an update is available.
- FR38: Office staff can access views or dashboards for fleet, equipment, personnel, renewals, or compliance status.
- FR39: Office staff can drill down from summary views to detailed records.
- FR40: Role-based access supports distinct visibility and action per role (GM: oversight and compliance; Operations Manager: full CRUD; Scheduler: schedule-relevant data; admin: configuration).

### NonFunctional Requirements

- NFR1: Typical user actions (create/view/edit records, search, load lists) complete within 3 seconds under normal load.
- NFR2: System supports 4 concurrent office users without noticeable degradation.
- NFR3: Offline cache load on app start completes within 5 seconds for cached dataset.
- NFR4: Sync after connectivity restoration completes within 60 seconds for typical daily change volume.
- NFR5: Data encrypted at rest and in transit.
- NFR6: Access control supports role-based permissions (e.g. GM, Operations Manager, Scheduler, admin) aligned to office roles.
- NFR7: Credentials and secrets are not stored in plain text.
- NFR8: Local offline cache is stored in a secure, non-plain-text format.
- NFR9: Integration with fieldops-reporting PWA handles normal operations and provides clear error feedback on transient failures.
- NFR10: API/sync layer for PWA integration has defined error handling and retry behavior for reliability.
- NFR11: Backend and database are backed up regularly; recovery procedures are documented.
- NFR12: When offline sync conflicts occur, the system surfaces them to the user rather than silently dropping changes.
- NFR13: Version check on startup handles network failures gracefully (app launches even if check fails).
- NFR14: UI supports common office workflows (fleet, equipment, personnel, CRM, quotes, field reports) with core tasks completable in under 5 steps or actions, without requiring extensive training.
- NFR15: Renewal notifications and conflict resolution flows provide clear steps and error messages so office staff can act without technical support.

### Additional Requirements

**From Architecture (implementation-impacting):**
- **Starter template (Epic 1 Story 1):** Scaffold desktop app with `npm create tauri-app@latest quadops -- --template react-ts`. Second story: add `server/` with `src/index.ts`, config, and `GET /api/health`.
- All REST endpoints under `/api`; no URL versioning for MVP. Health: `/api/health` or `/health`.
- Backend: Node.js (LTS 22.x or 24.x), TypeScript, Express or Fastify; PostgreSQL (17.x or 18.x), self-hosted; session-based auth; RBAC (GM, Operations Manager, Scheduler, admin).
- Data: Opaque IDs (e.g. UUIDs) for all entities; DB naming snake_case; API request/response camelCase.
- Concurrency: Online concurrent edit = last-write-wins with audit trail; UI shows "Saved by [user] at [time]" or refresh prompt. Offline conflict = surface affected records, user chooses which to keep or merge; no silent overwrites.
- Sidebar nav includes Fleet, Equipment, Personnel, CRM, Estimates, Field reports. Global search in scope (Ctrl+K, all sections); implement via `GET /api/search?q=` or client-side aggregation.
- Test stack: decide and document (e.g. Vitest desktop, Playwright E2E, backend tests); document run commands in README.

**From UX:**
- WCAG 2.1 Level AA (contrast, keyboard, focus, screen readers, error messages).
- Layout: persistent sidebar; cards for overviews/summaries; tables for list data; contextual quick actions per section.
- Audit trail on all records; concurrency feedback when another user saves same record; offline conflict resolution flow (list affected records, user chooses which to keep or merge).
- Global search: trigger (search box or Ctrl+K/Cmd+K), scope all sections, keyboard navigable.
- Desktop only for MVP (1024px+); printer support required.

### FR Coverage Map

- FR1–FR4: Epic 2 – Fleet Management
- FR5–FR8: Epic 3 – Equipment Management
- FR9–FR13: Epic 4 – Personnel (Safety/Training & HR)
- FR14–FR17: Epic 6 – CRM (Contacts, Accounts & Client Site Rules)
- FR18–FR21: Epic 7 – Cost Estimates & Quotes
- FR22–FR25: Epic 8 – Field Report Integration
- FR26–FR28: Epic 5 – Notifications & Renewals
- FR29–FR34: Epic 9 – Multi-user, Offline & Sync
- FR35–FR37: Epic 1 – Application Foundation & Access
- FR38–FR39: Epics 2–8 (per-domain views, dashboards, and drill-down)
- FR40: Epic 1 – Application Foundation & Access

## Epic List

### Epic 1: Application Foundation & Access
Office staff can launch the QuadOps desktop app, connect to the self-hosted backend, log in, and see the application with role-appropriate access (GM, Operations Manager, Scheduler, admin). The app checks for updates on start and can notify and allow update or defer.
**Implementation order:** Story 1 = scaffold desktop (`npm create tauri-app@latest quadops -- --template react-ts`); Story 2 = add `server/` with `src/index.ts`, config, `GET /api/health`; then auth and RBAC stories.
**FRs covered:** FR35, FR36, FR37, FR40.

### Epic 2: Fleet Management
Office staff can manage fleet records in one place: create, view, update, and search; log repairs and link to invoices; view status (e.g. available, in use, under repair) and track location/assignment. Includes fleet-focused views and drill-down.
**FRs covered:** FR1, FR2, FR3, FR4 (and FR38/FR39 for fleet domain).

### Epic 3: Equipment Management
Office staff can manage equipment records: create, view, update, and search; log repairs and link to invoices; view status; link equipment to personnel, projects, or clients. Includes equipment-focused views and drill-down.
**FRs covered:** FR5, FR6, FR7, FR8 (and FR38/FR39 for equipment domain).

### Epic 4: Personnel (Safety/Training & HR)
Office staff can manage personnel records: create, view, update, and search; record safety training and certifications with expiry dates; view training/cert status and upcoming expiries; record HR items and track to resolution; view availability/status. Includes personnel-focused views and drill-down.
**FRs covered:** FR9, FR10, FR11, FR12, FR13 (and FR38/FR39 for personnel domain).

### Epic 5: Notifications & Renewals
Office staff are notified when training/certifications are approaching expiry (configurable lead time); can view upcoming renewals and track to completion; and can configure notification preferences for renewal alerts.
**FRs covered:** FR26, FR27, FR28.

### Epic 6: CRM (Contacts, Accounts & Client Site Rules)
Office staff can manage contacts and accounts: create, view, update, and search; store client-specific site rules (training, PPE, orientations) per client/account; link client site rules to personnel for compliance matching; link contacts/accounts to quotes, equipment, or projects. Includes CRM-focused views and drill-down.
**FRs covered:** FR14, FR15, FR16, FR17 (and FR38/FR39 for CRM domain).

### Epic 7: Cost Estimates & Quotes
Office staff can create cost estimates and quotes; link them to fleet, equipment, personnel, or CRM contacts; export quotes to PDF; and view and manage quote status (e.g. draft, sent, accepted). Includes estimates-focused views and drill-down.
**FRs covered:** FR18, FR19, FR20, FR21 (and FR38/FR39 for estimates domain).

### Epic 8: Field Report Integration
Office staff can view field reports submitted via the existing PWA from within QuadOps; filter or search by date, site, status; note or assign follow-up actions; and see field report status (e.g. submitted, reviewed, requires action). Includes field-reports-focused views and drill-down.
**FRs covered:** FR22, FR23, FR24, FR25 (and FR38/FR39 for field reports domain).

### Epic 9: Multi-user, Offline & Sync
Office staff can use QuadOps simultaneously (multi-user) against shared data; work offline with cached data within limits; have offline changes stored and synced when back online; resolve conflicts when the same data changed offline and online; view or correct record history for traceability; and add notes to records for team context.
**Scope:** Build on existing domain data; add offline cache, sync engine, conflict-resolution UI, audit trail, and notes. Does not introduce new domain CRUD.
**FRs covered:** FR29, FR30, FR31, FR32, FR33, FR34.

---

## Epic 1: Application Foundation & Access

Office staff can launch the QuadOps desktop app, connect to the self-hosted backend, log in, and see the application with role-appropriate access (GM, Operations Manager, Scheduler, admin). The app checks for updates on start and can notify and allow update or defer. **Implementation order:** Story 1 = scaffold desktop; Story 2 = server + health; then auth and RBAC.

### Story 1.1: Scaffold Desktop Application

As a **developer**,
I want **the QuadOps desktop app scaffolded with Tauri + React + TypeScript**,
so that **the team has a runnable desktop client that can later connect to the backend**.

**Acceptance Criteria:**

- **Given** a clean project directory,
- **When** the scaffold command is run per architecture (`npm create tauri-app@latest quadops -- --template react-ts`),
- **Then** the project contains `src/` (React), `src-tauri/` (Rust), package.json, and config files; and `npm run tauri dev` launches the app window.
- **And** the app displays the default Vite+React content without errors.
- **And** no backend or database is created in this story.

### Story 1.2: Backend Server and Health Check

As a **developer**,
I want **a Node backend with a health endpoint**,
so that **the desktop app can verify connectivity and the server is ready for auth and domain APIs**.

**Acceptance Criteria:**

- **Given** the QuadOps repo with the desktop scaffold (Story 1.1),
- **When** the backend is added under `server/` with `src/index.ts`, config, and a single route,
- **Then** `GET /api/health` (or `/health`) returns a success response (e.g. 200 with a small JSON payload).
- **And** the server starts via a documented command (e.g. `cd server && npm run dev`).
- **And** no database, auth, or domain entities are required for this story; only the server and health route.

### Story 1.3: Session-Based Login

As an **office staff user**,
I want **to log in with credentials and receive a session**,
so that **I can access QuadOps with my identity and the system can enforce role-based access**.

**Acceptance Criteria:**

- **Given** the backend is running and a user record exists (or can be created for testing),
- **When** the user submits valid credentials from the desktop login UI,
- **Then** the server creates a session and returns a session cookie or token; the desktop stores it and uses it for subsequent API requests.
- **And** invalid credentials return a clear error (e.g. 401) and no session.
- **And** credentials and secrets are not stored in plain text (per NFR7).
- **And** the desktop shows a login screen when not authenticated and redirects or shows the app when authenticated.

### Story 1.4: Role-Based Access Control (RBAC)

As an **office staff user**,
I want **the system to show and allow only what my role permits**,
so that **GM, Operations Manager, Scheduler, and admin have appropriate visibility and actions**.

**Acceptance Criteria:**

- **Given** the user is authenticated and has a role (GM, Operations Manager, Scheduler, or admin),
- **When** the user accesses the application,
- **Then** visibility and actions align with architecture (e.g. GM: oversight and compliance; Operations Manager: full CRUD; Scheduler: schedule-relevant data; admin: configuration).
- **And** the backend enforces role checks on API routes; forbidden actions return 403.
- **And** the desktop UI hides or disables actions the user’s role cannot perform (FR40).

### Story 1.5: Version Check and Update Notification

As an **office staff user**,
I want **the app to check for a new version on start and notify me when an update is available**,
so that **I can choose to update or defer and stay on a supported version**.

**Acceptance Criteria:**

- **Given** the desktop app is starting,
- **When** it checks for a new version (per architecture, e.g. Tauri updater),
- **Then** if a newer version is available, the user is notified and can choose to update or defer (FR35, FR36, FR37).
- **And** if the version check fails (e.g. network error), the app still launches (NFR13).
- **And** no blocking modal prevents launch; the user can dismiss or defer the update.

### Story 1.6: Application Shell and Sidebar Navigation

As an **office staff user**,
I want **to see the application shell with sidebar navigation after I log in**,
so that **I have one place to reach Fleet, Equipment, Personnel, CRM, Estimates, and Field reports**.

**Acceptance Criteria:**

- **Given** I am logged in (Story 1.3) and have role-appropriate access (Story 1.4),
- **When** I land in the application after login,
- **Then** I see the application shell with a persistent sidebar containing: Fleet, Equipment, Personnel, CRM, Estimates, Field reports (per architecture and UX spec).
- **And** Each section can be empty or placeholder until its epic is implemented; selecting a section shows that section’s area (no 404).
- **And** Layout and navigation follow UX spec (sidebar always visible, active section highlighted); no domain data required—structure only.

---

## Epic 2: Fleet Management

Office staff can manage fleet records in one place: create, view, update, and search; log repairs and link to invoices; view status (e.g. available, in use, under repair) and track location/assignment. Includes fleet-focused views and drill-down. **FRs covered:** FR1, FR2, FR3, FR4 (and FR38/FR39 for fleet domain).

### Story 2.1: Fleet Records CRUD and Search

As an **office staff user**,
I want **to create, view, update, and search fleet records**,
so that **fleet data is in one place and I can find or edit any vehicle/asset quickly**.

**Acceptance Criteria:**

- **Given** I am logged in with a role that can manage fleet,
- **When** I open the Fleet section from the sidebar,
- **Then** I see a list (table) of fleet records with key fields (e.g. identifier, status, location).
- **And** I can create a new fleet record with required fields; it is saved and appears in the list (FR1).
- **And** I can open a fleet record to view and edit details; changes are saved (FR1).
- **And** I can search or filter the list (e.g. by identifier, status) to find records (FR1).
- **And** Fleet data is stored in the backend; API follows `/api/fleet/` and architecture patterns (opaque IDs, camelCase in JSON).

### Story 2.2: Fleet Status and Location

As an **office staff user**,
I want **to view and update fleet status and location/assignment**,
so that **the team knows what is available, in use, or under repair and where assets are**.

**Acceptance Criteria:**

- **Given** fleet records exist (Story 2.1),
- **When** I view a fleet record or the fleet list,
- **Then** I can see status (e.g. available, in use, under repair) and location/assignment where relevant (FR3, FR4).
- **And** I can update status and location/assignment from the record detail or list; changes are saved and visible to other users.
- **And** Status and location are stored and displayed consistently (e.g. dropdown or constrained values per PRD).

### Story 2.3: Log Repairs and Link Invoices for Fleet

As an **office staff user**,
I want **to log repairs and maintenance for fleet items and link them to invoices**,
so that **repair history and costs are tracked and auditable**.

**Acceptance Criteria:**

- **Given** fleet records exist (Story 2.1),
- **When** I choose to log a repair for a fleet item (e.g. from Fleet section quick action or record detail),
- **Then** I can enter repair details (e.g. description, date, cost) and link or attach an invoice/receipt (FR2).
- **And** The repair is saved and associated with the fleet record; I can view repair history on the fleet record.
- **And** Invoice linkage is stored (e.g. file reference or link); per architecture, attachments may have offline constraints.

### Story 2.4: Fleet Views and Drill-Down

As an **office staff user**,
I want **fleet overview cards and the ability to drill down from summary to detail**,
so that **I can see fleet status at a glance and open any record without hunting**.

**Acceptance Criteria:**

- **Given** I am in the Fleet section,
- **When** I land on the fleet view,
- **Then** I see overview cards or summaries (e.g. counts by status, renewals due) where useful (FR38).
- **And** I can drill down from a summary or list row to the full fleet record detail (FR39).
- **And** Navigation is clear (breadcrumbs or back); list and detail follow UX spec (cards/tables, quick actions).

---

## Epic 3: Equipment Management

Office staff can manage equipment records: create, view, update, and search; log repairs and link to invoices; view status; link equipment to personnel, projects, or clients. Includes equipment-focused views and drill-down. **FRs covered:** FR5, FR6, FR7, FR8 (and FR38/FR39 for equipment domain).

### Story 3.1: Equipment Records CRUD and Search

As an **office staff user**,
I want **to create, view, update, and search equipment records**,
so that **equipment data is in one place and I can find or edit any item quickly**.

**Acceptance Criteria:**

- **Given** I am logged in with a role that can manage equipment,
- **When** I open the Equipment section from the sidebar,
- **Then** I see a list (table) of equipment records with key fields (e.g. identifier, status).
- **And** I can create a new equipment record with required fields; it is saved and appears in the list (FR5).
- **And** I can open an equipment record to view and edit details; changes are saved (FR5).
- **And** I can search or filter the list (e.g. by identifier, status) to find records (FR5).
- **And** Equipment data is stored in the backend; API follows `/api/equipment/` and architecture patterns (opaque IDs, camelCase in JSON).

### Story 3.2: Equipment Status and Links to Personnel, Projects, or Clients

As an **office staff user**,
I want **to view and update equipment status and link equipment to personnel, projects, or clients**,
so that **the team knows what is available or in use and who or what it is assigned to**.

**Acceptance Criteria:**

- **Given** equipment records exist (Story 3.1),
- **When** I view an equipment record or the equipment list,
- **Then** I can see status (e.g. available, in use, under repair) and links to personnel, projects, or clients where relevant (FR7, FR8).
- **And** I can update status and add or change links to personnel, projects, or clients; changes are saved and visible to other users.
- **And** Links are stored as references (e.g. IDs); if personnel/CRM entities exist, links can resolve to names/labels for display.

### Story 3.3: Log Repairs and Link Invoices for Equipment

As an **office staff user**,
I want **to log repairs and maintenance for equipment and link them to invoices**,
so that **repair history and costs are tracked and auditable**.

**Acceptance Criteria:**

- **Given** equipment records exist (Story 3.1),
- **When** I choose to log a repair for an equipment item (e.g. from Equipment section quick action or record detail),
- **Then** I can enter repair details (e.g. description, date, cost) and link or attach an invoice/receipt (FR6).
- **And** The repair is saved and associated with the equipment record; I can view repair history on the equipment record.
- **And** Invoice linkage is stored; per architecture, attachments may have offline constraints.

### Story 3.4: Equipment Views and Drill-Down

As an **office staff user**,
I want **equipment overview cards and the ability to drill down from summary to detail**,
so that **I can see equipment status at a glance and open any record without hunting**.

**Acceptance Criteria:**

- **Given** I am in the Equipment section,
- **When** I land on the equipment view,
- **Then** I see overview cards or summaries (e.g. counts by status) where useful (FR38).
- **And** I can drill down from a summary or list row to the full equipment record detail (FR39).
- **And** Navigation is clear; list and detail follow UX spec (cards/tables, quick actions).

---

## Epic 4: Personnel (Safety/Training & HR)

Office staff can manage personnel records: create, view, update, and search; record safety training and certifications with expiry dates; view training/cert status and upcoming expiries; record HR items and track to resolution; view availability/status. Includes personnel-focused views and drill-down. **FRs covered:** FR9, FR10, FR11, FR12, FR13 (and FR38/FR39 for personnel domain).

### Story 4.1: Personnel Records CRUD and Search

As an **office staff user**,
I want **to create, view, update, and search personnel records**,
so that **personnel data is in one place and I can find or edit any person quickly**.

**Acceptance Criteria:**

- **Given** I am logged in with a role that can manage personnel,
- **When** I open the Personnel section from the sidebar,
- **Then** I see a list (table) of personnel records with key fields (e.g. name, role, key cert status).
- **And** I can create a new personnel record with required fields; it is saved and appears in the list (FR9).
- **And** I can open a personnel record to view and edit details; changes are saved (FR9).
- **And** I can search or filter the list (e.g. by name, cert type) to find records (FR9).
- **And** Personnel data is stored in the backend; API follows `/api/personnel/` and architecture patterns.

### Story 4.2: Safety Training and Certifications with Expiry Dates

As an **office staff user**,
I want **to record safety training and certifications with expiry dates per person**,
so that **we can track who has what cert and when it expires**.

**Acceptance Criteria:**

- **Given** personnel records exist (Story 4.1),
- **When** I view or edit a personnel record,
- **Then** I can add and edit safety training and certification entries with type and expiry date (FR10).
- **And** I can view personnel training/certification status and upcoming expiries (e.g. list or matrix view) (FR11).
- **And** Expiry dates are stored and displayed; they can be used later for renewal notifications (Epic 5).

### Story 4.3: HR Items and Track to Resolution

As an **office staff user**,
I want **to record HR-related items per person and track them to resolution**,
so that **HR follow-ups and issues are not lost**.

**Acceptance Criteria:**

- **Given** personnel records exist (Story 4.1),
- **When** I add an HR-related item to a personnel record (e.g. leave request, incident, follow-up),
- **Then** the item is saved and associated with the person; I can mark it resolved or update its status (FR12).
- **And** I can view open vs resolved HR items; list or detail supports tracking to resolution.

### Story 4.4: Personnel Availability or Status

As an **office staff user**,
I want **to view personnel availability or status where applicable**,
so that **scheduling and assignment decisions use current information**.

**Acceptance Criteria:**

- **Given** personnel records exist (Story 4.1),
- **When** I view a personnel record or a personnel list,
- **Then** I can see availability or status where applicable (e.g. available, on leave, assigned) (FR13).
- **And** I can update availability/status when needed; changes are saved and visible to other users.

### Story 4.5: Personnel Views and Drill-Down

As an **office staff user**,
I want **personnel overview cards and the ability to drill down from summary to detail**,
so that **I can see personnel and cert status at a glance and open any record quickly**.

**Acceptance Criteria:**

- **Given** I am in the Personnel section,
- **When** I land on the personnel view,
- **Then** I see overview cards or summaries (e.g. upcoming expiries, headcount) where useful (FR38).
- **And** I can drill down from a summary or list row to the full personnel record detail (FR39).
- **And** Navigation is clear; list and detail follow UX spec (cards/tables, quick actions).

---

## Epic 5: Notifications & Renewals

Office staff are notified when training/certifications are approaching expiry (configurable lead time); can view upcoming renewals and track to completion; and can configure notification preferences for renewal alerts. **FRs covered:** FR26, FR27, FR28.

### Story 5.1: Expiry Notifications for Training and Certifications

As an **office staff user**,
I want **the system to notify when training or certifications are approaching expiry**,
so that **renewals are not missed and we stay compliant**.

**Acceptance Criteria:**

- **Given** personnel have training/certifications with expiry dates (Epic 4),
- **When** an expiry date is within the configured lead time (e.g. 30 days; configurable per cert type where applicable),
- **Then** the system notifies users (e.g. in-app alert, renewal list, or dashboard widget) that the cert is due for renewal (FR26).
- **And** Lead time is configurable per cert type or globally so the office can set how far in advance to be reminded.
- **And** Notifications are clear and actionable (e.g. link or path to the personnel record and cert).

### Story 5.2: View Upcoming Renewals and Track to Completion

As an **office staff user**,
I want **to view upcoming renewals and mark them as completed**,
so that **we can track what is due and what has been renewed**.

**Acceptance Criteria:**

- **Given** personnel have certs with expiry dates and notifications may be configured (Story 5.1),
- **When** I open a renewals view or widget (e.g. "Renewals due", "Upcoming expiries"),
- **Then** I see a list of upcoming renewals (e.g. by date, person, cert type) (FR27).
- **And** I can open the related personnel/cert record and update it when renewed (e.g. new expiry date); the item is no longer shown as "due" once updated or marked complete.
- **And** I can track renewals to completion; the view reflects current status.

### Story 5.3: Configure Notification Preferences for Renewal Alerts

As an **office staff user**,
I want **to configure notification preferences for renewal alerts where applicable**,
so that **we get reminders in the right way and at the right lead time**.

**Acceptance Criteria:**

- **Given** expiry notifications exist (Story 5.1),
- **When** I access notification or renewal preferences (e.g. in settings or user preferences),
- **Then** I can configure notification preferences for renewal alerts where applicable (FR28) (e.g. lead time, which cert types to include, in-app vs other channels if supported).
- **And** Preferences are saved and applied to future notifications; behavior matches NFR15 (clear steps and messages).

---

## Epic 6: CRM (Contacts, Accounts & Client Site Rules)

Office staff can manage contacts and accounts: create, view, update, and search; store client-specific site rules (training, PPE, orientations) per client/account; link client site rules to personnel for compliance matching; link contacts/accounts to quotes, equipment, or projects. Includes CRM-focused views and drill-down. **FRs covered:** FR14, FR15, FR16, FR17 (and FR38/FR39 for CRM domain).

### Story 6.1: Contacts and Accounts CRUD and Search

As an **office staff user**,
I want **to create, view, update, and search contacts and accounts**,
so that **CRM data is in one place and I can find or edit any contact or account quickly**.

**Acceptance Criteria:**

- **Given** I am logged in with a role that can manage CRM,
- **When** I open the CRM section from the sidebar,
- **Then** I see a way to access contacts and accounts (e.g. list or tabs) with key fields (FR14).
- **And** I can create, view, update, and search contacts; changes are saved and visible in the list.
- **And** I can create, view, update, and search accounts; changes are saved and visible.
- **And** Contact and account data is stored in the backend; API follows `/api/crm/` (or contacts/accounts) and architecture patterns.

### Story 6.2: Client-Specific Site Rules per Account

As an **office staff user**,
I want **to store client-specific site rules (training, PPE, orientations) per client/account**,
so that **we know what is required to work at each client site**.

**Acceptance Criteria:**

- **Given** accounts exist (Story 6.1),
- **When** I view or edit an account (client),
- **Then** I can add and edit client-specific site rules: training requirements, PPE, orientations, or other rules (FR15).
- **And** Rules are stored per account and displayed when viewing the account; they can be used for compliance matching (Story 6.3).

### Story 6.3: Link Client Site Rules to Personnel for Compliance Matching

As an **office staff user**,
I want **to link client site rules to personnel so we can match who can work where**,
so that **we can see if personnel certs meet client requirements before scheduling**.

**Acceptance Criteria:**

- **Given** accounts have client site rules (Story 6.2) and personnel have training/certs (Epic 4),
- **When** I view an account or a personnel record (or a dedicated matching view),
- **Then** I can link client site rules to personnel for compliance matching (FR16).
- **And** The system supports comparing personnel certs to client requirements (e.g. who can work at which client); gaps or matches are visible where implemented.

### Story 6.4: Link Contacts and Accounts to Quotes, Equipment, or Projects

As an **office staff user**,
I want **to link contacts/accounts to quotes, equipment, or projects**,
so that **we can trace relationships and use CRM data when creating estimates or assignments**.

**Acceptance Criteria:**

- **Given** contacts and accounts exist (Story 6.1) and quotes, equipment, or project concepts exist where applicable,
- **When** I create or edit a quote, equipment record, or project,
- **Then** I can link to a contact or account (FR17).
- **And** Links are stored and displayed (e.g. "Client: Acme Corp"); they can be used by other epics (e.g. Epic 7 for quotes).

### Story 6.5: CRM Views and Drill-Down

As an **office staff user**,
I want **CRM overview cards and the ability to drill down from summary to detail**,
so that **I can see contacts and accounts at a glance and open any record quickly**.

**Acceptance Criteria:**

- **Given** I am in the CRM section,
- **When** I land on the CRM view,
- **Then** I see overview cards or summaries where useful (FR38).
- **And** I can drill down from a summary or list row to the full contact or account detail (FR39).
- **And** Navigation is clear; list and detail follow UX spec (cards/tables, quick actions).

---

## Epic 7: Cost Estimates & Quotes

Office staff can create cost estimates and quotes; link them to fleet, equipment, personnel, or CRM contacts; export quotes to PDF; and view and manage quote status (e.g. draft, sent, accepted). Includes estimates-focused views and drill-down. **FRs covered:** FR18, FR19, FR20, FR21 (and FR38/FR39 for estimates domain).

### Story 7.1: Create Cost Estimates and Quotes

As an **office staff user**,
I want **to create cost estimates and quotes**,
so that **we can send professional quotes to clients and track them in one place**.

**Acceptance Criteria:**

- **Given** I am logged in with a role that can manage estimates,
- **When** I open the Estimates section and choose to create a new estimate or quote,
- **Then** I can enter estimate/quote details (e.g. line items, amounts, client reference) and save as draft (FR18).
- **And** The estimate is stored in the backend; API follows `/api/estimates/` and architecture patterns.
- **And** I can view a list of my estimates/quotes; each has a status (e.g. draft, sent, accepted).

### Story 7.2: Link Quotes to Fleet, Equipment, Personnel, or CRM Contacts

As an **office staff user**,
I want **to link a quote to fleet, equipment, personnel, or CRM contacts**,
so that **we know what or who the quote is for and can reuse CRM/client data**.

**Acceptance Criteria:**

- **Given** estimates exist (Story 7.1) and fleet, equipment, personnel, and CRM data exist (Epics 2–6),
- **When** I create or edit an estimate/quote,
- **Then** I can link it to one or more of: fleet item, equipment, personnel, or CRM contact (FR19).
- **And** Links are stored and displayed (e.g. "Contact: Jane at Acme"); linked data can be used to prefill or display on the quote where applicable.

### Story 7.3: Export Quotes to PDF

As an **office staff user**,
I want **to export a quote to PDF**,
so that **we can send or print a professional document for the client**.

**Acceptance Criteria:**

- **Given** an estimate/quote exists (Story 7.1) and may have links (Story 7.2),
- **When** I choose to export the quote to PDF,
- **Then** the system generates a PDF (server- or client-side per architecture) with quote details and any linked info as appropriate (FR20).
- **And** The user can save or open the PDF; layout is suitable for sending or printing.

### Story 7.4: View and Manage Quote Status

As an **office staff user**,
I want **to view and update quote status (e.g. draft, sent, accepted)**,
so that **we can track which quotes are out and which are booked**.

**Acceptance Criteria:**

- **Given** estimates/quotes exist (Story 7.1),
- **When** I view the estimates list or a quote detail,
- **Then** I can see and update status (e.g. draft, sent, accepted) (FR21).
- **And** Status changes are saved and visible to other users; list and filters can use status (e.g. "Show only sent").

### Story 7.5: Estimates Views and Drill-Down

As an **office staff user**,
I want **estimates overview cards and the ability to drill down from summary to detail**,
so that **I can see quote pipeline at a glance and open any estimate quickly**.

**Acceptance Criteria:**

- **Given** I am in the Estimates section,
- **When** I land on the estimates view,
- **Then** I see overview cards or summaries (e.g. draft count, sent, accepted) where useful (FR38).
- **And** I can drill down from a summary or list row to the full estimate/quote detail (FR39).
- **And** Navigation is clear; list and detail follow UX spec (cards/tables, quick actions).

---

## Epic 8: Field Report Integration

Office staff can view field reports submitted via the existing PWA from within QuadOps; filter or search by date, site, status; note or assign follow-up actions; and see field report status (e.g. submitted, reviewed, requires action). Includes field-reports-focused views and drill-down. **FRs covered:** FR22, FR23, FR24, FR25 (and FR38/FR39 for field reports domain).

### Story 8.1: View Field Reports from PWA in QuadOps

As an **office staff user**,
I want **to view field reports submitted via the existing PWA from within QuadOps**,
so that **I can review field activity without leaving the desktop app**.

**Acceptance Criteria:**

- **Given** the backend is integrated with the fieldops-reporting PWA (API/sync per architecture),
- **When** I open the Field reports section from the sidebar,
- **Then** I see a list of field reports that were submitted via the PWA (FR22).
- **And** Each report shows key fields (e.g. date, site, status, submitter); I can open a report to view full details.
- **And** Data is loaded from the backend (same API used by or synced with the PWA); errors are handled per NFR9/NFR10.

### Story 8.2: Filter and Search Field Reports

As an **office staff user**,
I want **to filter or search field reports by date, site, or status**,
so that **I can find the reports I need quickly**.

**Acceptance Criteria:**

- **Given** field reports are visible (Story 8.1),
- **When** I use the filter or search controls in the Field reports section,
- **Then** I can filter or search by date, site, status, or other available fields (FR23).
- **And** The list updates to show only matching reports; results are accurate and performant (NFR1).

### Story 8.3: Note or Assign Follow-Up Actions on Field Reports

As an **office staff user**,
I want **to add notes or assign follow-up actions on field reports**,
so that **we can track what needs to be done and who is responsible**.

**Acceptance Criteria:**

- **Given** I can view a field report (Story 8.1),
- **When** I open a field report detail,
- **Then** I can add a note or assign a follow-up action (e.g. assign to a user, set status to "requires action") (FR24).
- **And** Notes and assignments are saved and visible to other users; they can be shown in the report list or detail (FR25).

### Story 8.4: Field Report Status (Submitted, Reviewed, Requires Action)

As an **office staff user**,
I want **to see and update field report status (e.g. submitted, reviewed, requires action)**,
so that **we know which reports have been reviewed and which need attention**.

**Acceptance Criteria:**

- **Given** field reports exist (Story 8.1),
- **When** I view the field reports list or a report detail,
- **Then** I can see each report's status (e.g. submitted, reviewed, requires action) (FR25).
- **And** I can update status when I review or act on a report; status changes are saved and visible to other users.

### Story 8.5: Field Reports Views and Drill-Down

As an **office staff user**,
I want **field reports overview cards and the ability to drill down from summary to detail**,
so that **I can see report pipeline at a glance and open any report quickly**.

**Acceptance Criteria:**

- **Given** I am in the Field reports section,
- **When** I land on the field reports view,
- **Then** I see overview cards or summaries (e.g. by status, recent count) where useful (FR38).
- **And** I can drill down from a summary or list row to the full field report detail (FR39).
- **And** Navigation is clear; list and detail follow UX spec (cards/tables, quick actions).

---

## Epic 9: Multi-user, Offline & Sync

Office staff can use QuadOps simultaneously (multi-user) against shared data; work offline with cached data within limits; have offline changes stored and synced when back online; resolve conflicts when the same data changed offline and online; view or correct record history for traceability; and add notes to records for team context. **Scope:** Build on existing domain data; add offline cache, sync engine, conflict-resolution UI, audit trail, and notes. Does not introduce new domain CRUD. **FRs covered:** FR29, FR30, FR31, FR32, FR33, FR34.

### Story 9.1: Multi-User Simultaneous Use (Shared Data)

As an **office staff user**,
I want **to use QuadOps at the same time as my colleagues against the same data**,
so that **we all see one source of truth and changes are visible to everyone**.

**Acceptance Criteria:**

- **Given** multiple users are logged in with appropriate roles,
- **When** two or more users work in QuadOps at the same time (e.g. different records or same record),
- **Then** all users see shared data from the same backend; updates by one user are visible to others (e.g. after refresh or real-time per implementation) (FR29).
- **And** When another user saves the same record, I see concurrency feedback per architecture ("Saved by [user] at [time]" or refresh prompt); no silent overwrites (NFR12 intent for online case).
- **And** System supports 4 concurrent office users without noticeable degradation (NFR2).

### Story 9.2: Offline Cache and Sync When Back Online

As an **office staff user**,
I want **to work offline with cached data and have my changes synced when I am back online**,
so that **I can keep working when the network is unavailable**.

**Acceptance Criteria:**

- **Given** I have used QuadOps while online (data has been loaded),
- **When** I go offline (or network is unavailable),
- **Then** I can work with cached data within space limits; data only, not file attachments per PRD (FR30).
- **And** When I am back online, the system stores my offline changes and syncs them to the backend (FR31).
- **And** Offline cache load on app start completes within 5 seconds for cached dataset (NFR3); sync after connectivity restoration completes within 60 seconds for typical daily change volume (NFR4).
- **And** Local offline cache is stored in a secure, non-plain-text format (NFR8).

### Story 9.3: Conflict Resolution When Same Data Changed Offline and Online

As an **office staff user**,
I want **the system to surface conflicts when the same data was changed offline and online, and let me choose how to resolve them**,
so that **no changes are silently dropped and I stay in control**.

**Acceptance Criteria:**

- **Given** I made changes offline and the same record(s) were changed by another user or on the server (FR32),
- **When** sync runs after I am back online,
- **Then** the system detects conflicts and surfaces them to me (e.g. "These records changed while you were offline") (NFR12).
- **And** I can see affected records and choose which version to keep or merge (per architecture: last-write-wins with optional user resolution); no silent overwrites.
- **And** Conflict resolution flow is clear and actionable (NFR15).

### Story 9.4: Record History (Audit Trail) for Traceability

As an **office staff user**,
I want **to view or correct record history where needed for traceability**,
so that **we can see who changed what and when, and fix mistakes with context**.

**Acceptance Criteria:**

- **Given** a record exists in any supported domain (fleet, equipment, personnel, CRM, estimates, field reports),
- **When** I open the record and view its history or audit trail,
- **Then** I see a list of changes (who, when, what) for that record (FR33).
- **And** I can use this to correct data or understand what happened; changes are logged per architecture (last-write-wins with audit trail).

### Story 9.5: Add Notes to Records for Team Context

As an **office staff user**,
I want **to add notes to records for team context**,
so that **we can leave each other context without losing it**.

**Acceptance Criteria:**

- **Given** a record exists in any supported domain,
- **When** I open the record and add a note,
- **Then** the note is saved and associated with the record; other users can see it (FR34).
- **And** Notes are stored and displayed (e.g. in record detail or activity); they support team context without being the primary data model.

### Story 9.6: Global Search (Ctrl+K, All Sections)

As an **office staff user**,
I want **to jump to any record from one search box or shortcut (e.g. Ctrl+K / Cmd+K)**,
so that **I can find and open records across Fleet, Equipment, Personnel, CRM, Estimates, and Field reports without navigating each section**.

**Acceptance Criteria:**

- **Given** I am anywhere in the app,
- **When** I trigger global search (e.g. Ctrl+K / Cmd+K or a dedicated search entry),
- **Then** I can type a query and see results across all sections (fleet, equipment, personnel, CRM, estimates, field reports) where applicable.
- **And** I can select a result (keyboard or mouse) and jump to that record; navigation is clear and quick.
- **And** Implementation follows architecture (e.g. GET /api/search?q= or client-side aggregation); scope covers all sections as they are implemented.
