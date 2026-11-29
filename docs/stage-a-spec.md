# Pip’s Desk Railway — Stage A Product & UX Spec (`prototype/stage-a-v2`)

**Owner:** NOVA (Product Manager & Product Designer)  
**Branch:** `prototype/stage-a-v2` (from `milestone-1` @ `bdad035`)  
**Target Product:** US$0.99 one-time Windows PC desktop toy · **100% English player-facing copy**  
**Stage A Goal ("Thử lý do mua"):** Prove the core $0.99 purchase hook in 5–8 playable minutes on the `400×96` taskbar strip before investing in full 4-chapter production.

---

## 1. Locked Stage A Scope

### Included in Stage A
- **Canvas & Shell:** `400×96` base canvas (`100%` DPI = `400×96`, `150%` DPI = `600×144`), reusing `milestone-1` Win32 `PipLayer` transparent overlay, tray icon, screen anchor (`Bottom Left / Center / Right`), click-through, fullscreen auto-hide, and multi-monitor recovery.
- **Train & Cast:** `1` locomotive (`loco_kettle`), `1` **cutaway bakery carriage** (`car_bakery_cutaway`), **Nell** (Baker Rabbit), and **Pip** (Conductor Cat).
- **Events (Strictly 2 Events Only):**
  - `01 · The Runaway Roll` (Nell steps down, loaf rolls, Pip blocks with tail; player places oven Left/Right + keyboard `Place Oven`; chooses Cream or Red awning; coupling snaps and train rolls while Nell bakes inside).
  - `02 · Two Breakfasts` (Visual choice: deliver to **Dock Keeper** → hanging brass Landing Bell on station, OR give broken loaf to **Birds** → 2 sparrows perched on carriage roof; 30s first trip + QA fast-forward).
- **Post-Return Play & Replay:** Move loaf tray to doorway side so Pip receives crumbs on the platform, park/anchor station in a corner, and replay key beats from the **Ticket Book** without resetting customization.

### Explicitly Excluded from Stage A (Deferred to Stages B–E)
- `WorkAreaWidth × 136` panoramic strip and `680×460` 7-tab Control Drawer (`orion/t1-panoramic-shell` remains parked).
- Chapters 2–4 (`Kit`, `Fern`, Events `03–12`), multi-car coupling/swapping, 12-ticket decor shop, and 9 Free Play contracts.

---

## 2. Beat-by-Beat Storyboard (`0:00–5:00` / 5–8 Min Playable Loop)

