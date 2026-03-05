---
stepsCompleted: [1, 2, 3, 4, 5]
inputDocuments: []
date: 2025-03-04
author: BMad
---

# Product Brief: QuadOps

<!-- Content will be appended sequentially through collaborative workflow steps -->

## Executive Summary

QuadOps is a **platform**: a Windows-based, self-hosted desktop application for small operations teams (e.g. four office staff) to manage fleet, equipment, and personnel records in one place, with a **roadmap for expansion**. The initial product gives the office a single, simultaneous multi-user system instead of scattered files and Excel. The platform is designed to grow to include: (1) **scheduling** with a PWA for field employees, and (2) **safety form completion** by field workers, also via PWA. Site reporting is already underway—an initial step of the web app for site reporting is built—and QuadOps will integrate or align with that. Success means office staff collaborate on one system today, and field staff later use PWA experiences for scheduling and safety forms without needing multiple vendors.

---

## Core Vision

### Problem Statement

A small company (20–30 employees) has no central system for fleet, equipment, or personnel (safety/training and HR). The Operations Manager and four office staff each use their own mix of shared files and folders, Excel sheets and matrices, and online services (e.g. Teams, Dashpivot). No one consistently knows where the latest file or version lives, and work is repeated unnecessarily.

### Problem Impact

Without change, the team keeps "stumbling along, barely holding it all together." Consequences include missed safety renewals, lost repair invoices, and equipment or HR issues that are not tracked through to resolution. The cost is operational risk, wasted effort, and a fragile way of working.

### Why Existing Solutions Fall Short

Options like Salesforce and Gearbelt have been considered. Price is a limiting factor, and no single product covers fleet, equipment, and personnel in one place—so the company would need several paid platforms. That doesn't fit a small team's budget or desire for one integrated tool.

### Proposed Solution

- **Today:** Standalone, self-hosted Windows desktop for office staff: one system for fleet, equipment, and personnel (safety/training + HR), used by all four staff at once.
- **Platform for expansion:** The product is built as a platform so new capabilities can be added without replacing the core. Planned expansions:
  - **Scheduling:** A scheduling tool with a **PWA component** so field-level employees can view and interact with schedules on devices in the field.
  - **Safety forms:** Safety form completion by field workers, also via a **PWA**, so field staff can complete and submit forms without office-only tools.
- **Existing work:** An initial step of the web app for site reporting is already built; QuadOps will serve as the operational platform that this and future PWA components connect to or sit alongside.

### Key Differentiators

- **Single product** for fleet, equipment, and personnel (safety/training + HR) instead of multiple subscriptions.
- **Self-hosted desktop** so data stays on-premises and there are no per-seat SaaS fees.
- **Simultaneous multi-user use** so the whole office works in one system with one version of the truth.
- **Built for small ops teams** (e.g. 20–30 employees, 4 office staff) so scope and cost stay appropriate.
- **Platform, not point solution:** Designed for future feature expansion (scheduling, safety forms, and beyond) so the company isn't locked into a single-purpose product.
- **Office + field:** Desktop for office, PWA for field (scheduling and safety forms), with one operational backbone (fleet, equipment, personnel, and eventually scheduling/safety data).
- **Reuse of existing work:** Aligns with or integrates the existing site-reporting web app so prior investment is part of the platform.

### Architecture Direction

QuadOps is architected as a **hybrid**: a dedicated Windows desktop application for office staff (fleet, equipment, personnel, admin) and a **family of PWAs** for field (site reporting, scheduling, safety forms). All share one self-hosted backend and optional design system. This keeps the office experience standalone and performant while allowing each field capability to be added without rewriting the core.

---

## Target Users

### Primary Users

- **Operations Manager** — Feels the problem most; needs one place for fleet, equipment, and personnel (safety/training, HR). Uses QuadOps daily to keep records up to date, avoid duplicate work, and ensure nothing falls through the cracks (renewals, invoices, follow-ups). Gets the most value from a single source of truth and collaboration with the rest of the office.
- **General Manager** — Needs visibility and oversight; uses QuadOps to see operational status, compliance, and resourcing without chasing files or multiple tools. Benefits from the same data as the rest of the office and from managers having control in one system.
- **Office Scheduler** — Needs to work from the same records as the rest of the office (personnel, equipment, fleet) so scheduling is based on current data. Uses QuadOps to coordinate with others and avoid version/file confusion. Will be the main office user when scheduling is built in and when field staff start using the scheduling PWA.
- **Office / admin staff (fourth role)** — Shares the same problem as the others: finding the latest file, avoiding redundant work, and tracking items to resolution. Uses QuadOps for day-to-day updates and collaboration so the whole office stays aligned.

### Secondary Users

