# Paper Sky Islands — Commercial content expansion proposal (v0.2)
Date: 2026-12-02 | Status: APPROVED — expanded commercial scope approved by owner on 2026-12-02
Related: 01_CORE_GAMEPLAY.md (v0.1, unchanged).
Scope: gameplay and asset requirements only; no source code or asset production. Original gameplay core and technical constraints remain unless explicitly revised after approval. This document sets a commercial content target, not a claim that content is already authored, implemented, balanced, or tested.

## 1. Why expand?
The current 8 islands, 25 building types, 8 event templates and 38 quest/tutorial/chapter definitions are a useful initial campaign but not a strong long-term content ceiling. Retention should come from new capabilities, delivery decisions, optional stories and collectible surprises, not exponential timers, forced daily logins or hundreds of reskinned factories. Target 30–60 calendar days of optional desktop companionship; initial campaign 20–35 accumulated simulation hours is a tuning hypothesis, not a mandatory wait or a commercial guarantee. Players who play actively may finish sooner.

## 2. Scope ladder (cumulative, not additive)
| Metric | M1 playable slice | M3 commercial minimum | Expanded commercial target |
|---|---:|---:|---:|
| Regions | 1 | 4 | 5 |
| Persistent islands | 3 | 12 | 20 |
| Physical resource types (excludes Coins) | 5 | 28 | 48 |
| Building types (includes dock/services) | 12 | 45 | 80 |
| Vehicle classes | 2 | 10 | 16 |
| Main story chapters | 2 | 8 | 12 |
| Recipes | 6 | 40 | 90 |
| Authored event templates | 8 | 45 | 100 |
| Authored quests incl. tutorial, excluding events | 12 | 80 | 150 |
| Occupation roles | 4 | 12 | 20 |
| Named narrative residents | 4 | 20 | 40 |
| Collectible creatures | 2 | 20 | 40 |
| Decorations | 12 | 80 | 200 |
| Vehicle cosmetic skins | 4 | 24 | 60 |
| Collectible postcards/relic entries | 8 | 40 | 80 |
| Achievements | 8 | 35 | 75 |
| Acceptance test cases | 30 | 80 | 150 |
Minimum is a proposed commercial scope, not an automatic release gate before playtest. Expanded target may be shipped in free content updates if production capacity is limited. A skin, L2 upgrade, color variant, repeat instance, or generated combination does not count as a distinct mechanical type. Authored counts require implemented, localized and QA-reviewed records; test count is not player content. No dates promised.

## 3. World map — 5 regions × 4 islands
Existing eight islands remain in the plan; proposed IDs here W01–W20 are planning IDs, not replacements of existing I01–I08 until migration mapping is approved. Each island has an exclusive role or mechanic. Region completion introduces one new system, not four simultaneous tutorials.
| Region | Island | Gameplay role |
|---|---|---|
| R1 Greenwake | W01 Cloudhaven | Home, routing hub and contracts |
| R1 | W02 Whisperwood | Timber, sustainable harvesting and herb gathering |
| R1 | W03 Amberfields | Food, fiber, weaving |
| R1 | W04 Windmill Reach | Wind infrastructure and dock efficiency |
| R2 Prism Belt | W05 Prismreach | Raw crystal and refining |
| R2 | W06 Copperwind | Ore, smelting and tools |
| R2 | W07 Slatefall | Stone and ceramics |
| R2 | W08 Gearhaven | Modular aircraft parts and engineering |
| R3 Mistwater Sea | W09 Mistwater | Water, tea and reservoir restoration |
| R3 | W10 Lotus Drift | Botanical greenhouse, dyes |
| R3 | W11 Cloudreef | Creature rescue and habitat materials |
| R3 | W12 Lantern Bay | Passenger routes, market and festival trade |
| R4 Astral Expanse | W13 Starpetal | Survey observatory, fragments |
| R4 | W14 Moonveil | Astronomical records, night scenery |
| R4 | W15 Frostbell | Ice garden, glass craft |
| R4 | W16 Echo Ruins | Archive, story clues and inscriptions |
| R5 Crown Archipelago | W17 Silkspire | Advanced sailcloth and luxury crafts |
| R5 | W18 Aether Forge | Late-game aircraft components |
| R5 | W19 Harmony Gardens | Community commissions and final gathering |
| R5 | W20 Atlas Crown | Sky Loom finale and legacy contracts |
World map reveals neighboring nodes only; no permanently missable island. Keep at most 3–5 islands visible in compact band, scroll/focus for others, overview map optional. Island unlock times, recipes and costs must be specified in economy revision. Each region offers a mini-finale visible in world art. No full reset at ending.

