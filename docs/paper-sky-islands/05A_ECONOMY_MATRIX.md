# Expanded Economy & Progression Matrix
Version 0.3 | English design | Proposed balance values, not playtested
This document complements 03_BUILDING_CATALOG.md, 05_PRODUCTION_RECIPES.md and 07A_QUEST_CATALOG.md. Expanded W IDs are canonical only for expanded campaign; vertical slice still uses original baseline. All R quantities are local integers; Coins global. No real-money transactions, fuel or upkeep. Core rules in 01_CORE_GAMEPLAY.md remain unless explicitly superseded below.

## 1. Island activation and population
Exploration costs paid at W01 departure. Activation costs paid at temporary pad on target island; temporary pad has capacity 100/resource, allows unloading before activation. No other construction allowed until active. Revealing W02 grants one-time transfer of 4 Timber from Home to its temporary pad (if insufficient, tutorial rescue grant covers difference); activation then consumes 4 Timber. All other island repairs require physical shipments or one-way deliveries. Activation installs Dock and Depot, grants listed salvage and residents, +15 Coins once except W01. Slots include the two core structures. Housing capacity initially equals starting residents. Resident grant is deterministic, no event dependency. All listed base exploration seconds adjusted by ship speed.
| ID | English island | Gate | Exploration cost / time | Local landing activation | Initial slots | Initial residents | Initial salvage |
|---|---|---|---|---|---:|---:|---|
| W01 | Cloudhaven | C01 | initial | initial | 6 | 2 | 30 R01 + 20 R02; 40C wallet |
| W02 | Whisperwood | C01 | 5 R02 / 60s | 4 R01 | 5 | 1 | 12 R01 |
| W03 | Amberfields | C02 (2 Scout Balloons) | 6 R02 / 120s | 6 R01 | 6 | 2 | 8 R01 |
| W04 | Windmill Reach | MSQ004 complete | 7 R02 / 150s | 8 R01 + 4 R03 | 6 | 2 | 8 R01 |
| W05 | Prismreach | C03 | 8 R02 / 180s | 8 R01 + 4 R03 | 6 | 2 | 8 R01 |
| W06 | Copperwind | C04 | 10 R02 / 240s | 10 R01 + 6 R03 | 6 | 2 | 8 R01 |
| W07 | Slatefall | C03 | 8 R02 / 180s | 8 R01 + 4 R03 | 6 | 2 | 8 R01 |
| W08 | Gearhaven | C04 | 10 R02 / 240s | 10 R01 + 6 R03 + 4 R08 | 7 | 2 | 8 R01 |
| W09 | Mistwater | C05 | 12 R02 / 300s | 12 R01 + 8 R03 | 7 | 2 | 8 R01 |
| W10 | Lotus Drift | C05 | 12 R02 / 300s | 10 R01 + 6 R03 + 4 R08 | 7 | 2 | 8 R01 |
| W11 | Cloudreef | C06 | 12 R02 / 300s | 12 R01 + 6 R03 + 4 R05 | 6 | 2 | 8 R01 |
| W12 | Lantern Bay | C07 | 14 R02 / 360s | 12 R01 + 8 R03 + 4 R27 | 7 | 2 | 8 R01 |
| W13 | Starpetal | C08 | 14 R02 / 360s | 14 R01 + 10 R03 + 4 R11 | 7 | 2 | 8 R01 |
| W14 | Moonveil | C08 | 14 R02 / 360s | 12 R01 + 8 R03 + 4 R07 | 6 | 2 | 8 R01 |
| W15 | Frostbell | C09 | 16 R02 / 420s | 14 R01 + 10 R03 + 4 R08 | 7 | 2 | 8 R01 |
| W16 | Echo Ruins | C09 | 16 R02 / 420s | 14 R01 + 10 R03 + 4 R07 | 7 | 2 | 8 R01 |
| W17 | Silkspire | C10 | 16 R02 / 420s | 14 R01 + 10 R03 + 6 R05 | 7 | 2 | 8 R01 |
| W18 | Aether Forge | C10 | 18 R02 / 480s | 16 R01 + 12 R03 + 6 R11 | 8 | 2 | 8 R01 |
| W19 | Harmony Gardens | C11 | 18 R02 / 480s | 16 R01 + 12 R03 + 6 R28 | 8 | 2 | 8 R01 |
| W20 | Atlas Crown | C12 | 20 R02 / 540s | 18 R01 + 14 R03 + 6 R11 | 8 | 2 | 8 R01 |
No new input material is needed to activate the island that first produces that material. W07 Slatefall unlocks with W05 before W06; numeric W order is not a gate. Map layout positions (W01…W20) fixed by region; adjacent index travel = 15 seconds base, travel = ceil(15 × abs(index difference) / speed). This is an initial deterministic distance rule, not geographical scale. Landing pad load/unload handling 5s until active; unlimited queued requests but one handling operation. Temporary pad cannot be a cargo source; player may use emergency return action for excess materials after activation only.

