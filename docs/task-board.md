# Pip’s Desk Railway — Commercial Upgrade Task Board

**Active Branch:** `milestone-1` (merged ORION `b4e946d` + NOVA `commercial-gdd-v2.md` + PIXEL `pips-art-pack-v2`)  
**Last Updated:** 2026-11-29  
**Coordinator:** ATLAS (CTO & Project Manager)

---

## Wave 1 — Spec & Panoramic Architecture *(NOVA DONE · ORION BLOCKED ON ENGINE)*

| ID | Owner | Deliverable | Dependencies | Acceptance Criteria | Status |
|---|---|---|---|---|---|
| **T1-NOVA** | NOVA | Commercial Game Design & UX Spec (`docs/commercial-gdd-v2.md`) covering panoramic layout (`WorkAreaWidth × 136` + presets), dual-tempo idle/active loop, economy (Coins/Stamps/Rep), Consists (Locomotives + Carriages), Chapters 1–5 (Ch.1–2 full vertical slice), 10+ trackside events, Control Drawer UI (7 tabs), Focus Timer, Audio Mixer, `save_v2.json` schema. | Commercial Master Plan | Complete GDD + exact UI layout/copy budgets + vertical slice scope clear enough for CIPHER, PIXEL, MUSE without guesswork. | **DONE (Approved)** |
| **T1-ORION** | ORION | Technical Architecture (`docs/technical-architecture-v2.md`) + Panoramic Desktop Overlay Shell built on merged `milestone-1` (`b4e946d` Win32 no-focus, tray menu, multi-monitor/DPI/taskbar workarea docking, dynamic multi-rect passthrough across full desktop width + moving train/event pill hitboxes, auto-hide fullscreen option, modular `scripts/` + JSON `data/` layout). | Commercial Master Plan, `docs/commercial-gdd-v2.md`, `b4e946d` | Runnable Godot 4.7.2 project/patch with panoramic strip spanning desktop workarea above taskbar (`WorkAreaWidth × 136` + `Wide 1360×136` + `Compact 720×120`), zero focus steal, dynamic multi-zone click-through verified, clean interface for CIPHER & PIXEL. | **BLOCKED (Waiting engine switch)** |

---

## Wave 2 — Vertical Slice Implementation & Art *(PIXEL DONE · CIPHER QUEUED)*

| ID | Owner | Deliverable | Dependencies | Acceptance Criteria | Status |
|---|---|---|---|---|---|
| **T2-PIXEL** | PIXEL | Panoramic Pixel Art Pack: Modular track/scenery tiles (Ch.1 Clover Valley & Ch.2 Misty Harbour, `160×136`), Willowbrook Home Depot (Tier 1–2, empty bench `36×16`), 6 Destination Outposts (`260×136`), Pip Option A animations (`32×32`) + 3 Ch.1–2 NPCs, 2 Locomotives (`56×36`) + 4 Carriages (`42×26`), 8 Diorama Props, weather/time-of-day layers (`y < 128`), 6 Postcards (`392×160` + variants). | T1-NOVA (`docs/commercial-gdd-v2.md` dimensions & palette) | Crisp integer-friendly transparent PNGs (`Nearest`, `#3B2330` outline + top highlights) matching panoramic `136px` strip height; zero clipping into `y=128..135` taskbar safe zone; preview sheets attached for ATLAS review; upgrading to true 16-bit cozy commercial quality (no flat procedural shapes). | **DONE (Upgraded v0.3.0-commercial-ui)** |
| **T2-CIPHER** | CIPHER | Core Systems & Control Drawer UI: RouteRunner, Auto-Dispatch Loop, Economy (Coins/Stamps/Rep), Consist Builder (visual train + cars across panoramic track), Trackside Event Manager, Depot Decor placement, Postcard Album, Focus Express Timer, Audio Mixer, `save_v2.json` atomic save/migration. | T1-NOVA, T1-ORION | Full Chapter 1 & 2 playable loop on panoramic desktop; automated unit/headless tests passing; clean commit on integration repo. | **QUEUED** |

---

## Wave 3 — Narrative, QA Certification & Release *(BLOCKED ON WAVE 2)*

| ID | Owner | Deliverable | Dependencies | Acceptance Criteria | Status |
|---|---|---|---|---|---|
| **T3-MUSE** | MUSE | Complete English Copy Pack: Onboarding lines, Chapter 1–2 Routes & Stops, 8+ Trackside Event dialogues & branching outcomes, 12 NPC visitor quips, 6 Dispatch Contracts, 6+ Postcards (12+ variants), Train Encyclopedia entries. | T1-NOVA, T2-CIPHER | Integrated English text files matching UI character budgets; tone consistent (warm, cozy, witty). | **QUEUED** |
| **T3-SENTINEL** | SENTINEL | Commercial Vertical Slice QA Report: Real Windows 11 desktop verification (panoramic width, DPI scaling, multi-monitor, auto-hide taskbar, fullscreen app behavior, zero focus steal, multi-zone passthrough, full Ch.1–2 loop, save/load resilience, CPU/RAM idle footprint). | T2-CIPHER, T2-PIXEL, T3-MUSE, Candidate ZIP | Signed Pass/Fail report tied to exact commit SHA with repro steps & screen evidence if available. | **QUEUED** |
| **T3-PHOENIX** | PHOENIX | Windows x64 Commercial Candidate & Release Build (`pips-desk-railway-0.2.0-...-win64.zip` + SHA-256 + `BUILD_MANIFEST.json` + icon/metadata + Steam/GDK packaging checklist). | T3-SENTINEL Pass | Clean reproducible build from QA-approved commit with verified checksum & smoke test. | **QUEUED** |