## 4. Twelve chapters
C01 First Connection — establish first route and restore Home.
C02 Winds Return — food/fiber network and wind beacon.
C03 The Prism Belt — discover crystal refining.
C04 Engines of Harmony — metal/tools and modular components.
C05 Rivers in the Sky — water and botanical supply chains.
C06 Life Above the Clouds — restore habitats, first creature sanctuary.
C07 Lanterns Across the Sea — community trade and passenger delivery.
C08 The Star Map — observatory and relic surveys.
C09 Echoes of the Past — assemble historical clues.
C10 Sails of the Future — advanced vessels and long-range network.
C11 A Thousand Small Lights — community restoration goals across regions.
C12 The Sky Loom — deliver finale materials, unlock free-play legacy goals.
No chapter relies on rare random events, cosmetic collection completion, or date-specific festivals. Each chapter should introduce one new mechanic, 2–5 meaningful tasks and visible environmental transformation. Existing tutorial remains vertical-slice baseline. Cost, prerequisites, and deterministic reward tables to be authored after direction approval.

## 5. Resource, building and vehicle budget
48 physical goods total: 15 baseline retained; 9 basic/extracted additions; 12 processing additions; 8 high-tier manufactured additions; 4 exploration/restoration additions. Each must have at least one gameplay sink, a source, storage rule and icon. Avoid useless inventory clutter. 90 recipes include existing 16; each has input/output, duration, worker requirement, building restriction and unlock. No circular dependency: at least one achievable acquisition path for every mandatory resource.
80 building types target: 12 raw production, 22 processing, 10 logistics, 10 housing/community, 8 research/exploration, 8 creature/garden, 10 landmarks/restoration facilities. Category assignment is exclusive for counting. Each building has a defined function or unique interaction; pure decor counted separately. Existing rules for local physical inventory and reservation integrity remain.
16 vehicle classes: 4 light scouts, 4 cargo carriers, 3 passenger/utility, 3 exploration, 2 heavy late-game. Distinguish at least two dimensions (capacity, speed, eligible mission, dock needs or unlock capability). No mandatory fuel upkeep. Passenger mechanics proposed as a separate job type using one ship/pilot, with no simultaneous cargo route; simple positive delivery rewards, no passenger harm or timer penalty. Prototype after core route tests. Preserve existing one-resource-per-route rule initially; multi-stop/mixed cargo not in commercial scope until explicitly approved.
20 occupations: 8 baseline plus 12 role/prop/assignment variations only when mechanics demand them; shared art rig. No forced daily work scheduling or starvation.

## 6. Event system — 100 distinct template concepts
Events must be optional opportunities; no forced popups, irreversible damage, failure of main quest or loss of stored resources. Not all 100 are detailed specifications yet. Use ten categories with ten unique templates. Each template gets stable ID, unique text, unlock gate, eligibility predicate, weight, cooldown, location, player choices, cost/reward, outcome, art reference, accessibility feedback, journal behavior and test. Weather-only events offer visual variation and are not counted as quests. Reuse illustrations/props rather than require 100 unique large scenes.
### Scheduling proposal
One opportunity every 10–20 simulation minutes on average while open, seeded scheduler with persistent last-run, no reroll on restart. Up to 3 pending optional cards; cap at one new card per 10 minutes. Quiet mode holds new cards in journal without toast. No event generation when offline; pending cards persist. Candidate gate by unlocked region and resident/vehicle/resources/collection; if no eligible event, skip. For rare events use unlockable variety, not long mandatory RNG waits. Avoid repeats by preferring unseen eligible templates; minimum 60 simulation minutes per repeatable template (longer per event if appropriate). One-time narrative events never repeat. Dismiss free, no penalty; optional missed events can recur where designed. Currency/reward spending uses atomic local stock rules of GDD. No pay-to-reroll.

### EV01–EV10 — Exploration / Khám phá
- EV001 — Cloud gap
- EV002 — Uncharted island signal
- EV003 — Drifting map
- EV004 — Ancient compass
- EV005 — Abandoned dock
- EV006 — Echo beacon
- EV007 — Traveling cartographer
- EV008 — Hidden waterfall
- EV009 — Floating garden
- EV010 — Lost expedition journal

