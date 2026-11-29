# Pip's Desk Railway — Stage A Official English Copy Pack (`prototype/stage-a-v2`)

**Owner:** MUSE (Content & Narrative Designer)  
**Branch:** `prototype/stage-a-v2`  
**Scope:** Events `01 · The Runaway Roll` & `02 · Two Breakfasts`, Action Pill, Action Popover, Controls Window, System Tray Menu, Ticket Book, and QA Tester Tools.  
**Tone & Voice:** Warm, tactile, unhurried, storybook-cozy (`US$0.99` desktop toy). Zero internal dev jargon (no `"Stage A"`, `"M1/M2"`, or bracketed debug tags in player copy), zero untranslated Vietnamese strings.

---

## 1. Event `01 · The Runaway Roll`

| Slot ID | Surface / Control | Official English Copy | Chars | Budget / Fit | Tone & Usage Notes |
|---|---|---|---|---|---|
| `evt01_header` | Controls (`%State`) | `01 · The Runaway Roll` | 21 | 28 | Storybeat header during arrival, oven placement, and awning pick. |
| `evt01_nell_intro` | Controls (`%NellPrompt`) & Popover (`%PopBody` line 1) | `I brought the oven. I seem to have forgotten the bakery.` | 56 | 64 | **Canonical quote** from `product-plan-v2.md` §2; dryly charming, fits `360×152` popover cleanly. |
| `evt01_step_oven_hint` | Controls (`%NellPrompt`) & Popover (`%PopBody` line 2) | `Place the oven left or right` | 28 | 40 | Plain, inviting prompt above Left/Right oven buttons. |
| `pill_evt01_arrival` | Station Pill (`$Pill/Text`) | `Build Bakery` | 12 | 16 (`92×20`) | Direct action call on arrival; test-locked. |
| `pill_evt01_oven` | Station Pill (`$Pill/Text`) | `Place Oven` | 10 | 16 (`92×20`) | Short prompt while oven slots glow; test-locked. |
| `pill_evt01_awning` | Station Pill (`$Pill/Text`) | `Pick Awning` | 11 | 16 (`92×20`) | Short prompt for awning selection. |
| `pop_title_evt01_build` | Popover (`%PopTitle`) | `Build Bakery` | 12 | 24 | Header for `EVT01_ARRIVAL` and `EVT01_PLACE_OVEN`. |
| `pop_title_evt01_awning` | Popover (`%PopTitle`) | `Pick Awning` | 11 | 24 | Header for `EVT01_AWNING_AND_COUPLE`. |
| `pop_body_evt01_awning` | Popover (`%PopBody`) | `Pick a bakery awning to couple the carriage.` | 44 | 48 | Explains the immediate physical payoff (coupling) in warm prose. |
| `ctrl_hint_evt01_awning` | Controls (`%NellPrompt`) | `Pick a bakery awning` | 20 | 36 | Concise prompt in Controls above swatch buttons. |
| `btn_place_oven_left` | Controls & Popover | `Place Oven (Left)` | 17 | 20 | Keyboard/mouse action; tooltip: `Set the baker's oven on the doorway side` (40). |
| `btn_place_oven_right` | Controls & Popover | `Place Oven (Right)` | 18 | 20 | Keyboard/mouse action; tooltip: `Set the baker's oven on the engine side` (39). |
| `btn_awning_cream` | Controls & Popover | `Cream Awning` | 12 | 16 | Tooltip: `Mount the butter-cream awning and couple the carriage` (55). |
| `btn_awning_red` | Controls & Popover | `Red Awning` | 10 | 16 | Tooltip: `Mount the berry-red awning and couple the carriage` (52). |
| `swatch_cream` | Station Canvas (`AwningSwatches/Cream`) | `Cream` | 5 | 8 (`46×18`) | 9px crisp swatch label on desktop strip. |
| `swatch_red` | Station Canvas (`AwningSwatches/Red`) | `Red` | 3 | 8 (`46×18`) | 9px crisp swatch label on desktop strip. |

---

