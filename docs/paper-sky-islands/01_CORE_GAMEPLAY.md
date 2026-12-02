# PAPER SKY ISLANDS — GAMEPLAY DESIGN DOCUMENT

> **V0.8 owner direction (2026-12-02):** Original pixel art, one continuous active region, click-to-move avatar, events and minimap fast travel supersede conflicting old camera, island display, art and interaction rules. See [Region Exploration Redesign](18_REGION_EXPLORATION_REDESIGN.md). Preserve existing IDs, narrative and economy unless explicitly revised. Paper-cut exports are retired; prior state retained in archive/paper-cut-v2-20261202.

**Version:** 0.1.0 | **Date:** 2026-12-02 | **Status:** Gameplay direction APPROVED; detailed rules and balance PROPOSED for review
**Owner:** IANLAB / Game Design & Art Direction
**Target:** Windows desktop / Microsoft Store | English UI | Single player | proposed price $0.99
**Scope:** Design specification only. No source code, engine selection, asset generation, or implementation changes. Numbers below are initial tuning values, not measured playtest results.

## 0. Reading guide
This is the gameplay contract for developers, not a feature wishlist. MUST indicates a required behavior of the proposed design; SHOULD is a preference. IDs are stable design identifiers, not code requirements. All timings are simulation time in seconds unless specified. All resource quantities are integers. Section 16 defines the first playable slice; do not implement the entire commercial scope before validating it. This document supersedes earlier approximate gameplay examples where they conflict, after owner review.

## 1. Product vision / Tầm nhìn
**Pitch:** Restore a broken world above the clouds, one island and one airship route at a time, while you work.
**Genre:** Cozy sky logistics, island restoration, idle simulation.
**Player fantasy:** Người chơi là Skykeeper — người kết nối những đảo bị chia cắt bởi Great Gale. Bắt đầu với một đảo nhỏ, hai cư dân và một khinh khí cầu cũ. Không có chiến đấu, kẻ thù, chết đói, phá hủy tài sản, game over, daily streak, hay nhiệm vụ buộc đăng nhập đúng giờ.
**Core promise:** A living paper diorama above the Windows taskbar. Decisions matter, maintenance is optional, progress is visible.
**Design pillars:**
1. Connect: đặt tuyến bay để hàng hóa thực sự đi từ đảo này sang đảo khác.
2. Restore: tài nguyên được dùng để sửa công trình, làm đảo sống lại bằng hiệu ứng mở giấy.
3. Discover: mở đảo mới đem lại chức năng và quyết định mới, không chỉ tăng số.
4. Personalize: đội tàu, cư dân, nhà và trang trí thể hiện lựa chọn người chơi.
5. Respect attention: chơi 10–60 giây mỗi lần, hoặc quản lý chủ động 5–15 phút; không cần click để thu từng tài nguyên.

**Signature mechanic — Living Routes:** Người chơi thiết kế đường vận chuyển và thấy chính phương tiện đang chở hàng. Một tuyến tốt làm nhiều đảo cùng hoạt động. Điểm nghẽn có thể nhìn thấy, giải thích và sửa bằng một vài thao tác. Không dùng tài nguyên toàn cục giả vờ vận tải.
**Signature visual — Paper Unfolding:** mỗi mốc sửa chữa mở một lớp giấy mới (cây, mái nhà, cối xay, đèn). Không khóa tiến độ vào animation.

## 2. Player loop / Người chơi làm gì
### 2.1 Core loop
Observe → Choose a restoration goal → Build/assign → Connect supply routes → Simulate automatically → Deliver materials → Restore island → Unlock new capability → Repeat.
- Observe: nhìn đảo, trạng thái xưởng hoặc biểu tượng thiếu hàng; bấm vào xem lý do.
- Choose: chọn nhiệm vụ chính hoặc mục tiêu tự đặt (tăng sản xuất, trang trí, khám phá).
- Build: đặt công trình lên slot hợp lệ, sử dụng vật liệu thực có.
- Route: chọn phương tiện, đảo nguồn, đảo đích, hàng và ngưỡng giữ hàng; xác nhận.
- Wait: cư dân làm việc và tàu bay tự động; quay lại công việc Windows.
- Improve: nhận diện điểm nghẽn và thay đổi một quyết định; không phải bấm thu tiền.
- Restore: bấm Restore khi đủ hàng ở đúng đảo, nhận phần thưởng một lần, thấy đảo biến đổi.
### 2.2 Three time scales
| Scale | Player activity | Payoff |
|---|---|---|
| 10–60 seconds | Inspect, queue job, switch route, start expedition | immediate confirmation and visible movement |
| 5–15 minutes | plan slots, improve supply chain, restore landmark | new production or island capability |
| 1–30 days | chapters, collection, decoration, legacy network | visible personal archipelago |
These are design targets, not mandatory wait times. No login rewards for consecutive days.
### 2.3 Modes
Active: mở management drawer; simulation tiếp tục. Idle: drawer đóng, route/production chạy ở cùng tốc độ. Offline: chỉ chạy công việc đã được cấu hình, xem §12. Paused: người chơi chọn pause; không sản xuất, không bay, không tăng thời gian. Không có hệ số bí mật tăng tốc khi mở panel.

