# Pip’s Desk Railway — Stage A Technical Architecture (`prototype/stage-a-v2`)

**Document Owner:** ORION (Software Architect, TPD)  
**Aligned With:** `docs/stage-a-spec.md` (TA1-NOVA @ `31003c3`), `docs/product-plan-v2.md`  
**Target Branch:** `prototype/stage-a-v2` (branched from `milestone-1` @ `bdad035`)  
**Engine & Runtime:** Godot `4.7.2.stable.official.ed1daf0bf` (GDScript, GL Compatibility) · Windows 10/11 x64  
**Scope:** Chặng A (*"Thử lý do mua"* — 5–8 playable minutes, Events `01 · The Runaway Roll` & `02 · Two Breakfasts`)  
**Language Rule:** All player-facing UI strings, tooltips, prompts, and tray items MUST be in English.

---

## 1. Architectural Strategy & Zero-Blocker Constraint

Stage A builds directly on the verified `400×96` Windows overlay foundation in `milestone-1` (`scripts/station.gd`, `scripts/station_layout.gd`, `scripts/station_art.gd`, `addons/pip_station/pip_layer.dll`).

### Key Decision: Reuse `pip_layer.dll` Without Recompiling C++
`native/pip_layer.cpp` is already compiled and signed into `addons/pip_station/pip_layer.dll` (1.16 MB, x64, verified by `tests/overlay_smoke.gd` 21/21 PASS). Rebuilding C++ requires MinGW-w64 + SCons + `godot-cpp` and is **not required** for Stage A:

- `PipLayer.present(owner_handle, frame)` renders the entire `400×96` (DPI-scaled) RGBA8 `SubViewport` onto an owned `WS_EX_LAYERED | WS_EX_TRANSPARENT | WS_EX_NOACTIVATE | WS_EX_TOOLWINDOW | WS_EX_TOPMOST` window (`SW_SHOWNOACTIVATE`). Artwork is never clipped by `SetWindowRgn`.
- `PipLayer.set_hit_regions(owner_handle, rect_a, rect_b)` sets `SetWindowRgn(owner_handle, rect_a ∪ rect_b, TRUE)` on the Godot HWND.
- **Stage A Input Invariant:** Every Stage A state requires **at most 2 disjoint `Rect2i` hit regions** on the `400×96` strip simultaneously. Multi-option interactions (drag-and-drop oven placement, awning swatches, delivery choice cards, ticket replay) are handled either inside **one contiguous `Rect2i` workspace zone** (`rect_b`) or inside the anchored `Controls` / `ActionPopover` window.
- *Note:* `DisplayServer.window_set_mouse_passthrough(PackedVector2Array)` is intentionally **not** used on Windows in Stage A because `PipLayer.set_hit_regions` provides deterministic dual-rect `HRGN` control without polygon bridge artifacts and is already verified on Godot 4.7.2.

---

## 2. Module Layout on `prototype/stage-a-v2`

Keep changes minimal, modular, and isolated from the parked panoramic branch (`orion/t1-panoramic-shell`):

```text
scripts/
  station.gd              # Thin Windows overlay host, Tray, Display/DPI/Fullscreen lifecycle, CLI flags
  station_layout.gd       # Pure math: 400x96 dock rect, DPI scaling, state-driven 2-rect hit regions
  station_art.gd          # Visual Stage A renderer inside 400x96 SubViewport (1:1 pixel art + animations)
  stage_a/
    stage_a_state.gd      # Event 01-02 deterministic FSM, 30s/2s trip timer, ticket replay state
    stage_a_save.gd       # Atomic JSON persistence (tmp + bak + rename) & zero-duplicate idempotency
scenes/
  station.tscn            # Root Node + SubViewport(400x96) + Controls + ActionPopover + Tray + LayoutTimer
  station_art.tscn        # 400x96 world layers (Depot, Track, CarriageCutaway, Loco, Props, Pills)
  controls.tscn           # Accessible Controls & QA window (English UI, presets, fast-forward, reset)
tests/
  overlay_smoke.gd        # Existing 21 platform/overlay checks (must remain 100% PASS)
  stage_a_smoke.gd        # New Stage A FSM, atomic save recovery, idempotency & preset headless suite
  fixtures/
    preset_fresh.json     # Fresh Event 01 start
    preset_bell.json      # Outcome A (Red Awning, Oven Left, Dock Bell)
    preset_birds.json     # Outcome B (Cream Awning, Oven Right, 2 Roof Sparrows, Tray at Door)
```

