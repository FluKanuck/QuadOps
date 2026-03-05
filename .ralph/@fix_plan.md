# Ralph Fix Plan

## Stories to Implement

### Application Foundation & Access
> Goal: Office staff can launch the QuadOps desktop app, connect to the self-hosted backend, log in, and see the application with role-appropriate access (GM, Operations Manager, Scheduler, admin). The app checks for updates on start and can notify and allow update or defer. **Implementation order:** Story 1 = scaffold desktop; Story 2 = server + health; then auth and RBAC.

- [ ] Story 1.1: Scaffold Desktop Application
  > As a **developer**
  > I want **the QuadOps desktop app scaffolded with Tauri + React + TypeScript**, so that **the team has a runnable desktop client that can later connect to the backend**.
  > Spec: specs/planning-artifacts/epics.md#story-1-1
- [ ] Story 1.2: Backend Server and Health Check
  > As a **developer**
  > I want **a Node backend with a health endpoint**, so that **the desktop app can verify connectivity and the server is ready for auth and domain APIs**.
  > Spec: specs/planning-artifacts/epics.md#story-1-2
- [ ] Story 1.3: Session-Based Login
  > As an **office staff user**
  > I want **to log in with credentials and receive a session**, so that **I can access QuadOps with my identity and the system can enforce role-based access**.
  > Spec: specs/planning-artifacts/epics.md#story-1-3
- [ ] Story 1.4: Role-Based Access Control (RBAC)
  > As an **office staff user**
  > I want **the system to show and allow only what my role permits**, so that **GM, Operations Manager, Scheduler, and admin have appropriate visibility and actions**.
  > Spec: specs/planning-artifacts/epics.md#story-1-4
- [ ] Story 1.5: Version Check and Update Notification
  > As an **office staff user**
  > I want **the app to check for a new version on start and notify me when an update is available**, so that **I can choose to update or defer and stay on a supported version**.
  > Spec: specs/planning-artifacts/epics.md#story-1-5
- [ ] Story 1.6: Application Shell and Sidebar Navigation
  > As an **office staff user**
  > I want **to see the application shell with sidebar navigation after I log in**, so that **I have one place to reach Fleet, Equipment, Personnel, CRM, Estimates, and Field reports**.
  > Spec: specs/planning-artifacts/epics.md#story-1-6
### Fleet Management
> Goal: Office staff can manage fleet records in one place: create, view, update, and search; log repairs and link to invoices; view status (e.g. available, in use, under repair) and track location/assignment. Includes fleet-focused views and drill-down. **FRs covered:** FR1, FR2, FR3, FR4 (and FR38/FR39 for fleet domain).

- [ ] Story 2.1: Fleet Records CRUD and Search
  > As an **office staff user**
  > I want **to create, view, update, and search fleet records**, so that **fleet data is in one place and I can find or edit any vehicle/asset quickly**.
  > Spec: specs/planning-artifacts/epics.md#story-2-1
- [ ] Story 2.2: Fleet Status and Location
  > As an **office staff user**
  > I want **to view and update fleet status and location/assignment**, so that **the team knows what is available, in use, or under repair and where assets are**.
  > Spec: specs/planning-artifacts/epics.md#story-2-2
- [ ] Story 2.3: Log Repairs and Link Invoices for Fleet
  > As an **office staff user**
  > I want **to log repairs and maintenance for fleet items and link them to invoices**, so that **repair history and costs are tracked and auditable**.
  > Spec: specs/planning-artifacts/epics.md#story-2-3
- [ ] Story 2.4: Fleet Views and Drill-Down
  > As an **office staff user**
  > I want **fleet overview cards and the ability to drill down from summary to detail**, so that **I can see fleet status at a glance and open any record without hunting**.
  > Spec: specs/planning-artifacts/epics.md#story-2-4
### Equipment Management
> Goal: Office staff can manage equipment records: create, view, update, and search; log repairs and link to invoices; view status; link equipment to personnel, projects, or clients. Includes equipment-focused views and drill-down. **FRs covered:** FR5, FR6, FR7, FR8 (and FR38/FR39 for equipment domain).