| Time | State ID | Visual Action & Player Interaction | Player Takeaway | Idle / Interrupt Rule |
|---|---|---|---|---|
| `0:00–0:15` | `EVT01_ARRIVAL` | Locomotive sits at `x=312`, uncoupled bakery shell at `x=200`. Nell steps down onto the platform beside her popped-open suitcase (`x=184`). A fresh loaf rolls left (`x=202 → 168`); **Pip** braces and blocks it with his tail (`pip_tail_block`). | "This is a living toy on my desktop." | Stops cleanly in wait pose (`pip_tail_block` + gentle tail flick) until user clicks/acts. Never expires. |
| `0:15–0:50` | `EVT01_PLACE_OVEN` | Nell looks at the empty carriage: *"I brought the oven. I seem to have forgotten the bakery."* Two glowing slot outlines appear inside the cutaway carriage (**Left** `x_local=8..40`, **Right** `x_local=56..88`). Player **drags the oven** into Left or Right — OR clicks/tabs to the keyboard-accessible **`Place Oven`** button (cycles/picks Left or Right via Arrow/Enter). | "Where the oven goes is my decision." | Atomic save immediately after oven placement. No forced timer. |
| `0:50–1:30` | `EVT01_AWNING_AND_COUPLE` | Player picks **Cream Awning** or **Red Awning** (visual swatch cards + keyboard accessible). Immediately: **(1)** Awning mounts onto the carriage roof, **(2)** Carriage slides `12px` right (`x=200 → 212`) and **snaps onto the locomotive coupler** with a steam puff, **(3)** Wheels roll along the track while **Nell stays inside the cutaway kitchen baking the first batch** (`nell_bake_loop` + warm oven glow). | "My train's look changes immediately and stays alive while moving." | **8-second silent Store Clip hero beat:** drag/place + snap coupling + rolling wheels + Nell actively baking inside. |
| `1:30–2:30` | `EVT02_CHOOSE_DELIVERY` | Mailbox flag rises / compact Pill prompts **`Two Breakfasts`**. Two unmistakable **icon-first cards** appear (enough bread for **1 stop** only): **Dock Keeper** (Brass Bell + Loaf icon) vs **Feed the Birds** (Two Sparrows + Broken Loaf icon). Player picks one; the other stays queued for future story chapters. | "My route choice decides who reaches the station first." | Atomic save on selection before departure. |
| `2:30–4:00` | `EVT02_TRIP_AND_RETURN` | First trip runs **30 seconds** (`30,000 ms`, with **QA Fast-Forward `2s`** option). Train pulls out right off `400×96`, tracks elapsed timestamp across restarts, and returns from the left at `30s`. **Visible Consequence on Return:**<br>• **Dock Keeper:** A bright brass **Landing Bell** (`prop_dock_bell`) hangs on the station depot bracket (`x=96, y=28`) and sways.<br>• **Birds:** **2 plump Sparrows** (`prop_roof_sparrows`) perch & hop visibly on the bakery carriage roof (`x=236, y=12..28`). | "One trip produces two unmistakable visual outcomes—no album text needed." | Arrival **NEVER** steals keyboard focus or pops a modal/sound if user is typing elsewhere. Atomic `reward_claimed` flag prevents duplicate rewards. |
| `4:00–5:00` | `STAGE_A_POST_PLAY` | Player can toggle/drag the **Loaf Tray** to the carriage doorway side (Left) so Nell leans at the door and drops crumbs for Pip on the platform (`nell_serve_door` + `pip_crumb_happy`), OR park the station at a corner (`Bottom Left / Center / Right`), OR open **Ticket Book** to replay beat `01` or `02`. | "Active decorating and quiet desk-watching are both valid ways to play." | Station runs calm idle/baking loops; hidden/fullscreen suspends frame rendering (`UPDATE_DISABLED`). |

### Side-by-Side Visual Distinction Gate
When two desktop screenshots (`400×96` at 100% and 150% DPI) are placed side-by-side without any UI popup open:
- **Build A (Dock Keeper):** Oven Left + **Red Awning** + **Brass Landing Bell** hanging prominently on the station eave (`x=96, y=28`).
- **Build B (Birds):** Oven Right + **Cream Awning** + **2 Sparrows** perched on the carriage roof (`x=236, y=12..28`).
- A stranger must spot the difference **immediately without reading a single word**.

---

## 3. 1:1 Sprite Readability Audit (`400×96` at 100%/150% DPI, Light & Dark)

Audit performed directly against `prototype/stage-a-v2` files in `art/` and `scenes/station_art.tscn`:

| Existing Asset | Native Size (Content BBox) | Stage A Verdict | Audit Notes (1:1 on `#FFFFFF` & `#1B1D24`) |
|---|---|---|---|
| `art/preview/station.png` | `400×96` (`x=12..388, y=24..87`) | **KEEP BASE GEOMETRY** | Clean `8px` transparent safe buffer (`y=88..95`), platform walk line `y=70`, rail wheel line `y=72`, depot house `x=16..103`. |
| `art/trains/loco_kettle.png` / `_sheet.png` | `56×36` (`54×31` opaque) | **KEEP 1:1** | Warm brick-red/copper boiler + brass trim + `#2C1B24` outline reads cleanly on both `#FFFFFF` and `#1B1D24`. Faces right; wheels sit at `y=72`. |
| `art/trains/car_bakery.png` / `_sheet.png` | `42×26` (`37×25` opaque) | **REJECT FOR STAGE A** | Closed exterior only; `25px` height is shorter than Nell (`30px`). Cannot fit cutaway interior, Left/Right oven slots, awning, or sparrows. **Replace with `car_bakery_cutaway` (`96×46`).** |
| `art/characters/npc_baker_rabbit.png` / `_sheet.png` | `32×32` (`20×30` opaque) | **KEEP 1:1 SCALE + EXTEND** | Ears, face, apron are legible at `1:1` (`20×30`). **Never shrink Nell.** Extend with interior baking loop & doorway crumb-serving poses sized to fit `32px` interior height. |
| `art/characters/pip_*.png` | `32×32` (`23×27` opaque) | **KEEP 1:1 + ADD 2 POSES** | `pip_idle`, `pip_walk`, `pip_wave`, `pip_ear_perk`, `pip_nap` are crisp at `1:1` (post-v0.3 `#2C1B24` outline fix). Add `pip_tail_block` & `pip_crumb_happy`. |
| `art/depot/mailbox_*.png` | `28×34` (`22×32` opaque) | **PREFER OVER `preview/mailbox`** | Saves `12px` horizontal width vs old `40×40` preview mailbox while upgrading to 16-bit cozy shading. |
| `art/preview/loaf.png` / `art/props/prop_loaf.png` | `15×10` / `16×12` | **KEEP / EXTEND** | Crisp loaf silhouette; extend into 4-frame `loaf_roll_sheet.png` (`16×12`) for the runaway roll beat. |
| `art/trains/smoke_puff_sheet.png` | `16×16` (4 frames) | **KEEP 1:1** | Fits chimney puff above `loco_kettle` (`y=25..41`). Add subtle warm rim pixel so puff stays visible on `#FFFFFF` light background too. |
| `art/ui/frames/` & `art/ui/controls/` | 9-slice (`48×48`, `64×64`, etc.) | **REUSE FOR COMPACT POPOVER** | Reuse oak + `#F5E9D3` parchment + `#2C1B24` outline 9-slice frames for Stage A's compact Controls/Setup/Ticket popover (`~440×340`) and Action Pill. |

---

## 4. Exact `400×96` Coordinate Map

```text
y=0..7    : Top margin / smoke & sparrow headroom
y=8..28   : Action Pill zone (x=86..178, max 92x20) — >=8px gap above Mailbox
y=12..28  : Roof Sparrows perch zone (x=236..272) [Birds outcome]
y=24..70  : Station Depot (x=16..103) | Bell Bracket (x=96..114, y=28..50) [Dock Keeper outcome]
y=26..72  : car_bakery_cutaway (96x46) @ x=212..308 (uncoupled @ x=200..296)
y=36..72  : Mailbox (28x34) @ x=114..142 | loco_kettle (56x36) @ x=312..368
y=38..70  : Pip Stage (x=146..196) | Suitcase (x=184..204, y=54..70) | Loaf Roll (x=202->168, y=58..70)
y=70..87  : Platform walk line (y=70), rail wheel line (y=72), ballast/ties (x=12..388)
y=88..95  : 8px TRANSPARENT SAFE BUFFER (100% empty pixels, 100% click-through)
```