## 3. First-time experience — từ phút 0 tới 60
Initial state: Home (I01) restored base stage 0, 6 build slots (4 free, Dock + Depot occupied), stock 30 Timber, 20 Provisions, 40 Coins; local capacity 100 per resource; 2 residents (Pip assigned Workshop/production role on build; Wren pilot); one patched Scout Balloon at Home, no route. Tutorial grants only explicit rewards below.
| Step / target elapsed time | What appears / exact player action | System response / completion |
|---|---|---|
| T01 0–1m | Name the settlement (default Cloudhaven); choose height Compact/Standard; click Continue | save name; show Home and Welcome card |
| T02 1–2m | click vacant slot → Build → Garden (4 Timber, 5 Coins) | deduct Home stock and wallet, place garden; assign Pip; show progress ring |
| T03 2–3m | inspect Garden; wait one 30s cycle (no collection click) | +3 Provisions in Home; tutorial rewards 5 Coins once |
| T04 3–5m | click Scout Balloon → Explore → Whisperwood | pay 5 Provisions at Home, run 60s mission, unlock I02 and return balloon |
| T05 5–7m | click Whisperwood → Restore Landing (4 Timber sourced from Home as a one-time expedition supply grant, already transferred at reveal) | tutorial reveal reserves and moves 4 Timber from Home to I02 before restore; dock/depot become active; restore consumes it; I02 starts with 1 resident and 12 Timber salvage |
| T06 7–9m | on I02 build Lumber Camp (4 Timber + 5 Coins), assign new resident | +4 Timber per 30s; show source stock |
| T07 9–11m | click Routes → New → Scout Balloon → Whisperwood to Home → Timber → keep 4 | route preview shows ETA and cargo; balloon ferries actual Timber, empty return |
| T08 11–15m | wait for first delivery; click Home landmark → Restore (12 Timber + 5 Provisions) | restore consumes only Home stock; +25 Coins; Home gains 2 slots, second resident arrival (free engineer), workshop blueprint |
| T09 15–25m | build Workshop on Home (8 Timber + 10 Coins); assign engineer; choose Planks recipe | after 45s consume 3 Timber and produce 2 Planks. Complete first order (4 Planks -> 15 Coins) if desired |
| T10 25–40m | build a House at Home (6 Timber + 10 Coins) to recruit a second pilot; build second balloon (6 Timber + 4 Planks + 10 Coins); use it to explore I03 with 6 Provisions | first route keeps running; unlock Farm; farm landing requires 6 Timber delivered via the second balloon on a single trip, not remote stock. Wait for the scout to return and free its pilot before assigning the next trip. If short on Coins, complete renewable Home contracts |
| T11 40–60m | build Field on Farm, create Provisions route to Home; activate Home Wind Beacon (8 Planks + 10 Provisions) | opens chapter 2 & map; tutorial closes; next goal is Crystal Island |
All times are broad targets; never delay a completed action until a target minute. Tutorial may be skipped or resumed; prerequisites and costs do not disappear. Mandatory one-off grants on I02 (dock supply, salvage, resident) are world progression, not UI step rewards. At T05, if Home has fewer than 4 Timber, allow Garden-free salvage action once to grant missing amount, up to 4; no duplicate claims. Tutorial interface indicates next action; no unskippable cutscenes. No mandatory task requires external account, internet or daily login.
**Recovery:** if starting funds are spent, dismantling returns invested materials and Coins for Garden/Lumber Camp/Workshop until first beacon is restored; if no active source of Timber and no buildable Lumber Camp, one emergency salvage order provides 4 Timber to Home and 5 Coins, only when necessary and no prior unspent rescue grant remains. Free relocation of a balloon to an accessible dock. Core dock/depot cannot be demolished.

## 4. World & progression / Bản đồ thế giới
Fixed handcrafted island progression; not procedural in v1. Each island has a local stockpile, slots, landmark, population and output; landscape art may be larger than the visible taskbar view. Islands are horizontally scrollable; zoom/map is optional. The player may return to prior islands at any time. Unrevealed islands do not simulate. Upon reveal, landing repair uses materials at destination; unactivated island has a temporary delivery pad, permits cargo arrival but no production. First dock/depot included in repair cost; occupy two slots. Initial salvage on I02 = 12 Timber, on I03–I08 = 8 Timber after activation. Residents arrive as explicit milestones, never consume construction materials on arrival.
| ID / name | Prerequisite and exploration price (from Home) | Landing activation / slots total | Unique capability |
|---|---|---|---|
| I01 Cloudhaven | initial | free / 6→8→10 | Garden, Workshop, Balloon Yard; main hub |
| I02 Whisperwood | start / 5 Provisions, 60s | 4 Timber / 5→7 | Lumber Camp; Herbs |
| I03 Amberfields | Home landmark restored, 2 balloons built incl. starter / 6 Provisions, 120s | 6 Timber / 6→8 | Field, Fiber Farm, Loom, Bakery |
| I04 Prismreach | Wind Beacon restored / 8 Provisions, 180s | 8 Timber + 4 Planks / 5→7 | Crystal Quarry, Stone Pit, refined energy |
| I05 Copperwind | Prism beacon restored / 10 Provisions, 240s | 10 Timber + 6 Planks / 6→8 | Ore Mine, Foundry, Toolsmith |
| I06 Mistwater | Copperwind landmark restored / 12 Provisions, 300s | 12 Timber + 8 Planks / 6→8 | Freshwater, water garden, wind weather research |
| I07 Starpetal | Mistwater landmark restored / 14 Provisions, 360s | 14 Timber + 10 Planks + 4 Tools / 6→8 | Observatory, relic discovery, creature sanctuary |
| I08 Atlas Crown | Starpetal landmark restored / 16 Provisions, 480s | 16 Timber + 12 Planks + 6 Tools / 8→10 | Final Sky Loom, endgame festival |
Slot growth: the first local landmark restoration adds 2 slots on its island; Home Wind Beacon adds 2 more. Atlas final landmark adds 2 total, not 4. I02 and I03 have optional local landmarks (see below). Island biomes alter visuals and exclusive buildings, not invisible modifiers. Landmarks do not occupy build slots; each new island activation grants 2 residents (I02 exception 1), 15 Coins, blueprint(s) as listed; no hidden random chance. I01 Home landmark grants one resident as in tutorial. Additional housing grants one resident per house when built (one-time per house instance; demolition only when unassigned resident can move out, see §8). Route pilots are assigned explicitly.
**Optional local restoration milestones:** I02 Whisperwood Grove requires 8 Timber + 4 Provisions delivered locally; I03 Amberfields Windmill requires 8 Timber + 6 Planks delivered locally. Each consumes stock, grants 20 Coins once and adds 2 build slots; neither blocks main chapters. The activation grants listed in §4 are separate from these landmark rewards.
### Chapter gates and finale
| Chapter | Goal (deliver to landmark island) | Unlock / reward |
|---|---|---|
| C1 First Connection | Home landmark: 12 Timber + 5 Provisions | 25 Coins, Workshop, new resident, I03 expedition |
| C2 Winds Return | Home Wind Beacon: 8 Planks + 10 Provisions | 40 Coins, I04 |
| C3 Light in the Clouds | Prism beacon: 8 Planks + 8 Raw Crystal | 50 Coins, Crystal Refinery, I05 |
| C4 Industry in Harmony | Copperwind windmill: 10 Planks + 6 Ingots + 4 Tools | 60 Coins, I06 |
| C5 Rivers in the Sky | Mistwater reservoir: 10 Planks + 10 Stone + 12 Water | 75 Coins, I07 |
| C6 Stars Remember | Starpetal observatory: 8 Tools + 8 Refined Crystal + 3 Relic Fragments | 100 Coins, I08 |
| C7 The Sky Loom | Atlas Crown: 20 Planks + 12 Tools + 12 Refined Crystal + 10 Cloth + 6 Relic Fragments | finale scene, permanent Skykeeper title, 150 Coins, sandbox |
Atlas finale never resets the save. Final cutscene skippable; no premium currency, forced new game or ending timer. Player continues with all routes, islands, contracts and collections.