### EV11–EV20 — Weather / Thời tiết
- EV011 — Gentle rain
- EV012 — Double rainbow
- EV013 — Golden tailwind
- EV014 — Cloud sea
- EV015 — Snow flurries
- EV016 — Falling stars
- EV017 — Aurora ribbon
- EV018 — Sunset glow
- EV019 — Morning fog
- EV020 — Rare cloud shapes

### EV21–EV30 — Trade / Thương mại
- EV021 — Wandering merchant
- EV022 — Timber request
- EV023 — Cloth exchange
- EV024 — Tool order
- EV025 — Tea tasting
- EV026 — Crystal collector
- EV027 — Traveling auction (fixed price, no gambling)
- EV028 — Surplus exchange
- EV029 — Festival supplier
- EV030 — Artisan commission

### EV31–EV40 — Transport / Vận tải
- EV031 — Express parcel
- EV032 — Passenger ferry
- EV033 — Rescue supplies
- EV034 — Prototype sail
- EV035 — Shared delivery
- EV036 — Airship parade
- EV037 — Long-distance order
- EV038 — Empty-return opportunity
- EV039 — Dock open day
- EV040 — Navigation trial

### EV41–EV50 — Residents / Cư dân
- EV041 — New neighbor
- EV042 — Birthday letter
- EV043 — Family reunion
- EV044 — Apprentice request
- EV045 — Builder's dream
- EV046 — Homesick traveler
- EV047 — Picnic
- EV048 — Lost keepsake
- EV049 — Letter of thanks
- EV050 — Retirement celebration

### EV51–EV60 — Creatures / Sinh vật
- EV051 — Cloud rabbit visit
- EV052 — Sky whale sighting
- EV053 — Paper butterfly migration
- EV054 — Nesting birds
- EV055 — Curious fox
- EV056 — Cloud jelly drift
- EV057 — Rare moth
- EV058 — Tiny dragon visit
- EV059 — Sky turtle migration
- EV060 — Creature photography

### EV61–EV70 — Festivals / Lễ hội
- EV061 — Lantern night
- EV062 — Harvest fair
- EV063 — Kite festival
- EV064 — Tea ceremony
- EV065 — Paper boat day
- EV066 — Cloud music
- EV067 — Winter lights
- EV068 — Spring blossoms
- EV069 — Starwatch party
- EV070 — Airship anniversary

### EV71–EV80 — Restoration / Khôi phục
- EV071 — Broken sign
- EV072 — Old bridge plan
- EV073 — Forgotten garden
- EV074 — Lighthouse lens
- EV075 — Windmill blueprint
- EV076 — Lost mosaic
- EV077 — Archive restoration
- EV078 — Fountain repair
- EV079 — Observatory lens
- EV080 — Community mural

### EV81–EV90 — Mystery / Bí ẩn
- EV081 — Mysterious letter
- EV082 — Singing crystal
- EV083 — Clockwork feather
- EV084 — Constellation clue
- EV085 — Sealed paper chest
- EV086 — Ancient inscription
- EV087 — Fragmented melody
- EV088 — Sleeping monument
- EV089 — Echo from the ruins
- EV090 — Lost sky language

### EV91–EV100 — Cosmetic & community / Đời sống
- EV091 — Garden contest
- EV092 — Balloon paint request
- EV093 — Postcard exchange
- EV094 — Housewarming
- EV095 — Market decoration
- EV096 — Photo opportunity
- EV097 — Miniature exhibition
- EV098 — Cloud sculptor
- EV099 — Seasonal outfit
- EV100 — Gratitude wall

### 6.1 Concrete event examples for review (10 of 100)
| ID | Trigger/eligibility | Player choice | Outcome / limits |
|---|---|---|---|
| EV001 | I02 active, unused balloon available | send scout to cloud gap for 4 Provisions; or ignore | 90s mission, first postcard once; repeat variant 8 Coins; pilot reserved |
| EV013 | C2+, at least one route | select route or dismiss | next 2 outbound trips +10% speed, no stacking, no cost |
| EV021 | C1+, Home ≥6 available Timber | exchange 6 Timber or decline | +12 Coins once per instance, 60m cooldown |
| EV031 | Home and adjacent activated island, free ship/pilot | deliver 4 Provisions once to requested island | +12 Coins upon validated delivery, no failure deadline; reserves actual stock |
| EV041 | spare housing capacity | welcome resident or decline | one new resident at chosen island, capacity check; no fee |
| EV051 | Sanctuary active, unseen creature | offer 4 local Provisions or defer | deterministic next eligible cloud rabbit entry, one-time entry; no stat buff |
| EV061 | Lantern Bay active, 4 Cloth available locally | donate cloth or decline | lantern decoration once; later repeat gives 15 Coins |
| EV071 | activated island with damaged sign | consume 3 Timber locally or defer | sign visually repaired; 5 Coins once per island |
| EV081 | Astral region unlocked | read letter and choose survey clue | journal clue, no cost, no random chapter dependency |
| EV091 | botanical area active, 3 decorations placed | submit garden or decline | cosmetic ribbon, once; later photo-only |
These numbers are proposed and not balanced. For event deliveries, a delivery job is exclusive to its ship; reserved cargo cannot be double-spent. Never consume goods merely on card selection unless confirmation states it. Visual weather effects do not modify core economy except optional explicitly displayed bonuses.

