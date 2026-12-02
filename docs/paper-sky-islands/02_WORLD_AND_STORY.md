# PAPER SKY ISLANDS — Narrative & Campaign Bible

> **V0.8 owner direction (2026-12-02):** Original pixel art, one continuous active region, click-to-move avatar, events and minimap fast travel supersede conflicting old camera, island display, art and interaction rules. See [Region Exploration Redesign](18_REGION_EXPLORATION_REDESIGN.md). Preserve existing IDs, narrative and economy unless explicitly revised. Paper-cut exports are retired; prior state retained in archive/paper-cut-v2-20261202.

Version 0.2 | 2026-12-02 | Approved expanded scope; authored content draft for review
All player-facing text is English (US). All asset briefs are English. Original world, characters and terminology; do not copy third-party game assets. No code or generated artwork in this pack.

## Canon and player promise
**Store hook:** A tiny world above your taskbar. Connect floating islands with little airships, rebuild forgotten villages, and uncover the story of a sky that once sang together.
**Genre:** Cozy sky logistics and restoration. The player is the Skykeeper, a new keeper of Cloudhaven's Wind Beacon. The player names their settlement, but the canonical island remains Cloudhaven. The player is not an on-screen avatar.
**Premise:** The Great Gale shattered the network of resonant paper sails that kept the islands connected. It did not destroy the people or their homes outright; it scattered routes and knowledge. The Sky Loom is an ancient cooperative navigation device, not a weapon. Each island possesses a part of the knowledge needed to restart it. The mystery is why the Loom stopped responding: its independent stations were tuned to one identical note, and the Gale pushed that note beyond a safe range. The solution is a network of different, complementary notes. The moral is cooperation without uniformity, not conquest.
**Tone:** Warm, hopeful, lightly humorous. No death, cruelty, war, forced urgency or moral punishment for leaving the game idle. Short dialogue (1–3 bubbles per scene). The journal preserves dialogue and objectives. No long blocking cutscene. The story is conveyed through actual restoration, visible residents, changing skyline and deliveries.
**Visual canon:** Side-on layered cardstock dioramas with visible cut edges, soft offset shadows, matte grain, simple readable silhouettes. Characters are small anthropomorphic animals (proposed art direction for review); creatures are magical sky wildlife, not workers. A chapter unlock adds a visible folded layer, restores a color or lights a landmark. See character and item catalogs for precise asset briefs.

## Opening cinematic / SC000
Visual: Three wide paper panels, no longer than 12 seconds total, skippable; captions remain in journal.
1. An old paper map showing ribbons between islands. Narrator: "Once, the islands sang to one another across the clouds."
2. Wind lifts the ribbons away. Lanterns dim, routes break. Narrator: "Then came the Great Gale, and the sky grew quiet."
3. Close on a tiny dock, a patched balloon and Pip holding a folded map. Pip: "We still have a little island. And a little balloon. That's enough to begin, isn't it?"
Title: PAPER SKY ISLANDS. Button: Begin.
Asset brief: MAP_OLD, FX_PAPER_GALE (loose ribbons, no destruction), I01_BASE, V01_PATCHED, NPC001. All composited from gameplay layers where possible. Reduced motion uses three still panels.

## Campaign gates and island sequence
Campaign IDs W01–W20 are canonical for this expanded content pack. Legacy I01–I08 map to W01, W02, W03, W05, W06, W09, W13, W20 respectively; do not create duplicate islands. Keep existing vertical-slice data unchanged until engineering explicitly migrates IDs. Chapter C01–C12 in this pack supersedes the seven-chapter narrative for expanded campaign. Unlock means the expedition target is selectable, not that the island is already activated; landing materials must be delivered physically. Exact new costs and cycle times require the expanded economy matrix; use existing v0.1 values for the first three islands. Main quest milestones are deterministic and do not depend on events, cosmetics, rare creatures or real-world date. Every new island exposes an optional local restoration.

