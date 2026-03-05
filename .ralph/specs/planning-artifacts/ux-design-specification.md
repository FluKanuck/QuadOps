---
stepsCompleted: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
inputDocuments:
  - _bmad-output/planning-artifacts/product-brief-QuadOps-2025-03-04.md
  - _bmad-output/planning-artifacts/prd.md
  - _bmad-output/planning-artifacts/prd-validation-report.md
date: 2025-03-04
author: BMad
---

# UX Design Specification QuadOps

**Author:** BMad
**Date:** 2025-03-04

---

## Executive Summary

### Project Vision

QuadOps is a Windows-based, self-hosted desktop application that centralizes fleet, equipment, personnel (safety/training + HR), CRM, and cost estimates in one multi-user system. The vision is to replace scattered files, Excel, and Dashpivot with **one clear place** where office staff do their work—no more workflows taking them somewhere else, no more hunting for the latest file.

### Target Users

- **Primary:** Operations Manager, General Manager, Office Scheduler, and admin staff (four office users) who work daily from office desks on desktop computers.
- **Secondary:** Field staff—future users of scheduling and safety PWAs (later phases).

**User context:** Most users are tech-comfortable; some find change difficult. Success means a clear, consolidated, easy-to-navigate ecosystem where everything is connected and flows.

### Key Design Challenges

- **Navigation and place:** Users currently jump between tools and folders; QuadOps must feel like one home base for all work.
- **Change-resistant users:** Mixed tech comfort—some find change difficult—requires predictable patterns and minimal surprises.
- **Information density:** Fleet, equipment, personnel, CRM, and quotes in one system; structure must avoid overwhelm.
- **Multi-user collaboration:** Four staff using the system simultaneously; clear ownership and minimal conflicts.

### Design Opportunities

- **Connected ecosystem:** Design so relationships between entities (equipment ↔ personnel ↔ jobs) are visible and flows match how work actually connects.
- **Desktop conventions:** Leverage familiar Windows and desktop patterns to support users who struggle with change.
- **Single source of truth:** Make "one place" feel real through layout, navigation, and messaging.

## Core User Experience

### Defining Experience

The core experience is **role-dependent** but shares the same foundations. The **Office Scheduler** lives in cost estimates and CRM; the **Operations Manager** in fleet, safety training, and equipment record logging. The universal need is **detail verification**—every entry should be verifiable. The critical interaction to get right is **navigation**: finding the right area for a specific task should be effortless. Everything must be clearly grouped and reachable from anywhere in the application.

### Platform Strategy

- **Desktop only** (Windows, self-hosted); **mouse and keyboard**.
- **Constraints:** Ease of use and low-to-no-cost solutions for self-hosting.
- **Offline:** Backup only when internet is down. Database changes can be cached locally and synced when back online; real files (attachments) cannot be called offline.
- **Devices:** Printer support required.

### Effortless Interactions

- **Navigation:** Zero-thought navigation—everything clearly grouped and reachable from anywhere. Users find what they need without losing their place.
- **Cost estimates:** Current workflow is too hard and has too many steps. Target: easy creation, email with template and CRM details, tracking of sent/accepted/booked work for metrics.
- **Background processes:** Backups and syncing run in the background; users never think about them.
- **Current pain:** Poor navigation and over-complication.

### Critical Success Moments

- **"This is better" moment:** Easy cost estimate creation; finding any record quickly.
- **Feeling of control:** Users always know where they are and how things flow.
- **Make-or-break:** Cost estimation workflow; record corruption or missing data would destroy trust.
- **First-time success:** The very first navigational component after login—the landing experience must make sense immediately.

### Experience Principles

1. **Navigation is primary** — Grouping and structure support zero-thought wayfinding; users reach any area from anywhere.
2. **Verify everything** — Detail verification is easy and built into entry flows.
3. **Role-aware, shared foundation** — Different primary tasks per role (Scheduler vs Operations Manager) on a shared navigation and data model.
4. **Trust through integrity** — Data integrity is non-negotiable; corruption or missing data breaks trust.
5. **Simplify the complex** — Cost estimates and other key flows are simplified; background work stays invisible.

## Desired Emotional Response

### Primary Emotional Goals