## 5. Resources and economy
### 5.1 Resource catalog (15 physical goods + 1 global currency)
| ID | English label | source | main uses |
|---|---|---|---|
| R01 | Timber | Lumber Camp | construction, Planks |
| R02 | Provisions | Garden, Field | exploration, landmarks |
| R03 | Planks | Workshop | upgrades, ships, landmarks |
| R04 | Fiber | Fiber Farm | Cloth |
| R05 | Cloth | Loom | ships, finale, decoration |
| R06 | Raw Crystal | Crystal Quarry | beacon, Refinery |
| R07 | Refined Crystal | Crystal Refinery | advanced ships, landmarks |
| R08 | Stone | Stone Pit | reservoir, construction |
| R09 | Ore | Ore Mine | Ingots |
| R10 | Ingots | Foundry | Tools, advanced ships |
| R11 | Tools | Toolsmith | upgrades, restoration |
| R12 | Water | Rain Collector | reservoir, Tea |
| R13 | Herbs | Herb Garden | Tea |
| R14 | Tea | Tea House | optional contracts/collection |
| R15 | Relic Fragments | Relic Survey | final restoration, collection duplicates |
| CUR01 | Coins | chapter rewards, contracts, landing activation | global build fees, upgrades, ships, decorations |
Physical goods never teleport; every build, craft and quest consumes stock at its actual location. Wallet is global only for Coins. No taxes, passive wage drain, automatic selling or decay in v1. Provisions are expedition supplies, not ongoing hunger upkeep.
### 5.2 Storage & reservation
Per-resource capacity = 100 at active dock/depot initially; each extra Warehouse adds 50 to every resource cap. Temporary pads have 100 per resource. UI shows on-hand / reserved outgoing / reserved incoming / free capacity. Available = onHand − reservedOutgoing; destination free = capacity − onHand − reservedIncoming. Reservations are not additional resources. Start of recipe reserves input and output; on completion consume reserved inputs and add output in one atomic transaction. Cargo loading converts source reservation to actual onboard cargo; unloading converts destination reservation into stock. Any cancellation releases unused reservations. No negative stock, no overcapacity. Reject warehouse demolition if any resource + incoming reservation exceeds reduced capacity. Producer pauses with 'Storage full' before starting when not enough room; resumes automatically.
### 5.3 Production recipes (base level, one worker)
| ID / station | inputs | outputs | cycle |
|---|---|---|---:|
| P01 Garden | none | 3 Provisions | 30s |
| P02 Field | none | 6 Provisions | 45s |
| P03 Lumber Camp | none | 4 Timber | 30s |
| P04 Workshop | 3 Timber | 2 Planks | 45s |
| P05 Fiber Farm | none | 3 Fiber | 45s |
| P06 Loom | 3 Fiber | 2 Cloth | 60s |
| P07 Crystal Quarry | none | 3 Raw Crystal | 60s |
| P08 Crystal Refinery | 3 Raw Crystal | 2 Refined Crystal | 60s |
| P09 Stone Pit | none | 4 Stone | 60s |
| P10 Ore Mine | none | 3 Ore | 60s |
| P11 Foundry | 3 Ore | 2 Ingots | 75s |
| P12 Toolsmith | 2 Ingots + 2 Planks | 2 Tools | 90s |
| P13 Rain Collector | none | 4 Water | 45s |
| P14 Herb Garden | none | 3 Herbs | 45s |
| P15 Tea House | 2 Herbs + 2 Water | 2 Tea | 60s |
| P16 Relic Survey | 4 Provisions + 2 Refined Crystal | 1 Relic Fragment | 120s |
P16 repeatable at Starpetal after landing, not random; finite required relics always attainable. A factory runs only with assigned worker, unpaused and sufficient available stock. Workers do not commute across islands. One producer runs one cycle at a time; recipe change cancels current uncompleted cycle, releases reservation without granting partial output; UI warns.
### 5.4 Contracts and coins
Home dock has Contract Board after T03. Three persistent offers (never expire while away), each renewable after completion. Starter offers: 5 Provisions → 8 Coins; 6 Timber → 10 Coins after I02; 4 Planks → 15 Coins after Workshop. Later offers unlock by goods: 4 Cloth→20, 4 Ingots→25, 4 Tools→35, 4 Tea→25, 6 Refined Crystal→40. Deliver physically to Home; click Complete (optional Auto-complete toggle off by default with per-resource reserve threshold). Each completion atomic consumes goods, pays Coins; same contract cooldown 60 simulation seconds. No finite coin trap, no paid shortcuts. Quest materials have priority over contract auto-completion via explicit player reserve; never spend protected stock automatically.
### 5.5 Balance worked example
One Lumber Camp produces 8 Timber/min. Scout route (capacity 8, 15s outward + 15s return + 5s load + 5s unload = 40s) can move at most 12 Timber/min, but cannot transport more than actual available source stock. Workshop consumes 4 Timber/min (3/45s) and outputs 2.667 Planks/min. With 4 Timber kept at source and 8 Timber reserved at Home for restoration, the route eventually supplies workshop and leaves about 4 Timber/min surplus at Home if no other spending. If production doubles to 16 Timber/min, a 12/min route bottleneck grows; player can use a Cargo Balloon or add a second route. UI shows theoretical rates vs observed rates (last 120 sim seconds), not a guaranteed exact future delivery time.