- [ ] Story 3.1: Equipment Records CRUD and Search
  > As an **office staff user**
  > I want **to create, view, update, and search equipment records**, so that **equipment data is in one place and I can find or edit any item quickly**.
  > Spec: specs/planning-artifacts/epics.md#story-3-1
- [ ] Story 3.2: Equipment Status and Links to Personnel, Projects, or Clients
  > As an **office staff user**
  > I want **to view and update equipment status and link equipment to personnel, projects, or clients**, so that **the team knows what is available or in use and who or what it is assigned to**.
  > Spec: specs/planning-artifacts/epics.md#story-3-2
- [ ] Story 3.3: Log Repairs and Link Invoices for Equipment
  > As an **office staff user**
  > I want **to log repairs and maintenance for equipment and link them to invoices**, so that **repair history and costs are tracked and auditable**.
  > Spec: specs/planning-artifacts/epics.md#story-3-3
- [ ] Story 3.4: Equipment Views and Drill-Down
  > As an **office staff user**
  > I want **equipment overview cards and the ability to drill down from summary to detail**, so that **I can see equipment status at a glance and open any record without hunting**.
  > Spec: specs/planning-artifacts/epics.md#story-3-4
### Personnel (Safety/Training & HR)
> Goal: Office staff can manage personnel records: create, view, update, and search; record safety training and certifications with expiry dates; view training/cert status and upcoming expiries; record HR items and track to resolution; view availability/status. Includes personnel-focused views and drill-down. **FRs covered:** FR9, FR10, FR11, FR12, FR13 (and FR38/FR39 for personnel domain).

- [ ] Story 4.1: Personnel Records CRUD and Search
  > As an **office staff user**
  > I want **to create, view, update, and search personnel records**, so that **personnel data is in one place and I can find or edit any person quickly**.
  > Spec: specs/planning-artifacts/epics.md#story-4-1
- [ ] Story 4.2: Safety Training and Certifications with Expiry Dates
  > As an **office staff user**
  > I want **to record safety training and certifications with expiry dates per person**, so that **we can track who has what cert and when it expires**.
  > Spec: specs/planning-artifacts/epics.md#story-4-2
- [ ] Story 4.3: HR Items and Track to Resolution
  > As an **office staff user**
  > I want **to record HR-related items per person and track them to resolution**, so that **HR follow-ups and issues are not lost**.
  > Spec: specs/planning-artifacts/epics.md#story-4-3
- [ ] Story 4.4: Personnel Availability or Status
  > As an **office staff user**
  > I want **to view personnel availability or status where applicable**, so that **scheduling and assignment decisions use current information**.
  > Spec: specs/planning-artifacts/epics.md#story-4-4
- [ ] Story 4.5: Personnel Views and Drill-Down
  > As an **office staff user**
  > I want **personnel overview cards and the ability to drill down from summary to detail**, so that **I can see personnel and cert status at a glance and open any record quickly**.
  > Spec: specs/planning-artifacts/epics.md#story-4-5
### Notifications & Renewals
> Goal: Office staff are notified when training/certifications are approaching expiry (configurable lead time); can view upcoming renewals and track to completion; and can configure notification preferences for renewal alerts. **FRs covered:** FR26, FR27, FR28.

- [ ] Story 5.1: Expiry Notifications for Training and Certifications
  > As an **office staff user**
  > I want **the system to notify when training or certifications are approaching expiry**, so that **renewals are not missed and we stay compliant**.
  > Spec: specs/planning-artifacts/epics.md#story-5-1
- [ ] Story 5.2: View Upcoming Renewals and Track to Completion
  > As an **office staff user**
  > I want **to view upcoming renewals and mark them as completed**, so that **we can track what is due and what has been renewed**.
  > Spec: specs/planning-artifacts/epics.md#story-5-2
- [ ] Story 5.3: Configure Notification Preferences for Renewal Alerts
  > As an **office staff user**
  > I want **to configure notification preferences for renewal alerts where applicable**, so that **we get reminders in the right way and at the right lead time**.
  > Spec: specs/planning-artifacts/epics.md#story-5-3