---

## 3. Windowing, Input, Focus-Safety & Render Pause (`400×96`)

### 3.1 Dynamic 2-Rect Hit Region Map (`Layout.stage_a_hit_regions`)
All coordinates below are in logical `400×96` canvas pixels (matching `docs/stage-a-spec.md` §4) and scaled via `Layout.scale_rect(rect, window_size)`. Row `y = 88..95` (`8px` bottom buffer) and all sky/empty track pixels remain **100% click-through** (`WS_EX_TRANSPARENT` outside `rect_a ∪ rect_b`).

| `StageState` | `rect_a` (Primary Anchor) | `rect_b` (Contextual Interactive Zone) | Drag / Click Behavior |
|---|---|---|---|
| `EVT01_ARRIVAL` | Mailbox `Rect2i(114, 36, 28, 34)` | Action Pill `Rect2i(86, 8, 92, 20)` | Click Pill (`"Build Bakery"`) or Mailbox to begin `EVT01_PLACE_OVEN`. Sky & train wheels click-through. |
| `EVT01_PLACE_OVEN` | Mailbox `Rect2i(114, 36, 28, 34)` | **Contiguous Oven Workspace** `Rect2i(178, 22, 122, 50)` | Covers Suitcase/Oven staging (`178..204`) + uncoupled Carriage (`200..296`). Single contiguous `HRGN` guarantees **drag-and-drop never drops out mid-drag**! Clicking Left (`208..240`) or Right (`256..288`) slot directly also places the oven. |
| `EVT01_AWNING_AND_COUPLE` | Mailbox `Rect2i(114, 36, 28, 34)` | Awning & Swatch Zone `Rect2i(196, 6, 104, 66)` | Click Cream vs Red swatch badge above carriage (`y = 6..24`) or carriage roof. |
| `EVT02_CHOOSE_DELIVERY` | Choice A Card/Pill `Rect2i(86, 8, 92, 20)` | Choice B Card/Pill `Rect2i(200, 8, 96, 20)` *(or Mailbox + Action Pill)* | Selecting either visual card (on strip or in anchored `ActionPopover`/`Controls`) commits choice & starts `30s` trip. |
| `EVT02_TRIP_30S` | Mailbox `Rect2i(114, 36, 28, 34)` | `Rect2i()` *(empty)* | Train exits right (`x = 212 → 408`) and returns from left (`x = -160 → 212`) completely click-through. |
| `STAGE_A_POST_PLAY` | Depot / Mailbox `Rect2i(16, 24, 126, 48)` | Coupled Carriage `Rect2i(212, 24, 96, 48)` | Click Carriage to toggle `tray_at_door` (`Left doorway <-> Counter` for Pip). Click Depot/Mailbox to open `Controls` / `Ticket Book`. |
| `click_through == true` or `_is_hidden()` | `Rect2i()` | `Rect2i()` | 100% click-through; `hide_artwork()` hides Win32 layered window. |

> **Drag Capture Safeguard:** During `EVT01_PLACE_OVEN`, `station.gd` tracks `_dragging_oven := true` on `MOUSE_BUTTON_LEFT` pressed inside staging/slot. If cursor leaves `rect_b` before release, drag cancels cleanly back to staging without leaving stuck state.

### 3.2 Zero Focus Steal Policy
Current `milestone-1` `station.gd` calls `controls.grab_focus()` inside `open_controls()`. For Stage A:

1. **Never steal focus automatically:**
   - Startup, Event 01 roll completion, oven/awning lock-in, Event 02 departure, and Event 02 arrival MUST **never** open `Controls`, call `grab_focus()`, auto-unmute audio, or raise a modal dialog.
   - All `400×96` strip updates use `PipLayer.present()` (`WS_EX_NOACTIVATE | SW_SHOWNOACTIVATE`).