### Slot expansion and recruitment
First major landmark restoration on each island adds 2 functional slots exactly once (W01 Docklight also grants engineer, expands base housing by one). All 20 island main or specified optional landmark slots defined in quest catalog. No duplicate grants if guide and quest reference same restoration. Paid expansion available from island activation: expand +2 slots, first expansion cost 8 local Timber + 10 Coins; each subsequent expansion increases Timber cost by 4 and Coins by 5, max 24 total slots at W01, max 16 elsewhere. If max minus current slots is 1, final expansion gives one slot at same displayed price. No new land asset required: stretch/reveal pre-authored island shelf module and preserve existing anchor order. Housing can be built on extra slots. House +1, Community Cottage +2, Guesthouse +3; free recruitment fills vacancy on first build, then free Recruit action if vacancy after relocation. Named NPC visitor does not occupy job slot. No firing/death or unlimited duplicate recruits. Demolition blocked if population exceeds reduced capacity. Relocation free for unassigned resident if spare housing at destination. W01 max 24 slots gives sufficient room for many pilots; fleet cap is 12 before C07, 16 C07–C12, 20 after finale, all unique vehicles are optional. No mandatory quest requires owning all 16 simultaneously.

## 2. Ship crafting
Build at W01 Balloon Yard, local materials and global Coins. The starter V01 is free; other copies pay listed cost. Craft immediately at dock, no pilot until assigned. V01 craft unlocked at C01 completion. 'Cxx' means chapter started, 'complete' means completed. Align V07–V16 timing with creature/airship catalog; V01 starter special case, V02–V06 require completion of listed chapters as original baseline. Additional types optional; fleet remains usable if not upgraded.
| ID | English name | Unlock | Local craft cost + Coins |
|---|---|---|---|
| V01 | Scout Balloon | C01 complete | 6 R01 + 4 R03 + 10C |
| V02 | Cargo Balloon | C02 complete | 10 R03 + 4 R05 + 25C |
| V03 | Swift Glider | C03 complete | 8 R03 + 4 R07 + 30C |
| V04 | Merchant Airship | C04 complete | 12 R03 + 6 R05 + 6 R10 + 50C |
| V05 | Cloud Surveyor | C05 complete | 8 R03 + 6 R11 + 4 R07 + 60C |
| V06 | Skykeeper Flagship | C12 complete | 16 R03 + 8 R05 + 8 R11 + 8 R07 + 100C |
| V07 | Garden Hopper | C02 | 8 R01 + 4 R05 + 20C |
| V08 | Ridge Skipper | C03 | 6 R03 + 2 R05 + 20C |
| V09 | Stone Hauler | C04 | 10 R03 + 6 R08 + 4 R10 + 35C |
| V10 | Harbor Ferry | C07 | 10 R03 + 6 R05 + 4 R10 + 40C |
| V11 | Lantern Shuttle | C07 | 8 R03 + 4 R05 + 2 R10 + 30C |
| V12 | Habitat Tender | C06 | 8 R03 + 4 R05 + 4 R36 + 35C |
| V13 | Night Cartographer | C08 | 10 R03 + 4 R07 + 2 R38 + 45C |
| V14 | Frost Explorer | C09 | 10 R03 + 4 R29 + 4 R07 + 45C |
| V15 | Silk Courier | C10 | 12 R33 + 6 R42 + 2 R43 + 60C |
| V16 | Aether Ark | C10 | 12 R33 + 6 R42 + 2 R44 + 80C |
Passenger: mandatory C07 job needs V10 or V11, craft available from C07 start independent of MSQ021. Ticket Office can be built at W12 or W01. W01 has built-in boarding permission after MSQ019; W12 needs B59 Ferry Terminal. Each job reserves one ship/pilot, 2 local origin Tickets for two passengers; consume at boarding. Use normal one-way travel and 5s dock handling; return empty, pilot released. No passenger injury, deadline, fuel or perishable resource. Tickets can move as cargo before boarding. Optional requests from journal always available if unlocked and not completed. Do not require Ferry Terminal at all optional origins: built-in active Dock boards after C07 if a guaranteed quest requests it. V10 four seats, V11 two; two-passenger jobs fit either. Other passenger/utility variants remain cargo capable; V10/V11 only passenger classes for this draft. Advanced utility ship in MSQ029 means V15 or V16 (player choice, deterministic crafting); no random reward.
Ship dismantle only while idle and no cargo, after confirmation; refund floor(50%) local craft goods at W01 and wallet fee, reject overflow unless explicit discard; starter cannot be dismantled. Reposition free. Retain one available ship by stopping routes after delivery, no stranded fleet state.

