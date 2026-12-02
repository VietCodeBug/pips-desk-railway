# Quest & Gameplay Progression Catalog — 150 authored definitions
Version 0.2 | English UI | Expanded scope approved; content draft, numeric values untested
All 150 records have title, gate, player action, reward and asset cue. Tutorial 12 + main 36 + restoration 30 + resident 30 + logistics 18 + exploration 14 + endgame 10. Events and repeat contracts excluded. This catalog defines expanded narrative progression, not implementation-ready full economy. Existing vertical slice can use original I01–I03 and 7-chapter baseline until expansion migration. In expanded campaign, W04 Windmill Beacon replaces the v0.1 Home Wind Beacon chapter gate. C01–C12 chapter gates follow main quest exit records below; tutorial steps guide but never add duplicate chapter reward. Unlock all optional quests once gate met; no deadline. "Consume" means confirm local stock expenditure; "deliver cumulatively" means count validated cargo arrivals without consuming stock again; "produce" counts actual finished recipe output after unlock; durable states like ownership, build and reveal retroactive; "restore" consumes stated materials and triggers landmark once. Chapter and optional restoration grants cannot duplicate for same landmark. Optional restoration at W02/W03/W06/W07/W10/W14/W15/W17 explicitly adds two slots; other RST tasks do not. Main landmarks add two slots; W01 Docklight adds one engineer. User-facing objectives should be localized from these descriptions, not raw IDs; journal shows required quantities and missing local stock. Numeric rewards proposed, not yet economy-tested. All quests non-failing; Later/dismiss hides UI only, no penalty. Claim transaction once, persist; auto-complete guide steps when action occurs. Main final restoration costs are local; cumulative shipment preceding it does not consume stock. Activation costs, added recipe unlocks and building prices require full expanded economy matrix before coding. Only first three island baseline balance may be prototyped now.
**Asset mapping:** reuse referenced NPC, world landmark, cargo icon, existing decor or effect; assign distinct final cosmetic IDs before generation. Each quest needs localization title/body/progress/completion, acceptance test and journal icon; full multi-line dialogue beyond chapter scenes and sample character lines remains next writing pass. No quest requires random event or real-world date. Side surveys deterministic repeatable jobs; rewards listed once, no duplicate postcard. Passenger jobs must use free ship/pilot; Tickets consumed from origin. END004 requests guaranteed when quest activated, not random event. END006 is separate from repeat festival contract.
## TUT — 12 definitions
| ID | English title | Unlock | Player objective | Reward | Asset references / brief |
|---|---|---|---|---|---|
| TUT001 | Welcome to Cloudhaven | Start | Choose settlement name and band height | No reward; save preferences | NPC001, dock |
| TUT002 | A Little Garden | TUT001 | Build Garden at W01 and assign worker | Guide only | Garden, Pip |
| TUT003 | Something to Share | TUT002 | Complete first Garden cycle | 5 Coins once, shared with baseline Q01 | Provisions icon |
| TUT004 | Into the Clouds | TUT003 | Launch expedition to W02 | Guide only | Scout Balloon, cloud reveal |
| TUT005 | A Place to Land | W02 revealed | Activate W02 using local landing repair supplies | World activation reward only | Dormant dock |
| TUT006 | A Working Forest | W02 active | Build and assign Lumber Camp | Guide only | Fern, camp |
| TUT007 | Our First Route | TUT006 | Create W02→W01 Timber route | Guide only | Route arrow, cargo |
| TUT008 | Home Again | TUT007 | Observe first Timber delivery at W01 | Guide only | Loading and unloading |
| TUT009 | A Light at the Dock | First delivery | Restore W01 Docklight | C01 reward only | Docklight unfolding |
| TUT010 | The Workshop | C01 complete | Build Workshop and assign engineer, produce Planks | Guide only | Workshop |
| TUT011 | Room for a Pilot | C01 complete | Build House at W01 and recruit second pilot, craft second Scout Balloon | Guide only | House, balloon |
| TUT012 | A Wider Sky | Second Scout Balloon available | Explore W03 and complete one Provisions route after activation | Guide only; close tutorial | Amberfields, field |