- **Satisfaction** — Ease of use; feeling "how did I ever get along without this?"
- **Job relevance** — The product makes their job easier; everything in one place.
- **Want to use it** — Adoption feels natural, not forced.

### Emotional Journey Mapping

- **First use:** At ease—obviously here to make their life better.
- **During workflows:** Effortless; they barely have to think about what they're doing; it just works.
- **After completing a task:** Satisfied.
- **When something fails:** Calm—they know *why* it failed and *what to do* to fix it.
- **Returning daily:** They want to use it.

### Micro-Emotions

- **Confidence vs. confusion** — The most critical micro-emotion across all aspects of use; design consistently toward confidence.

### Design Implications

**Supporting desired feelings:**
- **"It just works"** — Smart defaults, minimal decisions, fewer steps.
- **Never annoying** — Avoid extra steps, busywork, unnecessary modals or confirmations.
- **Relief** — Make steps visible and achievable.
- **Clarity** — When something goes wrong, users understand why and where to find what they need.
- **Delight** — Simple ease of use and clear success confirmations.

**Emotions to avoid:**
- Vague error messages
- No feedback after save/submit
- Rigid forms that don't adapt
- Buried navigation and hidden features
- Unexpected loss of work
- Overwhelming or cluttered screens
- Slow or laggy performance

**Trust and confidence:**
- **Consistency** — Same patterns across fleet, equipment, personnel, CRM, and estimates.
- **Visibility** — Clear labels, status, and "where am I" cues.
- **Feedback** — Immediate confirmation for saves, sends, and updates.
- **Control** — Undo or recovery where possible.
- **Transparency** — Clear explanations when something fails and concrete next steps.

### Emotional Design Principles

1. **Confidence first** — Every interaction should reinforce confidence, never confusion.
2. **Don't annoy** — Extra steps and friction undermine satisfaction.
3. **Clarity on failure** — Errors explain why and what to do next.
4. **Success states matter** — Confirmations and feedback build trust.
5. **Make it desirable** — Users should want to use it, not feel it's forced.

## UX Pattern Analysis & Inspiration

### Inspiring Products Analysis

Current ecosystem: M365 Office Suite (familiar baseline), Jobber (scheduling), Excel (cost estimates), Teams (comms). Users find it hard to pinpoint specific good/bad patterns—preferences vary by person. Reference files from PRD creation document current workflows neutrally. **Key pain point:** Teams—"hard to find which chat or workspace has what." This aligns with QuadOps's need for one place and zero-thought navigation.

### Transferable UX Patterns

**Navigation:**
- Persistent top-level nav with clear domains (Fleet, Equipment, Personnel, CRM, Estimates).
- Breadcrumbs and page titles so users always know where they are.
- Global search to jump to any record without hunting through sections.

**Interaction:**
- Smart defaults and autofill where possible.
- Progressive disclosure—show essentials first, advanced options when needed.
- Inline validation; clear error messages, not vague failures.

**Visual:**
- Leverage M365/Windows familiarity—menus, shortcuts, and layouts that feel like "desktop software."
- Clean, uncluttered screens to avoid overwhelm.

### Anti-Patterns to Avoid

- **Scattered workspaces** — Multiple channels/workspaces where context is buried (Teams-style).
- **Excel-style complexity** — Unstructured flexibility that requires users to remember how things work.
- **"Where does this live?"** — Information spread across tools with no single place to find things.

### Design Inspiration Strategy

**Adopt:** Persistent nav, global search, breadcrumbs, desktop conventions, progressive disclosure. These support QuadOps's navigation-first, confidence-building goals.

**Adapt:** Leverage M365 familiarity without copying—users already know desktop patterns; consistency reduces change resistance.

**Avoid:** Scattered workspaces, buried context, unstructured complexity. QuadOps exists to solve "every workflow taking them somewhere else."

## Design System Foundation

### Design System Choice

**Recommendation:** Themeable design system (specific library to be confirmed during architecture phase).

**Context:** Tech stack will be decided by bmalph architecture agents. Builder has no prior experience and will use AI tools. Priority is balance of speed and uniqueness; brand is starting from scratch.

### Rationale for Selection