- **Field staff** — Do not use the desktop product today. Once the platform expands, they become users of **PWA experiences**: viewing and interacting with **schedules** in the field, and completing **safety forms** (and related site reporting). They benefit from having one place for schedules and safety instead of paper or ad hoc tools; office remains primary, field is secondary and phased in with the PWA roadmap.

### User Journey

- **Discovery:** Internal rollout; office staff are introduced to QuadOps as the replacement for scattered files and spreadsheets.
- **Onboarding:** Install the Windows desktop (or access the shared install); first use is logging in and seeing fleet, equipment, and personnel in one place. No "where's the latest file?" from day one.
- **Core usage:** Daily use for updating records, checking renewals, logging repairs, and tracking HR/safety. All four office staff work in the same system at the same time; managers get the most value from oversight and control.
- **Success moment:** "We all know where everything is; we're not redoing each other's work or missing renewals."
- **Long-term:** QuadOps becomes the default for operations; when scheduling and safety PWAs ship, field staff onboard to those experiences while office continues on the desktop.

---

## Success Metrics

Success is judged primarily by **user recognition that office cohesion and workflow ease have improved**. There are no current baseline stats on time lost or missed opportunities, so we avoid setting arbitrary numeric targets. Instead we focus on observable outcomes and qualitative evidence.

**User success**

- **Office cohesion:** Staff report that they're aligned on where information lives and how work gets done; fewer "where's the latest file?" or "who's doing this?" moments.
- **Workflow ease:** Users say that day-to-day tasks (finding records, logging repairs, checking renewals, tracking HR/safety) are easier than before, even if we don't measure hours saved.
- **Recognition of improvement:** The main success signal is **users acknowledging that cohesion and workflow have improved** — e.g. in conversation or a simple internal check-in. That recognition is treated as the primary evidence of value.

**Business objectives**

- **Short term (e.g. 3–6 months):** QuadOps is the default place for fleet, equipment, and personnel; office staff rely on it daily and don't revert to scattered files for core operations.
- **Longer term (e.g. 12 months):** Operational resilience improves (fewer missed renewals, lost invoices, or untracked issues) and the team would not choose to go back to the old way of working.

**Key performance indicators (optional, once in use)**

- **Adoption:** All four office staff use QuadOps for core tasks (fleet, equipment, personnel) as part of their normal routine.
- **Qualitative check:** At least one structured conversation or lightweight survey where users are asked whether office cohesion and workflow ease have improved (e.g. "Do you agree that we're more aligned and that daily ops are easier?").
- **Operational outcomes (if you choose to track later):** e.g. "Zero missed safety renewals in the first X months after go-live" or "All repair invoices logged in QuadOps" — only if you decide to start recording these once the product is live.

---

## MVP Scope

### Core Features

- **Single source of truth:** One place for **fleet**, **equipment**, and **personnel** (safety/training and HR) that all four office staff can use at the same time, with one "latest version" — no scattered files or duplicate spreadsheets.
- **Built-in storage:** Database/matrix/storage inside the product (or self-hosted backend) so records, renewals, repairs, and HR/safety data live in QuadOps, not in separate files.
- **Find, update, and track:** Users can find and update records, log repairs, see renewals, and track HR/safety without chasing files. Work done in QuadOps is not repeated in another file.
- **CRM:** Customer relationship management — manage contacts, accounts, and related activity within QuadOps so office staff have one place for both operations and customer context.
- **Cost estimate/quote creation:** Create cost estimates and quotes (e.g. for jobs, repairs, or projects) within QuadOps; link to fleet, equipment, personnel, or CRM as needed.
- **Integration with existing PWA:** Integration with the existing site-reporting PWA so office staff can **review field-created reports** from the desktop (e.g. view, filter, or triage field reports in QuadOps). Desktop-first; this integration brings the current PWA into the office workflow.
- **Desktop-only for new functionality:** New capability is delivered on the Windows desktop first; additional PWA experiences (scheduling, safety forms) come later.

### Out of Scope for MVP

- **Scheduling** — Deferred to a later release; no scheduling tool or scheduling PWA in the first version.
- **Safety forms** — Deferred to a later release; no safety-form completion or safety-form PWA in the first version.

### MVP Success Criteria

- All four office staff use QuadOps daily for fleet, equipment, and personnel; it becomes the default instead of scattered files.
- Office staff can review field reports (from the existing PWA) inside or via QuadOps.
- User recognition that office cohesion and workflow ease have improved (per Success Metrics).
- No need to chase files or repeat work in another file for core operations.

### Future Vision

- **Scheduling:** Scheduling tool with PWA for field staff (view/interact with schedules in the field).
- **Safety forms:** Safety form completion by field workers via PWA.
- Further PWA and platform expansion as needed, all building on the same backend and data.