## MSQ — 36 definitions
| ID | English title | Unlock | Player objective | Reward | Asset references / brief |
|---|---|---|---|---|---|
| MSQ001 | Wood Beyond the Clouds | C01 start | Reveal and activate W02 | Activation reward only | Whisperwood dormant/active |
| MSQ002 | The First Shipment | MSQ001 | Deliver 8 Timber W02→W01 by route, cumulative | 8 Coins once | Timber cargo, Wren |
| MSQ003 | Light the Dock | MSQ002 | Restore W01 Docklight: consume 12 Timber and 5 Provisions locally | 25 Coins; Workshop; engineer; C02 | Docklight warm glow |
| MSQ004 | Two Little Sails | C02 start | Own two Scout Balloons and reveal/activate W03 | Activation reward only | Second scout, Millie |
| MSQ005 | The Windmill Road | MSQ004 | Activate W04; deliver 6 Cloth to W04 cumulatively | 10 Coins | Windmill sails |
| MSQ006 | Winds Return | MSQ005 | Restore W04 Windmill Beacon: consume 8 Planks + 10 Provisions locally | 40 Coins; C03; Cargo Balloon | Windmill Beacon |
| MSQ007 | Shards and Stone | C03 start | Reveal and activate W05 and W07; build Quarry and Stone Pit | Activation rewards only | Prismreach, Slatefall |
| MSQ008 | Different Tones | MSQ007 | Produce 6 Refined Crystal at W05; initial stabilizer grants Refinery blueprint on activation | 10 Coins | Crystal lens and refinery |
| MSQ009 | Prism Lens | MSQ008 | Restore W05: consume 8 Planks + 8 Raw Crystal + 4 Stone locally | 50 Coins; C04; Swift Glider | Prism Lens |
| MSQ010 | The Copper Road | C04 start | Activate W06 and W08; produce 6 Ingots at W06 | Activation rewards only | Foundry, Tinker |
| MSQ011 | A Gear for Every Sail | MSQ010 | Produce 4 Tools at W06 and 4 Gears at W08 | 15 Coins | Gears, tools |
| MSQ012 | Harmony Engine | MSQ011 | Restore W08: consume 10 Planks + 6 Ingots + 4 Gears locally | 60 Coins; C05; Merchant Airship | Harmony Engine |
| MSQ013 | Follow the Water | C05 start | Activate W09 and W10; produce 12 Water at W09 | Activation rewards only | Waterfall, lotus |
| MSQ014 | Garden in the Mist | MSQ013 | Produce 6 Flower Petals at W10 and deliver 4 Herbs to W09 | 15 Coins | Greenhouse and herb crate |
| MSQ015 | Rainheart Reservoir | MSQ014 | Restore W09: consume 10 Planks + 10 Stone + 12 Water locally | 75 Coins; C06 | Rainheart Reservoir |
| MSQ016 | A Quiet Landing | C06 start | Activate W11 and build Habitat Workshop | Activation reward only | Cloudreef dock and nest |
| MSQ017 | Somewhere to Rest | MSQ016 | Produce 4 Nesting Fiber; deliver 4 Nectar to W11 | 15 Coins | Nectar, nesting ring |
| MSQ018 | Cloudreef Sanctuary | MSQ017 | Restore W11: consume 6 Nesting Fiber + 6 Water + 4 Cloth locally | 50 Coins; deterministic CR001 journal entry; C07 | Sanctuary, cloud rabbit |
| MSQ019 | A Market in the Sky | C07 start | Activate W12; build Ferry Terminal and Ticket Office | Activation reward only | Market dock, ticket |
| MSQ020 | Friends Across the Clouds | MSQ019 | Complete guaranteed passenger job W01→W12 with 2 Passenger Ticket at departure (ship can transport them to W01 first) | 18 Coins | Ferry seats, waving residents |
| MSQ021 | Lantern Market Gate | MSQ020 | Restore W12: consume 8 Cloth + 6 Tea + 4 Ceramics locally | 80 Coins; C08 | Lantern arch |
| MSQ022 | The Old Stars | C08 start | Activate W13 and W14; build Survey Observatory | Activation rewards only | Starpetal and Moonveil |
| MSQ023 | Lines of Light | MSQ022 | Produce 3 Star Chart and 3 Relic Fragments | 20 Coins | Chart and telescope |
| MSQ024 | Starpetal Observatory | MSQ023 | Restore W13: consume 8 Tools + 8 Refined Crystal + 3 Star Chart locally | 100 Coins; C09 | Observatory |
| MSQ025 | Light Through Glass | C09 start | Activate W15 and W16; produce 4 Glass and 2 Archive Ink | Activation rewards only | Glasshouse, archive |
| MSQ026 | Three Forgotten Pages | MSQ025 | Complete three guaranteed archive inspections after crafting 3 Archive Record | KEY009–KEY011 journal entries once | Historical panels |
| MSQ027 | Echo Archive | MSQ026 | Restore W16: consume 6 Glass + 4 Archive Ink + 3 Archive Record locally | 100 Coins; C10 | Archive, colored map |
| MSQ028 | New Kinds of Sails | C10 start | Activate W17 and W18; produce 4 Reinforced Cloth | Activation rewards only | Silk Loom, forge |
| MSQ029 | A Different Frequency | MSQ028 | Produce 2 Resonant Coil and 2 Aether Core; build one advanced utility ship; complete one standard delivery | 25 Coins | Advanced sail and coil |
| MSQ030 | Aether Launch Spire | MSQ029 | Restore W18: consume 6 Reinforced Cloth + 4 Hull Panels + 2 Aether Core locally | 125 Coins; C11 | Spire unfolding |
| MSQ031 | The Gathering | C11 start | Activate W19 and build Florist and Community Workshop | Activation reward only | Harmony Gardens |
| MSQ032 | Gifts from Five Regions | MSQ031 | Deliver 4 Cloth, 4 Tools, 4 Tea, 2 Star Chart to W19 and produce 4 Garden Bouquet there; commission consumes these goods | 50 Coins | Five region pennants |
| MSQ033 | Harmony Circle | MSQ032 | Restore W19: consume 4 Garden Bouquet + 4 Ceramics + 2 Harmony Emblem locally | 125 Coins; C12 | Circle plaza |
| MSQ034 | The Last Island | C12 start | Reveal and activate W20 | Activation reward only | Atlas Crown |
| MSQ035 | All the Notes | MSQ034 | Deliver cumulatively 4 Loom Shuttle + 4 Aether Core + 4 Archive Record + 4 Harmony Emblem to W20 | 30 Coins | Final cargo procession |
| MSQ036 | The Sky Loom | MSQ035 | Restore W20: consume 4 Loom Shuttle + 4 Aether Core + 4 Archive Record + 4 Harmony Emblem + 8 Refined Crystal locally | 150 Coins; title Skykeeper; flagship; sandbox | Sky Loom finale |