2. **Strip interactions never steal focus:**
   - Root `project.godot` keeps `window/size/no_focus=true`. Clicking pills, dragging the oven, picking Cream/Red, choosing Dock Keeper/Birds, or toggling `tray_at_door` on the `400×96` strip leaves keyboard focus and caret untouched in Notepad/VS Code/Browser.
3. **Two-tier Window Policy for `Controls` / `ActionPopover`:**
   - **Strip-triggered floating popover (`ActionPopover` `Window`):** Set `unfocusable = true` (`Window.FLAG_NO_FOCUS`), `borderless = true`, `always_on_top = true`, anchored `8px` above `dock` inside `work_area`, and **never** call `grab_focus()`. Mouse users can click `Place Oven`, `Cream`/`Red`, `Dock Keeper`/`Birds` with zero focus disruption.
   - **Keyboard-accessible `Controls` (from Tray `Open Controls`):** Opens `Controls` with `unfocusable = false` + `grab_focus()` **only when explicitly invoked from Tray (`Open Controls`)** so keyboard-only users can `Tab` / `Arrow` / `Enter` across `Place Oven (Left)` / `Place Oven (Right)`, `Cream Awning` / `Red Awning`, `Dock Keeper` / `Feed the Birds`, `Ticket Book` Replay, and QA tools. Closing via `Esc` or `Send` returns focus to Windows.

### 3.3 Tray, Fullscreen, Multi-Monitor Disconnect & Hidden Render Pause
- **Tray (`StatusIndicator`):** Keep the 6-item native English menu (`Open Controls`, `Hide Station` / `Show Station`, `Click-Through Mode`, `Sound: Off` / `Sound: On`, separator, `Quit Game`). Always reachable in Windows tray overflow even during `click_through == true`.
- **Auto-hide taskbar & DPI:** Preserve `Layout.station_rect()` (`4px * scale` bottom inset when taskbar is bottom-edge or auto-hidden; `PerMonitorV2` manifest via `PEManifest.cs`; nearest-neighbor scaling in `PipLayer::present()`).
- **2nd Monitor Unplug & Resolution Change:** Preserve `LayoutTimer` (`0.4s`) polling `DisplayServer.get_screen_count()` and `screen_get_usable_rect(screen_index)`. If `screen_index >= count`, fall back to `DisplayServer.get_primary_screen()`, clamp `Controls` / `ActionPopover` inside `work_area`, recompute `dock` and `hit_regions`, and request 1 redraw frame.
- **Fullscreen Auto-Hide & Zero-Frame Render Pause:**
  - When `_is_hidden()` (`station_hidden or _fullscreen`):
    1. Set `set_hit_regions(owner, Rect2i(), Rect2i())`.
    2. Set `art.render_target_update_mode = SubViewport.UPDATE_DISABLED` and `_frame_pending = false`.
    3. Call `_layer.call("hide_artwork")`.
    4. **Pause animation ticks:** `_process` and `station_art.gd` baking/smoke/idle timers MUST early-return when `_is_hidden()` is true, and **never** call `request_art_frame()` while hidden. Only `LayoutTimer` (`0.4s` Win32 check) continues running for automatic recovery when exiting fullscreen or unplugging a monitor.
    5. When un-hidden, resume animation timer, sync elapsed trip time from wall-clock, and force 1 `request_art_frame()`.

---

## 4. Event `01–02` State Machine & 30s Trip Flow

### 4.1 State Diagram (`StageAState`)