### Cutaway Carriage Interior Geometry (`car_bakery_cutaway`, `96×46`)
- **Outer size:** `96×46` (`y = 26..72`, wheels contact rail at `y = 72`).
- **Wheels & underframe:** bottom `6px` (`y_local = 40..45`).
- **Interior room:** `32px` tall (`y_local = 8..39`), `88px` wide (`x_local = 4..91`). Nell (`20×30`) stands on interior floor `y_local = 39` with `2px` ear clearance.
- **Left Slot (`x_local = 8..40`, `32×28`):** Faces the **Left Carriage Doorway** (`x_local = 4..18`) next to Pip on the platform. Supports Oven (`32×28`) OR Cooling Loaf Table (`32×28`).
- **Right Slot (`x_local = 56..88`, `32×28`):** Bulkhead side toward `loco_kettle`. Supports Oven (`32×28`) OR Cooling Loaf Table (`32×28`).
- **Awning Overlay (`96×14` at `y_local = 0..13`):** Attaches cleanly across top eave; Cream (`#FFF8EB / #D9A05B`) vs Red (`#C84B4B / #FFF8EB`) stripes remain visible even while moving.
- **Coupler Gap:** `4px` (`x = 308..312`) when coupled to `loco_kettle` (`x = 312..368`), leaving `20px` right platform buffer (`x = 368..388`).

---

## 5. Exact Art Deliverable List for PIXEL (`TA2-PIXEL`)

All files must be **RGBA PNG (Nearest, zero anti-aliasing)**, crisp `#2C1B24` outer outline with light/dark rim contrast (`#FFF8EB` / `#D9A05B`), verified at `1:1` on both `#FFFFFF` and `#1B1D24`.

| Asset ID | Target Path (`art/stage_a/...`) | Size (Frame / Sheet) | Frames | Purpose & Visual Requirements |
|---|---|---|---|---|
| `car_bakery_cutaway_shell` | `art/stage_a/car_bakery_cutaway_shell.png` | `96×46` | 1 | Open-front wooden bakery coach shell with Left doorway step, brass coupler hook, iron wheels (`6px` bottom), warm wood back wall & subtle interior floor/ceiling. |
| `car_bakery_wheels_sheet` | `art/stage_a/car_bakery_wheels_sheet.png` | `96×10` (`384×10`) | 4 | Rolling wheel + connecting rod overlay at `y_local = 36..45` so carriage animates smoothly when coupled & moving. |
| `car_awning_cream` | `art/stage_a/car_awning_cream.png` | `96×14` | 1 | Butter-cream & warm tan scalloped awning (`#FFF8EB` / `#D9A05B`) snapping onto top lip of cutaway car. |
| `car_awning_red` | `art/stage_a/car_awning_red.png` | `96×14` | 1 | Berry-red & cream scalloped awning (`#C84B4B` / `#FFF8EB`) clearly distinct from Cream at `1:1`. |
| `interior_oven_idle` / `_baking` | `art/stage_a/interior_oven_sheet.png` | `32×28` (`128×28`) | 4 | Brick/cast-iron baker's oven (frame 0 = warm idle, frames 1–3 = glowing hearth + rising bread steam). Fits Left or Right slot (`32×28`). |
| `interior_prep_table` | `art/stage_a/interior_prep_table.png` | `32×28` | 1 (or 2 with loaves) | Wooden baker's counter with flour bowl & loaf tray (fills whichever slot does NOT hold the oven; tray highlights when moved to Door side). |
| `nell_bake_loop_sheet` | `art/stage_a/nell_bake_loop_sheet.png` | `32×32` (`192×32`) | 6 | Nell at full `20×30` scale inside carriage: kneading/peeling/checking oven, flipping symmetrically to match Left vs Right oven placement. |
| `nell_step_down_sheet` | `art/stage_a/nell_step_down_sheet.png` | `32×32` (`128×32`) | 4 | Nell stepping onto platform beside suitcase & looking toward empty carriage. |
| `nell_serve_door_sheet` | `art/stage_a/nell_serve_door_sheet.png` | `32×32` (`128×32`) | 4 | Nell leaning happily at Left doorway passing crumbs down to Pip. |
| `pip_tail_block_sheet` | `art/stage_a/pip_tail_block_sheet.png` | `32×32` (`128×32`) | 4 | Pip bracing on platform (`x=146..178`) stopping the runaway loaf with his fluffy tail. |
| `pip_crumb_happy_sheet` | `art/stage_a/pip_crumb_happy_sheet.png` | `32×32` (`128×32`) | 4 | Pip nibbling warm bread crumbs beside carriage doorway (`4:00–5:00` payoff). |
| `prop_suitcase_open` | `art/stage_a/prop_suitcase_open.png` | `20×16` | 1 | Popped-open leather suitcase with spilled flour sack/cloth on platform (`x=184, y=54`). |
| `loaf_roll_sheet` | `art/stage_a/loaf_roll_sheet.png` | `16×12` (`64×12`) | 4 | Rotating golden loaf rolling along platform (`x=202 → 168`) in Event `01`. |
| `prop_dock_bell_sheet` | `art/stage_a/prop_dock_bell_sheet.png` | `18×22` (`72×22`) | 4 | **Outcome A:** Wooden bracket + bright polished brass Landing Bell (`#F6C85F` / `#FFF8EB`) hanging on station eave (`x=96, y=28`), gently swinging. High contrast on Light & Dark! |
| `prop_roof_sparrows_sheet` | `art/stage_a/prop_roof_sparrows_sheet.png` | `36×16` (`144×16`) | 4 | **Outcome B:** 2 plump sparrows perched visibly on bakery carriage roof (`x=236, y=12..28`), hopping & pecking crumbs. Distinct silhouette on Light & Dark! |
| `icon_choice_dock_keeper` | `art/stage_a/icon_choice_dock_keeper.png` | `32×32` | 1 | Visual delivery icon for Choice A (brass bell + golden loaf on parchment badge). |
| `icon_choice_birds` | `art/stage_a/icon_choice_birds.png` | `32×32` | 1 | Visual delivery icon for Choice B (two sparrows + broken bread crust on parchment badge). |