## RST — 30 definitions
| ID | English title | Unlock | Player objective | Reward | Asset references / brief |
|---|---|---|---|---|---|
| RST001 | A Bench by the Dock | W01 active | Consume 4 Timber at W01 | Bench decor | Wood bench |
| RST002 | A Brighter Welcome | W01 active | Consume 2 Cloth at W01 | Welcome pennant | Sage flag |
| RST003 | Whisperwood Grove | W02 active | Consume 8 Timber + 4 Provisions locally | 20 Coins; local restoration | Restored grove |
| RST004 | The Seedling Path | RST003 | Consume 2 Seeds at W02 | Forest flower decor | Seedling path |
| RST005 | Amber Mill | W03 active | Consume 8 Timber + 6 Planks locally | 20 Coins; local restoration | Mill restored |
| RST006 | Harvest Table | RST005 | Consume 4 Bread locally | Harvest table decor | Bread basket |
| RST007 | A Sail for the Ridge | W04 active | Consume 4 Cloth locally | 10 Coins | Windmill trim |
| RST008 | A Quiet Landing Light | W04 active | Consume 2 Wind Compass locally | Beacon decoration | Compass pennant |
| RST009 | A Crystal Terrace | W05 active | Consume 4 Stone locally | 12 Coins | Crystal walkway |
| RST010 | A Place for the Light | W05 active | Consume 2 Refined Crystal locally | Prism lamp | Cyan paper lamp |
| RST011 | Copper Foundry | W06 active | Consume 6 Planks + 4 Ingots locally | 20 Coins; local restoration | Foundry sign |
| RST012 | The Tool Rack | W06 active | Consume 2 Tools locally | Tool rack decor | Wrench shelf |
| RST013 | Stone Arch | W07 active | Consume 8 Stone + 4 Bricks locally | 20 Coins; local restoration | Stone arch |
| RST014 | The Potter's Corner | W07 active | Consume 3 Ceramics locally | Pottery display | Cream ceramic jars |
| RST015 | A Neat Workshop | W08 active | Consume 4 Gears locally | 15 Coins | Gear wall display |
| RST016 | Rainwater Steps | W09 active | Consume 6 Stone locally | 15 Coins | Water stairs |
| RST017 | A Seat by the Falls | W09 active | Consume 4 Planks locally | Waterfall bench | Blue bench |
| RST018 | Lotus Conservatory | W10 active | Consume 6 Water + 4 Seeds locally | 20 Coins; local restoration | Greenhouse blossom |
| RST019 | Petal Path | W10 active | Consume 4 Flower Petals locally | Flower path decor | Blush petal border |
| RST020 | A Welcome Nest | W11 active | Consume 2 Nesting Fiber locally | Nest decor | Straw paper nest |
| RST021 | A Little Ferry Sign | W12 active | Consume 4 Planks locally | Market sign decor | Striped sign |
| RST022 | A Garden of Stars | W13 active | Consume 4 Flower Petals locally | Starflower decor | Indigo flowers |
| RST023 | Moon Archive | W14 active | Consume 6 Paper + 2 Star Chart locally | 20 Coins; local restoration | Crescent library |
| RST024 | Frostbell Glasshouse | W15 active | Consume 6 Glass + 4 Stone locally | 20 Coins; local restoration | Frost glass roof |
| RST025 | A Bell in the Snow | W15 active | Consume 2 Glass locally | Snow bell decor | Silver bell |
| RST026 | Archive Courtyard | W16 active | Consume 4 Bricks locally | 15 Coins | Archive courtyard |
| RST027 | Silk Loom | W17 active | Consume 6 Silk + 4 Cloth locally | 20 Coins; local restoration | Colorful loom |
| RST028 | A Place to Test | W18 active | Consume 4 Hull Panels locally | 20 Coins | Launch platform trim |
| RST029 | Flower Walk | W19 active | Consume 4 Garden Bouquet locally | Flower arch decor | Five-color flower arch |
| RST030 | Crown Terrace | W20 active | Consume 6 Stone + 2 Glass locally | 25 Coins | Golden terrace |