## 6. Building and restoration
### 6.1 Build workflow
Click island → Build → select blueprint → highlight empty slot → preview costs and output → confirm. Check unlock, slot, stock, wallet, reservations; deduct atomically at confirm, create structure immediately (visual unfolding 1–2s), start in Unassigned state. No extra construction timer in first release. Cancel before confirm free. Move building to another empty slot on same island free; crossing islands requires dismantle/rebuild. Core buildings and landmarks not movable. Demolition asks confirmation, cancels incomplete cycles and frees worker; refund floor(50% of paid material and coin cost) to local depot/wallet after tutorial grace. Reject if refund would overflow unless user explicitly agrees to discard overflow. Dismantling cannot bypass housing or storage guards. All paid upgrades tracked.
### 6.2 Minimum building catalog
Notation: T Timber, P Planks, C Coins, S Stone, I Ingots, RC Refined Crystal. Slot cost 1 each. All resource costs local. Production buildings need one resident. Dock, Depot, Warehouse, House and decorations do not.
| ID | Building / location restriction | Cost | Unlock / purpose |
|---|---|---|---|
| B01 | Dock / all | included | landing; one shared dock, queue |
| B02 | Depot / all | included | landing stock |
| B03 | Garden / Home or any activated island | 4T 5C | initial, P01 |
| B04 | Lumber Camp / I02 | 4T 5C | I02, P03 |
| B05 | Workshop / Home or I05 | 8T 10C | C1, P04 |
| B06 | Field / I03 | 6T 8C | I03, P02 |
| B07 | Fiber Farm / I03 | 6T 10C | I03, P05 |
| B08 | Loom / I03 or I05 | 6P 12C | I03, P06 |
| B09 | Crystal Quarry / I04 | 6T 12C | I04, P07 |
| B10 | Crystal Refinery / I04 | 6P 15C | C3, P08 |
| B11 | Stone Pit / I04 | 6T 8C | I04, P09 |
| B12 | Ore Mine / I05 | 8T 15C | I05, P10 |
| B13 | Foundry / I05 | 8P 20C | I05, P11 |
| B14 | Toolsmith / I05 | 6P 15C | I05, P12 |
| B15 | Rain Collector / I06 | 8T 12C | I06, P13 |
| B16 | Herb Garden / I02 or I06 | 4T 8C | I06, P14 |
| B17 | Tea House / Home or I06 | 6P 15C | I06, P15 |
| B18 | Survey Observatory / I07 | 8P 4S 20C | I07, P16 |
| B19 | Warehouse / all | 6T 10C | initial, +50 cap/resource |
| B20 | House / all | 6T 10C | initial, +1 resident |
| B21 | Balloon Yard / Home | built-in dock service, no extra slot | C1, ship construction |
| B22 | Sanctuary / I07 | 4P 2RC 15C | I07, creature collection |
| B23 | Festival Pavilion / I08 | 8P 4I 25C | C7, sandbox festival |
| B24 | Wind Research Hut / I06 | 4P 4S 15C | C5, optional weather route bonus unlock |
| B25 | Contract Board / Home | built-in dock service, no extra slot | T03, contracts |
Remaining commercial building target (30) is stretch content; not 30 launch blockers. Bakery mentioned in I03 capability is a stretch cosmetic/recipe variant, not a required dependency. Landmark definitions in §4 are separate, not construction slots.
### 6.3 Upgrades
Production B03–B18: L1 base; L2 cost 4 local Planks + 15 Coins, cycle length ×0.8; L3 after C4 cost 4 local Tools + 30 Coins, cycle length ×0.65 relative to base. Round cycle seconds up; output unchanged. Upgrade completes current cycle before changing duration. No upgrade while building unassigned? Allowed, still needs resident. Warehouse/House upgrades deferred to avoid stacking complexity. Dock upgrade after C3: 6 Planks + 25 Coins, loading/unloading time decreases from 5 to 3s at that dock only. Wind Research Hut unlocks optional fair-wind dispatch perk: one route selected gains 10% travel speed, no negative weather multipliers. Changing selection affects next leg only.

