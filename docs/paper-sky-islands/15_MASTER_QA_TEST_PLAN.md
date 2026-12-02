# Master QA Test Plan — 150 design acceptance cases

> **V0.8 owner direction (2026-12-02):** Original pixel art, one continuous active region, click-to-move avatar, events and minimap fast travel supersede conflicting old camera, island display, art and interaction rules. See [Region Exploration Redesign](18_REGION_EXPLORATION_REDESIGN.md). Preserve existing IDs, narrative and economy unless explicitly revised. Paper-cut exports are retired; prior state retained in archive/paper-cut-v2-20261202.

Version 0.7 | English | NOT EXECUTED against game
This is the master design acceptance matrix, not automated tests, implementation or test evidence. Replaces the initial scattered A01–A30/COS01–COS20 lists as the master counting registry; those remain historical design examples, not extra cases. Includes 15 suites of 10 cases. P0 = blocking core correctness (all failures must be fixed before the applicable milestone); P1 = important quality/content (triage with owner, release-blocking if materially harmful). Gate = first milestone by which case must pass, rerun applicable regressions afterward. Priority applies by suite, can be escalated by QA. M1 three-island slice, M2 expanded economy, M3 full world, M4 commercial polish. Some M1 tests refer to expanded rules or features beyond initial slice (e.g. C02 W03 tutorial, higher upgrades, late storage): run the available subset at M1, defer gated steps to first implemented milestone without marking untested PASS. Explicit late chapter steps run at M2/M3 as appropriate; final matrix requires all 150 accounted for before commercial release. 
## Execution contract
Use clean disposable local test saves, deterministic fixtures or reproducible starting snapshots, known simulation timestamps, exact build/version, and before/after authoritative data. Do not modify real player saves. Each case has Given/When and Expected; actual result, status (NOT_RUN/PASS/FAIL/BLOCKED), tester, timestamp, build SHA, reproduction steps, evidence path, defect ID to be recorded during actual execution. All rows currently NOT_RUN. Numerical quantities reflect approved baseline unless V0.7 clarifies. Goal soft reserve remains proposed; not a mandatory tested v1 feature. No code or runtime run in this task. 
For P0 data integrity failures, stop and preserve save/evidence; never mask by reset. Assert local integer stock ≥0, on-hand + reserved incoming ≤ cap, reserved outgoing ≤ on-hand, no dual assignments, no duplicate grants, correct cargo conservation. For UI/art cases capture actual screenshots at target scale; concept art does not count as integration proof. For performance, establish measured target hardware and explicit budgets before claiming PASS; do not invent measured metrics. 
## Cases
### Suite 01 — First-time experience
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA001 | P0 | M1 | Fresh save | Launch with no prior save | W01 active, 30 Timber, 20 Provisions, 40 Coins, two residents, V01, six slots including dock/depot. |
| QA002 | P0 | M1 | First preferences | Set settlement name and Compact, restart | Name and band height persisted; no second starter grant. |
| QA003 | P0 | M1 | Cancel construction | Preview Garden then cancel | No stock, Coins, slot or job changes. |
| QA004 | P0 | M1 | Build and assign | Confirm Garden at W01; assign Pip | 4 Timber and 5 Coins deducted once; first output only after 30 sim seconds. |
| QA005 | P0 | M1 | First harvest | Run first Garden cycle and revisit tutorial | 3 Provisions added and 5 Coins tutorial reward once; no collection click. |
| QA006 | P0 | M1 | First expedition | Start W02 exploration with 5 Provisions and available V01/pilot | 5 deducted on departure; W02 revealed at 60s at base speed; ship returns Home. |
| QA007 | P0 | M1 | Landing grant | Reveal W02; repair using transferred 4 Timber; reload | Transfer and repair once; W02 active, 12 Timber salvage, one resident, 15 Coins once. |
| QA008 | P0 | M1 | First route | Build camp, produce enough for keep 4, create W02→W01 Timber route, deliver at least 8 cumulative | Actual unload updates MSQ002; source reserve preserved; no fabricated stock. |
| QA009 | P0 | M1 | Docklight gate | Deliver fewer than 8 Timber but stock enough to restore; then finish route objective | Restore unavailable before MSQ002; afterward consume 12 Timber + 5 Provisions and grant C02/engineer/25 Coins once. |
| QA010 | P0 | M1 | Tutorial completion | After C01, build Workshop and House, recruit second pilot, craft second V01, activate W03 and run Provisions route | Two routes can operate with assigned pilots and local producers; TUT012 closes; tutorial skip never removes world grants. |