## 2. Event `02 · Two Breakfasts` & Post-Play (`Nell's Bakery`)

| Slot ID | Surface / Control | Official English Copy | Chars | Budget / Fit | Tone & Usage Notes |
|---|---|---|---|---|---|
| `evt02_header` | Controls (`%State`) | `02 · Two Breakfasts` | 19 | 28 | Storybeat header during delivery selection. |
| `pill_evt02_choice` | Station Pill (`$Pill/Text`) | `Two Breakfasts` | 14 | 16 (`92×20`) | Opens the choice popover; fits `92×20` cleanly. |
| `pop_title_evt02_choice` | Popover (`%PopTitle`) | `Two Breakfasts` | 14 | 28 | Choice modal title. |
| `evt02_subtitle` | Controls (`%ChoicePrompt`, `%NellPrompt`) & Popover (`%PopBody`) | `Enough loaves for one stop first.` | 33 | 38 | Sets up the trade-off gently without pressure. |
| `evt02_opt_dock_title` | Controls (`%BtnChoiceDock`) & Popover (`%PopChoiceDock`) | `Dock Keeper` | 11 | 22 | Controls selected state: `Selected: Dock Keeper` (21). Tooltip: `Hang a landing bell at the pier` (31). |
| `evt02_opt_birds_title` | Controls (`%BtnChoiceBirds`) & Popover (`%PopChoiceBirds`) | `Feed the Birds` | 14 | 22 | Controls selected state: `Selected: Feed the Birds` (24). Tooltip: `Share broken loaves with sparrows` (33). |
| `evt02_choice_sub` | Controls (`%ChoiceSub`) & Popover (`%PopChoiceSub`) | `Dock Keeper: Hang a landing bell · Birds: Share broken loaves` | 61 | 64 | Single-line/2-line visual consequence summary. |
| `btn_send_first_run` | Controls (`%BtnSendFirstRun`) | `Send First Run (30s)` / `Send First Run (2s)` | 20 / 19 | 22 | Shows `(2s)` when QA Fast-Forward is toggled on. Tooltip: `Dispatch the train for its first bakery run` (44). |
| `evt02_transit_header` | Controls (`%State`) & Popover (`%PopTitle`) | `First run · Baking...` / `First Run` | 21 / 9 | 24 | Calm transit status; zero popups or focus steals on arrival. |
| `evt02_transit_body` | Controls (`%NellPrompt`) & Popover (`%PopBody`) | `Nell is baking while Pip watches the line.` | 42 | 48 | Living-toy detail while train is out on the line. |
| `post_header_dock` | Controls (`%State`) | `Nell's Bakery · Landing Bell hung at the station` | 48 | 54 (`autowrap`) | Warm completion header (replaces dev-facing `"Stage A Complete"`). |
| `post_header_birds` | Controls (`%State`) | `Nell's Bakery · Two sparrows perched on the roof` | 48 | 54 (`autowrap`) | Warm completion header for the Birds outcome. |
| `post_nell_settled` | Controls (`%NellPrompt`) | `Pip and Nell are settled on the line.` | 37 | 48 | Natural prose (`and` instead of `+`). |
| `post_pop_title` | Popover (`%PopTitle`) | `Nell's Bakery` | 13 | 24 | Popover header after return. |
| `post_pop_body` | Popover (`%PopBody`) | `Move the loaf tray or rearrange the oven anytime.` | 49 | 56 | Invites relaxed rearranging. |
| `btn_tray_door` | Controls & Popover | `Share Crumbs at Door` / `Tray to Counter` | 20 / 15 | 24 | Toggles Nell serving crumbs to Pip vs counter prep. Tooltip: `Move the loaf tray to the doorway for Pip` (41). |
| `btn_swap_oven` | Controls & Popover | `Move Oven Side` | 14 | 22 | Swaps oven and prep table sides. Tooltip: `Switch the oven and counter sides` (34). |

---

## 3. Ticket Book (Non-Mutating Replay)