## NPCQ — 30 definitions
| ID | English title | Unlock | Player objective | Reward | Asset references / brief |
|---|---|---|---|---|---|
| NPCQ001 | Pip's Small Plan | C01 complete | Read Pip's request; build Workshop | 8 Coins | NPC001, blueprint |
| NPCQ002 | Pip's New Tools | NPCQ001 + W06 active | Consume 2 Tools at W01 | 15 Coins | Pip, toolbox |
| NPCQ003 | Pip's Own Sail | NPCQ002 + W17 active | Consume 2 Reinforced Cloth at W01 | Pip sail skin | Pip, sage sail |
| NPCQ004 | Wren's First Flight | C01 complete | Complete 3 cargo deliveries cumulatively | 8 Coins | NPC002, pilot scarf |
| NPCQ005 | Wren's Compass | NPCQ004 + W04 active | Consume 1 Wind Compass at W01 | 12 Coins | Wren, compass |
| NPCQ006 | Wren's Parade | NPCQ005 + W12 active | Select owned ship for optional visual parade from quest UI, not event RNG | Parade skin | Wren, flags |
| NPCQ007 | Fern's Little Grove | W02 active | Complete RST003 | 8 Coins | NPC003, grove |
| NPCQ008 | Fern's Seed Gift | NPCQ007 + W10 active | Consume 2 Seeds at W02 | Forest seed journal entry | Fern, seeds |
| NPCQ009 | Fern's Quiet Path | NPCQ008 | Place 2 decorations on W02 | Woodland sign decor | Fern, path |
| NPCQ010 | Millie's Harvest | W03 active | Produce 12 Grain at W03 | 8 Coins | NPC005, wheat |
| NPCQ011 | Millie's Bread | NPCQ010 | Produce 4 Bread at W03 | 12 Coins | Millie, bread |
| NPCQ012 | Millie's Picnic | NPCQ011 | Consume 3 Bread locally | Picnic blanket decor | Millie, blanket |
| NPCQ013 | Luma's First Tone | W05 active | Produce 4 Raw Crystal | 8 Coins | NPC009, crystal |
| NPCQ014 | Luma's Prism | NPCQ013 | Produce 4 Refined Crystal | 12 Coins | Luma, prism |
| NPCQ015 | Luma's Song | NPCQ014 + W13 active | Consume 1 Star Chart at W05 | Prism-tone postcard | Luma, star card |
| NPCQ016 | Copper's Steady Hands | W06 active | Produce 4 Ingots | 8 Coins | NPC011, tongs |
| NPCQ017 | Copper's Good Tools | NPCQ016 | Produce 4 Tools | 15 Coins | Copper, tool kit |
| NPCQ018 | Copper's Gift | NPCQ017 + W08 active | Consume 2 Tools at W08 | Copper skin | Copper, gift crate |
| NPCQ019 | Brook's Water Trail | W09 active | Produce 12 Water | 8 Coins | NPC017, flask |
| NPCQ020 | Brook's Garden | NPCQ019 + W10 active | Deliver 8 Water to W10 cumulatively | 15 Coins | Brook, flower beds |
| NPCQ021 | Brook's Fountain | NPCQ020 + W19 active | Consume 4 Water + 2 Stone at W19 | Fountain decor | Brook, fountain |
| NPCQ022 | Reef's Open Door | W11 active | Build Habitat Workshop | 8 Coins | NPC021, nest |
| NPCQ023 | Reef's First Visitor | NPCQ022 | Complete MSQ018, deterministic creature entry | 8 Coins | Reef, Cloud Rabbit |
| NPCQ024 | Reef's Quiet Place | NPCQ023 | Place 3 decorations on W11 | Sanctuary banner | Reef, banner |
| NPCQ025 | Nova's Starry Notebook | W13 active | Produce 2 Star Chart | 10 Coins | NPC025, notebook |
| NPCQ026 | Nova's Telescope | NPCQ025 + W15 active | Consume 1 Lens at W13 | 18 Coins | Nova, lens |
| NPCQ027 | Nova's Favorite Star | NPCQ026 | Inspect guaranteed star journal scene | Star lamp decor | Nova, lamp |
| NPCQ028 | Mira's Missing Page | W20 active | Read Mira's introduction | Journal note | NPC040, records |
| NPCQ029 | Mira's New Record | NPCQ028 | Consume 2 Archive Record at W20 | 25 Coins | Mira, paper folder |
| NPCQ030 | Mira's Tomorrow | NPCQ029 + C12 complete | Choose settlement motto or accept default | Motto scroll decor | Mira, scroll |