### Suite 02 — Inventory & transactions
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA011 | P0 | M1 | Local not global | W01 lacks 2 Timber, another island owns 20; confirm W01 build | Reject with W01 deficit; no remote consumption. |
| QA012 | P0 | M1 | Insufficient Coins | Wallet 4, Garden price 5; confirm | Reject; no materials deducted. |
| QA013 | P0 | M1 | Stale preview | Preview ship cost; spend some required Timber elsewhere before confirm | Revalidate full basket; no partial material or wallet deduction. |
| QA014 | P0 | M1 | Production input reservation | Workshop starts with 3 Timber available; try to load same Timber | Hard-reserved 3 not available to cargo; completion consumes once. |
| QA015 | P0 | M1 | Output capacity reservation | Planks stock 99, Workshop produces 2 | Cycle cannot start; storage-full reason; no input consumed. |
| QA016 | P0 | M1 | Competing reservations | Two requests compete for 8 available Timber | Total outgoing reservations never exceed 8; no negative stock. |
| QA017 | P0 | M1 | Destination reservations | Destination has 96 Timber; two ships request 8 each | Aggregate inbound reservation ≤4; no capacity double allocation. |
| QA018 | P0 | M1 | Cancel before load | Reserve cargo then stop before handling begins | Both source/destination reservations released; cargo unchanged. |
| QA019 | P0 | M1 | Physical conservation | Transfer 8 units through load and unload | Source on-hand falls 8 at load; cargo holds 8 until unload; destination rises 8 once. |
| QA020 | P0 | M1 | Storage cap expansion | Build 3 Warehouses and 1 Cargo Annex at eligible island | Cap 300 per good; fourth Warehouse and second Annex rejected; no silent overflow. |

### Suite 03 — Production & building
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA021 | P0 | M1 | No worker | Build Garden but leave unassigned, advance 90s | Zero production; assignment reason visible. |
| QA022 | P0 | M1 | Recipe baseline | Workshop with 6 Timber and capacity, run 90s | Two cycles, 4 Planks, 6 Timber consumed, assuming uninterrupted work. |
| QA023 | P0 | M1 | Missing input | Workshop lacks Timber; add 3 later | No partial consumption while blocked; resumes with one valid cycle. |
| QA024 | P0 | M1 | Recipe switch | Switch from unfinished base to unlocked alternate | Release old input/output reservations; no unfinished output. |
| QA025 | P0 | M1 | Upgrade boundary | Upgrade Lumber Camp L1→L2 midcycle | Current cycle finishes at old duration; next 24s; cost once. |
| QA026 | P0 | M1 | Level 3 | After C04 complete, upgrade eligible L2 camp to L3 | 4 Tools+30 Coins; subsequent cycle 20s (ceil 30×.65). |
| QA027 | P0 | M1 | Invalid placement | Try B04 outside W02 or on occupied slot | Reject; clear gate/slot reason, no cost. |
| QA028 | P0 | M1 | Dismantle producer | Remove active producer with pending cycle | Cancel unfinished cycle; release worker and reservations; refund per active rule, no output. |
| QA029 | P0 | M1 | Move building | Move an eligible building to an empty slot on same island | No cost; station state and valid assignment preserved; no cross-island teleport. |
| QA030 | P0 | M1 | Storage removal guard | Warehouse removal would exceed reduced cap including inbound reservation | Reject until capacity safe; nothing discarded silently. |

