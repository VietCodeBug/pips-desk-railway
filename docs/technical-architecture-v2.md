# Pip’s Desk Railway — Technical Architecture Specification (v2.0)

- **Owner:** ORION (Software Architect, TPD)
- **Baseline:** Commit `bdad035` (`milestone-1`: Win32 overlay layer `b4e946d`, GDD `docs/commercial-gdd-v2.md`, Asset Pack `v0.3.0-commercial-ui` / `docs/art-manifest.json`)
- **Engine & Target:** Godot `4.7.2-stable` (`GL Compatibility`, GDScript), Windows 10/11 x64 (`PerMonitorV2`)
- **Consumers:** CIPHER (`T2-CIPHER`), PIXEL (`T2-PIXEL`), MUSE (`T3-MUSE`), SENTINEL (`T3-SENTINEL`), PHOENIX (`T3-PHOENIX`), ATLAS (Review Gate 1)

---

## 1. Architectural Overview & Dual-Window Win32 Model

To guarantee **>= 85% click-through desktop transparency**, **zero focus stealing**, and **crisp pixel rendering** across an entire desktop width without clipping artwork, the overlay separates **input hit-testing** and **alpha presentation** across two Win32 surfaces managed by `addons/pip_station/pip_layer.dll` (`native/pip_layer.cpp`) and `scripts/station.gd`:

```mermaid
flowchart LR
    SubViewport["SubViewport: Station/Artwork (W x H logical, Nearest)"] -->|RGBA8 Image on demand| PipLayer["PipLayer (GDExtension)"]
    PipLayer -->|UpdateLayeredWindow ULW_ALPHA| ArtHWND["Win32 Layered Artwork HWND (WS_EX_LAYERED + TRANSPARENT + NOACTIVATE + TOPMOST)"]
    Layout["StationLayout (Pure GDScript)"] -->|Multi-Rect Hit Regions| HitRgn["Godot Root HWND (no_focus / SetWindowRgn)"]
    HitRgn -->|Left Click / Hover| Station["Station Controller (scripts/station.gd)"]
    Station -->|Open on user click / tray| Drawer["Control Drawer Window (680x460, 7 Tabs)"]
    Tray["StatusIndicator + 8-row PopupMenu"] --> Station
```

### 1.1 Surface Responsibilities
| Surface | Win32 Flags / Godot Config | Responsibility |
|---|---|---|
| `Station/Artwork` (`SubViewport`) | `transparent_bg = true`, `canvas_item_default_texture_filter = 0` (`Nearest`), `UPDATE_DISABLED` / `UPDATE_ONCE` | Renders the panoramic strip (`WorkAreaWidth × 136`, `1360 × 136`, or `720 × 120`) only when visual state, hover, or train position changes. Halts updates (`0` draw calls) when hidden or fullscreen-suppressed. |
| Godot Root `Window` | `borderless = true`, `no_focus = true`, `always_on_top = true`, `transparent = true`, `SetWindowRgn` multi-rect mask | Receives mouse hover and left-clicks exclusively inside active hitboxes. Desktop clicks, drags, and scrolls pass straight through to underlying apps everywhere else. |
| Owned Artwork `HWND` (`PipsDeskRailwayArtwork`) | `WS_EX_LAYERED \| WS_EX_TRANSPARENT \| WS_EX_NOACTIVATE \| WS_EX_TOOLWINDOW \| WS_EX_TOPMOST` | Displays premultiplied BGRA pixels from `SubViewport` across the full strip width using nearest-neighbor scaling (`present(owner_handle, frame)`). Never intercepts mouse input or focus. |
| `Controls` (`Window`) | `force_native = true`, `unresizable = true`, `always_on_top = true`, `size = 680 × 460` (`min_size = 580 × 400`) | Separate OS window for the 7-tab Control Drawer. Hidden at startup; takes focus only when explicitly opened by user click/tray, and hides (returning focus) on `Esc`, close, or `Dispatch Train`. |
| `Tray` (`StatusIndicator`) | Native Windows tray icon + `PopupMenu` (`prefer_native_menu = true`) | Always accessible even in 100% `Click-Through Mode`. Exposes 8 rows matching GDD v2.0 Section 2.4. |