## 7. Logistics — core system
### 7.1 Fleet
| ID | type | capacity | speed relative | acquisition |
|---|---|---:|---:|---|
| V01 | Scout Balloon | 8 | 1.0 | starter; craft 6 Timber + 4 Planks + 10 Coins at Home |
| V02 | Cargo Balloon | 20 | 0.8 | after C2; 10 Planks + 4 Cloth + 25 Coins |
| V03 | Swift Glider | 10 | 1.5 | after C3; 8 Planks + 4 Refined Crystal + 30 Coins |
| V04 | Merchant Airship | 32 | 1.0 | after C4; 12 Planks + 6 Cloth + 6 Ingots + 50 Coins |
| V05 | Cloud Surveyor | 16 | 1.2 | after C5; 8 Planks + 6 Tools + 4 Refined Crystal + 60 Coins |
| V06 | Skykeeper Flagship | 48 | 1.2 | after C7; 16 Planks + 8 Cloth + 8 Tools + 8 Refined Crystal + 100 Coins |
Craft is immediate upon confirmation; ship starts docked at Home. Fleet max 12 initially (stretch 24 only if readability/performance validated). Crew: each active route or expedition needs one pilot assigned from Home resident pool, pilot is busy until vehicle returns/stops. No fuel or upkeep fees. Empty idle ships stay docked, no pilot needed. All ships can transport and explore; V03/V05 make exploration faster by speed. Ship skin never alters stats.
### 7.2 Route creation
Open Route drawer → choose available ship → select source and destination (different, revealed, source active; destination may be temporary pad) → choose one resource → choose keep-at-source threshold (default 4, adjustable 0–capacity) → choose min dispatch (default 1, max capacity) → preview distance, duration, theoretical capacity/min → assign available Home pilot → confirm. One ship one route; multiple ships may serve same route, shared stock reservations prevent double-load. Reverse direction is a separate route; v1 return leg is empty. Source can be any accessible island, destination any other revealed island. No multi-stop, mixed cargo, automatic optimization in v1.
### 7.3 Timing
Adjacent island distance base one-way 15s; nonadjacent = 15 × absolute chapter-map index difference (I01=1...I08=8). Travel seconds = ceil(base / speed). Dock handling 5s each at load/unload (3s upgraded). Return is empty and does not require unload; shared dock has FIFO handling queue, one handling operation at a time. Ships reposition to source from current dock at travel speed, no resource cost. ETA may increase from queue. Routing never blocks the entire simulation.
### 7.4 Dispatch algorithm / developer contract
1. A docked vehicle at source computes q = min(capacity, max(0, availableSource − keep), freeDestination). It waits if q < minDispatch; show why. Retry on inventory change or every 5 simulation seconds.
2. Atomically reserve q outgoing at source and q incoming at destination. Enqueue loading (one dock handling slot). If canceled before loading begins, release both.
3. After load duration, subtract q from source stock, release outgoing reservation, set cargo q; destination incoming reservation remains. Depart.
4. Arrive destination, queue unload; after handling add cargo to destination, release incoming reservation, clear cargo. Return empty to source.
5. Repeat unless stop/edit requested. Once loaded, delivery completes before applying edits; never lose cargo. At return, release pilot only if route stopped. New route applies after current trip; reposition if needed.
States: IDLE_DOCKED → REPOSITIONING → WAIT_STOCK / WAIT_DESTINATION / WAIT_MIN_BATCH → QUEUED_LOAD → LOADING → OUTBOUND → QUEUED_UNLOAD → UNLOADING → RETURNING → repeat. STOP_PENDING is a flag, not a second movement state. An expedition uses a separate exclusive state EXPLORING. Error state shows recovery actions, no silent disappearance.
### 7.5 Player decisions
Increase cargo, decrease keep threshold, upgrade dock, move producers closer, add second ship, raise output, or reduce demand. UI must identify actual constraint, e.g. 'Waiting for Timber: 3 available, keep 4', 'Destination storage full', 'No free pilot'. Display actual delivered count and estimated throughput. Do not merely show red exclamation without explanation. No notification spam for routine waits.
### 7.6 One-way delivery
A player can choose Deliver Once with same reservation rules and one round trip; auto-release pilot on return. Useful for landing repairs. Temporary pad stock remains after activation. No cargo duplication on close/reload mid-trip. Dock order persistent across save.

## 8. Residents and occupations
Residents have ID, name, species, home island, current assignment and cosmetic appearance. Occupations are assignment roles, not hard character classes: Grower, Woodcutter, Crafter, Miner, Engineer, Collector, Pilot, Researcher. One resident one job; working assignments persist without daily schedule interrupting simulation. Idle residents wander within island; worker animation alternates job/short rest visually but no invisible loss of output. No hunger/morale penalty in v1; Provisions are supplies. Skill levels and personal story arcs are stretch, not required.
Assignment: click building → Assign → select available local resident; for pilots choose available Home resident. Reassign only after current production cycle finishes or explicitly cancel uncompleted cycle. Moving resident between activated islands via free relocation menu requires unassigned resident and spare housing capacity at destination; transfer is immediate administrative action (not goods). Base housing capacity = granted resident count at island activation; additional House +1 capacity and recruits one if free capacity; Home base capacity grows by one at C1. Houses cannot be demolished if doing so would leave population above capacity; first relocate unassigned resident to free capacity elsewhere. No firing/death; if ship is active, pilot cannot relocate until returned. Names editable. Residents need not be distinct named narrative NPCs at launch, but at least 4 silhouette/species archetypes should be readable.

## 9. Exploration and map
Click Explore → choose unlocked expedition target → choose free balloon and Home pilot → show time/cost/reward → confirm. Start and end at Home; reposition first if needed. Consume listed Provisions from Home when departing, not on preview. Timer = ceil(listed duration / ship speed), weather does not penalize. One expedition per target, no duplicate unlock; completion reveals island automatically, balloon returns docked at Home, pilot freed. No RNG for progression islands. Cancel before departure full refund/no consumption; after departure cannot cancel, may hide animation. Closed game can complete expedition automatically, but new expedition requires player action. Unlock notification persists in journal. Optional discovery missions after I07: deterministic collectible reward until pool exhausted; 6 Provisions + 2 Refined Crystal, 180s base, cycle through unseen collectible IDs; after all found give 10 Coins instead. No loot boxes or real-money rolls.
Map shows island locked reason, available expedition, discovered inactive, activated, restored. New content only comes through clear goals, not arbitrary player level.