### Suite 04 — Population & island expansion
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA031 | P0 | M1 | Assignment exclusivity | Assign one resident to Garden then request pilot job | Reject second simultaneous assignment; offer explicit reassignment. |
| QA032 | P0 | M1 | Local workforce | Assign W02 resident to W01 Workshop remotely | Reject unless resident relocated with valid housing. |
| QA033 | P0 | M1 | Reassign busy worker | Request reassignment midcycle | Finish current cycle or explicitly cancel with reservation release; one job only. |
| QA034 | P0 | M1 | House recruitment | Build first W01 House | 6 Timber+10 Coins, capacity +1, one resident; no duplicate grant on reload. |
| QA035 | P0 | M1 | Demolish occupied housing | Remove House with no spare housing | Reject; require valid relocation/vacancy. |
| QA036 | P0 | M1 | Relocation | Move idle resident to another active island with spare capacity | Source population decreases one; destination increases one; no goods transfer. |
| QA037 | P0 | M1 | Busy pilot relocation | Attempt to move pilot during cargo trip | Reject until pilot released. |
| QA038 | P0 | M1 | Paid expansion | At full slots, buy first then second land expansion | First 8 Timber+10 Coins, second 12 Timber+15 Coins; slot counts increase as specified. |
| QA039 | P0 | M1 | Expansion cap | Island at one slot below max; expand then restore landmark | Add only one slot; no exceed cap; restoration reward/story still grants once. |
| QA040 | P0 | M1 | Named NPC visit | Open dialogue with not-recruited story NPC | Dialogue available after gate; no phantom worker or housing change. |

### Suite 05 — Routes & docks
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA041 | P0 | M1 | Route creation | Choose available V01, source W02, destination W01, Timber, keep 4, min 1 | One pilot and one ship reserved; preview valid; route starts. |
| QA042 | P0 | M1 | Invalid route | Choose same island or concealed destination | Reject; no pilot/ship reservation or stock changes. |
| QA043 | P0 | M1 | Minimum batch | V01 capacity 8; set min 9 | Reject; valid range 1–8. |
| QA044 | P0 | M1 | Source keep | Source 4 available with keep 4 | No dispatch; add 4, then dispatch up to 4 if min allows. |
| QA045 | P0 | M1 | Temporary landing pad | Deliver construction goods to revealed inactive island | Inbound delivery accepted; cannot create outgoing route from inactive pad. |
| QA046 | P0 | M1 | Adjacent timing | Unupgraded V01 with full adjacent load, no queue | 15+15+5+5=40s round trip after positioned; max 12 units/min. |
| QA047 | P0 | M1 | Dock contention | Two ships enqueue load at same dock | FIFO, no overlapping handling; later ship waits without losing reservation. |
| QA048 | P0 | M1 | Stop loaded ship | Stop after atomic load | Deliver original cargo once, return empty, release pilot; no cancellation of loaded goods. |
| QA049 | P0 | M1 | Edit in flight | Change destination/cargo after loading | Old shipment delivered to original destination; new settings apply next trip. |
| QA050 | P0 | M1 | One-way delivery | Deliver Once, then complete return | One round trip, no looping; ship and pilot free, stock credited once. |

### Suite 06 — Fleet & passenger systems
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA051 | P0 | M2 | Starter protection | Attempt to dismantle starter V01 | Reject, no refund or lost starter. |
| QA052 | P0 | M2 | Craft cost | After C01, build second V01 with sufficient local stock | 6 Timber+4 Planks+10 Coins deducted; docked Home; no pilot consumed yet. |
| QA053 | P0 | M2 | Fleet cap | Craft when cap reached before C07 | Reject without charge; correct limit 12. |
| QA054 | P0 | M2 | Fleet cap transitions | Finish C06, then C12 | Caps 16 at C07 and 20 after finale; prior ships retained. |
| QA055 | P0 | M2 | Reposition | Free ship at other dock starts route elsewhere | Travel to source consumes no materials; time follows distance/speed. |
| QA056 | P0 | M2 | Ferry unlock | Start C07, activate W12 and construct terminal/ticket office | V10/V11 craftable before MSQ021; boarding permission at W01 after MSQ019. |
| QA057 | P0 | M2 | Passenger ticket cost | Start guaranteed W01→W12 request with 2 origin tickets and V11 | Reserve ship/pilot; consume 2 tickets at boarding; passengers arrive once; 18 Coins via quest. |
| QA058 | P0 | M2 | Insufficient tickets | Tickets only at W12 for W01-origin journey | Reject at origin; offer transport or production solution. |
| QA059 | P0 | M2 | Passenger exclusivity | Attempt cargo route on active passenger ship | Reject until job returns and releases pilot. |
| QA060 | P0 | M2 | Advanced craft test | C10, craft V15 or V16 and complete its freight trip | MSQ029 ship/delivery clauses met only after actual advanced ship delivery; no random reward. |

