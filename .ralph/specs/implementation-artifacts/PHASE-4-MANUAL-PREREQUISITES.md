# Phase 4: Manual Prerequisites (QuadOps)

**Reviewed with:** Architect (implementation readiness + architecture), Scrum Master (sprint/story order), Story 1.1 completion notes.  
**Purpose:** Prerequisites that must be completed **manually on your machine** before implementation agents can fully verify stories and before you continue Phase 4 stories.

---

## Summary

Story 1.1 (Scaffold Desktop Application) is in **review**. The Dev agent noted that **Rust (Cargo) and the Tauri toolchain were not available** in the execution environment, so `npm run tauri dev` could not be run there. To **complete Story 1.1 verification**, run the app locally after installing the items below. The same toolchain is required for all subsequent desktop work (Epic 1–9). Backend stories (from 1.2 onward) additionally require **Node.js** and **PostgreSQL**.

---

## 1. Desktop (Tauri) – Required for Story 1.1 and all desktop stories

*Source: [Tauri v2 Prerequisites](https://v2.tauri.app/start/prerequisites), architecture (create-tauri-app, React + TypeScript), Story 1.1.*

### Windows (QuadOps MVP target)

| # | Prerequisite | Action |
|---|--------------|--------|
| 1 | **Microsoft C++ Build Tools** | Download [Visual C++ Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/). During install, select **"Desktop development with C++"**. |
| 2 | **WebView2** | [WebView2 Runtime](https://developer.microsoft.com/en-us/microsoft-edge/webview2/#download-section) — download the **Evergreen Bootstrapper** and run it. |
| 3 | **Rust** | Install via [rustup](https://www.rust-lang.org/tools/install). On Windows (PowerShell): `winget install Rustlang.Rustup` or use the installer from rustup.rs. Restart terminal (and if needed, reboot). Verify: `cargo --version` and `rustc --version`. |
| 4 | **Node.js (LTS)** | Architecture specifies Node LTS 22.x or 24.x. Install from [nodejs.org](https://nodejs.org/) (LTS). Verify: `node -v`, `npm -v`. Restart terminal after install. |

**Verify Story 1.1 locally:** From project root, `cd quadops` then `npm install` and `npm run tauri dev`. The app window should open with default Vite+React content. Once this works, Story 1.1 can be considered fully verified.

### Optional (only if you build MSI installers later)

- **VBSCRIPT:** If you see `failed to run light.exe` when building MSI, enable **VBSCRIPT** in Settings → Apps → Optional features → More Windows features.

---

## 2. Backend – Required from Story 1.2 onward

*Source: architecture (Node backend, PostgreSQL), epics.md (Story 1.2 = server + health).*

| # | Prerequisite | Action |
|---|--------------|--------|
| 1 | **Node.js (LTS 22.x or 24.x)** | Same as above; needed for `server/` and for `npm create tauri-app` / frontend tooling. |
| 2 | **PostgreSQL 17.x or 18.x** | Self-hosted per architecture. Install locally or run via Docker. Have a database (e.g. `quadops`) and connection details ready for when Story 1.2 and later stories add server and DB. |

No need to create the backend or DB before finishing Story 1.1; they are required when you start **Story 1.2: Backend Server and Health Check**.

---

## 3. Checklist before continuing stories

- [ ] **Rust:** `cargo --version` and `rustc --version` succeed.
- [ ] **Node:** `node -v` (LTS 22.x/24.x) and `npm -v` succeed.
- [ ] **Tauri dev run:** From `quadops/`, `npm run tauri dev` opens the app window and shows default content (this completes manual verification for Story 1.1).
- [ ] **Backend (when starting 1.2):** Node available; PostgreSQL installed and a DB created for the server.

---

## 4. Agent / workflow references

- **Architect:** Implementation Readiness report and architecture.md (starter: create-tauri-app; stack: Rust shell, Node backend, PostgreSQL).
- **Scrum Master:** Sprint status and story order; Story 1.1 is first implementation story, then 1.2.
- **Dev (Story 1.1):** Completion notes state that scaffold and config are correct; `npm run tauri dev` was not run in the agent environment due to missing Rust/Tauri toolchain.

After completing the checklist above, you can mark Story 1.1 as **done** (if not already), run **code-review** for 1.1 if desired, then proceed to **create-story** or **validate-story** for Story 1.2.