### 1.2 Multi-Zone Passthrough Implementation (`PipLayer.set_hit_rects`)
- **C++ GDExtension (`native/pip_layer.cpp`):**
  - Exports `set_hit_rects(int64_t owner_handle, TypedArray<Rect2i> rects)` (plus `set_hit_region_rects` alias) which builds a union `HRGN` using `CreateRectRgn(0,0,0,0)` + `CombineRgn(..., RGN_OR)` and applies `SetWindowRgn(owner, region, TRUE)`.
  - Preserves legacy `set_hit_regions(owner_handle, mailbox, pill)` for ABI compatibility with the prebuilt `b4e946d` DLL.
- **GDScript Runtime (`scripts/station.gd` + `scripts/station_layout.gd`):**
  - Checks `_layer.has_method("set_hit_rects")` (then `"set_hit_region_rects"`), passing the dynamic `Array[Rect2i]` directly to C++.
  - **Prebuilt DLL Fallback:** When running with the prebuilt `b4e946d` DLL (before PHOENIX recompiles C++), converts the active `Array[Rect2i]` into a zero-area-bridge polygon via `Layout.regions_to_polygon(regions)` and applies `DisplayServer.window_set_mouse_passthrough(poly)` (which calls Win32 `CreatePolygonRgn(..., ALTERNATE)` + `SetWindowRgn`).
  - When `click_through = true` or `_is_hidden() = true`: sets an off-client triangle via `window_set_mouse_passthrough` AND clears the Win32 region via `set_hit_regions(owner_handle, Rect2i(), Rect2i())`, guaranteeing `100%` passthrough.

---

## 2. Panoramic Coordinate System, Presets & Taskbar Safe Zone

### 2.1 Layout Presets (`StationLayout.Preset`)
Implemented in `scripts/station_layout.gd`:

| Preset ID | Enum | Logical Size (`W × H`) | Floor Baseline (`Y_floor`) | Taskbar Safe Zone (`Y_safe`) | Zone Split (`Left / Center / Right`) |
|---|---|---|---|---|---|
| `full_width` *(Default)* | `Preset.FULL_WIDTH` | `WorkAreaWidth × 136` *(logical `W = clamp(round(work.w / scale), 1024, 3840)`)* | `y = 104` | `y = 128..135` (`8 px` empty) | Left `0..339` (`340`) · Center `340..(W-261)` · Right `(W-260)..(W-1)` (`260`) |
| `wide_1360` | `Preset.WIDE_1360` | `1360 × 136` | `y = 104` | `y = 128..135` (`8 px` empty) | Left `0..339` (`340`) · Center `340..1099` (`760`) · Right `1100..1359` (`260`) |
| `compact_720` | `Preset.COMPACT_720` | `720 × 120` | `y = 92` | `y = 112..119` (`8 px` empty) | Left `0..239` (`240`) · Center `240..539` (`300`) · Right `540..719` (`180`) |

### 2.2 Vertical Anatomy & Safe Zone Enforcement (`136 px` Standard)
```text
Y =   0..11   : Open sky (100% transparent & click-through)
Y =  12..34   : Floating Action Pills (DepotPill 108x22 & dynamic TrackEventPill 108x22)
Y =  26..104  : Home Depot (Left), Scenic Railway Tiles & Consist (Center), Outpost (Right)
Y = 104       : Shared rail & walking baseline (Y_floor)
Y = 105..127  : Ballast, sleepers, platform apron & Quick-Control Bar (y = 98..123)
Y = 128..135  : MANDATORY TASKBAR SAFE BUFFER (8 px: 100% transparent, 0 sprites, 0 hitboxes)
```
- **Visual Clipping (`scenes/station_art.tscn`):** All world and strip UI nodes live inside `$SafeClip` (`Control` with `clip_contents = true`, height `Layout.safe_top_y(canvas)` = `128` or `112`). In `Compact 720×120`, `WorldLayer` offsets `-12 px` vertically so `y = 104` maps to `Y_floor = 92` and `$SafeClip` clips at `y = 112`.
- **Hitbox Clamping (`StationLayout`):** `logical_hitboxes()` clamps every rect so `end.y <= safe_top_y(canvas)`.
- **Train Tail Clearance (`Layout.train_rest_x(canvas, car_count)`):** Computes locomotive resting X from `TRAIN_TAIL_REST_X = 312` (`244` in compact) + `car_count * 44 + 28`, so a 1–4 car consist never overlaps `Mailbox` (`214..242`) or `NoticeBoard` (`256..294`).