### Suite 07 — Campaign C02–C07
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA061 | P0 | M2 | W04 gate | Reveal attempt before MSQ004; then complete it | Locked first; W04 selectable after MSQ004, materials delivered to pad. |
| QA062 | P0 | M2 | Windmill Beacon | MSQ005 complete, W04 holds 8 Planks+10 Provisions | MSQ006 consumes once, C03 opens, V02 available; Home precursor not extra gate. |
| QA063 | P0 | M2 | Prism route | At C03, activate W05 and W07 before W06 | Both valid; W06 locked; Quarry/Stone Pit and Refinery obtainable. |
| QA064 | P0 | M2 | Prism Lens | Produce 6 refined crystal; deliver lens materials W05 | MSQ008/009 complete; 8 Planks+8 Raw Crystal+4 Stone consumed; C04. |
| QA065 | P0 | M2 | Copper chain | Activate W06/W08; mine Ore, make 6 Ingots, 4 Tools and 4 Gears | Objectives count finished cycles; no requirement for later materials. |
| QA066 | P0 | M2 | Harmony Engine | At W08 stock 10 Planks+6 Ingots+4 Gears, prerequisites met | Consume once; C05 and V04 unlock. |
| QA067 | P0 | M2 | Mistwater chain | Activate W09/W10; produce Water and Petals; deliver Herbs from W02 to W09 | Local production at W09 alone cannot satisfy cross-island herb delivery. |
| QA068 | P0 | M2 | Rainheart | MSQ014 complete; W09 stock exact 10 Planks+10 Stone+12 Water | Restore once; C06 and Cloudreef available. |
| QA069 | P0 | M2 | Sanctuary | Produce Nesting Fiber, deliver Nectar, restore W11 with specified materials | CR001 guaranteed once; C07 without waiting for random event. |
| QA070 | P0 | M2 | Market Gate | After guaranteed passenger arrival, restore W12 using 8 Cloth+6 Tea+4 Ceramics | C08 available; duplicate claim rejected; no Market Hall purchase dependency. |

### Suite 08 — Campaign C08–C12
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA071 | P0 | M3 | Starpetal | Activate W13/W14; build B18; produce 3 Star Chart and 3 Relic Fragments | MSQ022/023 complete; repeatable P016/P039 available before landmark. |
| QA072 | P0 | M3 | Observatory | At W13, pay 8 Tools+8 Refined Crystal+3 Star Chart | C09 unlocks; no unique journal key consumed. |
| QA073 | P0 | M3 | Frost and archive | Activate W15/W16; produce 4 Glass and 2 Archive Ink | MSQ025 advances from baseline recipes; no later island dependency. |
| QA074 | P0 | M3 | Three pages | Craft 3 Archive Record, inspect each page, replay all three | KEY009–KEY011 once; physical records remain until explicit restoration. |
| QA075 | P0 | M3 | Echo Archive | Restore W16 using 6 Glass+4 Archive Ink+3 Archive Record | C10 unlock and 100 Coins once. |
| QA076 | P0 | M3 | Advanced supply | Activate W17/W18 and produce Reinforced Cloth, Coil and Core | All ingredients available from unlocked islands; no circular launch-spire gate. |
| QA077 | P0 | M3 | Launch Spire | MSQ029 satisfied; W18 stock 6 Reinforced Cloth+4 Hull Panels+2 Aether Core | Consume once; C11 unlock. |
| QA078 | P0 | M3 | Community commission | W19 active, deliver specified four-region goods and produce 4 Bouquet; claim | Consume all commission goods once; 50 Coins; fresh Bouquet required for restoration. |
| QA079 | P0 | M3 | Harmony Circle | W19 stock 4 Bouquet+4 Ceramics+2 Harmony Emblem after commission | Restore once; C12 and W20 expedition available. |
| QA080 | P0 | M3 | Sky Loom | Activate W20, complete MSQ035 deliveries, restore with 4 each Shuttle/Core/Record/Emblem +8 Refined Crystal | Consume once at restore; finale, 150 Coins, title, V06 blueprint, sandbox; all islands/routes retained. |