## LOG — 18 definitions
| ID | English title | Unlock | Player objective | Reward | Asset references / brief |
|---|---|---|---|---|---|
| LOG001 | A Little Cargo | W02 active | Deliver 8 Timber in one trip | 8 Coins | Scout cargo |
| LOG002 | Two Routes Together | C02 start | Complete delivery on 2 different routes within rolling 5 sim minutes | 10 Coins | Two route lines |
| LOG003 | A Full Basket | C02 complete | Deliver 20 units in one Cargo Balloon trip | 15 Coins | Cargo balloon |
| LOG004 | Keep a Little | W02 active | Complete route delivery with keep threshold ≥4 and actual source stock ≥4 at load completion | 10 Coins | Reserve icon |
| LOG005 | A Busy Dock | W04 active | Complete two different queued dock jobs, neither overlapping | 12 Coins | Dock queue |
| LOG006 | Faster Handling | C03 complete | Upgrade a dock and complete one load there | 12 Coins | Dock crane |
| LOG007 | Across the Belt | W06 active | Deliver 8 Ore cumulatively W06→W08 | 15 Coins | Ore crate |
| LOG008 | A Tool for the Trees | W06 active | Deliver 4 Tools cumulatively W06→W02 | 18 Coins | Tool cargo |
| LOG009 | A Cloth Road | W08 active | Deliver 8 Cloth cumulatively W03→W08 | 18 Coins | Fabric crate |
| LOG010 | The Water Route | W10 active | Deliver 12 Water cumulatively W09→W10 | 18 Coins | Water cargo |
| LOG011 | A Long Little Flight | W13 active | Complete W01→W13 delivery with at least 4 Provisions | 20 Coins | Long route map |
| LOG012 | A Passenger's Visit | W12 active | Complete optional guaranteed passenger request W12→W01 with 2 Tickets at W12 | 18 Coins | Passenger seat |
| LOG013 | A Crystal Delivery | W13 active | Deliver 8 Refined Crystal cumulatively W05→W13 | 22 Coins | Crystal crate |
| LOG014 | A Window for the Night | W15 active | Deliver 4 Glass cumulatively W15→W14 | 22 Coins | Glass cargo |
| LOG015 | A Route for Records | W16 active | Deliver 3 Archive Record cumulatively W16→W13 | 25 Coins | Record crate |
| LOG016 | A Stronger Sail | W17 active | Deliver 6 Reinforced Cloth cumulatively W17→W18 | 25 Coins | Reinforced cloth cargo |
| LOG017 | Four Working Routes | C11 start | Four distinct routes deliver within rolling 5 sim minutes | 30 Coins | Network badge |
| LOG018 | Five Regions Connected | C12 complete | Complete at least one delivery into each region after quest unlock, cumulative | Sky network pennant | Five region map |