*Note for PIXEL:* Also add `1px` subtle warm rim contrast on `smoke_puff_sheet.png` if smoke disappears on `#FFFFFF` light desktops.

---

## 6. English Copy Slots & Character Budgets for MUSE (`TA3-MUSE`)

**Rule:** **100% of player-facing text must be natural, concise English.** No untranslated Vietnamese strings in any scene, UI button, tray item, or ticket caption.

| Slot ID | Surface / Control | Max Chars | Canonical Draft / Required Text | Notes |
|---|---|---|---|---|
| `evt01_nell_intro` | Compact Setup / Bubble | 64 | `"I brought the oven. I seem to have forgotten the bakery."` | **Exact required quote** from Product Plan V2 §2. |
| `evt01_step_oven_hint` | Oven Slot Prompt | 40 | `"Place the oven left or right"` | Shown above Left/Right slot buttons. |
| `btn_place_oven_left` | Keyboard / Mouse Button | 20 | `"Place Oven (Left)"` | Mandatory keyboard-accessible oven action. |
| `btn_place_oven_right` | Keyboard / Mouse Button | 20 | `"Place Oven (Right)"` | Mandatory keyboard-accessible oven action. |
| `evt01_step_awning_hint` | Awning Prompt | 36 | `"Pick a bakery awning"` | Shown after oven is placed. |
| `btn_awning_cream` | Awning Choice A | 16 | `"Cream Awning"` | Swatch preview + label. |
| `btn_awning_red` | Awning Choice B | 16 | `"Red Awning"` | Swatch preview + label. |
| `pill_evt01_setup` | Station Pill (`0:00–1:30`) | 16 | `"Build Bakery"` | Fits `92×20` pill cleanly. |
| `pill_evt02_choice` | Station Pill (`1:30–2:30`) | 16 | `"Two Breakfasts"` | Opens visual Event 02 choice popover. |
| `pill_evt02_transit` | Optional Tooltip (`2:30–4:00`) | 24 | `"First run · Baking..."` | Hidden or subtle; no steal-focus. |
| `evt02_title` | Choice Popover Header | 28 | `"Two Breakfasts"` | Subtitle: `"Enough loaves for one stop first."` (38 chars). |
| `evt02_opt_dock_title` | Choice Card A Title | 22 | `"Dock Keeper"` | Sub: `"Hang a landing bell at the pier"` (34 chars). |
| `evt02_opt_birds_title` | Choice Card B Title | 22 | `"Feed the Birds"` | Sub: `"Share broken loaves with sparrows"` (36 chars). |
| `btn_send_first_run` | Confirm Departure Button | 22 | `"Send First Run (30s)"` | Changes state to `EVT02_TRIP_30S`. |
| `btn_move_tray_door` | Post-Return Toggle (`4:00+`) | 24 | `"Share Crumbs at Door"` | Moves loaf tray to doorway side for Pip. |
| `btn_swap_oven_side` | Post-Return Re-arrange | 22 | `"Move Oven Side"` | Lets player rearrange oven/counter freely. |
| `ticket_title` | Ticket Book Section | 24 | `"Ticket Book"` | Compact replay list in Controls window. |
| `ticket_evt01_caption` | Replay Entry 01 | 44 | `"01 · The Runaway Roll — Nell boards"` | Button: `"Replay"` (8 chars). |
| `ticket_evt02_caption` | Replay Entry 02 | 44 | `"02 · Two Breakfasts — Bell or Sparrows"` | Button: `"Replay"` (8 chars). |
| `tray_open` / `tray_hide` / `tray_through` / `tray_sound` / `tray_quit` | Windows System Tray | 24 | `"Open Controls"`, `"Hide Station"` / `"Show Station"`, `"Click-Through Mode"`, `"Sound: Off"` / `"Sound: On"`, `"Quit Game"` | Keep existing clean English tray items from `milestone-1`. |
| `controls_qa_fast` | QA Strip (Controls) | 26 | `"QA: Fast-Forward Trip (2s)"` | Visible in Stage A QA section of Controls. |