### CRM (Contacts, Accounts & Client Site Rules)
> Goal: Office staff can manage contacts and accounts: create, view, update, and search; store client-specific site rules (training, PPE, orientations) per client/account; link client site rules to personnel for compliance matching; link contacts/accounts to quotes, equipment, or projects. Includes CRM-focused views and drill-down. **FRs covered:** FR14, FR15, FR16, FR17 (and FR38/FR39 for CRM domain).

- [ ] Story 6.1: Contacts and Accounts CRUD and Search
  > As an **office staff user**
  > I want **to create, view, update, and search contacts and accounts**, so that **CRM data is in one place and I can find or edit any contact or account quickly**.
  > Spec: specs/planning-artifacts/epics.md#story-6-1
- [ ] Story 6.2: Client-Specific Site Rules per Account
  > As an **office staff user**
  > I want **to store client-specific site rules (training, PPE, orientations) per client/account**, so that **we know what is required to work at each client site**.
  > Spec: specs/planning-artifacts/epics.md#story-6-2
- [ ] Story 6.3: Link Client Site Rules to Personnel for Compliance Matching
  > As an **office staff user**
  > I want **to link client site rules to personnel so we can match who can work where**, so that **we can see if personnel certs meet client requirements before scheduling**.
  > Spec: specs/planning-artifacts/epics.md#story-6-3
- [ ] Story 6.4: Link Contacts and Accounts to Quotes, Equipment, or Projects
  > As an **office staff user**
  > I want **to link contacts/accounts to quotes, equipment, or projects**, so that **we can trace relationships and use CRM data when creating estimates or assignments**.
  > Spec: specs/planning-artifacts/epics.md#story-6-4
- [ ] Story 6.5: CRM Views and Drill-Down
  > As an **office staff user**
  > I want **CRM overview cards and the ability to drill down from summary to detail**, so that **I can see contacts and accounts at a glance and open any record quickly**.
  > Spec: specs/planning-artifacts/epics.md#story-6-5
### Cost Estimates & Quotes
> Goal: Office staff can create cost estimates and quotes; link them to fleet, equipment, personnel, or CRM contacts; export quotes to PDF; and view and manage quote status (e.g. draft, sent, accepted). Includes estimates-focused views and drill-down. **FRs covered:** FR18, FR19, FR20, FR21 (and FR38/FR39 for estimates domain).

- [ ] Story 7.1: Create Cost Estimates and Quotes
  > As an **office staff user**
  > I want **to create cost estimates and quotes**, so that **we can send professional quotes to clients and track them in one place**.
  > Spec: specs/planning-artifacts/epics.md#story-7-1
- [ ] Story 7.2: Link Quotes to Fleet, Equipment, Personnel, or CRM Contacts
  > As an **office staff user**
  > I want **to link a quote to fleet, equipment, personnel, or CRM contacts**, so that **we know what or who the quote is for and can reuse CRM/client data**.
  > Spec: specs/planning-artifacts/epics.md#story-7-2
- [ ] Story 7.3: Export Quotes to PDF
  > As an **office staff user**
  > I want **to export a quote to PDF**, so that **we can send or print a professional document for the client**.
  > Spec: specs/planning-artifacts/epics.md#story-7-3
- [ ] Story 7.4: View and Manage Quote Status
  > As an **office staff user**
  > I want **to view and update quote status (e.g.
  > draft, sent, accepted)**, so that **we can track which quotes are out and which are booked**.
  > Spec: specs/planning-artifacts/epics.md#story-7-4
- [ ] Story 7.5: Estimates Views and Drill-Down
  > As an **office staff user**
  > I want **estimates overview cards and the ability to drill down from summary to detail**, so that **I can see quote pipeline at a glance and open any estimate quickly**.
  > Spec: specs/planning-artifacts/epics.md#story-7-5
### Field Report Integration
> Goal: Office staff can view field reports submitted via the existing PWA from within QuadOps; filter or search by date, site, status; note or assign follow-up actions; and see field report status (e.g. submitted, reviewed, requires action). Includes field-reports-focused views and drill-down. **FRs covered:** FR22, FR23, FR24, FR25 (and FR38/FR39 for field reports domain).