### 2.3 Multi-Monitor, DPI, Auto-Hide Taskbar & Fullscreen Suppression
- **Work Area & DPI (`400 ms` `LayoutTimer`):** Polls `DisplayServer.screen_get_usable_rect`, `screen_get_position`, `screen_get_size`, and `screen_get_dpi`.
- **Auto-Hide Taskbar:** Queries `PipLayer.has_bottom_auto_hide_bar(owner_handle)` (`SHAppBarMessage(ABM_GETAUTOHIDEBAREX, ABE_BOTTOM)`). When true or `work.end.y == screen.end.y`, reserves `round(4 * scale)` px at the bottom monitor edge so cursor hover still raises Windows auto-hide taskbars.
- **Monitor Hot-Plug:** When `DisplayServer.get_screen_count()` changes or `screen_index >= count`, falls back to `DisplayServer.get_primary_screen()` and re-evaluates canvas and window bounds.
- **Fullscreen Auto-Hide:** Queries `PipLayer.has_fullscreen_window(owner_handle)` (ignores `Progman`, `WorkerW`, `Shell_TrayWnd`, `Shell_SecondaryTrayWnd`, and normal maximized captioned windows). When fullscreen is detected and `auto_hide_fullscreen == true`, hides the artwork window, sets `SubViewport.UPDATE_DISABLED`, clears hit regions, and restores the user's `station_hidden` preference when fullscreen exits.

---

## 3. Interactive Hitboxes, Quick-Control Bar & Action Pills

### 3.1 Six Hitbox Zones + Quick-Control Bar
All coordinates are in logical canvas space (`W × 136` or `720 × 120`). Verified passthrough ratios with **all standard zones active simultaneously**: `93.58%` (`1920×136`), `90.94%` (`1360×136`), and `86.94%` (`720×120`) — all exceeding `>= 85%`.

| `HitZone` Enum | Logical Rect (`W × 136`) | Compact Rect (`720 × 120`) | Active Condition | Action on Left Click |
|---|---|---|---|---|
| `MAILBOX` | `Rect2i(204, 58, 48, 48)` | `Rect2i(144, 52, 34, 38)` | Always (unless passthrough) | Opens Drawer at `Mail` (if pill active) or `Routes` |
| `DEPOT_PILL` | `Rect2i(176, 14, 108, 22)` | `Rect2i(110, 12, 96, 20)` | `depot_pill_kind != NONE` | Opens `Mail` (`New Mail!`/`Postcard!`), `Focus` (`Claim Crate!`), or `Routes` (`Contracts!`) |
| `NOTICE` | `Rect2i(254, 54, 44, 50)` | `Rect2i(188, 50, 34, 40)` | Always (unless passthrough) | Opens Drawer at `Routes` (Dispatch Contracts) |
| `OUTPOST` | `Rect2i(W - 242, 48, 64, 56)` | `Rect2i(W - 168, 46, 48, 44)` | Always (unless passthrough) | Opens Drawer at `Routes` (focused on current stop) |
| `TRACK_EVENT_PILL` | `Rect2i(clamp(event_x - 58, 344, W - 380), 16, 116, 22)` | `Rect2i(clamp(event_x - 48, 244, W - 280), 12, 96, 20)` | `track_event_active` (`18s` TTL) | Opens Drawer at `Mail` (Trackside Event choices) |
| `TRAIN_INSPECT` | `Rect2i(clamp(train_x - 28, 0, W - 56), 68, 56, 40)` | `Rect2i(clamp(train_x - 28, 0, W - 56), 56, 56, 40)` | Optional (`train_clickable = true`, default `false`) | Opens Drawer at `Trains` |
| `QUICK_BAR` | `Rect2i(16, 98, 144, 26)` | `Rect2i(10, 86, 122, 22)` | Always (unless passthrough) | Triggers 1 of 6 Quick-Control Bar actions |