### Suite 09 — Quests, contracts & recovery
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA081 | P0 | M2 | Exact objective type | Produce item locally for quest requiring delivery from another island | Production counter changes, delivery quest does not. |
| QA082 | P0 | M2 | Cumulative progress | Deliver 3 then 5 toward 8-unit objective; spend stock after arrival | Cumulative objective remains 8; local restore still checks available stock. |
| QA083 | P0 | M2 | Retroactive durable state | Build Workshop before optional quest inspection | Durable building requirement recognized; no repeated build needed. |
| QA084 | P0 | M2 | Unlock progress | Produce items before an optional cumulative production quest unlock | Only eligible post-unlock output counted unless catalog explicitly durable. |
| QA085 | P0 | M2 | Claim idempotency | Complete then claim same quest twice/reload | One reward only; completed state persists. |
| QA086 | P0 | M2 | Quest later/dismiss | Hide optional quest indefinitely | No loss, expiration or chapter block; journal accessible. |
| QA087 | P0 | M2 | Renewable contract | Complete CT001 with 5 Provisions, 10 available | Consume 5, add 8 Coins; cooldown 60 sim seconds, next claim rejected until ready. |
| QA088 | P0 | M2 | Contract reserve | Enable auto CT001 with keep 10, stock 14 | No auto completion; at 15 available, consume 5 leaving ≥10. |
| QA089 | P0 | M2 | Poor wallet recovery | Spend discretionary Coins, keep Garden active, complete CT001 repeatedly | Wallet can recover; no random merchant required. |
| QA090 | P0 | M2 | Emergency recovery | No basic production possible, no spendable contract stock/refund or reassignment path | Only documented rescue grant; recheck predicates, cannot farm when production restored. |

### Suite 10 — Events, exploration & dialogue
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA091 | P1 | M3 | Event eligibility | Activate W05 but not W16; check scheduler candidates | No W16 events; locked source/item conditions respected. |
| QA092 | P1 | M3 | Event pacing | Run focused simulation with many eligible templates | At most one new opportunity per 10 sim minutes, max three pending. |
| QA093 | P1 | M3 | No offline events | Leave game closed 8h with two pending events | Two persist; no new ambient event generated while away. |
| QA094 | P1 | M3 | Dismiss event | Dismiss EV021 | No material consumption/reward, no progression penalty. |
| QA095 | P1 | M3 | Paid event | Accept EV021 with 6 Timber at W01, repeat interaction | Consume 6, pay 12 Coins once per valid instance; cooldown applies. |
| QA096 | P1 | M3 | Weather effect | Choose EV013 when route has persistent speed perk | No stacking beyond allowed bonus; never damages stock or route. |
| QA097 | P1 | M3 | Survey completion | Start deterministic EXP001, close before completion, resume within cap | Chosen reward once; ship Home, pilot released, no reroll. |
| QA098 | P1 | M3 | Creature survey | Choose undiscovered creature on activated habitat; pay 6 Provisions | Next eligible CR entry unlocks once; no worker or production bonus. |
| QA099 | P1 | M3 | Quest dialogue replay | Complete quest, replay opening/completion in journal | No reward, task, housing or route changes; seen flags separate. |
| QA100 | P1 | M3 | Resident exchange | Eligible cross-island CHAT with assigned workers; quiet/unfocused | Only allowed journal/optional bubble; no worker teleport, no unsolicited desktop interruption. |

### Suite 11 — Cosmetic ownership & placement
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA101 | P1 | M3 | Duplicate purchase | Buy eligible DEC001-equivalent shop item twice | First charge once; second no charge, one ownership flag. |
| QA102 | P1 | M3 | Locked shop | Try W20-gated decoration while W20 inactive | Reject; show island requirement, no charge. |
| QA103 | P1 | M3 | Anchor capacity | Fill all cosmetic anchors; try another placement | Reject; functional slots unaffected. |
| QA104 | P1 | M3 | Duplicate same island | Place same owned decor twice on W01 then once on W02 | Second W01 rejected; W02 allowed if anchor free. |
| QA105 | P1 | M3 | Move and reload | Move/remove decoration, save and reopen | Exact placement state and permanent ownership retained. |
| QA106 | P1 | M3 | Alternate reward | Own COL001 via EXP001, later complete EV001 | No second collectible; valid event reward rules still apply. |
| QA107 | P1 | M3 | Fallback reward | Buy missing EV-only DEC in Memories Shop after finale, then earn event | No duplicate cosmetic or invented Coin conversion. |
| QA108 | P1 | M3 | Incompatible skin | Try V15-only SK004 on V01 | Reject; preview remains available. |
| QA109 | P1 | M3 | Skin mid-flight | Select compatible skin during OUTBOUND | Queue until docked; cargo, route time and ship stats unchanged. |
| QA110 | P1 | M3 | Default livery | Revert equipped SK to default | Free; SK ownership retained; default not counted among 60. |