| Chapter | Islands unlocked by this chapter | Mechanics introduced | Exit landmark |
|---|---|---|---|
| C01 First Connection | W02 Whisperwood (W01 starts open) | garden, local stock, scout cargo | Cloudhaven Docklight |
| C02 Winds Return | W03 Amberfields, W04 Windmill Reach | craft, second ship, cloth, dock improvements | Windmill Beacon |
| C03 The Prism Belt | W05 Prismreach, W07 Slatefall | raw crystal, stone, refining | Prism Lens |
| C04 Engines of Harmony | W06 Copperwind, W08 Gearhaven | metal, tools, aircraft parts | Harmony Engine |
| C05 Rivers in the Sky | W09 Mistwater, W10 Lotus Drift | water, herbs, tea, pigments | Rainheart Reservoir |
| C06 Life Above the Clouds | W11 Cloudreef | habitats and creature journal | Cloudreef Sanctuary |
| C07 Lanterns Across the Sea | W12 Lantern Bay | passengers, trade contracts | Lantern Market Gate |
| C08 The Star Map | W13 Starpetal, W14 Moonveil | deterministic surveys, star chart | Starpetal Observatory |
| C09 Echoes of the Past | W15 Frostbell, W16 Echo Ruins | glass, archive, ancient records | Echo Archive |
| C10 Sails of the Future | W17 Silkspire, W18 Aether Forge | advanced fabrics, modular ships | Aether Launch Spire |
| C11 A Thousand Small Lights | W19 Harmony Gardens | multi-region community commission | Harmony Circle |
| C12 The Sky Loom | W20 Atlas Crown | final network commission and free play | Sky Loom |
W07 precedes W06 in unlock order intentionally. Travel distance in expanded world must use fixed map edges/index, not chapter number; existing 15s adjacent baseline remains prototype reference.

