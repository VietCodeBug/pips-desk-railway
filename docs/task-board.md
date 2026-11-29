# Pip’s Desk Railway — Production Task Board (V2 Plan · Stage A)

**Active Branch:** `prototype/stage-a-v2` (branched from `milestone-1` @ `bdad035`)  
**Previous Panoramic Spec/Branch Status:** `orion/t1-panoramic-shell` (`8f876eb`) is **PARKED / ARCHIVED** (built against old `commercial-gdd-v2.md`; NOT merged into `milestone-1` or `prototype/stage-a-v2`).  
**Last Updated:** 2026-11-30  
**Coordinator:** ATLAS (CTO & Project Manager)  
**Target Product:** US$0.99 one-time Windows PC desktop toy · English player-facing copy · Vietnamese internal reporting  

---

## Stage A — "Thử lý do mua" (28–36h Budget · Events 01 & 02 Only)

**Goal:** Prove the core $0.99 hook in 5–8 playable minutes on the `400×96` taskbar strip (1 locomotive + 1 cutaway bakery carriage + Nell + Pip):
- `01 · The Runaway Roll` (Nell steps down, suitcase pops open, loaf rolls, Pip blocks with tail; player drags/places oven Left or Right + keyboard `Place Oven`; chooses Cream or Red awning; coupling snaps, train rolls while Nell bakes inside).
- `02 · Two Breakfasts` (Visual choice: deliver to Dock Keeper → hanging landing bell on station, OR give broken loaf to Birds → 2 sparrows perched on carriage roof; 30s first trip; visible consequence at 1:1 scale without opening any album; post-return toggle or corner park).

| ID | Owner | Deliverable | Dependencies | Acceptance Criteria | Status |
|---|---|---|---|---|---|
| **TA1-NOVA** | NOVA | Stage A Design Spec (`docs/stage-a-spec.md` @ `31003c3`): beat-by-beat 0:00–5:00 storyboard, sprite scale audit on `400×96`, exact cutaway art list for PIXEL, English copy slots for MUSE, 2 tester save/reset presets, zero-steal-focus UX rules. | `docs/product-plan-v2.md`, `milestone-1` (`bdad035`) | Unambiguous Stage A spec; 2 side-by-side choice outcomes visually obvious without text; ready for PIXEL & CIPHER. | **DONE** |
| **TA1-ORION** | ORION | Stage A Architecture (`docs/stage-a-architecture.md` @ `f12a99a`) on `prototype/stage-a-v2`: extending `milestone-1` `400×96` shell safely (no focus steal, tray, click-through, DPI 100%/150%, fullscreen/disconnect monitor recovery, hidden stops redraw), event state machine (`01–02`), crash-safe atomic save, 2 tester presets + QA fast-trip. | `docs/product-plan-v2.md`, `milestone-1` (`bdad035`) | Architecture & sprite-readability plan verified (`overlay_smoke.gd` 21/21 PASS); no unbuilt C++ DLL blocker. | **DONE** |
| **TA2-PIXEL** | PIXEL | Stage A Cutaway & Event Art Pack (`art/stage_a/` @ `0fcb2f7`): 17 RGBA sprites (cutaway bakery carriage `96×46`, rolling wheels, Cream/Red awnings `96×14`, interior oven & prep table `32×28`, Nell & Pip Stage A sheets `32×32`, open suitcase & rolling loaf, Dock Bell `18×22`, 2 Roof Sparrows `36×16`, visual choice icons `32×32`), smoke rim upgrade, `preview_stage_a_comparison.png`, plus follow-up `station_base_clean.png` (`400×96` removing baked-in Pip/bell from `station.png`). | TA1-NOVA, TA1-ORION | 17/17 RGBA PNGs verified exact dimensions; `overlay_smoke.gd` 21/21 PASS; clean base station background ready so Pip & Dock Bell do not duplicate. | **DONE (Clean base pending)** |
| **TA2-CIPHER** | CIPHER | Stage A Playable Implementation on `prototype/stage-a-v2`: `01 · The Runaway Roll` + `02 · Two Breakfasts`, oven drag/drop + `Place Oven` keyboard button, Cream/Red awning, 30s trip + QA fast-forward, visual bell vs sparrows outcomes, atomic crash-safe save, 2 tester saves/reset paths, replay key beat from ticket, automated tests (`overlay_smoke.gd` + `stage_a_smoke.gd`). | TA1-NOVA, TA1-ORION, TA2-PIXEL | Full 5–8 min Stage A loop playable on Windows; zero focus steal; atomic save recovery verified; Godot tests passing. | **IN PROGRESS** |
| **TA3-MUSE** | MUSE | Stage A English Copy Pack & UI/Script Audit: Nell's prompt (`"I brought the oven. I seem to have forgotten the bakery."`), concise visual/tooltip English copy, ticket book replay captions, English UI labels fitting Stage A budgets. | TA1-NOVA, TA2-CIPHER | 100% natural, warm English player-facing text; zero untranslated strings. | **QUEUED (After TA2-CIPHER)** |
| **TA3-SENTINEL** | SENTINEL | Stage A Real-Desktop QA Certification: verify 100%/150% DPI light/dark, focus retention while typing, click-through, tray open/quit, fullscreen + unplug 2nd monitor recovery, kill-app recovery after oven & near reward (no duplicate), hidden stops rendering, 2 distinct choice screenshots + hardware spec log. | TA2-CIPHER, TA3-MUSE | Signed Pass/Fail report with commit SHA, hardware specs, and desktop screenshots of both outcomes. | **QUEUED (After TA3-MUSE)** |
| **TA3-PHOENIX** | PHOENIX | Stage A Windows ZIP & Media Pack: reproducible Windows x64 ZIP + commit SHA + build manifest; support capturing 8s silent clip + 5-min uncut play clip + 2 side-by-side choice screenshots on real desktop. | TA3-SENTINEL Pass | Runnable Windows ZIP verified from QA-approved commit on `prototype/stage-a-v2`. | **QUEUED (After TA3-SENTINEL)** |