```text
  [EVT01_ARRIVAL]          (0:00-0:15: Nell exits, suitcase @ x=184, loaf rolls 202->168, Pip tail-blocks; holds)
           | (click pill "Build Bakery" / mailbox / Controls)
           v
  [EVT01_PLACE_OVEN]       (0:15-0:50: Drag oven OR click slot OR keyboard "Place Oven (Left/Right)")
           | -> ATOMIC SAVE #1 (oven_slot locked, event_step = EVT01_AWNING_AND_COUPLE)
           v
  [EVT01_AWNING_AND_COUPLE] (0:50-1:30: Pick Cream | Red awning -> car slides x=200->212, couples, Nell bakes)
           | -> ATOMIC SAVE #2 (awning_color locked, event_step = EVT02_CHOOSE_DELIVERY)
           v
  [EVT02_CHOOSE_DELIVERY]  (1:30-2:30: Visual choice: Dock Keeper vs Feed the Birds)
           | -> ATOMIC SAVE #3 (active_trip_id=1, delivery_choice, trip_departed_unix_ms, event_step=EVT02_TRIP_30S)
           v
  [EVT02_TRIP_30S]         (2:30-4:00: 30,000 ms trip; 2,000 ms if --fast-trip / QA Fast-Forward)
           | (elapsed >= duration -> _complete_trip() once)
           | -> ATOMIC SAVE #4 (reward_claimed=true, claimed_trip_ids=[1], active_trip_id=0, event_step=STAGE_A_POST_PLAY)
           v
  [STAGE_A_POST_PLAY]      (4:00-5:00: Bell @ x=96,y=28 OR 2 Sparrows @ x=236,y=12; tray_at_door toggle; Ticket Replay)
```

### 4.2 Trip Timing & Offline Elapsed Progression
- **First Trip Duration:** `30,000 ms` (`30s`) default; `2,000 ms` (`2s`) when `--fast-trip` CLI flag or `QA: Fast-Forward Trip (2s)` is enabled.
- **Departure & Return Animation:**
  - `0.0s .. 1.4s`: Coupled train (`car_bakery_cutaway` @ `212` + `loco_kettle` @ `312`) rolls right off-screen (`212 → 408`).
  - `1.4s .. (duration - 1.4s)`: Off-screen run (minimal redraws; only station idle if visible).
  - `(duration - 1.4s) .. duration`: Train enters from left (`-160 → 212`) and parks cleanly at coupled position.
- **Wall-Clock Persistence:** Store `trip_departed_unix_ms: int` (`roundi(Time.get_unix_time_from_system() * 1000.0)`) and `trip_duration_ms: int`. On every tick or relaunch:
  - `elapsed_ms = maxi(0, now_unix_ms - trip_departed_unix_ms)`
  - If `elapsed_ms >= trip_duration_ms`: invoke `_complete_trip()`.
  - *Clock skew guard:* On load, clamp `trip_departed_unix_ms = mini(trip_departed_unix_ms, now_unix_ms)` so backward clock jumps cannot stall indefinitely.

### 4.3 Ticket Book Replay (Non-Mutating)
`Replay` (`01 · The Runaway Roll` or `02 · Two Breakfasts`) runs in transient `is_replay := true` mode inside `station_art.gd`:
- Plays beat `01` (suitcase + roll + Pip tail-block) or beat `02` (return arrival + outcome highlight).
- **Never mutates `stage_a_save.json`**, never alters `reward_claimed` or `delivery_choice`, and restores `STAGE_A_POST_PLAY` seamlessly when done.

---

## 5. Crash-Safe Atomic Save & Zero-Duplicate Reward Contract

### 5.1 File Paths & Schema (`user://stage_a_save.json`)
- **Default Path:** `user://stage_a_save.json` (with `.tmp` and `.bak` siblings in the same directory).
- **Test Override:** `--save-path=<path>` CLI flag so automated tests never touch user save data.

```json
{
  "schema_version": 1,
  "save_seq": 4,
  "event_step": "STAGE_A_POST_PLAY",
  "oven_slot": "left",
  "awning_color": "red",
  "delivery_choice": "dock_keeper",
  "tray_at_door": false,
  "active_trip_id": 0,
  "trip_departed_unix_ms": 0,
  "trip_duration_ms": 30000,
  "reward_claimed": true,
  "claimed_trip_ids": [1],
  "completed_events": ["01", "02"],
  "prefs": {
    "anchor": 0,
    "screen_index": 0,
    "sound_enabled": false,
    "station_hidden": false,
    "click_through": false
  }
}
```

### 5.2 Atomic Write Algorithm (`StageASave.save_atomic`)
Executed **synchronously** on every state transition (`place_oven`, `choose_awning`, `start_trip`, `_complete_trip`, `toggle_tray_at_door`, preference updates):