### Suite 12 — Collection & achievements
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA111 | P1 | M3 | Memory Survey | After C12, choose missing EV-only COL, close during expedition | Exact selected entry once on resume; consumes 4 Provisions at departure. |
| QA112 | P1 | M3 | Journal count | Save owns 12 KEY + 68 COL and 40 CR | Story/travel 80/80, creature 40/40 separate; no double count. |
| QA113 | P1 | M3 | Opening skipped | Skip cinematic on new game | KEY001 granted once. |
| QA114 | P1 | M3 | Finale replay | Replay SC012 after MSQ036 | No new Coins, KEY012 or title; sandbox unchanged. |
| QA115 | P1 | M3 | Permanent versus cargo | Try to sell KEY or COL, load onto ship | Not selectable as stackable goods; unchanged ownership. |
| QA116 | P1 | M3 | Collector threshold | Own 10 unique KEY+COL, END007 eligible | Complete once; CR and DEC do not count. |
| QA117 | P1 | M3 | Gallery | Display six owned postcards in B76, change selection | No removal from journal and no extra collectible. |
| QA118 | P1 | M3 | Seasonal scarf | Resolve EV099 with valid cost | DEC122 ownership once; no character equipment mechanic. |
| QA119 | P1 | M3 | Deterministic completion | After C12 without further random events | All event-exclusive cosmetics/collections have explicit fallback; creature survey path remains. |
| QA120 | P1 | M3 | Achievement tracking | At 999 valid cargo unloads, one fails then one succeeds offline | Failed unload ignored; 1000th grants ACH once, reload/replay no duplicate. |

### Suite 13 — Save, offline & determinism
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA121 | P0 | M1 | Mid-load save | Save with source/destination reservation and load remaining | Reload restores exact pending operation; no refund/duplication. |
| QA122 | P0 | M1 | Mid-unload save | Save after arrival before unload completion | Reload credits cargo exactly once and releases inbound reservation. |
| QA123 | P0 | M1 | Mid-recipe save | Save halfway through Workshop cycle | Same remaining time and reserved inputs; output once. |
| QA124 | P0 | M1 | Queued dock save | Save two waiting ships and one active handler | Queue order and remaining handling restored deterministically. |
| QA125 | P0 | M1 | Offline limit | Close running game for 12h, reopen | At most 8h credited once, then reconciled timestamp persisted. |
| QA126 | P0 | M1 | Paused offline | Close paused game for 8h | Zero sim advancement; stock and timers unchanged. |
| QA127 | P0 | M1 | Clock rollback | Load with earlier UTC than saved timestamp | Zero negative advancement; no reversal or repeated credit. |
| QA128 | P0 | M1 | Repeated reopen | Reopen twice immediately after offline reconciliation | Elapsed interval applied once; no duplicate summary payout. |
| QA129 | P0 | M1 | Corrupt save | Latest invalid, backup valid; load | Backup recovered with accurate message; preserve existing files if no valid backup. |
| QA130 | P0 | M1 | FPS independence | Same initial snapshot and timed commands, 30/60/144 FPS | Identical authoritative inventory, reservations, job progress and quest flags at same sim time. |

### Suite 14 — Desktop, UI & accessibility
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA131 | P0 | M4 | Work-area placement | Taskbar bottom/side/top, change work area | Band inside usable area, taskbar not replaced or covered. |
| QA132 | P0 | M4 | DPI and monitor | Move between displays at 100/125/150%, change resolution | Controls reachable, no clipping, world scale policy maintained. |
| QA133 | P0 | M4 | Three band heights | Switch 140/220/320 logical px | World remains readable, correct relative scale; no accidental simulation reset. |
| QA134 | P0 | M4 | Click-through | Enable while another app focused, restore via tray or shortcut | Game does not intercept clicks; recovery control reachable. |
| QA135 | P0 | M4 | Topmost/fullscreen | Enable topmost then enter other app fullscreen | Visual hiding follows setting; simulation continues unless paused. |
| QA136 | P0 | M4 | Keyboard and focus | Navigate drawer, press Escape, return to work app | Visible focus, close drawer, no background keystroke capture. |
| QA137 | P0 | M4 | Status clarity | Trigger missing stock, full storage and no pilot | Exact English cause plus icon/text, not color alone; no unfilled placeholders. |
| QA138 | P0 | M4 | Quiet mode | Run deliveries and optional events while unfocused | No unsolicited dialog or system toast; journal state updates. |
| QA139 | P0 | M4 | Reduced motion and mute | Toggle while route and restoration active | Motion/audio reduced, simulation and rewards identical. |
| QA140 | P0 | M4 | Reset confirmation | Open reset, cancel; then intentionally confirm two steps | Cancel unchanged; reset only after confirmation, backup handling documented and no silent destructive action. |