- [ ] Story 8.1: View Field Reports from PWA in QuadOps
  > As an **office staff user**
  > I want **to view field reports submitted via the existing PWA from within QuadOps**, so that **I can review field activity without leaving the desktop app**.
  > Spec: specs/planning-artifacts/epics.md#story-8-1
- [ ] Story 8.2: Filter and Search Field Reports
  > As an **office staff user**
  > I want **to filter or search field reports by date, site, or status**, so that **I can find the reports I need quickly**.
  > Spec: specs/planning-artifacts/epics.md#story-8-2
- [ ] Story 8.3: Note or Assign Follow-Up Actions on Field Reports
  > As an **office staff user**
  > I want **to add notes or assign follow-up actions on field reports**, so that **we can track what needs to be done and who is responsible**.
  > Spec: specs/planning-artifacts/epics.md#story-8-3
- [ ] Story 8.4: Field Report Status (Submitted, Reviewed, Requires Action)
  > As an **office staff user**
  > I want **to see and update field report status (e.g.
  > submitted, reviewed, requires action)**, so that **we know which reports have been reviewed and which need attention**.
  > Spec: specs/planning-artifacts/epics.md#story-8-4
- [ ] Story 8.5: Field Reports Views and Drill-Down
  > As an **office staff user**
  > I want **field reports overview cards and the ability to drill down from summary to detail**, so that **I can see report pipeline at a glance and open any report quickly**.
  > Spec: specs/planning-artifacts/epics.md#story-8-5
### Multi-user, Offline & Sync
> Goal: Office staff can use QuadOps simultaneously (multi-user) against shared data; work offline with cached data within limits; have offline changes stored and synced when back online; resolve conflicts when the same data changed offline and online; view or correct record history for traceability; and add notes to records for team context. **Scope:** Build on existing domain data; add offline cache, sync engine, conflict-resolution UI, audit trail, and notes. Does not introduce new domain CRUD. **FRs covered:** FR29, FR30, FR31, FR32, FR33, FR34.

- [ ] Story 9.1: Multi-User Simultaneous Use (Shared Data)
  > As an **office staff user**
  > I want **to use QuadOps at the same time as my colleagues against the same data**, so that **we all see one source of truth and changes are visible to everyone**.
  > Spec: specs/planning-artifacts/epics.md#story-9-1
- [ ] Story 9.2: Offline Cache and Sync When Back Online
  > As an **office staff user**
  > I want **to work offline with cached data and have my changes synced when I am back online**, so that **I can keep working when the network is unavailable**.
  > Spec: specs/planning-artifacts/epics.md#story-9-2
- [ ] Story 9.3: Conflict Resolution When Same Data Changed Offline and Online
  > As an **office staff user**
  > I want **the system to surface conflicts when the same data was changed offline and online, and let me choose how to resolve them**, so that **no changes are silently dropped and I stay in control**.
  > Spec: specs/planning-artifacts/epics.md#story-9-3
- [ ] Story 9.4: Record History (Audit Trail) for Traceability
  > As an **office staff user**
  > I want **to view or correct record history where needed for traceability**, so that **we can see who changed what and when, and fix mistakes with context**.
  > Spec: specs/planning-artifacts/epics.md#story-9-4
- [ ] Story 9.5: Add Notes to Records for Team Context
  > As an **office staff user**
  > I want **to add notes to records for team context**, so that **we can leave each other context without losing it**.
  > Spec: specs/planning-artifacts/epics.md#story-9-5
- [ ] Story 9.6: Global Search (Ctrl+K, All Sections)
  > As an **office staff user**
  > I want **to jump to any record from one search box or shortcut (e.g.
  > Ctrl+K / Cmd+K)**, so that **I can find and open records across Fleet, Equipment, Personnel, CRM, Estimates, and Field reports without navigating each section**.
  > Spec: specs/planning-artifacts/epics.md#story-9-6

## Completed

## Notes
- Follow TDD methodology (red-green-refactor)
- One story per Ralph loop iteration
- Update this file after completing each story
