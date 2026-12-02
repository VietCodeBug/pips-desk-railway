# Building Catalog — 80 building types
Version 0.3 | Expanded gameplay design | English display names and art briefs | Costs provisional
This catalog counts 80 named functional types including core services and four landmark entries. It does not count skins, upgrades, decorations, or repeated structures. Other world landmarks defined in 02_WORLD_AND_STORY.md are fixed island scenery with restoration interactions, not additional buildable types. Functional category distribution is revised from the early proposal to match the actual 48 goods (more dedicated production stations); the approved total is unchanged. B01–B25 preserve original IDs, with expanded-world location/gate changes explicitly documented here. Old vertical-slice remains separate. C = Coins (global); R01–R48 = local physical goods. ALL = any activated island. Cxx = chapter started, not completed, unless explicitly marked. Build only at allowed activated island; all costs consumed locally and wallet fee globally. No slot/worker for included services or landmark. Landing creates B01+B02, consumes activation fee only, no separate build charge. B21/B25 are built-in Home dock services. B22/B78/B79/B80 are landmark instances with costs in main quests; not purchasable twice. W04 B78 is a fixed terrace visual, its name in quest UI remains Windmill Beacon. W19 B79 and W20 B80 names match quest. Build cost/slot count/worker requirement must be checked atomically; assigned production only, no passive goods unless recipe active. One selected recipe per production station. Service effects are capped and nonstacking unless explicitly stated; all service effects optional except ferry terminal at destination (origin W01 built-in boarding unlocks at MSQ019, optional B59 improves visuals). No mandatory cosmetic dependency.
## Building definitions
| ID | English name | Allowed location | Unlock | Cost | Workers | Slots | Type | Mechanical function | English asset brief |
|---|---|---|---|---|---:|---:|---|---|---|
| B01 | Dock | ALL | landing | included | 0 | 1 | Service | FIFO loading/unloading; 5s handling, upgrade 3s | Wooden paper pier, rope bollards, teal pennant |
| B02 | Depot | ALL | landing | included | 0 | 1 | Service | 100 capacity per physical resource | Cream shed, stacked crates, wide sliding door |
| B03 | Garden | ALL | C01 | 4 R01 + 5C | 1 | 1 | Production | Provisions | Raised sage bed, three leafy rows, watering can |
| B04 | Lumber Camp | W02 | C01 | 4 R01 + 5C | 1 | 1 | Production | Timber | Rust cabin, sawbuck, log stack |
| B05 | Workshop | W01,W08 | C01 complete | 8 R01 + 10C | 1 | 1 | Production | Planks | Cream workshop, saw table, blue shutters |
| B06 | Field | W03 | C02 | 6 R01 + 8C | 1 | 1 | Production | Provisions | Golden crop rows, low fence |
| B07 | Fiber Farm | W03 | C02 | 6 R01 + 10C | 1 | 1 | Production | Fiber | Ivory cotton-like tufts, ochre shed |
| B08 | Loom | W03,W17 | C02 | 6 R03 + 12C | 1 | 1 | Production | Cloth | Blue roof, shuttle and hanging cloth |
| B09 | Crystal Quarry | W05 | C03 | 6 R01 + 12C | 1 | 1 | Production | Raw Crystal | Violet crystal ledge, small lift |
| B10 | Crystal Refinery | W05 | C03 | 6 R03 + 15C | 1 | 1 | Production | Refined Crystal; unlocked on W05 activation | Cyan furnace lens, lavender roof |
| B11 | Stone Pit | W07,W05 | C03 | 6 R01 + 8C | 1 | 1 | Production | Stone; W05 allowed for prototype | Slate terraces, small cart |
| B12 | Ore Mine | W06 | C04 | 8 R01 + 15C | 1 | 1 | Production | Ore | Copper-flecked mine arch, paper rails |
| B13 | Foundry | W06 | C04 | 8 R03 + 20C | 1 | 1 | Production | Ingots | Rounded copper chimney, warm forge aperture |
| B14 | Toolsmith | W06 | C04 | 6 R03 + 15C | 1 | 1 | Production | Tools | Anvil, teal sign, hammer silhouette |
| B15 | Rain Collector | W09 | C05 | 8 R01 + 12C | 1 | 1 | Production | Water | Blue funnel roof and layered reservoir tank |
| B16 | Herb Garden | W09,W02 | C05 | 4 R01 + 8C | 1 | 1 | Production | Herbs | Three green sprigs in raised beds |
| B17 | Tea House | W09,W01 | C05 | 6 R03 + 15C | 1 | 1 | Production | Tea | Cream roof, steaming kettle cutout |
| B18 | Survey Observatory | W13 | C08 | 8 R03 + 4 R08 + 20C | 1 | 1 | Production | Relic Fragments | Indigo dome and telescope, separate star disc |
| B19 | Warehouse | ALL | C01 | 6 R01 + 10C | 0 | 1 | Storage | +50 capacity/resource; max 3/island | Tall cream warehouse, stacked colored crates |
| B20 | House | ALL | C01 | 6 R01 + 10C | 0 | 1 | Housing | +1 capacity and recruits 1 on first build | Cozy cottage with terracotta roof and tiny porch |
| B21 | Balloon Yard | W01 | C01 complete | included | 0 | 0 | Service | Craft all unlocked ships at Home | Dock-side crane, patched sail on stand |
| B22 | Sanctuary | W11 | C06 | included with MSQ018 | 0 | 0 | Landmark | Creature journal, guaranteed CR001 | Scalloped nest garden, cloud rabbit shelter |
| B23 | Festival Pavilion | W20 | C12 complete | 8 R03 + 4 R10 + 25C | 0 | 1 | Community | Legacy festival contract; cosmetic stage | Gold roof, five paper pennants |
| B24 | Wind Research Hut | W09 | C05 complete | 4 R03 + 4 R08 + 15C | 0 | 1 | Service | Select one route +10% travel speed, nonstacking | Blue roof, weather vane and pinwheel |
| B25 | Contract Board | W01 | C01 | included | 0 | 0 | Service | Renewable offers after first Garden cycle | Cream wooden notice board, three pinned notes |
| B26 | Grain Field | W03 | C02 | 6 R01 + 10C | 1 | 1 | Production | Grain | Ochre wheat strips and low wicker basket |
| B27 | Clay Pit | W07 | C03 | 6 R01 + 10C | 1 | 1 | Production | Clay | Terracotta terraces and rounded clay scoop |
| B28 | Sand Quarry | W07 | C03 | 6 R01 + 10C | 1 | 1 | Production | Sand | Pale gold sand steps and tiny cart |
| B29 | Reed Bed | W09 | C05 | 6 R01 + 10C | 1 | 1 | Production | Reeds | Tall green-brown reeds on blue bank |
| B30 | Seed Nursery | W10 | C05 | 6 R01 + 12C | 1 | 1 | Production | Seeds | Sage trays, cream packet stand |
| B31 | Greenhouse | W10 | C05 | 6 R03 + 4 R08 + 15C | 1 | 1 | Production | Flower Petals | Paper lattice frame, pale translucent roof, pink flowers |
| B32 | Nectar Garden | W10 | C05 | 6 R01 + 12C | 1 | 1 | Production | Nectar | Coral flower beds, amber jar on stand |
| B33 | Silk Garden | W17 | C10 | 8 R03 + 4 R05 + 20C | 1 | 1 | Production | Silk | Ivory cocoons among broad blush leaves |
| B34 | Aether Collector | W18 | C10 | 8 R03 + 4 R10 + 25C | 1 | 1 | Production | Aether Dust | Teal funnel with gold resonance rings |
| B35 | Grain Mill | W03 | C02 | 6 R01 + 4 R03 + 12C | 1 | 1 | Production | Flour | Small ochre mill, rotating paper blades |
| B36 | Bakery | W03 | C02 | 6 R01 + 4 R03 + 12C | 1 | 1 | Production | Bread | Cream bakery, amber oven, loaf sign |
| B37 | Brick Kiln | W07 | C03 | 6 R01 + 4 R08 + 12C | 1 | 1 | Production | Bricks | Terracotta arched kiln, brick stack |
| B38 | Pottery Studio | W07 | C03 | 6 R03 + 4 R08 + 15C | 1 | 1 | Production | Ceramics | Blue patterned jug sign, potter wheel |
| B39 | Glasshouse | W15 | C09 | 8 R03 + 4 R08 + 20C | 1 | 1 | Production | Glass | Frosted cream-blue windows, warm furnace |
| B40 | Paper Mill | W09 | C05 | 6 R03 + 4 R08 + 15C | 1 | 1 | Production | Paper | Waterwheel, hanging ivory paper sheets |
| B41 | Dye Workshop | W10 | C05 | 6 R03 + 12C | 1 | 1 | Production | Pigment | Three colored vats, coral awning |
| B42 | Gear Workshop | W08 | C04 | 6 R03 + 4 R10 + 18C | 1 | 1 | Production | Gears | Copper gear sign, small turning gears |
| B43 | Hull Workshop | W08 | C04 | 6 R03 + 4 R10 + 18C | 1 | 1 | Production | Hull Panels | Curved plank hull on trestles |
| B44 | Rope Maker | W03 | C02 | 6 R01 + 10C | 1 | 1 | Production | Rope | Long rope rack and spool |
| B45 | Ink Studio | W16 | C09 | 6 R03 + 4 R08 + 15C | 1 | 1 | Production | Archive Ink | Indigo bottles, feather sign |
| B46 | Habitat Workshop | W11 | C06 | 6 R03 + 4 R05 + 15C | 1 | 1 | Production | Nesting Fiber | Mint roof, straw rings and nest basket |
| B47 | Ticket Office | W12,W01 | C07 | 6 R03 + 10C | 1 | 1 | Production | Passenger Ticket | Striped red booth with ticket slit |
| B48 | Chart Desk | W13,W14 | C08 | 6 R03 + 4 R07 + 18C | 1 | 1 | Production | Star Chart | Indigo chart board, gold star pins |
| B49 | Lens Workshop | W15 | C09 | 6 R03 + 4 R10 + 18C | 1 | 1 | Production | Lens | Brass lens rack, pale blue discs |
| B50 | Compass Workshop | W04 | C02 | 6 R03 + 4 R05 + 15C | 1 | 1 | Production | Wind Compass; early recipe uses Timber, Cloth | Teal compass sign, workbench |
| B51 | Sail Workshop | W08 | C04 | 6 R03 + 4 R05 + 15C | 1 | 1 | Production | Sail Kit | Blue sail suspended on wooden spar |
| B52 | Silk Loom | W17 | C10 | 8 R03 + 4 R10 + 22C | 1 | 1 | Production | Reinforced Cloth | Tall blush loom, gold-thread fabric |
| B53 | Resonance Lab | W18 | C10 | 8 R03 + 4 R07 + 25C | 1 | 1 | Production | Resonant Coil | Copper helix and teal instrument panel |
| B54 | Aether Forge | W18 | C10 | 8 R03 + 4 R10 + 30C | 1 | 1 | Production | Aether Core | Gold circular chamber, teal prism |
| B55 | Florist | W19 | C11 | 6 R03 + 4 R05 + 15C | 1 | 1 | Production | Garden Bouquet | Coral flower stall and sage wrapping rack |
| B56 | Archive Desk | W16 | C09 | 6 R03 + 4 R08 + 15C | 1 | 1 | Production | Archive Record | Violet shelves, folded parchment |
| B57 | Shuttle Workshop | W17 | C10 | 6 R03 + 4 R10 + 18C | 1 | 1 | Production | Loom Shuttle | Wooden spindles and rainbow thread |
| B58 | Community Workshop | W19 | C11 | 8 R03 + 4 R05 + 18C | 1 | 1 | Production | Harmony Emblem | Five-color pennants, shared craft table |
| B59 | Ferry Terminal | W12,W01 | C07 | 8 R03 + 4 R05 + 20C | 0 | 1 | Service | Enables passenger boarding at this dock | Covered red-and-cream landing shelter |
| B60 | Market Hall | W12 | C07 | 8 R03 + 4 R27 + 20C | 0 | 1 | Community | Unlocks 4 market contract offers | Striped awnings, stacked baskets |
| B61 | Night Archive | W14 | C08 | 8 R03 + 4 R08 + 18C | 0 | 1 | Research | Guaranteed Moonveil lore; chart alternate recipes remain at Chart Desk | Crescent roof, indigo windows |
| B62 | Habitat Lookout | W11 | C06 | 6 R03 + 4 R36 + 15C | 0 | 1 | Research | Preview eligible creature surveys; no RNG bonus | Mint viewing tower and field glasses |
| B63 | Cargo Annex | ALL | C03 | 6 R03 + 4 R08 + 20C | 0 | 1 | Storage | +50 capacity/resource; max 1/island, separate from Warehouse cap | Low slate cargo shed and loading door |
| B64 | Dispatch Office | W01,W04 | C02 | 6 R03 + 15C | 0 | 1 | Service | Save up to 6 reusable route presets; no automated dispatch without ship/pilot | Teal notice window, paper route map |
| B65 | Passenger Lounge | W12 | C07 | 6 R03 + 4 R05 + 15C | 0 | 1 | Community | Opens 2 optional passenger request templates | Cream waiting shelter, benches and red curtains |
| B66 | Cartographer's Hall | W13 | C08 | 6 R03 + 4 R07 + 20C | 0 | 1 | Research | Shows all revealed map links and estimated travel time | Indigo map wall, round brass compass |
| B67 | Community Cottage | ALL | C04 | 8 R03 + 4 R05 + 20C | 0 | 1 | Housing | +2 capacity, recruits 2 on first build | Twin cream cottages sharing copper roof |
| B68 | Guesthouse | W12,W19 | C07 | 8 R03 + 4 R28 + 20C | 0 | 1 | Housing | +3 capacity, recruits 3 on first build | Tall cream inn, three warm windows |
| B69 | Trade Kiosk | W12 | C07 | 6 R03 + 4 R05 + 15C | 0 | 1 | Community | Allows 2 local sale contracts independent of Home | Striped booth and scales |
| B70 | Survey Post | W13,W20 | C08 | 6 R03 + 4 R07 + 18C | 0 | 1 | Research | Queues one player-confirmed follow-up survey, no auto spend by default | Telescope mast and star flag |
| B71 | Garden Plaza | W19 | C11 | 6 R03 + 4 R08 + 18C | 0 | 1 | Community | +3 cosmetic anchors, max 1/island | Round cream paving, flower ring |
| B72 | Restoration Archive | W16 | C09 | 6 R03 + 4 R08 + 18C | 0 | 1 | Research | Replays three guaranteed historical inspections; no duplicate reward | Violet tablet alcove and folded records |
| B73 | Airship Showroom | W01 | C07 | 8 R03 + 4 R10 + 20C | 0 | 1 | Community | Preview owned skins/ships; unlock visual parade menu | Low hangar, paper pennants, display platform |
| B74 | Skyway Relay | W04,W18 | C10 | 6 R03 + 4 R43 + 25C | 0 | 1 | Service | One selected outgoing route +10% speed; exclusive with other persistent speed perks | Teal tower with gold resonance bands |
| B75 | Loading Crane | ALL | C04 | 6 R03 + 4 R32 + 18C | 0 | 1 | Service | Reduces this dock's handling by 1s to minimum 2s; max 1/island | Copper crane arm and separate hook |
| B76 | Paper Gallery | W19 | C11 | 6 R03 + 4 R30 + 18C | 0 | 1 | Community | Displays up to 6 owned postcards; no new inventory | Cream frame wall, small colored prints |
| B77 | Botanical Pavilion | W10 | C05 | 6 R03 + 4 R20 + 15C | 0 | 1 | Research | Shows plant/nectar contract hints; +2 decor anchors, max 1 | Sage arched lattice and pink flower garlands |
| B78 | Beacon Terrace | W04 | C02 | included with MSQ006 | 0 | 0 | Landmark | Windmill Beacon restoration; C03 gate | Tall teal windmill, radial paper sails |
| B79 | Harmony Circle | W19 | C11 | included with MSQ033 | 0 | 0 | Landmark | Community finale milestone; C12 gate | Five-color flower ring and gathering platform |
| B80 | Sky Loom | W20 | C12 | included with MSQ036 | 0 | 0 | Landmark | Finale, flagship unlock and free play | Gold cream layered monumental loom, five color ribbons |
## Universal rules
- Production buildings B03–B18 and dedicated stations B26–B58 use recipe catalog. One worker each. Role cosmetics independent of species. L2 costs 4 Planks + 15 Coins, cycle ×0.8; L3 after C04 complete costs 4 Tools + 30 Coins, cycle ×0.65 of base, rounded up. Recipe output unchanged. Finish current cycle before switching upgrade speed. Only a production station may level; dock upgrade separate. Recipe switch cancels uncompleted cycle and releases reservations.
- Core buildings/landmarks cannot move or dismantle. Other buildings move locally free. Dismantle refund floor(50%) each material and coin after C01, full original cost for tutorial production buildings until C01 complete. Housing cannot be demolished if population would exceed new capacity; no duplicate resident recruitment by rebuilding (new recruitment only if net capacity increases beyond historical resident count; normal recruit-to-vacancy action free). Storage removal rejects if stock + incoming reservations exceeds new capacity. Slots may expand through fixed restoration or paid expansion in economy rules; no random land requirement.
- Housing recruit immediately or via free Recruit when vacancy; named story NPC can visit without workforce slot. All workers one assignment each. Pilot from Home pool; new Home slots/housing permit larger fleets.
- B63 adds 50 capacity/resource, Warehouse +50 each max three: maximum 300 per resource including base. B75 and dock upgrades may stack only to min 2s. B24/B74 persistent speed bonus one route per service but max +10% total; temporary EV013 tailwind does not stack. B64 presets save settings, not extra active routes. B72/B77 additional decoration anchors do not consume functional slots. B71 survey queue requires explicit confirmation of all costs, canceled before launch free; default no queued job.
- B60/B69 unlock local contract templates; all contract transactions consume local stock; no duplicates/remote sale. B65 optional passenger requests. B62/B66/B73 are information/replay utilities only, not mandatory quest requirements. B70 displays survey hints only (B71 is actual queue). See economy document for details and verify names/IDs against this table; if prose conflicts with row, row is authoritative.
## Asset contract
ART_B##_BASE (transparent side-on), ART_B##_ACTIVE overlay (when operating), ART_B##_PROP for moving component where listed, ART_B##_ICON. For production: idle, working, unassigned/paused, storage blocked shown via separate UI badge; no baked text. For docks: empty/load/unload/occupied animation anchors. Landmarks: dormant/active/restored separate layers; base footprint unchanged. No need for unique art per recipe, use material icon/prop overlay. L2/L3 visual trim overlays reuse shared modules. Side-on paper-cut visual, consistent light and silhouette. Pixel dimensions and pivots pending Art Direction approval. No artwork generated.