- **AI-assisted development** — Themeable systems (Tailwind + shadcn/ui, MUI, Chakra) have strong documentation and examples that AI tools use effectively.
- **Balance** — Good defaults for speed; themeability for future differentiation.
- **Flexibility** — Works with common desktop stacks (Electron, Tauri + React).
- **Low barrier** — Component libraries reduce need for deep design/implementation experience.

**Deferred:** Final choice (Tailwind+shadcn vs MUI vs Chakra vs Fluent/native) depends on architecture phase. This UX spec establishes the design direction; implementation agents will select the concrete library.

### Implementation Approach

1. Architecture phase: Choose tech stack and design system library.
2. Define design tokens (colors, typography, spacing) aligned with emotional goals (confidence, clarity, ease).
3. Use chosen library's theming for consistency.
4. Add custom components only where the library doesn't cover the need.

### Customization Strategy

- Start with library defaults; avoid heavy customization in v1.
- Introduce simple color palette and typography that support confidence and clarity.
- Align with M365/desktop familiarity where patterns overlap.
- Evolve visual identity over time without breaking core interaction patterns.

## Defining Core Experience

### 2.1 Defining Experience

**The core interaction:** "Everything in one place" — One home base; no hunting across tools. Every workflow is easy.

Users open QuadOps, know where they are, and complete any task without leaving or hunting. Whether they're logging a repair, checking a renewal, creating an estimate, or looking up a contact, they stay in one system with straightforward flows. The product wins when users feel: "I didn't have to go somewhere else for this."

### 2.2 User Mental Model

- **Current state:** Work lives in shared folders, Excel, Jobber, Teams—context is scattered; users remember where things live and jump between tools.
- **Target state:** QuadOps is the one place for operations. Users expect one app, clear sections, and direct paths to each task.
- **Expectations:** Familiar desktop-style navigation, clear grouping, workflows that don't add unnecessary steps. "Easy" means predictable, not clever.
- **Confusion risks:** Too many sections, buried features, workflows that feel like Excel workarounds.

### 2.3 Success Criteria

- **"This just works"** — Users complete tasks without wondering if they're in the right place.
- **"I know where I am"** — Breadcrumbs, labels, and layout make location obvious.
- **"That was easy"** — Minimal steps, sensible defaults, no extra friction.
- **Speed** — Actions feel immediate; no lag or backtracking.
- **Automatic behavior** — Saves, syncs, and background processes run without user attention.

### 2.4 Novel vs. Established Patterns

**Established patterns.** QuadOps uses familiar patterns:
- Persistent nav by domain (Fleet, Equipment, Personnel, CRM, Estimates)
- List → detail → action flows
- Search and filters to find records
- Forms with clear validation and feedback

**Differentiation:** The combination of consolidation ("one place") and workflow ease. The value is not a novel interaction, but removing fragmentation and friction across operations.

**No new metaphors** — Users already understand "desktop app with sections." Don't reinvent navigation.

### 2.5 Experience Mechanics

**1. Initiation**
- User opens QuadOps → lands on a role-relevant home/dashboard
- Nav and global search visible immediately
- Common tasks reachable in 1–2 clicks

**2. Interaction**
- User navigates (nav or search) to the right area
- Works in list/detail views with clear actions
- Forms and flows follow consistent patterns

**3. Feedback**
- Immediate confirmation on save/send/update
- Clear success states ("Estimate sent," "Record updated")
- Errors explain what happened and what to do
- Visual cues for current location and completed steps

**4. Completion**
- User finishes and can move to the next task without losing context
- Optional "what's next?" or quick links for follow-up
- System saves state; background sync is invisible

## Visual Design Foundation

### Color System

**Base:** Theme A (Professional Blue) with teal accents.
- **Primary:** Blue `#1e3a5f` — nav, primary actions, main emphasis
- **Accent:** Teal `#0f766e` — hover states, links, badges, active indicators
- **Success:** Green `#22c55e` — confirmations, success messages
- **Warning:** Amber `#eab308` — alerts, renewal reminders
- **Error:** Red `#ef4444` — errors, validation failures
- **Neutrals:** Slate/white for backgrounds and borders

All pairings meet WCAG AA contrast. Teal adds warmth and visual interest without overpowering the professional blue.

### Typography System