## EXP — 14 definitions
| ID | English title | Unlock | Player objective | Reward | Asset references / brief |
|---|---|---|---|---|---|
| EXP001 | The First Cloud Gap | W02 active | Start deterministic side survey W02, 4 Provisions, 90s | Cloud postcard | Cloud gap |
| EXP002 | A Cartographer's Mark | W04 active | Inspect W04 landmark | Windmill postcard | Windmill map |
| EXP003 | The Brightest Shard | W05 active | Survey W05, 4 Provisions, 90s | Crystal postcard | Crystal cluster |
| EXP004 | A Stone Memory | W07 active | Inspect Stone Arch | Stone postcard | Stone arch |
| EXP005 | Behind the Waterfall | W09 active | Survey W09, 6 Provisions, 120s | Waterfall postcard | Water curtain |
| EXP006 | Flowers in the Air | W10 active | Inspect Lotus Conservatory | Lotus postcard | Lotus flower |
| EXP007 | A Sanctuary Visitor | MSQ018 complete | Open first creature journal entry | 8 Coins | Cloud Rabbit |
| EXP008 | Market Memories | W12 active | Inspect Lantern Market Gate | Market postcard | Lantern street |
| EXP009 | The Star Survey | W13 active | Complete deterministic survey 6 Provisions + 2 Refined Crystal, 180s | 12 Coins, star postcard | Star chart |
| EXP010 | A Moonlit Map | W14 active | Produce 2 Star Chart, deliver one to W14 and consume | Moon postcard | Moon chart |
| EXP011 | A Glassy Horizon | W15 active | Inspect Frostbell Glasshouse | Frost postcard | Glasshouse |
| EXP012 | The Old Inscription | W16 active | Consume 1 Archive Ink at W16 | Rune journal sketch | Archive glyph |
| EXP013 | A Sail in Five Colors | W17 active | Craft 2 Reinforced Cloth | Silk postcard | Sail ribbon |
| EXP014 | The Crown View | W20 active | Inspect W20 lookout | Crown postcard | Crown silhouette |

## END — 10 definitions
| ID | English title | Unlock | Player objective | Reward | Asset references / brief |
|---|---|---|---|---|---|
| END001 | A Little Flagship | C12 complete | Craft Skykeeper Flagship using unlocked blueprint | Flagship pennant | Flagship silhouette |
| END002 | A Living Archipelago | C12 complete | Five distinct routes deliver within rolling 5 sim minutes | 50 Coins | Network map |
| END003 | The Timber Century | C12 complete | Deliver 100 Timber cumulatively after unlock | Timber champion banner | Wood crate |
| END004 | Friends in Every Region | C12 complete | Complete one guaranteed passenger request per region, sequential allowed | Community badge | Travelers |
| END005 | A Tea for Everyone | C12 complete | Consume 8 Tea at W19 | Tea garden decor | Tea set |
| END006 | The Festival of Lights | C12 complete | Consume 6 Cloth + 6 Tea at W20 | Festival banner | Five lanterns |
| END007 | The Collector's Shelf | C12 complete | Unlock 10 journal collectible entries total | Collector shelf decor | Display shelf |
| END008 | Little Homes Everywhere | C12 complete | Place at least one decor object on each of 20 islands | Garden keeper title | Tiny houses |
| END009 | The Sky at Rest | C12 complete | Complete any 10 renewable contracts cumulatively after unlock | 50 Coins | Contract scroll |
| END010 | Keep Flying | END001–END009 complete | Inspect Sky Loom and accept optional journal epilogue | Legacy title; free play continues | Sky Loom and Pip |