---

## 7. Focus, Input, Click-Through & Crash-Safe Rules

1. **Zero Focus Steal:**
   - The desktop strip window (`PipLayer` + root Window) keeps `no_focus = true`, `WS_EX_NOACTIVATE`, `WS_EX_TOOLWINDOW`.
   - Train departure, 30s arrival, baking loops, and crumb animations **NEVER** call `controls.show()`, `controls.grab_focus()`, or raise any modal window.
   - `Controls` window only opens when the user explicitly clicks the Mailbox, Action Pill, Carriage hotspot (during Setup), or Tray `Open Controls`.
2. **Zero Audio / Popup Interruption While Typing:**
   - Sound bus starts **Muted (`Sound: Off`)** by default or respects user's explicit toggle; never unmutes automatically.
   - If the user stops interacting mid-setup, the scene holds peacefully at the current step; the Mailbox flag + Pill icon retain the pending cue without flashing or beeping.
3. **Click-Through & Safe Buffer:**
   - Bottom `8px` (`y = 88..95`) is 100% transparent and 100% click-through.
   - Empty desktop sky/space around the station & train remains click-through (`>= 75%` of `400×96` canvas). Hitboxes cover only active interactive targets (Station/Mailbox, visible Action Pill, and Carriage interior/awning hotspots when in `EVT01` setup or `STAGE_A_POST_PLAY`).
4. **Power / Hidden / Display Recovery:**
   - When hidden via Tray or auto-hidden behind a fullscreen app, `SubViewport` sets `UPDATE_DISABLED` and stops rendering new frames (`0` redraw waste).
   - Unplugging a second monitor or toggling Windows DPI (`100% ↔ 150%`) re-clamps the station & Controls window cleanly onto the primary usable work area.
