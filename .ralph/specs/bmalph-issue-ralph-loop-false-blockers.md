# Ralph loop reports false blockers: PRD/Architecture/Stories validation fails despite valid BMAD artifacts

## Describe the bug

When starting the Ralph loop (e.g. after `bmalph implement` or equivalent), a pre-loop spec validation reports **false blockers**:

- **PRD:** "missing Executive Summary or Vision section", "missing Functional Requirements section", "missing Non-Functional Requirements section", "missing Scope section"
- **Architecture:** "missing Tech Stack section"
- **All stories (1.1–9.6):** "has no acceptance criteria"

In reality, the project's BMAD artifacts **do** contain this content:

- PRD has `## Executive Summary`, `## Functional Requirements`, `## Non-Functional Requirements`, and scope under `## Product Scope` (no exact `## Scope` heading).
- Architecture describes the full stack under "Starter Template Evaluation" and "Core Architectural Decisions" but has no section titled exactly `## Tech Stack`.
- Acceptance criteria for every story exist in `epics.md` under `**Acceptance Criteria:**` with Given/When/Then bullets; `@fix_plan.md` had `> Spec: ...` per story but no `> AC: ...` lines.

So the validator is either (1) checking for **exact heading names** (e.g. "Scope" not "Product Scope", "Tech Stack" as a dedicated section) and/or (2) expecting **acceptance criteria in a specific format** (e.g. inline `> AC:` in the fix plan) and treating their absence as "no acceptance criteria." That causes the Ralph loop to be blocked even when the specs are complete and implementation-ready.

## To reproduce

Steps to reproduce the behavior:

1. Set up a BMAD project with Phase 1–3 complete: PRD, Architecture, Epics & Stories (e.g. from BMAD workflows), and run `bmalph implement` (or the command that generates `.ralph/` and starts the Ralph loop).
2. Ensure PRD uses `## Product Scope` and `## Executive Summary` (and standard FR/NFR sections); ensure Architecture has stack details but no `## Tech Stack` section; ensure `@fix_plan.md` has story titles and `> Spec: ...` but no `> AC: ...` lines.
3. Start the Ralph loop (e.g. run the command that invokes the pre-loop spec check).
4. See the validation output listing the false blockers above (PRD missing sections, Architecture missing Tech Stack, every story has no acceptance criteria).

## Expected behavior

- Validation should recognize **equivalent sections** (e.g. "Product Scope" or "Scope" for scope; "Executive Summary" or "Vision" for vision).
- Architecture should pass when the **tech stack is clearly documented** (e.g. under "Starter Template Evaluation" + "Core Architectural Decisions"), even without a section literally titled "Tech Stack," or the validator should document that it requires a `## Tech Stack` section.
- Stories should be considered as having acceptance criteria when they **reference a spec that contains AC** (e.g. `Spec: .../epics.md#story-X-Y`) or when AC exist in the linked epics/stories document, not only when `@fix_plan.md` contains inline `> AC:` lines. Alternatively, the expected format (e.g. `> AC: ...` in fix_plan) should be documented so BMAD→Ralph transition can generate it.

## Environment

- OS: [e.g. Windows 11, macOS 14, Ubuntu 22.04]
- Node.js version: [e.g. 20.11.0]
- bmalph version: [e.g. 2.0.0]
- Shell: [e.g. bash, zsh, Git Bash, PowerShell]

## Additional context

- Project was created with BMAD (product brief → PRD → UX → Architecture → Epics & Stories → Implementation Readiness). Implementation Readiness report stated "READY" and recommended proceeding to sprint planning / Phase 4.
- Ralph spec layout: `.ralph/specs/planning-artifacts/` contains `prd.md`, `architecture.md`, `epics.md` (and optionally `_bmad-output/` as source). `@fix_plan.md` listed all stories with `> Spec: specs/planning-artifacts/epics.md#story-X-Y` and user/AI story text; no `> AC:` lines until added manually.
- **Workaround used:** Added a `## Scope` section to the PRD (pointing to Product Scope), a `## Tech Stack` section to the architecture (summary table), and a `> AC: See epics.md for full acceptance criteria.` line after each story's `> Spec:` in `@fix_plan.md`. After that, the same validation would presumably pass.
- bmalph config in project: `platform: "cursor"`, `upstreamVersions.bmadCommit: "aa573bdb"`. Exact bmalph CLI version not stored in repo.