### Suite 15 — Art, integration & release gates
| ID | Priority | Gate | Case | Given / When | Expected result |
|---|---|---|---|---|---|
| QA141 | P1 | M4 | P0 style proof | Review actual P0 composition on light/dark desktops in 3 band heights | Common palette and side view, readable Pip/dock/cargo, transparency and actual evidence recorded. |
| QA142 | P1 | M4 | Sprite alpha/pivot | Load approved native pixel NPC and building PNGs, inspect bounds | Correct canvas/pivot, no halo, stable foot baseline; layer source retained. |
| QA143 | P1 | M4 | Island seams | Expand W01 by two slots in integrated scene | Land modules tile without seam, existing anchors unchanged. |
| QA144 | P1 | M4 | Skin masks | Apply compatible approved skin to ship at dock | Only permitted surfaces change; geometry, sockets and cargo unchanged. |
| QA145 | P1 | M4 | Animation state | Block Workshop mid-operation; resume once inputs available | No fake production animation while blocked; shared job prop correctly attached. |
| QA146 | P1 | M4 | Mirror and sockets | View resident and airship left/right, load cargo | Correct facing, no disconnected limbs, socket drift or text reversal. |
| QA147 | P1 | M4 | Asset rights | Audit every integrated source/export and provenance record | Known license/commercial usage evidence and hash; unclear rights block release. |
| QA148 | P1 | M4 | Content integrity | Validate 20 W,80 B,48 R,90 P,150 quest,100 EV,40 NPC,40 CR,16 V,200 DEC,60 SK,80 journal,75 ACH | Unique canonical IDs and resolved references, no missing required localization; failures recorded. |
| QA149 | P1 | M4 | Performance baseline | Run developed multi-island world 8h with background desktop use | Record CPU/GPU/RAM, save size, idle responsiveness and growth; no freeze or unbounded queues; numerical budgets require engineering approval. |
| QA150 | P1 | M4 | Commercial handoff | Review M1–M4 evidence, fresh-install campaign, package and rights checklist | No unresolved P0; P1 triaged, actual QA evidence retained; Microsoft Store policy/package verification by release team, no store-ready claim from design alone. |
## Exit criteria
- M1: all applicable core tutorial, local economy, worker, route, save and desktop cases pass in actual prototype; remaining gated cases explicitly NOT_RUN/BLOCKED. Validate first-route user comprehension.
- M2: baseline economics and passenger system actual tests, concurrency and recovery, C02–C07 completion verified.
- M3: all 12 chapters actual deterministic run and human playtest; optional content, permanent grants and endgame tested.
- M4: all 150 cases accounted for, zero unresolved P0, P1 accepted only with written owner sign-off, no unresolved licensing/privacy/save-loss problems, P0 art proof approved and runtime evidence. Store packaging/release policies separately verified. 
Actual test counts: 150 specified, 0 executed against game, 0 claimed passed. Static content checks and simplified ledger in 05B are separate evidence.

## V0.8 supplemental acceptance (NOT_RUN, outside original 150)
- EX01 click reachable ground, valid path and camera follow; EX02 blocked terrain rejects or resolves reachable adjacent tile; EX03 event arrival and interaction, no duplicate reward; EX04 first journey unlock and destination anchor; EX05 production continues while avatar idle or in another region; EX06 desktop 144/192/320, DPI and focus; EX07 save/load mid-walk and interaction; EX08 minimap selects unlocked region and fast travel places avatar at discovered arrival anchor without moving inventory, workers or freight; EX09 locked region cannot fast travel; EX10 retarget/cancel, modal and save-state recovery; EX11 minimap/settings collapse, keyboard access, no focus theft. All pending actual implementation and QA.