## Twelve chapters — scene, action, and payoff
### C01 — First Connection
**Story:** Pip (NPC001) and Wren (NPC002) are the last active caretakers at Cloudhaven. A torn pennant points toward Whisperwood. Fern (NPC003) has timber but no way to deliver it.
**Start:** Pip: "A dock is only useful if someone comes home to it." Wren: "I'll fly. You tell me where."
**Gameplay:** Teach build Garden, collect automatically, launch expedition, repair Whisperwood landing, build Lumber Camp, assign Fern, set Timber route to Cloudhaven, restore Docklight. Three main objectives follow tutorial rather than repeat its reward.
**Climax:** The first shipment arrives; a folded orange dock lantern opens. Fern: "Look at that. We have neighbors again."
**Exit:** Docklight active, Workshop unlocked, engineer arrives, C02 available. Asset: repaired dock, warm light, Scout Balloon loaded/empty, three NPC poses.
### C02 — Winds Return
**Story:** Millie (NPC005) has grain but her windmill turns too slowly. Reed (NPC007) can hear the original beacon in the sails.
**Start:** "The wind hasn't forgotten us. We just need to give it something to turn."
**Gameplay:** Make Planks, expand housing for a second pilot, craft second Scout Balloon, activate Amberfields and Windmill Reach, produce Fiber and Cloth, establish Provisions route and rebuild Windmill Beacon. Tutorial Home Wind Beacon is a precursor, not an extra mandatory landmark cost.
**Climax:** A large paper windmill unfurls; colored pennants point toward Prism Belt.
**Exit:** Cargo Balloon and Prism Belt exploration available. Asset: wheat strips, folding windmill sails, woven cloth, amber fields.
### C03 — The Prism Belt
**Story:** Luma (NPC009) discovers that crystals preserve wind tones. Slate (NPC013) offers stone foundations for a new lens.
**Start:** "Every crystal has a different hum. Listen closely."
**Gameplay:** Explore Prismreach/Slatefall, activate their docks, extract Raw Crystal and Stone, refine crystal after repair of initial quarry stabilizer (not gated by final lens), ship materials to Prismreach, install Prism Lens.
**Climax:** Paper crystal layers light in different colors; a new route line appears.
**Exit:** Swift Glider and metal district unlocked. Asset: translucent-cut crystal look, quarry, stone terraces, lens.
### C04 — Engines of Harmony
**Story:** Copper (NPC011) and Tinker (NPC015) disagree about speed versus reliability. The player connects them rather than choosing a loser.
**Start:** Copper: "A sturdy engine beats a fast one." Tinker: "Or we could build both."
**Gameplay:** Activate Copperwind and Gearhaven; mine Ore, make Ingots, Tools, Gears and Hull Panels; improve docks, deliver parts and assemble Harmony Engine.
**Climax:** A tiny mechanical bird turns the engine's crank; workshop windows glow.
**Exit:** Merchant Airship and Mistwater route. Asset: layered copper pipes, gears, workshop silhouette, test airship.
### C05 — Rivers in the Sky
**Story:** Brook (NPC017) remembers a time when waterfalls watered gardens across the islands. Lotus (NPC019) has seeds waiting for water.
**Start:** "A garden can wait a long time for rain. I'd rather not make it wait any longer."
**Gameplay:** Activate Mistwater and Lotus Drift; build Rain Collector, Herb Garden, Greenhouse, Tea House; deliver Water, Herbs, Stone and Planks; restore Rainheart Reservoir. Optional dyes and botanical goods.
**Climax:** A paper waterfall unfolds and opens bright flower layers.
**Exit:** Cloudreef expedition and wind-research perk. Asset: water ribbons, layered lotus flowers, reservoir terraces.
### C06 — Life Above the Clouds
**Story:** Reef (NPC021) spots migrating creatures that no longer have a safe place to rest. Nobody needs to capture or cage them.
**Start:** "If we build somewhere quiet, perhaps they'll visit us."
**Gameplay:** Activate Cloudreef; build habitat from deterministic plant and fabric goods, deliver Nectar and Water, open first creature journal entry automatically. Restore Cloudreef Sanctuary. Optional creature visits use events, not chapter gates.
**Climax:** A Cloud Rabbit settles beside a paper nest; more silhouettes pass in background.
**Exit:** Passenger and community trade mechanics. Asset: nests, sanctuary, Cloud Rabbit, migratory bird.
### C07 — Lanterns Across the Sea
**Story:** Lantern (NPC023) wants to reunite distant friends. Passenger ferries supplement freight routes.
**Start:** "Cargo keeps a town alive. Visitors make it feel like home."
**Gameplay:** Activate Lantern Bay, build Ferry Terminal and Market Hall, complete a guaranteed passenger request (no expiration), fill a fabric/tea market commission, restore Lantern Market Gate.
**Climax:** Lanterns unfold along the shore while travelers greet each other.
**Exit:** Astral expeditions. Asset: ticket, passenger seats, stall awnings, lantern strings.
### C08 — The Star Map
**Story:** Nova (NPC025) notices that old stars and beacon tones form a map. Selene (NPC027) keeps a missing set of observations.
**Start:** "The sky hasn't changed as much as our maps have."
**Gameplay:** Activate Starpetal and Moonveil; build Survey Observatory and Night Archive, supply Refined Crystal and Provisions, earn Relic Fragments and Star Charts through repeatable deterministic recipes, assemble the Starpetal Observatory.
**Climax:** Cut-paper star lines connect old beacon positions.
**Exit:** Frostbell and Echo Ruins. Asset: rotating star disc, telescope, chart, layered night sky.
### C09 — Echoes of the Past
**Story:** Frost (NPC029) salvages old glass; Echo (NPC031) translates archive plates. The record reveals the Loom was tuned to a single note.
**Start:** Echo: "The old keepers weren't careless. They were listening to only one sound."
**Gameplay:** Activate Frostbell/Echo Ruins; produce Glass and Archive Ink, restore archive panels with deterministic relic deliveries, read three guaranteed records, restore Echo Archive.
**Climax:** The old map shows independent colors instead of one ribbon. No villain reveal.
**Exit:** Silkspire and Aether Forge. Asset: translucent frost layers, cut-script plaques, archive, historical map.
### C10 — Sails of the Future
**Story:** Silkie (NPC033) weaves flexible sails; Aster (NPC035) demonstrates a different engine resonance.
**Start:** "The best sail isn't the stiffest one. It's the one that knows how to bend."
**Gameplay:** Activate both islands; manufacture Reinforced Cloth, Resonant Coil and Aether Core; craft an advanced utility ship and make a guaranteed demonstration delivery; restore Aether Launch Spire. Ship upgrade is not a random drop.
**Climax:** A multi-color sail opens in a test flight.
**Exit:** Harmony Gardens. Asset: folding sail, multi-color seams, resonance rings, launch tower.
### C11 — A Thousand Small Lights
**Story:** Clover (NPC037) asks every region for a contribution: not identical goods, but what each does best.
**Start:** "Bring us something only your island knows how to make."
**Gameplay:** Activate Harmony Gardens; establish commissions for five distinct goods from four previously active regions plus Harmony Gardens' own Garden Bouquet; fulfill all at local storage; restore Harmony Circle. No requirement to keep every route simultaneously active.
**Climax:** Small lights travel along five ribbons; residents exchange greetings.
**Exit:** Atlas Crown revealed as deterministic expedition destination. Asset: plaza, paper flower garlands, region pennants.
### C12 — The Sky Loom
**Story:** Sol (NPC039) guards the dormant Loom; Mira (NPC040) finds the final maintenance notes. The player brings the recovered technologies and knowledge together.
**Start:** Sol: "We tried to make the sky sing one note." Mira: "What if we let it sing all of them?"
**Gameplay:** Activate Atlas Crown; deliver final mechanical, textile, crystal, record and community goods (see quest catalog; tuning pending), restore Sky Loom, choose cosmetic color arrangement and settlement motto (optional). Final commission never consumes unique one-time lore unlocks.
**Finale SC012:** Paper layers open across the map; five colored ribbons resonate separately then harmonize. Pip: "We didn't put the old sky back together. We made room for a new one." Wren: "And tomorrow? Another little flight."
**Endgame:** Title Skykeeper, flagship blueprint, repeatable legacy contracts, all existing islands/stock/routes retained. Button: Keep Flying. Replay finale from journal without granting rewards. Asset: multi-layer Loom, color ribbons, celebration, credits panel.

