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
| **TA1-NOVA** | NOVA | Stage A Design Spec (`docs/stage-a-spec.md`): beat-by-beat 0:00–5:00 storyboard, sprite scale audit on `400×96`, exact cutaway art list for PIXEL, English copy slots for MUSE, 2 tester save/reset presets, zero-steal-focus UX rules. | `docs/product-plan-v2.md`, `milestone-1` (`bdad035`) | Unambiguous Stage A spec; 2 side-by-side choice outcomes visually obvious without text; ready for PIXEL & CIPHER. | **IN PROGRESS** |
| **TA1-ORION** | ORION | Stage A Architecture (`docs/stage-a-architecture.md`) on `prototype/stage-a-v2`: extending `milestone-1` `400×96` shell safely (no focus steal, tray, click-through, DPI 100%/150%, fullscreen/disconnect monitor recovery, hidden stops redraw), event state machine (`01–02`), crash-safe atomic save (after oven placement & near reward without duplication), 2 tester save presets + QA fast-trip. | `docs/product-plan-v2.md`, `milestone-1` (`bdad035`) | Architecture & sprite-readability plan verified on `milestone-1`; no unbuilt C++ DLL blocker. | **IN PROGRESS** |
| **TA2-PIXEL** | PIXEL | Stage A Cutaway & Event Art Pack: cutaway bakery carriage (interior Nell baking loop, Left/Right oven slots, Cream/Red awning), runaway roll + Pip tail-catch + open suitcase, Dock Bell prop, 2 Roof Sparrows prop, visual choice badges (readable at 1:1 on light & dark desktop, 100% & 150% DPI). | TA1-NOVA, TA1-ORION | Pixel-crisp PNGs verified at 1:1 on light (`#FFFFFF`) and dark (`#1B1D24`) backgrounds; choice difference obvious side-by-side without text. | **QUEUED (After TA1)** |
| **TA2-CIPHER** | CIPHER | Stage A Playable Implementation on `prototype/stage-a-v2`: `01 · The Runaway Roll` + `02 · Two Breakfasts`, oven drag/drop + `Place Oven` keyboard button, Cream/Red awning, 30s trip + QA fast-forward, visual bell vs sparrows outcomes, atomic crash-safe save, 2 tester saves/reset paths, replay key beat from ticket, automated tests. | TA1-NOVA, TA1-ORION, TA2-PIXEL | Full 5–8 min Stage A loop playable on Windows; zero focus steal; atomic save recovery verified; Godot tests passing. | **QUEUED (After TA1+PIXEL)** |
| **TA3-MUSE** | MUSE | Stage A English Copy Pack: Nell's prompt (`"I brought the oven. I seem to have forgotten the bakery."`), concise visual/tooltip English copy, ticket book replay captions, English UI labels fitting Stage A budgets. | TA1-NOVA, TA2-CIPHER | 100% natural, warm English player-facing text; zero untranslated strings. | **QUEUED (After TA2-CIPHER)** |
| **TA3-SENTINEL** | SENTINEL | Stage A Real-Desktop QA Certification: verify 100%/150% DPI light/dark, focus retention while typing, click-through, tray open/quit, fullscreen + unplug 2nd monitor recovery, kill-app recovery after oven & near reward (no duplicate), hidden stops rendering, 2 distinct choice screenshots + hardware spec log. | TA2-CIPHER, TA3-MUSE | Signed Pass/Fail report with commit SHA, hardware specs, and desktop screenshots of both outcomes. | **QUEUED (After TA3-MUSE)** |
| **TA3-PHOENIX** | PHOENIX | Stage A Windows ZIP & Media Pack: reproducible Windows x64 ZIP + commit SHA + build manifest; support capturing 8s silent clip + 5-min uncut play clip + 2 side-by-side choice screenshots on real desktop. | TA3-SENTINEL Pass | Runnable Windows ZIP verified from QA-approved commit on `prototype/stage-a-v2`. | **QUEUED (After TA3-SENTINEL)** |