| Slot ID | Surface / Control | Official English Copy | Chars | Budget / Fit | Tone & Usage Notes |
|---|---|---|---|---|---|
| `ticket_title` | Controls (`TicketTitle`) | `Ticket Book` | 11 | 24 | Section heading in Controls. |
| `ticket_evt01_caption` | Controls (`Caption01`) | `01 · The Runaway Roll — Nell boards` | 35 | 44 | Replay entry 01. |
| `ticket_evt02_caption` | Controls (`Caption02`) | `02 · Two Breakfasts — Bell or Sparrows` | 38 | 44 | Replay entry 02. |
| `btn_replay` | Controls (`%BtnReplay01`, `%BtnReplay02`) | `Replay` | 6 | 8 | Tooltips: `Replay Nell's arrival and runaway loaf` (40) / `Replay the first trip return` (29). |

---

## 4. System Tray Menu & Desktop Controls

| Slot ID | Surface / Control | Official English Copy | Chars | Budget / Fit | Tone & Usage Notes |
|---|---|---|---|---|---|
| `app_title` | `Controls` Window, `ActionPopover` Window, `Tray` Tooltip | `Pip's Desk Railway - Controls` / `Pip's Desk Railway` | 29 / 18 | 36 | Clean title across tray and windows. |
| `tray_open` | Tray Item 0 | `Open Controls` | 13 | 24 | Opens the Controls window. |
| `tray_hide` | Tray Item 1 | `Hide Station` / `Show Station` | 12 | 24 | Toggles station visibility (`UPDATE_DISABLED` when hidden). |
| `tray_through` | Tray Item 2 (Checkable) | `Click-Through Mode` | 18 | 24 | Mirrors Controls mode toggle (`Click-Through Mode` / `Enable Station Clicks`). |
| `tray_sound` | Tray Item 3 | `Sound: Off` / `Sound: On` | 10 / 9 | 24 | Starts `Sound: Off` by default so typing is never interrupted. |
| `tray_sep` | Tray Item 4 | *(Separator)* | — | — | Visual divider before Quit. |
| `tray_quit` | Tray Item 5 | `Quit Game` | 9 | 24 | Cleanly exits application. |
| `ctrl_mode` | Controls (`%Mode`) | `Click-Through Mode` / `Enable Station Clicks` | 18 / 21 | 24 | Tooltip: `Let clicks pass through the station to your desktop` (51). |
| `ctrl_display` | Controls (`%Display`) | `Next Display` | 12 | 20 | Tooltip: `Move the station to another monitor` (37). |
| `ctrl_anchor` | Controls (`%Anchor`) | `Bottom Left` / `Bottom Center` / `Bottom Right` | 11–13 | 16 | Tooltip: `Choose where the station rests along the taskbar` (49). |

---

## 5. Legacy M1 Fallback & Tester / QA Tools

| Slot ID | Surface / Control | Official English Copy | Chars | Budget / Fit | Tone & Usage Notes |
|---|---|---|---|---|---|
| `m1_states` | Controls (`%State`, legacy M1 test mode only) | `A letter is waiting` / `On the mail run` / `A postcard has arrived!` / `Delivery complete` | 15–23 | 28 | Used only when `overlay_smoke.gd` drives legacy M1 state. |
| `m1_pills` | Station Pill (`$Pill/Text`, legacy M1 only) | `Open Mail` / `Read Postcard` | 9 / 13 | 16 | Verified by `overlay_smoke.gd`. |
| `qa_fast_trip` | Controls (`%QaFastTrip`) | `QA: Fast-Forward Trip (2s)` | 26 | 26 | QA toggle shortening the 30s first trip to 2s. |
| `qa_reset_fresh` | Controls (`%BtnResetFresh`) | `Reset: Fresh Start` | 18 | 22 | QA preset reset to `EVT01_ARRIVAL`. |
| `qa_preset_bell` | Controls (`%BtnPresetBell`) | `Load Preset A (Bell)` | 20 | 22 | QA preset for Dock Keeper screenshot. |
| `qa_preset_birds` | Controls (`%BtnPresetBirds`) | `Load Preset B (Birds)` | 21 | 22 | QA preset for Feed the Birds screenshot. |
