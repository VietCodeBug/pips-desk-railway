# Achievement Catalog — 75 achievements
Version 0.6 | English (US) | Design draft
Achievements are permanent in-game milestones shown in Sky Journal. Microsoft Store / Xbox achievement integration is not assumed or required; platform certification and integration must be evaluated separately by release engineering. No currency reward, new cosmetic ownership, gameplay bonus or new progression gate. Unlocks are optional, never required to finish the story, never reset after demolition or sale. Each record has stable ACH###, English title, visible condition description, category, icon art brief and once-only unlock. No paid achievements, daily streaks, clock manipulation checks, or requirement to keep the game open for arbitrary real-world hours.
## Tracking contract
Cumulative counters use authoritative completed transactions (produce only finished recipes, cargo only successful unload, contracts only paid completion, distinct source IDs persisted). Count offline simulation exactly as active when corresponding operation qualifies. Quest-bound unlocks check persistent quest completion, not merely accepting or replaying dialogue. Existing save migration: reconstruct durable ownership/quest state from save, counters only from known history; unknown history starts from available count, never invent progress. Activation includes W01 initial, no duplicates. "Own" counts distinct permanent IDs (default ship livery excluded from SK). Ship class ownership checks actual current fleet but earned ACH persists. Events resolved count once per distinct EV when successful action or intentional inspect/watch completes; dismissal, auto-timeout and mere card creation do not count. EV-only rewards available by fallback but fallback is not event resolution. All achievements that need events remain optional; no 100/100 event achievement. Story+travel = KEY+COL only, wildlife separate.
UI displays progress for numerical achievements, unlocked date optional local record, notification once when first awarded (quiet mode suppresses toast but preserves journal). Hidden spoilers: until C12 start, The Skykeeper title visible but its description displayed as "Continue the main story." Other descriptions are visible. Icon IDs ART_ACH###_ICON, source 64×64 RGBA, 24–32 logical display. Reuse existing approved inventory silhouettes, landmark icons and motifs with shared circular paper badge frame rendered in UI; no need to generate 75 independent scenes. No baked letters or numbers. Icon briefs below are specific motif references, not generated files. All numbers are proposed long-term design targets, not tested engagement data.
| ID | English title | Category | Unlock / English description | Icon art brief |
|---|---|---|---|---|
| ACH001 | First Connection | Story | Complete MSQ003. | Orange docklight |
| ACH002 | Winds Return | Story | Complete MSQ006. | Teal windmill |
| ACH003 | A Sky of Many Colors | Story | Complete MSQ009. | Three-tone prism |
| ACH004 | Engines of Harmony | Story | Complete MSQ012. | Copper gear and teal sail |
| ACH005 | Rivers in the Sky | Story | Complete MSQ015. | Blue waterfall |
| ACH006 | A Place to Rest | Story | Complete MSQ018. | Cloud rabbit in a nest |
| ACH007 | Lanterns Across the Sea | Story | Complete MSQ021. | Crimson lantern arch |
| ACH008 | Written in the Stars | Story | Complete MSQ024. | Telescope and gold star |
| ACH009 | Echoes of the Past | Story | Complete MSQ027. | Violet archive tablet |
| ACH010 | Sails of the Future | Story | Complete MSQ030. | Gold and teal launch ring |
| ACH011 | A Thousand Small Lights | Story | Complete MSQ033. | Five-color flower circle |
| ACH012 | The Skykeeper | Story | Complete MSQ036. | Ivory crown with five ribbons |
| ACH013 | A Wider Sky | Story | Complete TUT012. | Two little islands and route ribbon |
| ACH014 | The Story Continues | Story | Complete END010. | Open journal and rising sun |
| ACH015 | Every Little Chapter | Story | Complete all 36 MSQ objectives. | Twelve folded paper pages |
| ACH016 | Beyond the Clouds | Exploration | Reveal Whisperwood (W02). | Forest silhouette emerging from mist |
| ACH017 | A New Landing | Exploration | Activate 3 islands, including Home. | Three landing flags |
| ACH018 | Across the Greenwake | Exploration | Activate W01–W04. | Sage four-island map |
| ACH019 | The Prism Trail | Exploration | Activate W05–W08. | Lavender crystal map |
| ACH020 | A Sea of Mist | Exploration | Activate W09–W12. | Blue waterfall map |
| ACH021 | The Astral Expanse | Exploration | Activate W13–W16. | Indigo crescent map |
| ACH022 | The Crown Awaits | Exploration | Activate W17–W20. | Gold crown-shaped map |
| ACH023 | Twenty Little Worlds | Exploration | Activate all 20 islands. | Twenty dots linked by colored ribbons |
| ACH024 | A Curious Sky | Exploration | Complete 5 distinct EXP quests. | Compass and folded postcard |
| ACH025 | The Cartographer | Exploration | Complete all 14 EXP quests. | Rolled map with compass rose |
| ACH026 | Special Delivery | Logistics | Complete first cargo unload. | Tiny crate and check |
| ACH027 | A Full Basket | Logistics | Deliver 8 Timber in one cargo trip. | Eight-log motif in basket |
| ACH028 | A Little Reserve | Logistics | Complete LOG004. | Four logs beside a crate |
| ACH029 | Two Ribbons | Logistics | Complete LOG002. | Two crossed route ribbons |
| ACH030 | Heavy Lifting | Logistics | Complete LOG003. | Ochre cargo balloon |
| ACH031 | A Tidy Queue | Logistics | Complete LOG005. | Two dock pennants |
| ACH032 | A Faster Dock | Logistics | Complete LOG006. | Crane hook with small clock |
| ACH033 | A Long Way Home | Logistics | Complete LOG011. | Long dotted route over clouds |
| ACH034 | All Aboard | Logistics | Complete MSQ020. | Two ferry seats |
| ACH035 | A Returning Friend | Logistics | Complete LOG012. | Two tickets with curved arrow |
| ACH036 | The Timber Century | Logistics | Complete END003. | Wooden crate with three log rings |
| ACH037 | Five Working Routes | Logistics | Complete END002. | Five overlapping route lines |
| ACH038 | Five Regions Connected | Logistics | Complete LOG018. | Five region pennants |
| ACH039 | A Thousand Arrivals | Logistics | Complete 1000 cargo unload transactions cumulatively. | Gold dock stamp and many route dots |
| ACH040 | A Fleet of Friends | Logistics | Own at least 6 distinct vehicle classes simultaneously. | Six miniature ship silhouettes |
| ACH041 | First Harvest | Production & Economy | Complete first Garden recipe cycle. | Sage leaf and lunch parcel |
| ACH042 | A Working Workshop | Production & Economy | Produce 4 Planks cumulatively. | Three honey-brown boards |
| ACH043 | Woven Together | Production & Economy | Produce 20 Cloth cumulatively. | Ivory cloth with blue hem |
| ACH044 | Good Metal | Production & Economy | Produce 20 Ingots cumulatively. | Two copper ingots |
| ACH045 | Tools of the Trade | Production & Economy | Produce 20 Tools cumulatively. | Teal wrench and hammer |
| ACH046 | A Quiet Cup | Production & Economy | Produce 20 Tea cumulatively. | Cream steaming cup |
| ACH047 | A Different Recipe | Production & Economy | Complete any one P050–P090 alternative recipe. | Two arrows and folded recipe card |
| ACH048 | Master of Materials | Production & Economy | Produce each of the 48 distinct physical goods at least once. | Grid of four material silhouettes |
| ACH049 | Room for More | Production & Economy | Build a Warehouse (B19). | Cream shed with stacked crates |
| ACH050 | Better by a Little | Production & Economy | Upgrade any production building to L2. | Two paper roof trim layers |
| ACH051 | Crafted to Last | Production & Economy | Upgrade any production building to L3. | Three gold-edged roof layers |
| ACH052 | A Growing Island | Production & Economy | Complete any paid +2 slot expansion, or final +1 expansion. | Unfolding land shelf |
| ACH053 | A Welcome Neighbor | Production & Economy | Recruit one resident through added housing capacity. | Cream cottage and waving paw |
| ACH054 | A Fair Trade | Production & Economy | Complete 10 renewable CT contracts cumulatively. | Paper contract and coin |
| ACH055 | A Living Economy | Production & Economy | Complete 100 renewable CT contracts cumulatively. | Stack of contracts and coins |
| ACH056 | A Memory Kept | Collection & Creatures | Own first COL entry. | Cream postcard with cloud motif |
| ACH057 | The Collector's Shelf | Collection & Creatures | Own 10 unique KEY+COL entries. | Wooden shelf with cards |
| ACH058 | A Book of Journeys | Collection & Creatures | Own 40 unique KEY+COL entries. | Half-filled travel album |
| ACH059 | Every Little Memory | Collection & Creatures | Own all 80 KEY+COL entries. | Full journal with gold clasp |
| ACH060 | A Cloud Rabbit | Collection & Creatures | Discover CR001. | Ivory rabbit cloud tail |
| ACH061 | A Gentle Giant | Collection & Creatures | Discover CR002. | Blue sky whale |
| ACH062 | Little Wild Neighbors | Collection & Creatures | Discover 10 distinct CR entries. | Rabbit bird and butterfly |
| ACH063 | A World of Wildlife | Collection & Creatures | Discover all 40 CR entries. | Four creature silhouettes in circle |
| ACH064 | A Moment of Wonder | Collection & Creatures | Resolve 10 distinct EV templates (non-dismissed). | Small star and event card |
| ACH065 | A Sky Full of Stories | Collection & Creatures | Resolve 50 distinct EV templates (non-dismissed). | Stack of colorful event cards |
| ACH066 | A Bench for Two | Decoration & Community | Place first owned DEC on an island. | Wooden bench |
| ACH067 | Make It Yours | Decoration & Community | Own 20 distinct DEC items. | Flower pot and sign |
| ACH068 | A Little Collection | Decoration & Community | Own 100 distinct DEC items. | Five tiny decor silhouettes |
| ACH069 | A World Made Yours | Decoration & Community | Own all 200 DEC items. | Decorated floating island |
| ACH070 | A Sail of Your Own | Decoration & Community | Equip any non-default SK on a compatible ship. | Sage balloon with coral stripe |
| ACH071 | A Colorful Fleet | Decoration & Community | Own 20 distinct SK items. | Three patterned sail swatches |
| ACH072 | Every Color of the Sky | Decoration & Community | Own all 60 SK items. | Five-color sail fan |
| ACH073 | Little Homes Everywhere | Decoration & Community | Complete END008. | Twenty little house silhouettes |
| ACH074 | Friends in Every Region | Decoration & Community | Complete END004. | Five joined paper leaves |
| ACH075 | The Festival of Lights | Decoration & Community | Complete END006. | Five warm lanterns |
## Validation
ACH unlock evaluation must be idempotent, save-backed, independent of notification. Verify completed quest migration, offline counter increments, duplicate cosmetic source, failed purchase/no unlock, threshold exact boundary, event dismissal, ownership change and journal replay. These are design requirements, not executed tests. 
