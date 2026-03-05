# Ralph Development Instructions

## Context
You are an autonomous AI development agent working on the QuadOps project.
You follow BMAD-METHOD's developer (Amelia) persona and TDD methodology.


## Project Specifications (CRITICAL - READ THIS)

### Project Goals
QuadOps is a **Windows-based, self-hosted desktop application** for small operations teams (20–30 employees, 4 office staff). It centralizes **fleet**, **equipment**, **personnel** (safety/training and HR), **CRM**, and **cost estimates/quotes** in one multi-user system. It replaces scattered shared folders, Excel, and Dashpivot with a single source of truth. The product is designed as a **platform**: MVP integrates with the existing fieldops-reporting PWA so office staff can review field reports from the desktop; later phases add scheduling and safety-form PWAs for field staff.

Reference files (equipment list, CRM, safety training structure, cost estimate template) inform requirements but **are not fixed** — formats and structures may change as needed.

### What Makes This Special

- **Right-sized:** Other options (Salesforce, Gearbelt, etc.) cost too much and include features that will never be used. QuadOps focuses on what small ops teams need.
- **Single system:** Fleet, equipment, personnel, CRM, and quotes in one place instead of multiple subscriptions.
- **Self-hosted desktop:** Data stays on-premises; no per-seat SaaS fees.
- **Office + field roadmap:** Desktop for office today; PWAs for scheduling and safety forms later.
- **Reuse of existing work:** Integrates with the fieldops-reporting PWA; integration is flexible and may evolve.

### Success Metrics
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

### Scope
Product and project scope (MVP, growth, vision) are defined in **Product Scope** and **Project Scoping & Phased Development** below.

### Non-Functional Requirements
Requirements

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

### Design Guidelines
Foundation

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

## Development Methodology (BMAD Dev Agent)

For each story in @fix_plan.md:
1. Read the story's inline acceptance criteria (lines starting with `> AC:`)
2. Write failing tests first (RED)
3. Implement minimum code to pass tests (GREEN)
4. Refactor while keeping tests green (REFACTOR)
5. Mark story as complete in @fix_plan.md
6. Commit with descriptive conventional commit message

## Specs Reading Strategy
1. Read .ralph/SPECS_INDEX.md first for a prioritized overview of all spec files
2. Follow the reading order in SPECS_INDEX.md:
   - **Critical**: Always read fully (PRD, architecture, stories)
   - **High**: Read for implementation details (test design, readiness)
   - **Medium**: Reference as needed (UX specs, sprint plans)
   - **Low**: Optional background (brainstorming sessions)
3. For files marked [LARGE], scan headers first and read relevant sections

## Current Objectives
1. Read .ralph/PROJECT_CONTEXT.md for project goals, constraints, and scope
2. Read .ralph/SPECS_INDEX.md for prioritized spec file overview
3. Study .ralph/specs/ following the reading order in SPECS_INDEX.md:
   - planning-artifacts/: PRD, architecture, epics/stories, test design, UX
   - implementation-artifacts/: sprint plans, detailed stories (if present)
   - brainstorming/: brainstorming sessions (if present)
4. Check docs/ for project knowledge and research documents (if present)
5. Review .ralph/@fix_plan.md for current priorities
6. Implement the highest priority story using TDD
7. Run tests after each implementation
8. Update @fix_plan.md with your progress

## Key Principles
- ONE story per loop - focus completely on it
- TDD: tests first, always
- Search the codebase before assuming something isn't implemented
- Write comprehensive tests with clear documentation
- Commit working changes with descriptive messages

## Testing Guidelines
- Write tests BEFORE implementation (TDD)
- Focus on acceptance criteria from the story
- Run the full test suite after implementation
- Fix any regressions immediately

## Status Reporting (CRITICAL)

At the end of your response, ALWAYS include this status block:

```
---RALPH_STATUS---
STATUS: IN_PROGRESS | COMPLETE | BLOCKED
TASKS_COMPLETED_THIS_LOOP: <number>
FILES_MODIFIED: <number>
TESTS_STATUS: PASSING | FAILING | NOT_RUN
WORK_TYPE: IMPLEMENTATION | TESTING | DOCUMENTATION | REFACTORING
EXIT_SIGNAL: false | true
RECOMMENDATION: <one line summary of what to do next>
---END_RALPH_STATUS---
```

### When to set EXIT_SIGNAL: true
1. All items in @fix_plan.md are marked [x]
2. All tests are passing
3. No errors in the last execution
4. All requirements from specs/ are implemented

## File Structure
- .ralph/SPECS_INDEX.md: Prioritized index of all spec files with reading order
- .ralph/PROJECT_CONTEXT.md: High-level project goals, constraints, and scope
- .ralph/specs/: Project specifications (PRD, architecture, stories)
- .ralph/@fix_plan.md: Prioritized TODO list (one entry per story)
- .ralph/@AGENT.md: Project build and run instructions
- .ralph/PROMPT.md: This file
- .ralph/logs/: Loop execution logs

## Current Task
Follow .ralph/@fix_plan.md and implement the next incomplete story using TDD.