### 3.2 Quick-Control Bar (6 Buttons) & Action Pills
- **Quick-Control Bar (`art/ui/quickbar/quickbar_dock_bg.png` 9-slice `[6,6,6,6]`):**
  - `0: DRAWER` (`quick_drawer`) — Opens Control Drawer (`Routes`)
  - `1: WHISTLE` (`quick_whistle`) — Dispatches train immediately (`zero focus steal`)
  - `2: AUTO_DISPATCH` (`quick_auto`) — Toggles `auto_dispatch` (`zero focus steal`)
  - `3: FOCUS` (`quick_focus`) — Toggles 25m Express Focus Run (`zero focus steal`)
  - `4: MUTE` (`quick_mute`) — Toggles master audio mute (`zero focus steal`)
  - `5: WEATHER` (`quick_weather`) — Cycles `sun -> mist -> rain -> night` (`zero focus steal`)
- **5 Action Pills (`108×22`, 9-slice `[24,5,8,5]`):** `NEW_MAIL`, `POSTCARD`, `TRACK_EVENT`, `CLAIM_CRATE`, `CONTRACTS` (`art/ui/pills/pill_*_{normal,hover}.png`).
- **Hover Badges (`24×24`):** `badge_hover_{mailbox,notice,outpost,pip}.png` rendered above hovered zones on `InputEventMouseMotion` without stealing focus.

---

## 4. Control Drawer (`680×460`, 7 Tabs) & System Tray

### 4.1 Control Drawer Shell (`scenes/controls.tscn` + `scripts/controls_drawer.gd`)
- **Window:** `680 × 460` (`min_size = 580 × 400`), DPI-scaled and clamped inside `work_area`, anchored above the depot (`dock.position.y - outer_size.y - 8 * scale`).
- **Chrome:** `ui_drawer_frame.png` (9-slice `[14,14,14,14]`) + `ui_header_bar.png` (`52 px`, 9-slice `[12,10,12,10]`) showing Title, `Coins`, `★ Stamps`, `Focus` badge, and quick `Mute` toggle.
- **7 Tabs (`132 px` Sidebar + `TabContainer`):**
  - `0: Routes` (`DrawerTab.ROUTES`, key `1`)
  - `1: Trains` (`DrawerTab.TRAINS`, key `2`)
  - `2: Mail` (`DrawerTab.MAIL`, key `3`)
  - `3: Decor` (`DrawerTab.DECOR`, key `4`)
  - `4: Album` (`DrawerTab.ALBUM`, key `5`)
  - `5: Focus` (`DrawerTab.FOCUS`, key `6`)
  - `6: Settings` (`DrawerTab.SETTINGS`, key `7`)
- **Keyboard:** `1..7` switches tabs; `Esc` hides drawer and returns OS focus.

### 4.2 System Tray Menu (`StatusIndicator` — 8 Rows, GDD Section 2.4)
1. `Open Control Drawer` *(Left-click tray icon executes this)*
2. `Auto-Dispatch: Off` / `Auto-Dispatch: On`
3. `Focus Run: Start 25m` / `Focus Run: MM:SS left (Stop)`
4. `Hide Station` / `Show Station`
5. `[ ] Click-Through Mode`
6. `Audio: Muted` / `Audio: Active`
7. `---` *(Separator)*
8. `Quit Game` *(Triggers atomic save flush before exit)*

---

## 5. Modular Gameplay Architecture (`scripts/` & `data/`) for CIPHER & MUSE