## 10. Quest and events
Quest structure: ID, English title, prerequisite, objective type, required amount/location, progress rule, reward, claim rule, next. Main quest counters are authoritative; inspectable current stock for delivery, cumulative only for production/transport stats. Completing delivery consumes items; satisfying stock threshold alone never grants reward. Claim once, transaction atomic, persistent claimed flag. Main chapters shown in §4, tutorial steps §3. Side tasks optional and not required to finish.
| ID | title | unlock | objective | reward |
|---|---|---|---|---|
| Q01 | A Welcome Garden | initial | complete 1 Garden cycle | 5 Coins (T03) |
| Q02 | First Flight | T04 | reveal I02 | map entry only |
| Q03 | Timber on the Wind | I02 activated | deliver 8 Timber to Home by route | 8 Coins |
| Q04 | A Working Workshop | C1 | produce 4 Planks at Home | 10 Coins |
| Q05 | Two in the Sky | C1 | own 2 balloons | blue skin |
| Q06 | Breadbasket | I03 | deliver 12 Provisions from I03 to Home | 12 Coins |
| Q07 | Woven Sails | I03 | produce 6 Cloth | cream skin |
| Q08 | Crystal Courier | I04 | deliver 6 Raw Crystal to Home | 15 Coins |
| Q09 | Room to Grow | I02 | build 1 Warehouse | flower decoration |
| Q10 | A Place to Rest | C1 | build 1 House | bench decoration |
| Q11 | Faster Together | C2 | upgrade 1 production building | 10 Coins |
| Q12 | Heavy Lifting | C2 | deliver 20 units in one Cargo Balloon trip | copper skin |
| Q13 | The Smith's Gift | I05 | produce 6 Tools | 20 Coins |
| Q14 | A Cup Above the Clouds | I06 | deliver 4 Tea to Home, consume at claim | teapot decoration |
| Q15 | Rain Catcher | I06 | produce 12 Water | 15 Coins |
| Q16 | A Friend in the Clouds | I07 | build Sanctuary and unlock first creature | creature journal entry |
| Q17 | Sky Cartographer | I08 revealed | reveal all 8 islands | map decoration |
| Q18 | A Living Network | C7 | 5 routes each deliver at least once within same rolling 5 sim minutes | golden skin |
| Q19 | A Festival for Everyone | C7 | deliver and consume 6 Tea + 6 Cloth at I08 Pavilion | 30 Coins, repeatable cooldown 10 min |
| Q20 | My Little Sky | C1 | place 3 decorations | paper lantern |
Q03–Q20 optional; objective tracking starts at unlock, retroactively recognizes durable build/ownership/reveal achievements; delivery and production cumulative count only after unlock. Q18 rolling window may be fulfilled again for achievement display but reward one-time. Main storyline C1–C7 and T01–T11 plus these 20 tasks are initial content (38 definitions, not all narrative quests); no filler quests just to hit 40.
### Ambient events
Event opportunities appear no more than one every 10 simulation minutes, first after C1, no duplicate pending event; one pending card persists until resolved/dismissed. No countdown penalty, no destructive random events.
| Event | Trigger | choice/result |
|---|---|---|
| Wandering Merchant | C1+ | optional trade 6 Timber at Home for 12 Coins; decline free |
| Lost Postcard | C1+ | inspect floating paper postcard, unlock collection entry |
| Tailwind | C2+ | optional choose one route for next two trips +10% travel speed |
| Cloud Festival | C4+ | donate 4 Cloth at Home for cosmetic banner |
| Shooting Stars | I07 active | start optional discovery mission |
| Curious Creature | Sanctuary built | choose offer 4 Provisions locally to unlock next unseen creature |
| Gentle Rain | I06 active | atmospheric animation only; no production penalty |
| Traveling Resident | spare capacity at activated island | accept or decline relocation offer; no paid recruitment |
No events while offline beyond retaining already pending one. Event rewards marked claimed and persisted; no re-roll by reopening app. Main progression never depends on events.

## 11. UI/UX & desktop experience
Game is a small frameless desktop band above OS taskbar, not a replacement taskbar. Default height ~220 logical px at 1080p; Compact ~140, Standard ~220, Expanded ~320; responsive to actual monitor work area, DPI, taskbar location, resolution. Horizontal pan and optional island focus. Pin/unpin topmost, click-through toggle with explicit accessible exit (tray menu + shortcut), minimize to tray, pause, mute, volume, move to selected display. No keyboard capture when unfocused. Game never clicks or reads other apps. Avoid covering taskbar and notifications; when taskbar on side/top use bottom work area band rather than assume screen coordinates. Fullscreen other app: hide/pause visuals without stopping simulation unless user chose pause. One settings shortcut available from tray even when click-through active.
HUD compact: Coins, current island, next goal, route/quest icons, pause/settings. Local resources shown on selected island panel only. Route badges show cargo icon + optional count; hide labels when zoomed out. Management drawer opens above band when clicked; closes with Escape/outside click; no unsolicited modal. Toast only major milestones (unlock/restoration), toggle off. Small text never essential for identifying island status; tooltips accessible.
Screen actions:
- Island card: stock, population, slots, landmark, build button, assigned workers.
- Build drawer: unlocked blueprints, input/output per min, cost, location restriction; disabled reason visible.
- Routes: list by status, ship, source/destination, cargo, ETA, delivered/min; create/edit/stop/one-way.
- World map: unlock dependency, travel requirements, progress, focus island.
- Journal: main task, optional tasks, event inbox, collection.
- Settings: mode, monitor, audio, click-through, motion reduction, autosave, reset with two-step confirmation.
English UI terminology consistent: Timber, Planks, Provisions, Restore, Explore, Keep at source, Storage full, Waiting for stock, No free pilot. No mixed English resource synonyms.
Feedback: every successful action gives immediate status change; invalid action states exact missing resource and island; no silent click. Reduced motion removes bobbing/parallax/unfold but shows same state transitions. All status colors paired with icon/text; keyboard focus and accessible labels for management controls.