## 3. Route throughput / balance
Basic adjacent Scout: 8 cargo / (15+15+5+5 seconds) ×60 = 12/min maximum. W02 Lumber Camp 8/min at L1; Workshop consumes 4/min. Source keep 4 means buffer, not recurring fee. Expected surplus ~4/min without other sinks. A two-index trip with Scout max 8/(30+30+10)×60 = 6.86/min; cargo capacity and ship speed matter on longer routes.
Example C02 Fiber Farm 4/min → Loom uses 3/min, produces 2/min. One Scout can carry 6 Cloth in one trip to W04; 8 Planks and 10 Provisions can be sent in several deliveries. Local depot default 100 per item allows all main quest material amounts. Example C04 Foundry consumes 2.4 Ore/min, Ore Mine 3/min; Foundry outputs 1.6 Ingots/min. Toolsmith uses 1.33 Ingots/min plus Planks, Gear Workshop consumes 2.4 Ingots/min. If both run continuously, add more mining and foundries or schedule batches, not pretend one station supplies everything. B19 Warehouse +50/resource each, max 3; B63 Cargo Annex +50 once; cap 300/item. Reserved incoming counts against free capacity. Overflow never silently discarded. If source cannot dispatch due to keep threshold, UI offers reduce keep / move stock / wait; stop/edit finishes loaded delivery. No batch sizing larger than vehicle or destination free capacity.
Offline cap 8 hours; production and transport run same deterministic state transitions as open mode, no new event or quest auto-claim except explicitly enabled contract. Simulation pauses when player paused. All costs and outputs remain whole units. Round duration up; rate display can be decimal.

## 4. Repeatable contracts (24 templates)
Unlock requires gate and all input sources unlocked. Global wallet payout, goods consumed at named island. W01 board grants first three starter offers in tutorial order; thereafter show up to three unlocked offers in rotating view, all visible via View All; never permanently lose access to Timber or Provisions contract. No random gate to earning Coins. Each template 60s cooldown after completion, independent of others, optional auto-complete off by default; require explicit protected per-resource minimum to avoid consuming quest materials. No expiry. W12 market offers require corresponding B60/B69. Contract IDs separate from 150 authored quests.
| ID | Gate | Location | Local goods | Coins |
|---|---|---|---|---:|
| CT001 | C01 | W01 | 5 R02 | 8 |
| CT002 | C01, W02 active | W01 | 6 R01 | 10 |
| CT003 | C02 | W01 | 4 R03 | 15 |
| CT004 | C02, W03 active | W01 | 4 R05 | 20 |
| CT005 | C02, W03 active | W01 | 6 R16 | 10 |
| CT006 | C02, W03 active | W01 | 4 R26 | 18 |
| CT007 | C03 | W01 | 6 R06 | 18 |
| CT008 | C03 | W01 | 6 R08 | 12 |
| CT009 | C03 | W01 | 6 R07 | 40 |
| CT010 | C03 | W01 | 4 R27 | 18 |
| CT011 | C03 | W01 | 4 R28 | 22 |
| CT012 | C04 | W01 | 4 R10 | 25 |
| CT013 | C04 | W01 | 4 R11 | 35 |
| CT014 | C04 | W01 | 4 R32 | 30 |
| CT015 | C04 | W01 | 4 R33 | 30 |
| CT016 | C05 | W01 | 4 R14 | 25 |
| CT017 | C05 | W01 | 6 R30 | 18 |
| CT018 | C06 | W01 | 4 R36 | 22 |
| CT019 | C07, B60 | W12 | 4 R26 + 2 R14 | 28 |
| CT020 | C07, B60 | W12 | 4 R05 + 2 R28 | 35 |
| CT021 | C07, B60 | W12 | 4 R03 + 4 R27 | 30 |
| CT022 | C07, B60 | W12 | 4 R21 + 2 R31 | 28 |
| CT023 | C07, B69 | W12 | 4 R34 | 18 |
| CT024 | C07, B69 | W12 | 4 R14 | 25 |
The player can earn indefinitely from renewable Garden/Timber products. Recovery: if no active or constructible basic producer, no available contract stock, and no possible dismantle/refund, a rescue grant fills only missing 4 Timber and 5 Coins plus creates at most one temporary Provisions parcel of 5 if expedition needed. Claim is explicit, not farmable: only when all recovery predicates true, not available if existing unlocked free-input production can resume with a worker/slot/route reassignment. Core dock/depot and starter ship cannot be lost. Until C01 completion Garden/Lumber Camp/Workshop demolition refund full paid cost. After C01 standard refund. Pause/dismantle always frees worker or pilot after safe end of job. No unrecoverable economy state intended; verify with actual simulation.

