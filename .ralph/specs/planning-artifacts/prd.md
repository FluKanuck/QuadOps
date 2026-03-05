---
stepsCompleted: ['step-01-init', 'step-02-discovery', 'step-02b-vision', 'step-02c-executive-summary', 'step-03-success', 'step-04-journeys', 'step-05-domain', 'step-06-innovation', 'step-07-project-type', 'step-08-scoping', 'step-09-functional', 'step-10-nonfunctional', 'step-11-polish']
classification:
  projectType: desktop_app
  domain: operations_field_services
  complexity: medium
  projectContext: brownfield
inputDocuments:
  - '_bmad-output/planning-artifacts/product-brief-QuadOps-2025-03-04.md'
  - 'existing files/Quadra Utility Locating Ltd. - Equipment List Updated August 26 2025.xlsx'
  - 'existing files/Quadra CRM 2025.xlsx'
  - 'existing files/file_list.csv'
  - 'existing files/E-20260304-05-AS North Construction 5305 Sonora Dr, North Vancouver.xls'
  - 'existing files/E-20260304-05-AS North Construction 5305 Sonora Dr, North Vancouver.pdf'
workflowType: 'prd'
briefCount: 1
researchCount: 0
brainstormingCount: 0
projectDocsCount: 5
---

# Product Requirements Document - QuadOps

**Author:** BMad
**Date:** 2025-03-04

---

## Integration & Existing PWA Context (Stakeholder Input)