## 12. Time, idle, offline and save rules
All gameplay progress in simulation seconds; target tick 1s, exact scheduled completions; rendering independent. Same input state + elapsed sim time yields same economy outcome (deterministic event order: finish scheduled operations by stable ID, apply commands in received order, then dispatch new eligible operations). No production tied to FPS. All clocks pause when user pauses. Autosave every 30s plus after major irreversible transactions, route changes, quest claims, close; atomic replace, keep last valid backup, versioned save.
Offline max 8h per absence initially; simulate same production, reservations, dock queues and routes, no arbitrary multiplier. Only configured tasks run; no new construction, quests auto-claim except explicitly enabled contracts, events or random rewards. Exploration can finish and reveal island; no new expedition auto-start. Storage full stops factories, ships wait; no overflow. Paused-at-exit means zero offline progress. Use UTC timestamp delta clamped 0..8h, never negative on clock rollback, record reconciled timestamp; repeated launch cannot reapply elapsed segment. Clock manipulation is not punitive; single-player local game. On resume show elapsed credited, goods produced/consumed/delivered, expedition result, stock bottlenecks; not a duplicate claim reward. Save after applying reconciliation before displaying summary. Closing during load/unload preserves cargo, reservations, job remaining time, queue order, pilot; reload does not refund or duplicate. Save migration/fallback errors must surface and never silently reset valid data.
Record: world/island states, local inventories and reservations, wallet, buildings/jobs, residents, ships/routes/queues, expedition state, quests/rewards, collection, settings, sim time, last UTC timestamp, schema version. No personal-data or network dependency required for gameplay.

## 13. Collection, cosmetics and endgame
First-release target: 6 ship classes, 12 skins, 24 decorations, 8 creatures, 8 postcards. Larger 50 decoration / 12 creature targets optional after quality validation. Collection rewards predictable through milestones/optional missions/events; no paid loot or duplicate grind for critical items. Cosmetic decor occupies separate designated front-edge decoration anchors (3 per island at landing, +2 on restoration), not functional build slots. Can place/move/remove free once unlocked; one of each unlocked decoration may be placed per island; cosmetic purchases if added consume Coins only. Sanctuary provides creature visit animation, no production bonus; first creature unlocked on construction. Other creatures via optional opportunities and discoveries. Duplicate entries do not increase collection percentage. Journal displays discovered / total, hints, source.
Endgame after C7: freely rebuild routes, finish collections, decorate, repeat contracts and festival, optimize throughput; optional challenges (deliver 100 Timber without stock-out, complete 5 routes in 5min) reward cosmetics only. No endless exponential costs. All current chapter progression completable in 6–12h of accumulated simulation time as initial target (first 30–60 minutes active tutorial, remainder passive/active mixture); calendar duration variable, not artificially spread over 30 days.

## 14. Asset requirements derived from gameplay (not production work)
Art direction: original native pixel art, shallow elevated 3/4 view, continuous tile-based active region. See V0.8 Art Bible and Region Exploration Redesign.
| Group | Required for vertical slice | Commercial target / notes |
|---|---|---|
| Islands | Home, Whisperwood, Amberfields, each inactive + active + restored states | 8 biomes, reusable paper base, layered landmark |
| Buildings | Dock, Depot, Garden, Lumber Camp, Workshop, Field, House, Warehouse | B01–B25 as applicable; services B21/B25 use dock UI rather than duplicate world art |
| Vehicles | Scout Balloon patched/default and Cargo Balloon silhouette | V01–V06, recolorable skins, cargo attach points |
| Residents | 3–4 silhouettes, shared job props | 8 occupation prop sets; reuse rigs, avoid dozens of unique animation sheets |
| Resources | 15 coherent readable icons | plus Coins, status icons, route cargo symbols |
| Environment | 3 cloud layers, wind ribbons, trees, grass, paper shadows, fog | biomes, weather, day/night tint; visual only |
| VFX | unfold, build, delivery, explore reveal, restore | reduced-motion equivalents |
| UI | panel frames, 9-slice buttons, tooltip, map tokens, cursor feedback | accessible contrast and scalable typography |
| Audio | 1 ambient loop, 6 short feedback sounds | mute defaults respected, no repeated noisy flight sound |
Animation state list: idle, walk left/right (mirror if appropriate), work, carry, dock load/unload, balloon hover/travel, reveal, restore, celebration. Animation must respond to sim state but never decide economy or completion. Use layered pieces and reusable transforms where reasonable, frame counts to be set during art direction. Each asset needs ID, usage, states, size/anchor, source/license and review status; original/appropriately licensed commercial assets only.