## 7. Quest structure — 150 authored definitions target
| Group | Count | Meaning |
|---|---:|---|
| Tutorial | 12 | teach actual controls without filler |
| Main chapter objectives | 36 | 12 chapters, average 3 authored objectives |
| Island restoration side objectives | 30 | 20 islands, selected multi-stage local stories |
| Resident stories | 30 | 10 core characters × 3 narrative steps |
| Logistics challenges | 18 | distinct routing situations, no arbitrary grinding |
| Exploration and collections | 14 | clues, surveys, habitat restoration |
| Endgame legacy objectives | 10 | network efficiency and community showcase |
| Total | 150 | events, achievements and repeat contracts excluded |
Repeatable contracts use separate procedural instance system: handcrafted order templates with allowed resource pool, unlocked island, quantity bands, difficulty, reward table, no expiry. Target 24 contract templates; generated orders do not inflate authored quest count.
Every quest has ID, narrative motivation, unlock, required action, target island, objective type, current/cumulative progress, reward, fail/recovery rules, next link, acceptance test. Examples:
- Resident arc: Pip's Dream — repair his workshop → deliver tools → craft a personalized sail, unlock skin and story.
- Logistics: A Busy Harbor — sustain three different routes delivering in a rolling 5-minute window, reward dock sign.
- Restoration: A Garden in the Fog — supply water/wood to a dormant garden, place a landmark, watch flora return.
- Exploration: The Missing Constellation — complete three deterministic clue surveys, assemble a star chart, unlock decorative sky pattern.
- Legacy: The Living Archipelago — maintain a network serving every region; cosmetics and journal title only.
No mandatory quests require a player to keep the game active at a specific clock time. All critical reward paths deterministic and repeatable/recoverable as applicable. Never count a generated quest variation as a new authored quest.

## 8. Retention and attention budget
Daily calendar example: week 1 settle Greenwake and Prism Belt; week 2–3 explore trade, creatures, residents; later weeks restore Astral/Crown and complete optional collections. Not time gates: player progression depends on actions and simulated production, not number of calendar days. First session still teaches route and restoration quickly. Offer 30–90 seconds of optional interaction after idle intervals; no obligation to interact every interval. Long-term targets: restore 20 islands, complete 12 chapters, fill journal, collect creatures/skins, personalize island dioramas, create a self-sufficient network. Use player playtest and telemetry to decide if additional content is meaningful rather than just more resource grinding.

## 9. Asset implications and scope gates
Reuse layered paper ground kit, environment modules, building bases, roof/trim variations, vehicle rig modules, common character rigs and occupation props. Each region gets distinct silhouette, palette, landmark and a few unique scenery elements. 100 event templates should share ~20 event illustration/prop families with specific additions only when needed. 200 decorations can combine ~40 genuinely distinct base objects with meaningful visual variants; count as individual cosmetics, not as 200 distinct mechanical assets. Art catalog still requires exact dimensions, anchors, states, export conventions and licensing after art direction. No mass asset generation now.
M1: validate core loop with existing three islands. M2: prove 4-region minimum can support deeper economy without overload. M3: validate commercial minimum through first full campaign and QA. M4: choose whether to ship expanded target together or as content updates, based on production capacity and actual playtest. All content metrics remain proposals; no code or art changes. Keep original v0.1 GDD as the vertical-slice reference; the expanded campaign content pack defines the approved direction. Detailed economy tuning remains subject to validation. Next authoring step after approval: full island-by-island unlock/cost matrix, 48 resource catalog, building/recipe catalog, all 100 event records, 150 quest records, and corresponding acceptance cases. This document itself is not those fully specified catalogs.