### 5.1 Repository Directory Layout
```text
pips-desk-railway/
├── addons/pip_station/          # x64 Win32 GDExtension (pip_layer.dll + .gdextension)
├── art/                         # v0.3.0-commercial-ui PNG pack (212 PNGs, Nearest, Y_safe clean)
├── data/                        # [T2-CIPHER / T3-MUSE] Data-driven JSON catalogs
│   ├── routes.json              # Chapters 1-5 & 15 stops (Ch.1-2 active in Vertical Slice)
│   ├── fleet.json               # Locomotives (Lv1-3) & Carriages stats/bonuses
│   ├── events.json              # 12+ Trackside Events, conditions, choices & auto-resolve logs
│   ├── decor.json               # Depot Tier 1-3 + 14 Diorama Props & slot bindings
│   ├── postcards.json           # Postcard frames, variant triggers & stamp awards
│   ├── contracts.json           # Daily & Chapter Dispatch Contracts
│   └── copy_en.json             # Onboarding, NPC quips, UI labels within GDD 7.3 copy budget
├── docs/
│   ├── art-manifest.json        # Canonical v0.3.0-commercial-ui manifest (136 entries)
│   ├── commercial-gdd-v2.md     # Approved product & economy spec
│   └── technical-architecture-v2.md
├── native/                      # PipLayer C++ source + SConstruct + build profile
├── scenes/
│   ├── station.tscn             # Root overlay shell, SubViewport, Controls, Tray, LayoutTimer
│   ├── station_art.tscn         # Panoramic strip renderer inside SafeClip
│   └── controls.tscn            # 680x460 7-tab Control Drawer shell
├── scripts/
│   ├── station.gd               # [ORION] Win32 shell, tray, dynamic multi-rect passthrough, input routing
│   ├── station_layout.gd        # [ORION] Pure panoramic geometry, presets, hitboxes, polygon builder
│   ├── station_art.gd           # [ORION] Visual snapshot renderer (consist, tiles, outposts, pills, quickbar)
│   ├── controls_drawer.gd       # [ORION] 7-tab drawer shell controller & signals
│   ├── game_state.gd            # [T2-CIPHER] Central state coordinator & SaveStoreV2 bridge
│   ├── route_runner.gd          # [T2-CIPHER] Trip state machine, duration/grade/weather math, Auto-Dispatch
│   ├── consist_builder.gd       # [T2-CIPHER] Loco/carriage unlock, upgrade, slot ordering & Depot Tier caps
│   ├── economy_manager.gd       # [T2-CIPHER] Coins, Postage Stamps, Town Rep Lv1-5 XP & reward formulas
│   ├── event_manager.gd         # [T2-CIPHER] 35%-70% mid-trip Trackside Event trigger, 18s TTL & Zero Punishment
│   ├── decor_manager.gd         # [T2-CIPHER] Depot Tier upgrades & slot-based prop placement
│   ├── focus_audio_manager.gd   # [T2-CIPHER] 15/25/45/60m Focus Express Crate + 4-bus Audio Mixer
│   └── save_store_v2.gd         # [T2-CIPHER] Atomic save_v2.json persistence + save_v1.json migration
└── tests/
    ├── overlay_smoke.gd         # [ORION] Headless + Win32 extension & panoramic shell verification
    └── gameplay_v2_smoke.gd     # [T2-CIPHER] Economy, RouteRunner, Events, Focus & SaveStoreV2 tests
```

### 5.2 Core Module Specifications (For `T2-CIPHER`)
1. **State Machine & `RouteRunner` (`scripts/route_runner.gd`):**
   - Drives `Layout.State` (`IDLE_NEW_MAIL` -> `IN_TRANSIT` -> `ARRIVED_READY` -> `POST_DELIVERY_M2`).
   - Computes `trip_duration_sec = max(18, round(base_duration / (loco.speed_mult * weather_mod * grade_penalty)))` (or `8s` when `quick_preview_8s == true`), with `grade_penalty = 0.70` when `route.required_grade > loco.grade_power`.
   - Allocates `50%` outbound (`train_rest_x -> train_outpost_x`), `2s` outpost load pause, `50%` return (`train_outpost_x -> train_rest_x`), flipping `train_facing_right` cleanly.
   - Replaces the shell's internal demo timer when attached, pushing frame updates via `Station.set_overlay_snapshot(...)`.