1. Increment `data["save_seq"] += 1`.
2. Serialize with `JSON.stringify(data, "\t")`.
3. Write `<save_path>.tmp` via `FileAccess.open(..., FileAccess.WRITE)`, call `file.flush()`, then `file = null` (releases Windows handle before rename).
4. Validate `<save_path>.tmp` parses back as a `Dictionary` with `"schema_version" == 1`.
5. If `<save_path>` exists, copy `<save_path>` -> `<save_path>.bak` (`DirAccess.copy_absolute`).
6. Atomically replace `<save_path>` with `<save_path>.tmp` (`DirAccess.rename_absolute(tmp_abs, save_abs)`).

### 5.3 Crash Recovery & Idempotency Guarantees
- **Load Recovery:**
  1. Delete orphaned `<save_path>.tmp` on startup.
  2. Parse `<save_path>`; if missing, empty, or invalid JSON/schema, fall back to `<save_path>.bak`.
  3. If both fail, initialize clean `EVT01_ARRIVAL`.
- **Case 1 — Kill App Immediately After Placing Oven:**
  - `place_oven(slot)` sets `oven_slot = "left" | "right"`, `event_step = "EVT01_AWNING_AND_COUPLE"`, and calls `save_atomic()` **synchronously in the same frame**.
  - On relaunch: boots straight into `EVT01_AWNING_AND_COUPLE` with oven visible in the chosen slot.
- **Case 2 — Kill App Right Before or During Reward Arrival (Zero Duplicate):**
  - `_complete_trip()` enforces a 3-layer idempotent guard:
    ```gdscript
    if save.reward_claimed or save.active_trip_id <= 0 or save.active_trip_id in save.claimed_trip_ids:
        return
    save.claimed_trip_ids.append(save.active_trip_id)
    save.reward_claimed = true
    save.active_trip_id = 0
    save.event_step = "STAGE_A_POST_PLAY"
    save.completed_events = ["01", "02"]
    save_atomic() # Synchronous commit BEFORE rendering arrival reward
    ```
  - **Killed 1ms before rename:** `stage_a_save.json` still holds `EVT02_TRIP_30S` (`reward_claimed = false`, `active_trip_id = 1`). Relaunch computes `elapsed_ms >= trip_duration_ms` and executes `_complete_trip()` **once**.
  - **Killed 1ms after rename:** `stage_a_save.json` already holds `STAGE_A_POST_PLAY` (`reward_claimed = true`, `claimed_trip_ids = [1]`). Relaunch renders the single consequence (`prop_dock_bell` OR `prop_roof_sparrows`) with **zero duplicate grant**.

---

## 6. Sprite Scale Audit on `400×96` (100% & 150% DPI, Light & Dark Desktop)

Verified against actual `art/` opaque bounding boxes (`milestone-1` @ `bdad035`) and aligned with `docs/stage-a-spec.md` §3–5:

| Asset / Element | Existing Size in Repo | Stage A Verdict | Exact `400×96` Placement & Technical Spec |
|---|---|---|---|
| **Base Canvas & Safe Gap** | `art/preview/station.png` (`400×96`, opaque `12..388, 24..87`) | **KEEP BASE GRID** | `y_rail = 72`, platform line `y = 70`, ballast `y = 72..87`, transparent taskbar safe buffer `y = 88..95` (`8px`). |
| **Pip & Nell** | `pip_idle.png` (`32×32`, opaque `23×27`), `npc_baker_rabbit.png` (`32×32`, opaque `20×30`) | **KEEP `1:1` (`32×32`)** | Never shrink! At `100%` (`32px`) and `150%` (`48px` phys), `32×32` keeps face, ears, and apron readable. Pip stands on platform `x = 146..196`. |
| **Locomotive** | `art/trains/loco_kettle.png` (`56×36`, opaque `54×31`) | **KEEP `1:1`** | Place at `(312, 36)` -> wheel bottom on `y_rail = 72`, leaving `20px` platform buffer (`368..388`). |
| **Closed Bakery Car** | `art/trains/car_bakery.png` (`42×26`, opaque `37×25`) | **REJECT FOR STAGE A** | `25px` height is shorter than Nell (`30px`) and cannot house Left/Right oven slots or interior baking. |
| **Cutaway Bakery Carriage** *(NEW)* | — | **CREATE `96×46 px`** | Uncoupled `(200, 26)` -> coupled `(212, 26)` (`4px` coupler gap to loco at `312`). Bottom `6px` wheels/frame (`y_local = 40..45`). `32px` interior height (`y_local = 8..39`) fits `32×32` Nell `1:1`! Left Slot `(8..40)` & Right Slot `(56..88)` each `32×28`. |
| **Awning Cream / Red** *(NEW)* | — | **CREATE `96×14 px`** | Overhang (`y_local = 0..13`). High-contrast Cream (`#FFF8EB / #D9A05B`) vs Berry-Red (`#C84B4B / #FFF8EB`). |
| **Interior Oven & Prep Table** *(NEW)* | — | **CREATE `32×28 px`** | `interior_oven_sheet.png` (4 frames, amber hearth glow) + `interior_prep_table.png` (1–2 frames) swap cleanly between Left (`8..40`) and Right (`56..88`) slots. |
| **Mailbox** | `art/depot/mailbox_*.png` (`28×34`, opaque `22×32`) vs `preview` (`40×40`) | **PREFER `28×34`** | Place at `(114, 36)` — frees `12px` width vs old `40×40` while upgrading to 16-bit cozy shading. |
| **Suitcase & Runaway Loaf** | `art/preview/loaf.png` (`15×10`), `prop_loaf.png` (`16×12`) | **KEEP + EXTEND** | `prop_suitcase_open.png` (`20×16`) at `(184, 54)`; `loaf_roll_sheet.png` (`16×12`, 4 frames) rolls `x = 202 → 168` to `pip_tail_block_sheet` (`32×32`). |
| **Outcome A: Dock Bell** *(NEW)* | — | **CREATE `18×22 px`** | Polished brass `#F6C85F` + `#FFF8EB` highlight + `#2C1B24` 1px outline hanging on station eave bracket at `(96, 28)` (`4`-frame gentle sway). |
| **Outcome B: Two Sparrows** *(NEW)* | — | **CREATE `36×16 px`** | Two perched sparrows (`#C98A5B / #FFF8EB` + `#2C1B24` outline) sitting **above carriage roof** at `(236, 12..28)` silhouetted against desktop sky. |
| **Smoke & Pills** | `smoke_puff_sheet.png` (`16×16`×4), `pill_*` (`108×22` or `92×20`) | **KEEP + RIM CONTRAST** | Add `1px` warm rim contrast on `smoke_puff_sheet.png` for `#FFFFFF` light wallpapers. Pills sit at `y = 8..28` with `>= 8px` gap above mailbox. |

### Readability Contract (`100%` & `150%` DPI, `#FFFFFF` Light & `#1B1D24` Dark)
- **Light background guard:** Every foreground asset (bell, sparrows, cream awning, smoke puff) keeps `#2C1B24` 1px exterior outline.
- **Dark background guard:** Roofs, locomotive, and carriage walls keep `#FFF8EB` / `#D9A05B` top rim pixels.
- **Sharp pixel scaling:** `SubViewport` `canvas_item_default_texture_filter = 0` (`Nearest`) + `PipLayer::present()` nearest-neighbor blit (`100%` = `400×96`, `150%` = `600×144`).

---

## 7. Tester, QA & Automation Interfaces

### 7.1 Command-Line Flags (`OS.get_cmdline_user_args()`)
Run after `--` on exported EXE or directly with Godot console:

| Flag | Purpose |
|---|---|
| `--fast-trip` | Overrides Event 02 trip duration to `2000 ms` (`2s`) instead of `30000 ms` (`30s`). |
| `--stage-a-preset=fresh\|bell\|birds` *(alias: `--preset=bell\|birds`)* | Atomically loads/writes the requested preset (`fresh`, `bell`, or `birds`) at startup. |
| `--reset-save` | Equivalent to `--stage-a-preset=fresh`: removes `stage_a_save.json` (+ `.bak` / `.tmp`) and boots at `EVT01_ARRIVAL`. |
| `--save-path=<path>` | Redirects save storage to `<path>` for isolated headless/QA runs. |
| `--check-overlay-extension` | Existing PHOENIX export smoke flag (must remain intact). |