## 15. Acceptance tests (design-level, not executed)
| ID | Given / when | Expected |
|---|---|---|
| A01 | new save, click Garden, then cancel before confirm | unchanged stock and slot |
| A02 | Garden costs confirmed at Home | 4 Timber and 5 Coins deducted once; building unassigned until worker assigned |
| A03 | producer has insufficient inputs or full destination local storage | pauses with correct reason; no partial consumption; resumes when possible |
| A04 | two routes compete for last 8 Timber | sum loaded ≤ available, no duplicate cargo |
| A05 | destination holds 96/100 Timber, one ship requests 8 | max 4 cargo reserved; second ship cannot reserve same capacity |
| A06 | edit/stop after load | old shipment delivers once, then returns; new command applies, pilot released if stop |
| A07 | close/reopen halfway through unload | exactly one delivery, correct cargo and reservations |
| A08 | source keep threshold 4, available 4 | route waits; no dispatch |
| A09 | two ships queue same dock | deterministic FIFO, neither overlaps handling, both eventually served |
| A10 | restore with enough global sum but not local stock | rejected with local deficit and route suggestion |
| A11 | restore then reload/claim again | landmark and reward persisted; no second reward |
| A12 | expedition started, player offline beyond duration | reveal exactly once, balloon Home, pilot free |
| A13 | no free Home pilot | route/explore cannot start; UI suggests reassign or housing |
| A14 | 12h offline, not paused | at most 8h simulated; same state as equivalent active simulation with identical commands |
| A15 | close while paused; relaunch later | zero offline advancement |
| A16 | clock rollback | zero negative progress, no stock rollback |
| A17 | reduce warehouse capacity below reserved destination stock | demolition blocked |
| A18 | build/remove House with fully occupied capacity | cannot delete until spare housing exists |
| A19 | no production of Relic Fragments yet, player at I07 | can unlock repeatable survey via building and deliver inputs; no RNG progression blocker |
| A20 | complete Sky Loom | finale once; all previous play continues |
| A21 | game unfocused / click-through enabled | no interference with other app; tray permits exit from click-through |
| A22 | change monitor/DPI/taskbar location | band remains inside work area, reachable controls |
| A23 | mute/reduced motion | simulation identical; no mandatory visual/audio cue |
| A24 | corrupted latest save, valid backup | restore backup with message; never overwrite it with empty save silently |
| A25 | user skips tutorial | all gates, one-time world grants and recipes still available; no tutorial-only resource dependency |
| A26 | replay same initial state & commands for 120s at different FPS | same resource counts, ship state and quest progression |
| A27 | user dismantles producer while cycle active | releases reservation, no output or duplicate refund |
| A28 | optional event ignored indefinitely | no penalty, no blocking chapter progression |
| A29 | full fleet/no free pilots | clear limit and recovery; no coin charge for invalid ship build |
| A30 | complete repeated contract twice with only enough goods for one | one transaction succeeds, second rejected until sufficient goods/cooldown |

## 16. Development order / scope gates
Design handoff, not engineering assignments. Preserve existing repository code and main.
**M0 — Paper mock / economy walkthrough:** clickable/wireframe mock not required from this design role; developer validates tutorial resource ledger, slots and pilots; simulate at least 2 competing routes, 1 blocked factory, 1 save/resume on paper or test harness. Exit: no circular unlock or irreversible shortage.
**M1 — Vertical slice (must play):** Home + Whisperwood + Amberfields, 5 resources Timber/Provisions/Planks/Fiber/Cloth plus Coins; initial 2 balloon classes (Cargo blueprint may be unlocked at slice finale); B01–B08, B19–B21, B25; local stocks, workers, deterministic production, one-way and looping route, storage, exploration, C1/C2, tutorial, contracts, save/offline, basic tray/taskbar usability. No event system required yet. Exit: fresh player restores Home Wind Beacon and sets up two routes without manual repeated gathering; tests A01–A18, A21–A27, A29–A30 pass where applicable; visual clarity in Compact mode. Target first meaningful flight in 5–10 min; first automatic delivery in 15 min; two routes within 60 min.
**M2 — Complete economy:** I04–I06, R06–R14, ships V03/V04/V05, C3–C5, upgrades and expanded UI, recovery balancing, optional quests. Exit: full chains can be sustained and all local costs deliverable; idle backlog bounded by storage.
**M3 — Complete world:** I07/I08, relics, sanctuary, C6/C7, finale, journal, collection, events, decorations. Exit: A19/A20/A28 and all applicable acceptance tests; no random quest gate.
**M4 — Commercial polish:** tutorial usability, English proofreading, art consistency, accessibility, settings, performance baseline and Microsoft Store packaging/release checks by engineering/release team. Validate store policies separately before release. Scope freeze before expanding counts.
**Not v1:** multiplayer, combat, PvP, trading real money, paid currency, mandatory daily rewards, complex population simulation, multi-stop route editor, perishable goods, procedural worlds, seasons affecting economy, 100+ buildings, voice acting. Only add after core loop is fun.

## 17. Playtest questions and tuning
Test with 5–10 new players as a proposed minimum qualitative round; no results claimed. Observe without coaching: can they name the game goal, identify source/destination, understand why production stops, restore first landmark, resume after doing other work, find settings, and want to reopen? Record time to first route, first cargo arrival, first restoration, number of clicks/10 minutes, time stuck without understanding, and whether they correctly predict stock changes. Proposed success thresholds: ≥80% finish first route unassisted; ≤1 required interaction per 5 idle minutes after tutorial; no unrecoverable economy states; 100% deterministic save tests. Small sample is qualitative, not commercial demand evidence.
Balance inputs to revisit: starter stock, contract payouts, recipe times, storage caps, offline cap, route speed/capacity, island landing costs, pilot availability, slot count. Test economy with 0/1/2 active routes, one deliberately starved Workshop, 8h offline, and fully restored islands. Do not treat all content counts as commitments. Separate commercial viability from gameplay validation.

## 18. Open decisions / review checklist
- Confirm product name Paper Sky Islands and $0.99 target (not pricing research).
- Confirm paper animal residents vs humanoids, palette and visual scale; art direction document next.
- Confirm one resource per route as v1 limit; evaluate mixed cargo only after M1.
- Confirm no ongoing food/upkeep to protect cozy idle experience.
- Confirm local physical inventory, global Coins, 8h offline, 8 islands.
- Confirm 6–12h initial campaign target and scope gates before promising store features.
- Confirm all detailed values in tables are provisional; run economy validation prior to content expansion.
**Decision record:** user approved general direction (sky logistics + island restoration + exploration) in conversation; detailed balance, quests, limits and progression introduced by designer here are PROPOSED, not independently approved or tested. No code or asset changes authorized by this document.