2. **`ConsistBuilder` (`scripts/consist_builder.gd`):**
   - Enforces `max_active_cars = min(depot_tier_cap, loco.max_cars)` (`Tier 1: 2`, `Tier 2: 3`, `Tier 3: 4`).
   - Allows reordering `fleet.active_cars` (`Array[String]`) and passes the exact list to `Station.set_overlay_snapshot({ "loco_id": ..., "car_ids": ... })`.
3. **`EconomyManager` (`scripts/economy_manager.gd`):**
   - Implements GDD 3.3 yield formula: `coins = round((route.base_coins + sum(car_biome_bonuses)) * (1.0 + 0.15 * (rep_lv - 1)) * (1.35 if active_match else 1.0))`.
   - Tracks `Town Reputation` (`Lv1->2: 60`, `Lv2->3: 150`, `Lv3->4: 300`, `Lv4->5: 500` XP) and awards `Postage Stamps` on first active runs, events, contracts, Focus Crates, and `Rep Lv5` mastery.
4. **`EventManager` (`scripts/event_manager.gd`):**
   - Rolls at most 1 eligible event between `35%..70%` trip progress (minimum `60s` cooldown), calling `Station.trigger_track_event(train_x)` (which enables `TRACK_EVENT_PILL` for `18.0s`).
   - **Zero Punishment:** If `18s` elapses without click, auto-resolves silently with standard trip rewards and logs *"Pip handled it quietly."*
5. **`DecorManager` (`scripts/decor_manager.gd`):**
   - Manages `depot.tier` (`1..3`) and `depot.placed_props` (`depot_bench_left`, `depot_bench_right`, `depot_roof_eaves`, `depot_post_hook`, `depot_platform_edge`, `depot_door_side`, `track_slot_1..5`, `outpost_accent_1..2`), ensuring `depot_bench_empty.png` remains clear until a prop is placed.
6. **`FocusAudioManager` (`scripts/focus_audio_manager.gd`):**
   - Runs `15m / 25m / 45m / 60m` Express Focus sessions (`utc` timestamps); on completion raises `DepotPill = CLAIM_CRATE` (never steals focus).
   - Drives 4 Godot `AudioServer` sub-buses under `Master`: `ChugRails`, `RainWind`, `DepotAmbience`, `LofiChimes` (default `master_muted = true` on first launch).
7. **`SaveStoreV2` (`scripts/save_store_v2.gd`):**
   - **Atomic Write:** Serializes JSON to `user://save_v2.tmp` -> `file.flush()` -> `file.close()` -> `DirAccess.rename_absolute` to `user://save_v2.json` -> writes verified backup `user://save_v2.bak.json`.
   - **Idempotency:** Checks `active_trip.claimed`, `focus.crate_ready`, and `contracts[i].claimed` `== false` before granting currency/stamps and flushes atomically in the same write.
   - **Migration (`save_v1.json -> save_v2.json`):** On first boot without `save_v2.json`, reads `user://save_v1.json` (or `.bak.json`), maps `stamps`, `album`, `unlocked_decor`/`placed_decor`, `settings`, grants `+40 Coins` starter bonus if `v1.stamps > 0`, sets `audio.master_muted = !v1.sound_enabled`, and leaves `save_v1.json` untouched on disk.
   - **Offline Resume:** If saved while `IN_TRANSIT` and `now_utc >= arrives_at_utc` with `auto_dispatch == true`, settles **at most 1** in-flight trip cleanly without runaway offline compounding.