## 5. Chapter acquisition order & quest cross-check
| Chapter | Newly obtainable physical goods | Mandatory milestone (see MSQ for exact costs) |
|---|---|---|
| C01 | R01 Timber, R02 Provisions; R03 after Docklight | first delivery + Docklight |
| C02 | R04 Fiber, R05 Cloth, R16 Grain, R25 Flour, R26 Bread, R34 Rope, R40 Wind Compass | W04 Windmill Beacon |
| C03 | R06 Raw Crystal, R07 Refined Crystal, R08 Stone, R17 Clay, R18 Sand, R27 Bricks, R28 Ceramics | W05 Prism Lens |
| C04 | R09 Ore, R10 Ingots, R11 Tools, R32 Gears, R33 Hull Panels, R41 Sail Kit | W08 Harmony Engine |
| C05 | R12 Water, R13 Herbs, R14 Tea, R19 Reeds, R20 Seeds, R21 Flower Petals, R22 Nectar, R30 Paper, R31 Pigment | W09 Reservoir |
| C06 | R36 Nesting Fiber | W11 Sanctuary |
| C07 | R37 Passenger Ticket | W12 Market Gate |
| C08 | R15 Relic Fragments, R38 Star Chart | W13 Observatory |
| C09 | R29 Glass, R35 Archive Ink, R39 Lens, R46 Archive Record | W16 Archive |
| C10 | R23 Silk, R24 Aether Dust, R42 Reinforced Cloth, R43 Resonant Coil, R44 Aether Core, R47 Loom Shuttle | W18 Launch Spire |
| C11 | R45 Garden Bouquet, R48 Harmony Emblem | W19 Harmony Circle |
| C12 | no new physical goods, V06 blueprint after finale | W20 Sky Loom |
Optional quests and events that require future goods remain visible as locked with exact reason, or hidden until eligible; never block current chapter. RST/NPCQ/LOG/EXP/END optional. C05 MSQ014 explicitly requires an Herb delivery to W09, so Herb Garden can be built on W02 and cargo shipped to W09 (or once Herbs exist, one-way from other activated allowed source); producing at W09 alone does not count as cross-island delivery. C08 observatory building B18 is not the fixed restoration landmark; one station must be built before its final restoration. No landmark recipe is gated by the landmark it repairs. C09 records are repeatable R46, archive inspections grant permanent KEY entries separately. C11 commissions consume materials, so final restoration needs a fresh bouquet batch. C12 deliveries count cumulatively, then final restore consumes local stock; don't charge goods twice merely for arrival.
## 6. Validation status
The 80 building definitions, 90 recipes, 48 outputs, 20 island activation rows, 16 ship craft rows and 24 contract templates are specified. Numeric values are preliminary. Structural graph check verifies baseline resources can become obtainable in chapter order; it does not prove timing, worker/slot scheduling, physical delivery feasibility in every state, coin balance, or playability. Run M0 ledger walkthrough and deterministic save/offline tests before implementation expands. Target campaign length 20–35 accumulated simulation hours remains a hypothesis. Do not enforce a day gate or slow down artificially to match target.