## Island visual and gameplay briefs
| ID | Name / Region | Silhouette and palette | Landmark, mechanical identity |
|---|---|---|---|
| W01 | Cloudhaven / Greenwake | wide rounded grass shelf, cream houses, sage and terracotta | Docklight; home hub |
| W02 | Whisperwood / Greenwake | stepped forest shelf, tall pine and oak silhouettes, moss | Whisperwood Grove; timber |
| W03 | Amberfields / Greenwake | flat golden field shelf, round hay and wheat rows | Amber Mill; food and fiber |
| W04 | Windmill Reach / Greenwake | narrow high ridge, large radial sails, teal pennants | Windmill Beacon; wind/docks |
| W05 | Prismreach / Prism Belt | angular purple shards and blue facets | Prism Lens; crystal refinement |
| W06 | Copperwind / Prism Belt | warm copper terraces and mine entrance | Copper Foundry; metal/tools |
| W07 | Slatefall / Prism Belt | stepped grey-blue quarry and cream ceramic kilns | Stone Arch; stone/clay |
| W08 | Gearhaven / Prism Belt | workshop roofs, giant paper gears, mustard/copper | Harmony Engine; parts |
| W09 | Mistwater / Mistwater Sea | cascading blue ribbon waterfalls and bowl basin | Rainheart Reservoir; water |
| W10 | Lotus Drift / Mistwater Sea | pond shelf, lotus discs, greenhouse | Lotus Conservatory; plants/dyes |
| W11 | Cloudreef / Mistwater Sea | scalloped pastel reef, nests and soft cloud tufts | Cloudreef Sanctuary; habitat |
| W12 | Lantern Bay / Mistwater Sea | market dock, striped awnings, crimson lanterns | Lantern Market Gate; passengers/trade |
| W13 | Starpetal / Astral Expanse | crescent platform, telescope, indigo/rose flowers | Starpetal Observatory; relic surveys |
| W14 | Moonveil / Astral Expanse | pale crescent and dark blue roofs | Moon Archive; records |
| W15 | Frostbell / Astral Expanse | snowy ledges, glass facets, silver evergreen | Frostbell Glasshouse; glass |
| W16 | Echo Ruins / Astral Expanse | broken arch and layered tablets, muted violet | Echo Archive; historical clues |
| W17 | Silkspire / Crown Archipelago | vertical terraces with ribbons, blush/cream | Silk Loom; advanced cloth |
| W18 | Aether Forge / Crown Archipelago | concentric gold teal rings and launch platform | Aether Launch Spire; advanced parts |
| W19 | Harmony Gardens / Crown Archipelago | rounded flower plaza, five-color pennants | Harmony Circle; community commission |
| W20 | Atlas Crown / Crown Archipelago | broad crown-shaped island and central folded monument | Sky Loom; finale |
Asset states per island: concealed cloud silhouette, revealed/dormant, dock active, restored. Keep base land and functional slots at same anchor coordinates. Separate landmark layers and visual changes. No baked UI labels. All island assets require side-on camera, transparent background, common lighting and scale guide; exact pixel dimensions to be decided in art direction.

## Writing and implementation rules
Every chapter scene has SC ID, speaker NPC ID, English line, trigger once, skippable flag, replay from journal; story text must not replace quest logic. Use stable IDs for quests/items/events and localization keys derived from them. Exact English spelling is canonical; player settlement name is a substitution token. No mandatory player choices with hidden negative outcomes. Use verbs Explore, Build, Assign, Deliver, Restore, Claim consistently. Chapter transitions only after deterministic milestones. All reward/cost amounts in subsequent draft catalogs are initial values for balancing, not tested economy.