### 5.3 JSON Data Schemas (`data/*.json`)
- **`data/routes.json`:** `{ "chapters": [{ "id": 1, "name": "Clover Valley Line", "tiles": [...] }], "stops": [{ "id": "ch1_bakery", "chapter": 1, "name": "Clover Bakery", "unlock": { "prev_stop": "", "prev_rep": 0, "stamps": 0 }, "base_duration_sec": 30, "base_coins": 20, "required_grade": 1, "biome_tag": "ch1", "outpost_id": "ch1_bakery", "gifts": [{ "id": "warm_tea", "label": "Warm Tea", "variant_id": "warm_tea" }], "postcard_id": "before_sunrise" }] }`
- **`data/fleet.json`:** `{ "locomotives": [{ "id": "loco_kettle", "name": "Teapot Kettle 0-4-0", "cost_coins": 0, "cost_stamps": 0, "max_cars": 2, "levels": [{ "level": 1, "speed_mult": 1.0, "grade_power": 1, "upgrade_coins": 0 }] }], "carriages": [{ "id": "car_mail", "name": "Postal Mail Van", "cost_coins": 0, "cost_stamps": 0, "coin_bonus": 10, "biome_bonuses": {}, "rep_mult": 1.0 }] }`
- **`data/events.json`:** `{ "events": [{ "id": "evt_fog_signal", "title": "Signal Through the Fog", "chapters": [1, 2], "weathers": ["mist"], "required_cars": [], "prompt": "...", "choices": [{ "id": "a", "label": "Hold to Sound Foghorn", "coins": 20, "stamps": 1, "rep_xp": 15, "postcard_variant": "" }], "auto_resolve_log": "Pip handled it quietly." }] }`
- **`data/decor.json`:** `{ "depot_tiers": [...], "props": [{ "id": "prop_teapot", "name": "Steaming Teapot", "slot": "depot_bench_left", "cost_coins": 60, "cost_stamps": 0, "passive_coin_pct": 0.0, "sprite": "art/props/prop_teapot.png" }] }`
- **`data/postcards.json` & `data/contracts.json` & `data/copy_en.json`:** Keyed dictionaries following GDD Section 7.3 copy character limits (`Pill <= 14`, `Tab <= 10`, `Route Title <= 26`, `Postcard Note <= 140`).

### 5.4 Shell Integration API (`Station` & `Controls`)
CIPHER should **not** modify Win32 focus/passthrough math in `PipLayer` or `StationLayout`. Instead, attach gameplay controllers under `Station` (or autoload) and interact exclusively via:
1. **`Station.set_overlay_snapshot(snapshot: Dictionary)`:** Syncs `state`, `train_x`, `train_facing_right`, `depot_tier`, `loco_id`, `car_ids`, `outpost_id`, `chapter`, `depot_pill_kind`, `track_event_active`, `track_event_x`, `coins`, `stamps`, `auto_dispatch`, `focus_active`, `focus_remaining_sec`, `weather`, and `show_post_loaf`.
2. **`Station.zone_activated(zone: int, quick_action: int)`:** Signal emitted on every left-click in any hitbox or quickbar button.
3. **`Station.trigger_track_event(event_x: int)` / `Station.clear_track_event()`:** Controls the 18s dynamic `TrackEventPill` hitbox.
4. **`Controls.get_tab_page(index: int) -> Control`:** Returns each of the 7 tab `VBoxContainer` pages (`Routes..Settings`) for populating CIPHER's interactive UI cards, consist slots, event/contract cards, decor grid, postcard album, and audio mixer sliders.

---

## 6. Performance, Memory & Verification Standards

- **Idle Draw Budget:** `SubViewport.UPDATE_ONCE` fires only when `request_art_frame()` is invoked. Stationary or fullscreen-hidden state incurs `0` GPU redraws and targets `< 40 MB` idle RAM.
- **Godot `4.7.2-stable` Headless Smoke Test:**
  ```powershell
  Godot_v4.7.2-stable_win64_console.exe --headless --path . --script res://tests/overlay_smoke.gd
  ```
- **Windows x64 Release Export (`tools/build_win64_zip.ps1`):** Uses Godot `4.7.2-stable` Standard (`non-Mono`), embeds `PerMonitorV2` manifest via `tools/PEManifest.cs`, verifies `pip_layer.dll` + `BUILD_MANIFEST.json` SHA-256.
  - **C++ Rebuild Note for PHOENIX:** `native/pip_layer.cpp` now defines `set_hit_rects` (and `set_hit_region_rects` alias). Since this environment lacks MinGW/SCons/`godot-cpp`, `addons/pip_station/pip_layer.dll` retains the `b4e946d` binary and runtime uses the verified polygon passthrough fallback seamlessly; when PHOENIX runs `scons -C native` with `w64devkit`, `Station` automatically switches to native `set_hit_rects`.