### 7.2 Controls Window Additions (All English Labels)
Extend `scenes/controls.tscn` (`PANEL_SIZE = Vector2i(440, 420)` clamped to `work_area`):
- **Stage Actions:** Contextual buttons (`Build Bakery`, `Place Oven (Left)`, `Place Oven (Right)`, `Cream Awning`, `Red Awning`, `Dock Keeper`, `Feed the Birds`, `Send First Run (30s)`, `Share Crumbs at Door`, `Ticket Book` -> `Replay`).
- **QA & Tester Strip:** `QA: Fast-Forward Trip (2s)` toggle, `Reset: Fresh Start`, `Load Preset A (Bell)`, `Load Preset B (Birds)`.

### 7.3 Automated Headless Test Matrix (`Godot 4.7.2`)
```powershell
& $GodotConsole --headless --path . --script res://tests/overlay_smoke.gd
& $GodotConsole --headless --path . --script res://tests/stage_a_smoke.gd
```

1. **`tests/overlay_smoke.gd` (21 baseline tests):** Must remain 100% PASS.
2. **`tests/stage_a_smoke.gd` (Stage A unit + integration suite):**
   - **FSM Path A (`Bell`):** `EVT01_ARRIVAL` -> `place_oven("left")` -> `choose_awning("red")` -> `choose_delivery("dock_keeper")` -> `--fast-trip` (`2s`) -> `STAGE_A_POST_PLAY` with `reward_claimed == true`, `delivery_choice == "dock_keeper"`.
   - **FSM Path B (`Birds`):** `place_oven("right")` -> `choose_awning("cream")` -> `choose_delivery("birds")` -> `2s` wait -> `delivery_choice == "birds"`, `reward_claimed == true`.
   - **Crash Recovery #1 (After Oven):** `place_oven("right")`, discard state, reload from `--save-path` -> assert `EVT01_AWNING_AND_COUPLE` and `oven_slot == "right"`.
   - **Crash Recovery #2 (Near Reward & Zero Duplicate):** Save `EVT02_TRIP_30S` with `trip_departed_unix_ms = now - 31000`, reload -> assert `STAGE_A_POST_PLAY`, `reward_claimed == true`, `claimed_trip_ids == [1]` -> invoke `_complete_trip()` again & reload -> assert `claimed_trip_ids == [1]` (zero duplication).
   - **Corrupt Save Fallback:** Write invalid bytes to `<save_path>` while `.bak` is valid -> reload -> `.bak` recovers cleanly.
   - **Presets & Reset:** Verify `--stage-a-preset=bell`, `--stage-a-preset=birds`, `--preset=bell`, `--preset=birds`, `--reset-save`.
   - **Hit-Region & Hidden Pause:** Verify `Layout.stage_a_hit_regions` stays above `y = 88` in all states, uses 1 contiguous rect in `EVT01_PLACE_OVEN`, returns empty rects + `SubViewport.UPDATE_DISABLED` when hidden/fullscreen, and never auto-opens `Controls` or grabs focus on arrival.

---

## 8. Immediate Handoff Checklist

- **For PIXEL (`TA2-PIXEL`):** Produce `art/stage_a/` sprites (`car_bakery_cutaway_shell.png` `96×46`, `car_bakery_wheels_sheet.png`, `car_awning_cream.png` & `car_awning_red.png` `96×14`, `interior_oven_sheet.png` `32×28`, `interior_prep_table.png` `32×28`, Nell & Pip Stage A sheets `32×32`, `prop_suitcase_open.png` `20×16`, `loaf_roll_sheet.png` `16×12`, `prop_dock_bell_sheet.png` `18×22`, `prop_roof_sparrows_sheet.png` `36×16`, choice icons `32×32`) per `docs/stage-a-spec.md` §5.
- **For CIPHER (`TA2-CIPHER`):** Implement `scripts/stage_a/stage_a_state.gd`, `scripts/stage_a/stage_a_save.gd`, extend `station_layout.gd`, `station_art.gd`, `station.gd`, `controls.tscn`, fixtures, and pass both `overlay_smoke.gd` and `stage_a_smoke.gd` on Godot `4.7.2`.