- **Tone:** Modern and professional; legibility first.
- **Content:** Supports headings, body, labels, and long-form copy.
- **Primary typeface:** Helvetica Neue–like (Inter, Segoe UI, or system font stack).
- **Type scale:** Clear hierarchy (h1–h4, body, caption); line heights tuned for readability.
- **Accessibility:** WCAG 2.1 AA; minimum 16px body; 4.5:1 text contrast.

### Spacing & Layout Foundation

- **Layout feel:** Balanced—not cramped, no wasted space.
- **Base unit:** 8px for consistent scaling.
- **Padding:** Normal padding; predictable rhythm.
- **Grid:** Flexible, content-driven.
- **Principle:** Consistent spacing for hierarchy and grouping.

### Accessibility Considerations

- WCAG 2.1 AA for color contrast, text size, and interactive targets.
- Clear focus states for keyboard navigation.
- Semantic structure and labels for screen readers.
- Error messages that are perceivable and understandable.

## Design Direction Decision

### Design Directions Explored

Four directions were explored: (1) Sidebar Nav, (2) Top Nav + Table, (3) Compact Dashboard, (4) Card-First. See `_bmad-output/planning-artifacts/ux-design-directions.html` for mockups.

### Chosen Direction

**Combined approach:**
- **Main layout:** Sidebar nav as primary navigation
- **Content presentation:** Cards and tables—cards for overviews/summaries, tables for list data
- **Quick actions:** Contextual quick actions in the right spots (e.g. "Log repair," "Add vehicle" on Fleet; relevant actions per section)

### Design Rationale

- **Sidebar nav** — Always visible, familiar, supports zero-thought navigation and "everything in one place"
- **Cards + tables** — Cards for at-a-glance summaries; tables for detailed data (vehicles, equipment, estimates, etc.)
- **Contextual quick actions** — Fewer steps; actions appear where they're relevant instead of buried in menus

### Implementation Approach

1. Persistent left sidebar for top-level sections (Fleet, Equipment, Personnel, CRM, Estimates, **Field reports**). Field reports from the integrated PWA are reachable via the "Field reports" sidebar item so office staff can review field reports from the desktop in one place.
2. Main content: cards for dashboards/overviews, tables for list views.
3. Quick action panels or buttons in each section (e.g. Fleet → Log repair, Add vehicle; Estimates → New estimate).
4. Apply Visual Design Foundation for spacing and typography.

## User Journey Flows

### 1. Find Any Record

**Entry:** Sidebar → select section (Fleet, Equipment, Personnel, CRM, Estimates).

**Flow:** User lands on section; cards show overview, table shows list. Section-scoped search/filter—each section has its own fields (e.g. Fleet: vehicle ID, renewal date; Personnel: name, cert; CRM: contact, account).

```mermaid
flowchart TD
    A[Sidebar: Select section] --> B[Land on section view]
    B --> C{Cards show overview}
    B --> D[Table shows list]
    C --> E[Use section search/filter]
    D --> E
    E --> F[Refine by section-specific fields]
    F --> G[Open record detail]
    G --> H[Complete task]
```

**Success:** User finds the record quickly; section-scoped search matches section fields.

---

### 2. Log Repair

**Entry:** Fleet or Equipment → Quick action "Log repair" or table row action.

**Flow:** Open repair form → fill details (vehicle/equipment, description, cost, date) → **attach invoice/receipt** → save. Immediate confirmation. Record links to fleet/equipment.

```mermaid
flowchart TD
    A[Fleet or Equipment section] --> B[Quick action: Log repair]
    B --> C[Repair form opens]
    C --> D[Fill: item, description, cost, date]
    D --> E[Attach invoice/receipt]
    E --> F[Save]
    F --> G{Validation OK?}
    G -->|Yes| H[Success: Record saved]
    G -->|No| I[Error: clear message + fix]
    I --> D
    H --> J[Return to list or next repair]
```

**Success:** Repair logged with invoice/receipt attached; visible in related record.

---

### 3. Create Cost Estimate

**Entry:** Estimates section → Quick action "New estimate".