- **Existing PWA:** [fieldops-reporting](https://github.com/FluKanuck/fieldops-reporting) — field report / submission approval tool.
- **Stance:** Not committed to keeping the current system or usage unchanged. The **submission and approval workflow** should be *considered* for integration with QuadOps, but **anything may be changed as necessary** (workflow, UX, or technical approach). Requirements and design should treat integration as an option to adapt, not a constraint to preserve as-is.

## Reference Files (Existing Files Folder)

| File | Purpose |
|------|---------|
| **Quadra Utility Locating Ltd. - Equipment List Updated August 26 2025.xlsx** | Equipment list — current structure and fields for fleet/equipment |
| **Quadra CRM 2025.xlsx** | Existing CRM — contacts, accounts, data model |
| **file_list.csv** | File list of Employee Safety Training Certificates folder — structure: employee subfolders, Training Matrix (2025, Rev), individual certs (BCHydro PSSP, WHMIS, First Aid, H2S, PPE, GD Lvl 2, etc.) with naming like `{Employee} - {Cert Type} Exp {Date}` |
| **E-20260304-05-AS North Construction 5305 Sonora Dr, North Vancouver.xls** | Cost estimate template — structure and layout for quotes |
| **E-20260304-05-AS North Construction 5305 Sonora Dr, North Vancouver.pdf** | PDF example of cost estimate export — target output format |

---

## Executive Summary

QuadOps is a **Windows-based, self-hosted desktop application** for small operations teams (20–30 employees, 4 office staff). It centralizes **fleet**, **equipment**, **personnel** (safety/training and HR), **CRM**, and **cost estimates/quotes** in one multi-user system. It replaces scattered shared folders, Excel, and Dashpivot with a single source of truth. The product is designed as a **platform**: MVP integrates with the existing fieldops-reporting PWA so office staff can review field reports from the desktop; later phases add scheduling and safety-form PWAs for field staff.

Reference files (equipment list, CRM, safety training structure, cost estimate template) inform requirements but **are not fixed** — formats and structures may change as needed.

### What Makes This Special

- **Right-sized:** Other options (Salesforce, Gearbelt, etc.) cost too much and include features that will never be used. QuadOps focuses on what small ops teams need.
- **Single system:** Fleet, equipment, personnel, CRM, and quotes in one place instead of multiple subscriptions.
- **Self-hosted desktop:** Data stays on-premises; no per-seat SaaS fees.
- **Office + field roadmap:** Desktop for office today; PWAs for scheduling and safety forms later.
- **Reuse of existing work:** Integrates with the fieldops-reporting PWA; integration is flexible and may evolve.

## Project Classification

| Dimension | Value |
|-----------|-------|
| **Project Type** | Desktop application (Windows, self-hosted) |
| **Domain** | Operations / field services (utility locating, fleet, equipment, personnel) |
| **Complexity** | Medium (multi-entity, multi-user, PWA integration) |
| **Project Context** | Brownfield (reference files inform requirements; formats not fixed) |

---

## Success Criteria

### User Success

- **Office cohesion:** Staff consistently know where information lives and how work flows; fewer "where's the latest file?" or "who's doing this?" moments.
- **Workflow ease:** Users report that finding records, logging repairs, checking renewals, and tracking HR/safety is easier than before.
- **Recognition of improvement:** Users explicitly acknowledge that office cohesion and workflow ease have improved — this is the primary success signal.
- **Adoption:** All four office staff use QuadOps daily for fleet, equipment, personnel, CRM, and quotes as their normal routine.

### Business Success

- **Short term (3–6 months):** QuadOps is the default place for operations; office staff rely on it and don't revert to scattered files for core work.
- **Longer term (12 months):** Fewer missed renewals, lost invoices, or untracked issues; the team would not choose to go back to the old way.
- **Right-sized ROI:** Cost-effective compared to Salesforce/Gearbelt; no paying for features that won't be used.

### Technical Success

- **Self-hosted desktop:** Data on-premises; no per-seat SaaS; Windows desktop runs reliably.
- **Multi-user:** Four office staff use QuadOps simultaneously with one source of truth.
- **Built-in storage:** Fleet, equipment, personnel, CRM, and quotes live in one database/backend.
- **PWA integration:** Office staff can review field reports from the desktop (integration with fieldops-reporting PWA).

### Measurable Outcomes

- **Adoption:** All four office staff use QuadOps for core tasks as part of their normal routine.
- **Qualitative check:** At least one structured check-in where users are asked whether office cohesion and workflow ease have improved.
- **Operational (optional, post-launch):** e.g. zero missed safety renewals in first X months; all repair invoices logged in QuadOps.

## Scope

Product and project scope (MVP, growth, vision) are defined in **Product Scope** and **Project Scoping & Phased Development** below.

## Product Scope

Details in Project Scoping. Summary:

### MVP - Minimum Viable Product

- Fleet, equipment, personnel (safety/training and HR) in one place.
- CRM (contacts, accounts, related activity).
- Cost estimate/quote creation (link to fleet, equipment, personnel, CRM; export to PDF).
- Built-in storage; find, update, and track; no chasing files or duplicating work.
- Integration with existing field-reporting PWA so office staff can review field reports from the desktop.
- Windows desktop only for MVP; PWA experiences come later.

**MVP is complete when:** Office staff can perform daily fleet, equipment, personnel, CRM, and quote workflows—including field-report review from the desktop—in QuadOps as their single source of truth, without reverting to scattered files for core work.

### Growth Features (Post-MVP)

- Scheduling tool with PWA for field staff.
- Safety form completion by field workers via PWA.

### Vision (Future)

- Further PWA and platform expansion (additional field capabilities, reporting) built on the same backend.

---

## User Journeys

### Primary User: Operations Manager — Success Path

**Opening scene:** Sarah (Operations Manager) starts her day. She used to juggle folders, Excel sheets, and Dashpivot to get a picture of fleet, equipment, renewals, and personnel. By mid-morning she'd often discover someone had already updated a record elsewhere, or she couldn't find the latest version. Today she opens QuadOps and sees fleet status, equipment condition, upcoming renewals, and HR/safety items in one place. No hunting for files.

**Rising action:** She logs a repair invoice for a vehicle, checks that safety renewals are current, sees a personnel item the GM added this morning. The Office Scheduler is in the same system at the same time — no version conflicts. She opens the field reports view and reviews yesterday's field reports; one needs follow-up, she notes it and assigns it. She creates a cost estimate for a client, links it to the CRM contact and equipment used, and exports a PDF quote.

**Climax:** A renewal deadline is approaching. QuadOps surfaces it; she confirms the cert is current and closes the item. She realizes she would have missed this in the old system.

**Resolution:** End of day. She knows nothing fell through the cracks. The whole office is aligned on the same data; no duplicate work, no "which file is current?" confusion.

---

### Primary User: Operations Manager — Edge Case (Recovery)

**Opening scene:** Sarah notices an equipment record that shows a repair status she didn't expect. Someone else may have edited it, or there was a data entry mistake.

**Rising action:** She opens the record, checks the history (if available), and corrects it. She verifies related invoices and renewals for consistency. If needed, she contacts the person who made the change. QuadOps' single source of truth lets her trace and fix the issue without chasing multiple files.

**Climax:** She finds a linked repair invoice that was misassigned. She corrects the link and adds a note so the team knows.

**Resolution:** The correction is in place. Everyone sees the same, correct record; the issue is resolved without version confusion.

---

### Primary User: Office Scheduler — Success Path

**Opening scene:** Alex (Office Scheduler) used to build schedules from multiple spreadsheets and shared folders. Personnel availability, equipment status, and fleet location lived in different places. Today Alex opens QuadOps and sees current personnel (training, availability), equipment status, and fleet location in one system.

**Rising action:** Alex creates the week's schedule using live data: who's available, which equipment is in use or under repair, which vehicles are where. When the Operations Manager updates a repair status, Alex sees it immediately. No "I didn't know that was down." Alex also reviews field reports to understand site context that affects scheduling.

**Climax:** A last-minute change is needed. Alex adjusts the schedule in QuadOps; the change is visible to the whole office immediately. No separate email or file share.

**Resolution:** The schedule is accurate and aligned with the rest of operations. When the scheduling PWA ships, field staff will see the same schedule in the field.

---

### Primary User: General Manager — Oversight Path

**Opening scene:** The GM used to rely on the Operations Manager to pull together status. Getting a clear view of compliance, renewals, and resourcing meant chasing multiple sources. Today the GM opens QuadOps and sees operational status at a glance.

**Rising action:** The GM reviews renewals, equipment health, personnel compliance. They drill into specifics when needed but don't chase files. They review field reports (or summaries) to stay aware of site activity. They spot a potential gap and ask the Operations Manager to follow up — all within the same system.

**Climax:** The GM sees that the team is on top of renewals and compliance. One place to answer "How are we doing?"

**Resolution:** The GM has confidence in operational oversight without constant check-ins. One system, one source of truth.

---

### Secondary User: Field Staff (Future — PWA Roadmap)

**Opening scene:** Jordan (field worker) will use a PWA on their phone/tablet in the field. Today they use site reporting via the existing PWA; in the future they'll see schedules and complete safety forms in the same environment.

**Rising action (future):** Jordan opens the scheduling PWA to see today's assignments and any changes. They complete a safety form on-site; it submits to the office immediately. No paper, no re-entry.

**Climax:** Jordan submits a site report; the Operations Manager sees it in QuadOps within minutes and can act on it.

**Resolution:** Office and field are aligned. Field staff have one place for schedules, site reporting, and safety; office staff manage everything in QuadOps.

---

### Journey Requirements Summary

| Journey | Capabilities Revealed |
|---------|------------------------|
| **Operations Manager — Success** | Fleet/equipment/personnel records; repair logging; renewal tracking; field report review; cost estimate/quote creation; CRM links; PDF export; multi-user simultaneous use |
| **Operations Manager — Edge Case** | Record history/audit; linked records; corrections; notes and traceability |
| **Office Scheduler** | Personnel availability; equipment status; fleet location; schedule creation; real-time updates; field report context |
| **General Manager** | Dashboards/overviews; renewals and compliance views; drill-down; field report visibility |
| **Field Staff (Future)** | PWA for schedules; safety form completion; site report submission; sync with desktop |

---

## Domain-Specific Requirements

### Compliance & Regulatory

- **Safety training and renewals:** Missed renewals can affect site access and compliance. QuadOps must track training/certifications with expiry dates and surface upcoming renewals.
- **Expiry date notifications:** Notify when training/certifications are approaching expiry so renewals are not missed.
- **Client-specific site rules:** Per-client requirements for training/certifications, PPE, and orientations must be stored in the CRM, linked to personnel (training matrix) so the office can match staff to client rules before scheduling.

### Personnel & Compliance Data Model (Summary)

- **Personnel:** Per-person records with safety training and certifications (type, expiry date); support a training matrix view (who has what cert, when it expires).
- **Client site rules:** Stored per client/account (training, PPE, orientations); linkable to personnel so the office can match "who can work where" before scheduling.
- **Renewals and matching:** Expiry dates drive renewal notifications; post-MVP, cross-entity matching (person ↔ client rules, equipment status) can surface conflicts (e.g. cert expires before project).

### Technical Constraints

- **Self-hosted, on-premises:** Data stays on-site; no HIPAA/PCI, but basic security, access control, and backups required.
- **Multi-user access control:** Role-based access aligned to office roles (Operations Manager, GM, Scheduler, admin).
- **Concurrent editing:** When two users edit the same record simultaneously, the system shall apply a defined policy (e.g. last-write-wins with audit trail, or design to discourage simultaneous edit). Architecture will specify the chosen approach.

### Integration Requirements

- **PWA integration (fieldops-reporting):** Sync or API for field reports; office reviews from desktop.

### Risk Mitigations

- **Data loss:** Backups, recovery procedures.
- **Missed renewals:** Expiry notifications and renewal tracking.
- **Incorrect equipment/personnel status:** Single source of truth, audit/history where needed.

---

## Innovation & Novel Patterns

### Detected Innovation Areas

- **Client-aware compliance matching:** Client-specific site rules (training, PPE, orientations) stored in the CRM and linked to personnel enables automatic matching of "who can work where." Most small ops teams track training and client rules separately; QuadOps links them and surfaces gaps before scheduling.
- **Cross-entity expiry intelligence:** Beyond "cert X expires on date Y" — cross-entity awareness (e.g. "Person A's cert expires before Client B's project" or "Equipment under repair while scheduled for that job"). Connecting renewals, projects, clients, and equipment lets the system surface conflicts instead of users hunting for them.
- **Platform model for small ops:** Most tools are point solutions or heavy enterprise suites. QuadOps is a single platform with one backend, desktop for office, and a growing family of PWAs for field — purpose-built for small teams who need one system that grows, not multiple subscriptions.
- **Self-hosted economic model:** In a per-seat SaaS market, self-hosted + no per-seat fees is a different consumption model for small ops: own the data and deployment; cost doesn't scale with headcount.

### Market Context & Competitive Landscape

- **Competitors:** Salesforce, Gearbelt, and similar tools are expensive and feature-heavy for small ops teams.
- **Differentiation:** Right-sized for 20–30 employees, 4 office staff; single system; self-hosted; platform designed to expand with PWAs.
- **Positioning:** "Other options cost too much and have too many features we would never use."

### Validation Approach

- **User recognition:** Primary signal is users acknowledging that office cohesion and workflow ease have improved.
- **Adoption:** All four office staff using QuadOps daily for core tasks.
- **Operational outcomes (optional):** Fewer missed renewals, all repair invoices logged; track post-launch if desired.

### Risk Mitigation

- **Innovation risk:** Client-aware matching and cross-entity expiry are enhancements, not MVP blockers. Core value (single system, multi-user) delivers even without advanced matching.
- **Fallback:** Ship core fleet/equipment/personnel/CRM/quotes first; add matching and expiry intelligence in follow-on releases.

---

## Desktop App Specific Requirements

### Project-Type Overview

QuadOps is a Windows desktop application that connects to a self-hosted backend. Four office staff run the desktop simultaneously against shared data. Integration with the fieldops-reporting PWA (API/sync) and PDF export for quotes are required.

### Technical Architecture Considerations

- **Desktop + backend:** Desktop client connects to centralized backend and database.
- **Installation:** Install on each office machine (or shared install); no app store.
- **PWA integration:** API or sync layer for field reports; backend shared by desktop and PWA.

### Platform Support

- **Target:** Windows only for MVP; Mac/Linux not in scope.

### System Integration

- **Backend:** Self-hosted server (on-prem or dedicated host) with API and database.
- **PWA:** Integration with fieldops-reporting PWA so office staff can review field reports from the desktop.
- **Export:** PDF export for cost estimates/quotes.
- **Data:** Fleet, equipment, personnel, CRM, and quotes stored in shared backend.

### Update Strategy

- **Model:** Auto-update — check version on application start.
- **User flow:** When a newer version is available, push a notification that an update is available (user may update or defer).
- **Scope:** Desktop client updates; backend updates handled separately.

### Offline Capabilities

- **Data cache:** Data cached locally within space limits; data only, not file attachments.
- **Offline changes:** Changes made while offline stored locally and synced when connectivity is restored.
- **Conflict resolution:** Logic to resolve conflicts when the same data was changed offline and online; user-facing conflict resolution when needed.

### Implementation Considerations

- **Tech stack:** TBD (e.g. WPF, WinUI, Electron, Tauri).
- **Backend:** TBD (.NET, Node, etc.) — align with architecture decisions.
- **Sync engine:** Offline cache, queued changes, and conflict resolution require design.

---

## Project Scoping & Phased Development

### MVP Strategy & Philosophy

**MVP Approach:** Problem-solving MVP — ship the minimum to address the core problem (no central place for fleet, equipment, personnel, CRM, quotes; scattered files and duplicate work) and prove value. Users can work from one system instead of scattered files.

**Resource Requirements:** Solo developer using AI-assisted development tools. Architecture decisions (tech stack, offline strategy, PWA integration approach) to be made during implementation planning; these will drive complexity and timeline.

### MVP Feature Set (Phase 1)

**Core User Journeys Supported:**
- Operations Manager — success path (fleet, equipment, personnel, repairs, renewals, field reports, quotes, CRM)
- Operations Manager — edge case (corrections, traceability)
- Office Scheduler — success path (personnel, equipment, fleet for scheduling; field report context)
- General Manager — oversight (status, renewals, compliance)

**Must-Have Capabilities:**
- Fleet, equipment, personnel (safety/training, HR) in one place
- CRM — contacts, accounts, related activity; client-specific site rules (training, PPE, orientations) linked to personnel
- Cost estimate/quote creation — link to fleet, equipment, personnel, CRM; PDF export
- Built-in storage; find, update, track; no chasing files or duplicating work
- Integration with fieldops-reporting PWA — office reviews field reports from desktop
- Expiry notifications — alert when training/certifications approaching expiry
- Multi-user simultaneous use (4 office staff)
- Auto-update (version check on start; notification when update available)
- Offline capability — local data cache; changes stored locally, synced when online; conflict resolution

### Post-MVP Features

**Phase 2 (Growth):**
- Client-aware compliance matching (who can work where)
- Cross-entity expiry intelligence
- Scheduling tool with PWA for field staff
- Safety form completion by field workers via PWA

**Phase 3 (Expansion):**
- Further PWA and platform expansion
- Reporting and analytics

### Risk Mitigation Strategy

- **Technical:** Offline sync and conflict resolution are complex — design and prototype early; consider online-first MVP if needed.
- **Market:** Validate adoption via structured check-in; primary signal is user recognition that cohesion and workflow have improved.
- **Resource:** Solo dev + AI tools — ship fleet, equipment, personnel, CRM, quotes first; defer advanced matching and scheduling if needed; lean MVP.

---

## Functional Requirements

### Fleet Management

- FR1: Office staff can create, view, update, and search fleet records.
- FR2: Office staff can log repairs and maintenance for fleet items and link them to invoices.
- FR3: Office staff can view fleet status (e.g. available, in use, under repair).
- FR4: Office staff can track fleet location/assignment where relevant.

### Equipment Management

- FR5: Office staff can create, view, update, and search equipment records.
- FR6: Office staff can log repairs and maintenance for equipment and link them to invoices.
- FR7: Office staff can view equipment status (e.g. available, in use, under repair).
- FR8: Office staff can link equipment to personnel, projects, or clients where relevant.

### Personnel (Safety/Training & HR)

- FR9: Office staff can create, view, update, and search personnel records.
- FR10: Office staff can record safety training and certifications with expiry dates.
- FR11: Office staff can view personnel training/certification status and upcoming expiries.
- FR12: Office staff can record HR-related items and track them to resolution.
- FR13: Office staff can view personnel availability or status where applicable.

### CRM (Contacts, Accounts, Client Site Rules)

- FR14: Office staff can create, view, update, and search contacts and accounts.
- FR15: Office staff can store client-specific site rules (training, PPE, orientations) per client/account.
- FR16: Office staff can link client site rules to personnel for compliance matching.
- FR17: Office staff can link contacts/accounts to quotes, equipment, or projects.

### Cost Estimates & Quotes

- FR18: Office staff can create cost estimates and quotes.
- FR19: Office staff can link quotes to fleet, equipment, personnel, or CRM contacts.
- FR20: Office staff can export quotes to PDF.
- FR21: Office staff can view and manage quote status (e.g. draft, sent, accepted).

### Field Report Integration

- FR22: Office staff can view field reports submitted via the existing PWA from within QuadOps.
- FR23: Office staff can filter or search field reports (e.g. by date, site, status).
- FR24: Office staff can note or assign follow-up actions on field reports.
- FR25: Office staff can see field report status (e.g. submitted, reviewed, requires action).

### Notifications & Renewals

- FR26: The system notifies users when training/certifications are approaching expiry (e.g. 30 days before expiry; lead time configurable per cert type).
- FR27: Office staff can view upcoming renewals and track them to completion.
- FR28: Office staff can configure notification preferences for renewal alerts (where applicable).

### Multi-User, Offline & Sync

- FR29: Multiple office staff can use QuadOps simultaneously against shared data.
- FR30: Office staff can work offline with cached data within space limits.
- FR31: The system stores changes made offline and syncs when connectivity is restored.
- FR32: The system resolves conflicts when the same data was changed offline and online.
- FR33: Office staff can view or correct record history where needed for traceability.
- FR34: Office staff can add notes to records for team context.

### Application Lifecycle

- FR35: The application checks for a new version on start.
- FR36: The application notifies the user when an update is available.
- FR37: The user can choose to update or defer when an update is available.

### Access & Views

- FR38: Office staff can access views or dashboards for fleet, equipment, personnel, renewals, or compliance status.
- FR39: Office staff can drill down from summary views to detailed records.
- FR40: Role-based access supports distinct visibility and action per role (GM: oversight and compliance; Operations Manager: full CRUD; Scheduler: schedule-relevant data; admin: configuration).

---

## Non-Functional Requirements

### Performance

- NFR1: Typical user actions (create/view/edit records, search, load lists) complete within 3 seconds under normal load.
- NFR2: System supports 4 concurrent office users without noticeable degradation.
- NFR3: Offline cache load on app start completes within 5 seconds for cached dataset.
- NFR4: Sync after connectivity restoration completes within 60 seconds for typical daily change volume.

### Security

- NFR5: Data encrypted at rest and in transit.
- NFR6: Access control supports role-based permissions (e.g. GM, Operations Manager, Scheduler, admin) aligned to office roles.
- NFR7: Credentials and secrets are not stored in plain text.
- NFR8: Local offline cache is stored in a secure, non-plain-text format.

### Integration

- NFR9: Integration with fieldops-reporting PWA handles normal operations and provides clear error feedback on transient failures.
- NFR10: API/sync layer for PWA integration has defined error handling and retry behavior for reliability.

### Reliability

- NFR11: Backend and database are backed up regularly; recovery procedures are documented.
- NFR12: When offline sync conflicts occur, the system surfaces them to the user rather than silently dropping changes.
- NFR13: Version check on startup handles network failures gracefully (app launches even if check fails).

### Usability (Internal Tool)

- NFR14: UI supports common office workflows (fleet, equipment, personnel, CRM, quotes, field reports) with core tasks completable in under 5 steps or actions, without requiring extensive training.
- NFR15: Renewal notifications and conflict resolution flows provide clear steps and error messages so office staff can act without technical support.

---

## Revisions

| Date | Source | Change |
|------|--------|--------|
| 2025-03-05 | BMAD party review (PM, Analyst, Architect) | **MVP definition:** Added explicit "MVP is complete when" sentence under Product Scope to prevent scope creep. |
| 2025-03-05 | BMAD party review | **Personnel & compliance data model:** Added subsection under Domain-Specific Requirements summarizing personnel records, client site rules, and renewals/matching. |
| 2025-03-05 | BMAD party review | **Concurrent editing:** Added Technical Constraint requiring a defined policy when two users edit the same record simultaneously; architecture to specify approach. |