5. **Crash-Safe Atomic Save (`user://save_stage_a.json`):**
   - Write to `save_stage_a.json.tmp`, flush, and atomically rename to `save_stage_a.json`.
   - **Required persisted fields:**
     - `event_step`: `"EVT01_ARRIVAL" | "EVT01_PLACE_OVEN" | "EVT01_AWNING" | "EVT02_CHOICE" | "EVT02_IN_TRANSIT" | "STAGE_A_COMPLETE"`
     - `oven_slot`: `"none" | "left" | "right"`
     - `awning_color`: `"none" | "cream" | "red"`
     - `delivery_choice`: `"none" | "dock_keeper" | "birds"`
     - `tray_at_door`: `bool`
     - `trip_departed_unix_ms`: `int` (so closing & reopening during the 30s trip resumes remaining time accurately!)
     - `reward_claimed`: `bool` (idempotent guard: if killed right before/during arrival animation, reloading grants the Bell or Sparrows **exactly once**, never zero and never duplicated!)
     - `completed_events`: `["01", "02"]` (tracks Ticket Book replay eligibility).

---

## 8. Two Tester Save Presets & Reset Paths (`TA2-CIPHER` / `TA3-SENTINEL`)

To let SENTINEL and ATLAS test the full onboarding flow AND capture the two required side-by-side comparison screenshots without replaying manually every time:

| Preset ID | Purpose | State Values | Visual Verification Result |
|---|---|---|---|
| **`fresh` (`Fresh Start`)** | Test `0:00–5:00` first-time UX & 90s build gate | `event_step = "EVT01_ARRIVAL"`, `oven_slot = "none"`, `awning_color = "none"`, `delivery_choice = "none"`, `reward_claimed = false` | Uncoupled carriage, suitcase open, loaf rolling to Pip's tail block. |
| **`bell` (`Preset A: Dock Keeper`)** | Side-by-side Outcome Screenshot #1 | `event_step = "STAGE_A_COMPLETE"`, `oven_slot = "left"`, `awning_color = "red"`, `delivery_choice = "dock_keeper"`, `tray_at_door = false`, `reward_claimed = true`, `completed_events = ["01", "02"]` | Red awning, Oven Left, bright brass **Landing Bell** hanging on station eave (`x=96, y=28`). |
| **`birds` (`Preset B: Feed the Birds`)** | Side-by-side Outcome Screenshot #2 | `event_step = "STAGE_A_COMPLETE"`, `oven_slot = "right"`, `awning_color = "cream"`, `delivery_choice = "birds"`, `tray_at_door = true`, `reward_claimed = true`, `completed_events = ["01", "02"]` | Cream awning, Oven Right, **2 Sparrows** perched on carriage roof (`x=236, y=12..28`), Nell sharing crumbs with Pip at Left doorway. |

**Required Reset/Load Surfaces for QA:**
1. **Controls Window QA Bar:** Three one-click buttons (`Reset: Fresh Start`, `Load Preset A (Bell)`, `Load Preset B (Birds)`) + `QA: Fast-Forward Trip (2s)`.
2. **Command-Line Flags:** `--stage-a-preset=fresh|bell|birds` (useful for automated headless tests and reproducible screenshot scripts).
3. **JSON Fixture Files:** `tests/fixtures/preset_fresh.json`, `tests/fixtures/preset_bell.json`, `tests/fixtures/preset_birds.json`.

---

## 9. Stage A Verification Checklist (For SENTINEL & ATLAS)

- [ ] `400×96` light (`#FFFFFF`) and dark (`#1B1D24`) desktop readability verified at `100%` and `150%` DPI.
- [ ] Side-by-side comparison of `Preset A (Bell)` vs `Preset B (Birds)` is immediately distinguishable without reading text.
- [ ] Keyboard-only user can place oven (`Place Oven`), pick awning, pick delivery, and trigger Ticket replay.
- [ ] Typing in Notepad/VS Code stays uninterrupted when train departs, travels, or returns (`0` focus steals, `0` unrequested popups/sounds).
- [ ] Kill-process test immediately after `Place Oven` and immediately around `30s` trip arrival recovers cleanly with `0` duplicate rewards.
- [ ] Hidden mode & fullscreen auto-hide suspend `SubViewport` rendering (`UPDATE_DISABLED`).
- [ ] Unplugging secondary monitor restores station & Controls inside primary work area.