**Flow:** Create estimate → link to CRM contact → add line items → Email with template or Save to storage → Track sent/accepted. **Automated reminders:** (1) Unsent estimate after X time → remind to send; (2) Non-accepted estimate after ~1 week → follow-up prompt (why not booked/accepted?).

```mermaid
flowchart TD
    A[Estimates section] --> B[Quick action: New estimate]
    B --> C[Estimate form]
    C --> D[Link to CRM contact]
    D --> E[Add line items/details]
    E --> F{Action}
    F -->|Email| G[Select template, send email]
    F -->|Save| H[Save to storage]
    G --> I[Track: sent]
    H --> I
    I --> J[Update status: accepted/booked when client responds]
    J --> K{Automated reminders}
    K -->|Unsent after X time| L[Remind to send]
    K -->|Not accepted after ~1 week| M[Follow-up: Why not booked/accepted?]
    L --> N[Success: Estimate tracked]
    M --> N
```

**Success:** Estimate created, linked to CRM, sent or saved; status tracked; unsent and non-accepted reminders supported.

---

### 4. Catch Renewal

**Entry:** Section (Fleet, Personnel, Equipment) → renewal cards or "Renewals due" quick view.

**Flow:** Renewal surfaced → user opens record → confirms or updates cert/renewal → closes item. Clear feedback.

```mermaid
flowchart TD
    A[Land on section or dashboard] --> B[Renewals due surfaced]
    B --> C[Card or list: X renewals this month]
    C --> D[Click renewal item]
    D --> E[Record detail opens]
    E --> F{Cert current?}
    F -->|Yes| G[Confirm/close item]
    F -->|No| H[Update cert, then close]
    G --> I[Success: Renewal handled]
    H --> I
    I --> J[Feedback: Item closed, no longer in due list]
```

**Success:** Renewal handled; item removed from due list.

---

### 5. Correction/Recovery (Edge Case)

**Entry:** User notices incorrect record → opens record.

**Flow:** Open record → check **audit trail** → correct data → verify linked records → add note if needed → save. **Audit trail on all records is critical**—every change is logged for traceability. When the architecture's concurrent-edit policy applies (e.g. another user saved this record), show clear, non-alarming feedback (e.g. "Saved by [user] at [time]" or prompt to refresh) so users are never surprised by overwrites.

```mermaid
flowchart TD
    A[Notice incorrect record] --> B[Open record]
    B --> C[Check audit trail]
    C --> D[Correct data]
    D --> E[Verify linked records]
    E --> F{Mislinked?}
    F -->|Yes| G[Correct link, add note]
    F -->|No| H[Add note if needed]
    G --> I[Save]
    H --> I
    I --> J[Change logged in audit trail]
    J --> K[Success: Correction saved]
    K --> L[Team sees corrected record]
```

**Success:** Correction saved; change logged in audit trail; team sees updated record.

---

### 6. Offline Conflict Resolution

**Entry:** User returns online after working offline; sync detects conflicting changes to the same record(s).

**Flow:** System surfaces conflicts (e.g. "These records changed while you were offline") with a clear, non-alarming flow: list affected records, show local vs server version where helpful, and let user choose which to keep or merge (per architecture's conflict-resolution policy). Success feedback when resolved; no silent overwrites.

**Success:** User resolves conflicts with full context; trust in data integrity maintained.

---

### 7. Global Search (Jump to Any Record)

**Entry:** Global search box (e.g. in header or sidebar) or keyboard shortcut (e.g. Ctrl+K / Cmd+K).

**Flow:** User types query → search runs across all sections (Fleet, Equipment, Personnel, CRM, Estimates, Field reports) → result list shows matching records with type and key fields → user selects result → navigates to that record. Keyboard navigable (arrow keys, Enter to open). Section-scoped filters optional for refining.

**Success:** User jumps to any record without hunting through sections; supports zero-thought navigation.

---

### Journey Patterns

- **Section-scoped search** — Each section has its own search/filter fields.
- **Quick actions in context** — Log repair (with invoice attachment), New estimate, etc.
- **Cards + tables** — Cards for overviews/renewals; tables for lists.
- **Confirm on save** — Clear success feedback; errors explain cause and fix.
- **Audit trail** — All records maintain an audit trail for traceability.
- **Automated reminders** — Estimates: unsent reminder; non-accepted follow-up (~1 week).
- **Global search** — Jump to any record from one box or shortcut; results across all sections; keyboard navigable.
- **Offline conflict resolution** — When sync detects conflicts, surface affected records and let user choose which to keep or merge; no silent overwrites.
- **Concurrency feedback** — When another user saves the same record, show who saved and when (or prompt to refresh) so users are never surprised.

### Flow Optimization Principles

1. **Minimal steps** — Core tasks in under 5 steps.
2. **Section-specific UX** — Fields and filters match each section.
3. **Clear feedback** — Success and error states are obvious and actionable.
4. **Recovery paths** — Validation errors point to fixes; corrections are traceable.
5. **Audit trail** — Every record has an audit trail; changes are logged.

## Component Strategy

### Design System Components (Foundation)

Use design system primitives for: Button, Input, Select, Table, Card, Modal, Alert, Badge, Breadcrumbs, Tabs, Form controls. These cover forms, tables, cards, and feedback.

### Custom Components

| Component | Purpose | Key Behaviors |
|-----------|---------|---------------|
| **App Sidebar** | Persistent nav (Fleet, Equipment, Personnel, CRM, Estimates, Field reports) | Active state, expandable if needed |
| **Quick Action Panel** | Section-specific actions; **placed in main content area** | Log repair, New estimate, Add vehicle, etc. |
| **Section Search/Filter** | Section-scoped search | Fields vary by section |
| **Repair Form** | Log repair with invoice | Fields + file attachment for invoice/receipt |
| **Estimate Form** | Create estimate | Line items, CRM link, email template, save |
| **Audit Trail Viewer** | Show change history | Read-only list of changes per record |
| **Renewal Card** | Surface renewals due | Card variant with due date, action |
| **Estimate Status Row** | Track sent/accepted | Status badges, reminder triggers |
| **Dashboard Widgets** | At-a-glance summaries | **Upcoming expiries** (renewals, certs); **Unaccepted estimates / need follow-up**; other section-specific summaries |
| **Global Search** | Jump to any record without leaving current context | Trigger: header/sidebar search box or Ctrl+K/Cmd+K; scope: all sections; result list with type + key fields; keyboard navigable |

### Component Implementation Strategy

- Build custom components with design system tokens (colors, typography, spacing).
- Compose custom components from design system primitives where possible.
- Follow WCAG AA for focus states, labels, keyboard navigation.

### Implementation Roadmap

**Phase 1 - Core:** App Sidebar, Cards, Tables, Quick Action Panel (main content), basic forms.

**Phase 2 - Journeys:** Repair Form (with attachment), Estimate Form, Section Search/Filter, Dashboard Widgets (upcoming expiries, unaccepted/needs-follow-up estimates), Global Search, Field reports in sidebar.

**Phase 3 - Enhancements:** Audit Trail Viewer, Renewal Card, Estimate Status Row, automated reminders, offline conflict resolution flow, concurrency feedback (per architecture policy).

## UX Consistency Patterns

### Button Hierarchy

- **Primary:** One primary action per view (Save, Send, Create). Blue (#1e3a5f). Use for the main outcome (e.g. Save estimate).
- **Secondary:** Secondary actions (Cancel, Back). Outlined or low emphasis. Use for alternate paths.
- **Quick actions:** In Quick Action Panel. Teal accent (#0f766e) or primary. Short labels (Log repair, New estimate).
- **Destructive:** Red (#ef4444) for delete or irreversible actions. Always confirm first.

### Feedback Patterns

- **Success:** Brief confirmation (toast or inline). "Record saved." "Estimate sent." Clear, non-modal where possible.
- **Error:** Explain cause and next step. Avoid "Something went wrong." Inline near field or top of form.
- **Warning:** Amber (#eab308). For renewals due, unsent estimates, items needing follow-up.
- **Loading:** Spinner or skeleton for tables/cards. Avoid blocking the whole screen.
- **Concurrent edit:** When the architecture's concurrent-edit policy applies (e.g. another user saved this record), show clear, non-alarming feedback—e.g. "Saved by [name] at [time]" or a prompt to refresh—so users are never surprised by overwrites.
- **Offline conflict:** When sync detects conflicts after offline changes, surface a defined flow: list affected records, let user choose which to keep or merge; clear messaging (e.g. "These records changed while you were offline"); no silent overwrites.

### Form Patterns

- **Validation:** Inline, on blur or submit. Don't block submit before first attempt; show errors after submit if invalid.
- **Required fields:** Mark clearly; minimize required fields.
- **File attachment:** Clear "Attach invoice/receipt" control; show file name after upload; allow remove/replace.
- **Defaults:** Sensible defaults (e.g. today's date, current user).

### Navigation Patterns

- **Sidebar:** Always visible. Active section highlighted (teal left border or background). One click to switch.
- **Breadcrumbs:** When in sub-views (e.g. Fleet / Vehicles / VAN-01). Support back navigation.
- **Quick Action Panel:** In main content, above table or cards. Actions scoped to current section.

### Additional Patterns

- **Empty states:** Brief message + primary action (e.g. "No vehicles yet. Add vehicle").
- **Loading states:** Skeleton for cards/tables; spinner for modals or smaller areas.
- **Section search/filter:** Above table; collapse/expand if many filters. Apply on change or explicit Apply.
- **Audit trail:** Read-only list; who, when, what. Chronological, most recent first.

## Responsive Design & Accessibility

### Responsive Strategy

**MVP (Desktop only):** QuadOps is a Windows desktop app. No tablet or mobile layouts for MVP. Layout optimized for typical office monitors (1280px+). Use available space for sidebar + main content; avoid cramped layouts.

**Future (PWA):** Scheduling and safety-form PWAs will require mobile/tablet layouts. Design tokens and patterns from this spec should carry over; breakpoints and touch targets defined when PWA design begins.

### Breakpoint Strategy

**MVP:** Single layout optimized for desktop (1024px+). Sidebar may collapse to icons on narrower desktop (1024–1280px) if needed. Minimum content width ~960px.

**Future PWA:** Standard breakpoints (mobile <768px, tablet 768–1023px, desktop 1024px+) when PWA design is initiated.

### Accessibility Strategy

**Target:** WCAG 2.1 Level AA.

- **Color contrast:** 4.5:1 for normal text; 3:1 for large text.
- **Keyboard navigation:** Full support; tab order follows layout; no keyboard traps.
- **Focus indicators:** Visible focus ring (teal or primary outline).
- **Screen readers:** Semantic HTML; ARIA where needed; labels for form controls and icons.
- **Touch targets:** Minimum 44×44px for interactive elements (future-proofs for touch).
- **Error messages:** Perceivable and announced; associate errors with controls.

### Testing Strategy

- **Desktop:** Chrome, Edge, Firefox on Windows.
- **Keyboard:** Tab through all flows; ensure actions reachable.
- **Screen reader:** NVDA or Narrator; verify labels and structure.
- **Automated:** axe or Lighthouse for accessibility checks.
- **Future PWA:** Device and responsive testing when PWA work begins.

### Implementation Guidelines

- Use relative units (rem, %) for typography and spacing.
- Semantic HTML: header, nav, main, section, button, input, label.
- ARIA: aria-label, aria-describedby, role where design system primitives need enhancement.
- Focus management: trap focus in modals; return focus on close.
- High contrast: verify with Windows High Contrast mode.

---

## Revisions

| Date | Source | Change |
|------|--------|--------|
| 2025-03-05 | BMAD party review (UX Designer, PM, Architect) | **Field reports placement:** Sidebar includes "Field reports" item; office staff access PWA field reports from desktop in one place. Implementation Approach and App Sidebar updated. |
| 2025-03-05 | BMAD party review | **Global search:** New journey flow (7) and Global Search component; trigger (search box or Ctrl+K/Cmd+K), scope all sections, keyboard navigable. Journey Patterns and Implementation Roadmap updated. |
| 2025-03-05 | BMAD party review | **Concurrency feedback:** When concurrent-edit policy applies, show who saved and when (or refresh prompt). Added to Correction/Recovery flow, Feedback Patterns, Journey Patterns. |
| 2025-03-05 | BMAD party review | **Offline conflict resolution:** New journey flow (6) and Feedback Pattern; defined UX for "these records changed while offline"—user chooses which to keep or merge; no silent overwrites. |
