# Master Asset Manifest — Design Registry

> **V0.8 owner direction (2026-12-02):** Original pixel art, one continuous active region, click-to-move avatar, events and minimap fast travel supersede conflicting old camera, island display, art and interaction rules. See [Region Exploration Redesign](18_REGION_EXPLORATION_REDESIGN.md). Preserve existing IDs, narrative and economy unless explicitly revised. Paper-cut exports are retired; prior state retained in archive/paper-cut-v2-20261202.

Version 0.5 | English | All entries SPECIFIED, not generated, approved, exported or integrated
This registry is a derived design inventory of 684 existing gameplay/catalog entities. Each row is a logical asset family or reference, not a count of PNGs, individual layers or completed files. Exact English visual brief is in linked source catalog, technical canvas/pivot in 09A_ASSET_TECHNICAL_SPEC.md, animations in 11_ANIMATION_SPEC.md. Do not create art solely from the display name; read all three. No filename/hash/license invented. Use this registry to distribute work after P0 approval. P0 proof includes 11 logical families below plus shared kit; P1 is initial 3-island art tranche (additional assets may be required after exact vertical-slice scope review). P2 regional world kits; P3 core expanded content; P4 cosmetic/event/gallery variants. Priority is production order, not game unlock.
## Counts and reuse rules
| Family | Logical catalog entries |
|---|---:|
| World | 20 |
| Buildings | 80 |
| Goods | 48 |
| Key collectibles | 12 |
| Residents | 40 |
| Events | 100 |
| Creatures | 40 |
| Vehicles | 16 |
| Decorations | 200 |
| Skins | 60 |
| Travel collection | 68 |
| Total | 684 |
Production recipes (90), quests (150), contracts (24) and jobs (20) are NOT additional unique object assets; they reuse station, resource, resident, event and UI art. Fixed landmark B22/B78/B79/B80 reuse world W11/W04/W19/W20 respectively. B21/B25 dock services are dock attachment/UI, not duplicated building sprites. No independent skin vehicle models. Event vignettes may be assembled from approved art and rendered as static cards or layered scene, not automatically new illustration assets. Every item remains individually recognizable through a distinct motif or silhouette as defined in source.
## Shared kit (additional requirements, not counted above)
KIT_WORLD: regional endcaps/middle seam guides, cloud far/mid/near, temporary landing, foliage/tree/rock families, contact shadows, shared restoration layers. KIT_UI: panel/button 9-slice (normal/hover/pressed/disabled/focus/selected), status glyphs (idle/working/blocked/no worker/no stock/storage full/waiting/route/expedition), map lock/reveal/active/restored tokens, quest/journal/event/collection/fleet/build/close/pause/settings icons, focus outline, route ribbon, currency CUR01 icon. KIT_ANIM: eight resident clips, 20 detachable job prop sets, station motion families, vehicle/cargo, wildlife, FX and reduced-motion alternatives in 11_ANIMATION_SPEC.md. KIT_AUDIO: seven briefed source clips. KIT_UPGRADE: reusable L2/L3 building trims by region; no gameplay bonuses in artwork. All kits require IDs, versions, licenses and review before export. Final atomic file count depends on approved reuse/rig choice; do not claim fixed production-file count.
## Manifest rows
| ID | English name | Family | Priority | Required design deliverable / reuse | Source |
|---|---|---|---|---|---|
| W01 | Cloudhaven / Greenwake | World | P0 | ART_W01_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W02 | Whisperwood / Greenwake | World | P1 | ART_W02_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W03 | Amberfields / Greenwake | World | P1 | ART_W03_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W04 | Windmill Reach / Greenwake | World | P2 | ART_W04_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W05 | Prismreach / Prism Belt | World | P2 | ART_W05_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W06 | Copperwind / Prism Belt | World | P2 | ART_W06_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W07 | Slatefall / Prism Belt | World | P2 | ART_W07_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W08 | Gearhaven / Prism Belt | World | P2 | ART_W08_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W09 | Mistwater / Mistwater Sea | World | P2 | ART_W09_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W10 | Lotus Drift / Mistwater Sea | World | P2 | ART_W10_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W11 | Cloudreef / Mistwater Sea | World | P2 | ART_W11_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W12 | Lantern Bay / Mistwater Sea | World | P2 | ART_W12_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W13 | Starpetal / Astral Expanse | World | P2 | ART_W13_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W14 | Moonveil / Astral Expanse | World | P2 | ART_W14_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W15 | Frostbell / Astral Expanse | World | P2 | ART_W15_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W16 | Echo Ruins / Astral Expanse | World | P2 | ART_W16_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W17 | Silkspire / Crown Archipelago | World | P2 | ART_W17_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W18 | Aether Forge / Crown Archipelago | World | P2 | ART_W18_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W19 | Harmony Gardens / Crown Archipelago | World | P2 | ART_W19_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| W20 | Atlas Crown / Crown Archipelago | World | P2 | ART_W20_CAP_L / _MID / _CAP_R; landmark dormant/active/restored; flora; anchor guide | [Catalog](02_WORLD_AND_STORY.md) |
| B01 | Dock | Buildings | P0 | ART_B01_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B02 | Depot | Buildings | P0 | ART_B02_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B03 | Garden | Buildings | P0 | ART_B03_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B04 | Lumber Camp | Buildings | P1 | ART_B04_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B05 | Workshop | Buildings | P1 | ART_B05_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B06 | Field | Buildings | P1 | ART_B06_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B07 | Fiber Farm | Buildings | P1 | ART_B07_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B08 | Loom | Buildings | P1 | ART_B08_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B09 | Crystal Quarry | Buildings | P3 | ART_B09_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B10 | Crystal Refinery | Buildings | P3 | ART_B10_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B11 | Stone Pit | Buildings | P3 | ART_B11_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B12 | Ore Mine | Buildings | P3 | ART_B12_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B13 | Foundry | Buildings | P3 | ART_B13_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B14 | Toolsmith | Buildings | P3 | ART_B14_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B15 | Rain Collector | Buildings | P3 | ART_B15_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B16 | Herb Garden | Buildings | P3 | ART_B16_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B17 | Tea House | Buildings | P3 | ART_B17_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B18 | Survey Observatory | Buildings | P3 | ART_B18_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B19 | Warehouse | Buildings | P1 | ART_B19_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B20 | House | Buildings | P0 | ART_B20_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B21 | Balloon Yard | Buildings | P1 | ART_B21_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B22 | Sanctuary | Buildings | P3 | ART_B22_BASE + _ICON; alias fixed island landmark; no duplicate base | [Catalog](03_BUILDING_CATALOG.md) |
| B23 | Festival Pavilion | Buildings | P3 | ART_B23_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B24 | Wind Research Hut | Buildings | P3 | ART_B24_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B25 | Contract Board | Buildings | P1 | ART_B25_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B26 | Grain Field | Buildings | P1 | ART_B26_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B27 | Clay Pit | Buildings | P3 | ART_B27_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B28 | Sand Quarry | Buildings | P3 | ART_B28_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B29 | Reed Bed | Buildings | P3 | ART_B29_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B30 | Seed Nursery | Buildings | P3 | ART_B30_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B31 | Greenhouse | Buildings | P3 | ART_B31_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B32 | Nectar Garden | Buildings | P3 | ART_B32_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B33 | Silk Garden | Buildings | P3 | ART_B33_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B34 | Aether Collector | Buildings | P3 | ART_B34_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B35 | Grain Mill | Buildings | P1 | ART_B35_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B36 | Bakery | Buildings | P1 | ART_B36_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B37 | Brick Kiln | Buildings | P3 | ART_B37_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B38 | Pottery Studio | Buildings | P3 | ART_B38_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B39 | Glasshouse | Buildings | P3 | ART_B39_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B40 | Paper Mill | Buildings | P3 | ART_B40_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B41 | Dye Workshop | Buildings | P3 | ART_B41_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B42 | Gear Workshop | Buildings | P3 | ART_B42_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B43 | Hull Workshop | Buildings | P3 | ART_B43_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B44 | Rope Maker | Buildings | P1 | ART_B44_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B45 | Ink Studio | Buildings | P3 | ART_B45_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B46 | Habitat Workshop | Buildings | P3 | ART_B46_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B47 | Ticket Office | Buildings | P3 | ART_B47_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B48 | Chart Desk | Buildings | P3 | ART_B48_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B49 | Lens Workshop | Buildings | P3 | ART_B49_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B50 | Compass Workshop | Buildings | P3 | ART_B50_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B51 | Sail Workshop | Buildings | P3 | ART_B51_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B52 | Silk Loom | Buildings | P3 | ART_B52_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B53 | Resonance Lab | Buildings | P3 | ART_B53_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B54 | Aether Forge | Buildings | P3 | ART_B54_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B55 | Florist | Buildings | P3 | ART_B55_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B56 | Archive Desk | Buildings | P3 | ART_B56_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B57 | Shuttle Workshop | Buildings | P3 | ART_B57_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B58 | Community Workshop | Buildings | P3 | ART_B58_BASE + _ICON, _ACTIVE/prop; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B59 | Ferry Terminal | Buildings | P3 | ART_B59_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B60 | Market Hall | Buildings | P3 | ART_B60_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B61 | Night Archive | Buildings | P3 | ART_B61_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B62 | Habitat Lookout | Buildings | P3 | ART_B62_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B63 | Cargo Annex | Buildings | P3 | ART_B63_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B64 | Dispatch Office | Buildings | P3 | ART_B64_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B65 | Passenger Lounge | Buildings | P3 | ART_B65_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B66 | Cartographer's Hall | Buildings | P3 | ART_B66_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B67 | Community Cottage | Buildings | P3 | ART_B67_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B68 | Guesthouse | Buildings | P3 | ART_B68_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B69 | Trade Kiosk | Buildings | P3 | ART_B69_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B70 | Survey Post | Buildings | P3 | ART_B70_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B71 | Garden Plaza | Buildings | P3 | ART_B71_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B72 | Restoration Archive | Buildings | P3 | ART_B72_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B73 | Airship Showroom | Buildings | P3 | ART_B73_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B74 | Skyway Relay | Buildings | P3 | ART_B74_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B75 | Loading Crane | Buildings | P3 | ART_B75_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B76 | Paper Gallery | Buildings | P3 | ART_B76_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B77 | Botanical Pavilion | Buildings | P3 | ART_B77_BASE + _ICON; shared regional kit | [Catalog](03_BUILDING_CATALOG.md) |
| B78 | Beacon Terrace | Buildings | P3 | ART_B78_BASE + _ICON; alias fixed island landmark; no duplicate base | [Catalog](03_BUILDING_CATALOG.md) |
| B79 | Harmony Circle | Buildings | P3 | ART_B79_BASE + _ICON; alias fixed island landmark; no duplicate base | [Catalog](03_BUILDING_CATALOG.md) |
| B80 | Sky Loom | Buildings | P3 | ART_B80_BASE + _ICON; alias fixed island landmark; no duplicate base | [Catalog](03_BUILDING_CATALOG.md) |
| R01 | Timber | Goods | P0 | ART_R01_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R02 | Provisions | Goods | P0 | ART_R02_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R03 | Planks | Goods | P1 | ART_R03_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R04 | Fiber | Goods | P1 | ART_R04_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R05 | Cloth | Goods | P1 | ART_R05_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R06 | Raw Crystal | Goods | P3 | ART_R06_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R07 | Refined Crystal | Goods | P3 | ART_R07_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R08 | Stone | Goods | P3 | ART_R08_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R09 | Ore | Goods | P3 | ART_R09_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R10 | Ingots | Goods | P3 | ART_R10_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R11 | Tools | Goods | P3 | ART_R11_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R12 | Water | Goods | P3 | ART_R12_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R13 | Herbs | Goods | P3 | ART_R13_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R14 | Tea | Goods | P3 | ART_R14_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R15 | Relic Fragments | Goods | P3 | ART_R15_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R16 | Grain | Goods | P1 | ART_R16_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R17 | Clay | Goods | P3 | ART_R17_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R18 | Sand | Goods | P3 | ART_R18_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R19 | Reeds | Goods | P3 | ART_R19_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R20 | Seeds | Goods | P3 | ART_R20_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R21 | Flower Petals | Goods | P3 | ART_R21_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R22 | Nectar | Goods | P3 | ART_R22_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R23 | Silk | Goods | P3 | ART_R23_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R24 | Aether Dust | Goods | P3 | ART_R24_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R25 | Flour | Goods | P1 | ART_R25_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R26 | Bread | Goods | P1 | ART_R26_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R27 | Bricks | Goods | P3 | ART_R27_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R28 | Ceramics | Goods | P3 | ART_R28_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R29 | Glass | Goods | P3 | ART_R29_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R30 | Paper | Goods | P3 | ART_R30_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R31 | Pigment | Goods | P3 | ART_R31_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R32 | Gears | Goods | P3 | ART_R32_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R33 | Hull Panels | Goods | P3 | ART_R33_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R34 | Rope | Goods | P1 | ART_R34_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R35 | Archive Ink | Goods | P3 | ART_R35_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R36 | Nesting Fiber | Goods | P3 | ART_R36_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R37 | Passenger Ticket | Goods | P3 | ART_R37_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R38 | Star Chart | Goods | P3 | ART_R38_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R39 | Lens | Goods | P3 | ART_R39_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R40 | Wind Compass | Goods | P3 | ART_R40_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R41 | Sail Kit | Goods | P3 | ART_R41_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R42 | Reinforced Cloth | Goods | P3 | ART_R42_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R43 | Resonant Coil | Goods | P3 | ART_R43_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R44 | Aether Core | Goods | P3 | ART_R44_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R45 | Garden Bouquet | Goods | P3 | ART_R45_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R46 | Archive Record | Goods | P3 | ART_R46_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R47 | Loom Shuttle | Goods | P3 | ART_R47_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| R48 | Harmony Emblem | Goods | P3 | ART_R48_ICON / _CARGO | [Catalog](04_ITEM_CATALOG.md) |
| KEY001 | Pip's Folded Map | Key collectibles | P1 | ART_KEY001_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY002 | Beacon Pennant | Key collectibles | P4 | ART_KEY002_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY003 | Prism Tone | Key collectibles | P4 | ART_KEY003_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY004 | Engine Sketch | Key collectibles | P4 | ART_KEY004_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY005 | Rainheart Memory | Key collectibles | P4 | ART_KEY005_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY006 | First Footprint | Key collectibles | P4 | ART_KEY006_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY007 | Market Invitation | Key collectibles | P4 | ART_KEY007_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY008 | Constellation Page | Key collectibles | P4 | ART_KEY008_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY009 | The Single Note | Key collectibles | P4 | ART_KEY009_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY010 | The Great Gale | Key collectibles | P4 | ART_KEY010_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY011 | A Different Song | Key collectibles | P4 | ART_KEY011_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| KEY012 | Skykeeper's Motto | Key collectibles | P4 | ART_KEY012_CARD / _ICON if needed | [Catalog](04_ITEM_CATALOG.md) |
| NPC001 | Pip | Residents | P0 | NPC001_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC002 | Wren | Residents | P0 | NPC002_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC003 | Fern | Residents | P1 | NPC003_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC004 | Bramble | Residents | P1 | NPC004_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC005 | Millie | Residents | P1 | NPC005_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC006 | Flax | Residents | P1 | NPC006_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC007 | Reed | Residents | P3 | NPC007_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC008 | Gale | Residents | P3 | NPC008_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC009 | Luma | Residents | P3 | NPC009_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC010 | Quartz | Residents | P3 | NPC010_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC011 | Copper | Residents | P3 | NPC011_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC012 | Ember | Residents | P3 | NPC012_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC013 | Slate | Residents | P3 | NPC013_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC014 | Moss | Residents | P3 | NPC014_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC015 | Tinker | Residents | P3 | NPC015_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC016 | Bolt | Residents | P3 | NPC016_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC017 | Brook | Residents | P3 | NPC017_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC018 | Mint | Residents | P3 | NPC018_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC019 | Lotus | Residents | P3 | NPC019_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC020 | Petal | Residents | P3 | NPC020_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC021 | Reef | Residents | P3 | NPC021_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC022 | Skye | Residents | P3 | NPC022_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC023 | Lantern | Residents | P3 | NPC023_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC024 | Ferry | Residents | P3 | NPC024_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC025 | Nova | Residents | P3 | NPC025_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC026 | Comet | Residents | P3 | NPC026_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC027 | Selene | Residents | P3 | NPC027_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC028 | Quill | Residents | P3 | NPC028_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC029 | Frost | Residents | P3 | NPC029_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC030 | Bell | Residents | P3 | NPC030_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC031 | Echo | Residents | P3 | NPC031_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC032 | Rune | Residents | P3 | NPC032_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC033 | Silkie | Residents | P3 | NPC033_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC034 | Ribbon | Residents | P3 | NPC034_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC035 | Aster | Residents | P3 | NPC035_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC036 | Spark | Residents | P3 | NPC036_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC037 | Clover | Residents | P3 | NPC037_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC038 | Marigold | Residents | P3 | NPC038_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC039 | Sol | Residents | P3 | NPC039_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| NPC040 | Mira | Residents | P3 | NPC040_BODY / _PORTRAIT / _PROP / _ANIM reference | [Catalog](06_CHARACTER_BIBLE.md) |
| EV001 | Cloud Gap | Events | P4 | ART_EV001_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV002 | Uncharted Island Signal | Events | P4 | ART_EV002_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV003 | Drifting Map | Events | P4 | ART_EV003_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV004 | Ancient Compass | Events | P4 | ART_EV004_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV005 | Abandoned Dock | Events | P4 | ART_EV005_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV006 | Echo Beacon | Events | P4 | ART_EV006_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV007 | Traveling Cartographer | Events | P4 | ART_EV007_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV008 | Hidden Waterfall | Events | P4 | ART_EV008_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV009 | Floating Garden | Events | P4 | ART_EV009_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV010 | Lost Expedition Journal | Events | P4 | ART_EV010_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV011 | Gentle Rain | Events | P4 | ART_EV011_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV012 | Double Rainbow | Events | P4 | ART_EV012_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV013 | Golden Tailwind | Events | P4 | ART_EV013_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV014 | Cloud Sea | Events | P4 | ART_EV014_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV015 | Snow Flurries | Events | P4 | ART_EV015_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV016 | Falling Stars | Events | P4 | ART_EV016_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV017 | Aurora Ribbon | Events | P4 | ART_EV017_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV018 | Sunset Glow | Events | P4 | ART_EV018_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV019 | Morning Fog | Events | P4 | ART_EV019_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV020 | Rare Cloud Shapes | Events | P4 | ART_EV020_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV021 | Wandering Merchant | Events | P4 | ART_EV021_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV022 | Timber Request | Events | P4 | ART_EV022_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV023 | Cloth Exchange | Events | P4 | ART_EV023_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV024 | Tool Order | Events | P4 | ART_EV024_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV025 | Tea Tasting | Events | P4 | ART_EV025_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV026 | Crystal Collector | Events | P4 | ART_EV026_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV027 | Traveling Auction | Events | P4 | ART_EV027_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV028 | Surplus Exchange | Events | P4 | ART_EV028_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV029 | Festival Supplier | Events | P4 | ART_EV029_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV030 | Artisan Commission | Events | P4 | ART_EV030_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV031 | Express Parcel | Events | P4 | ART_EV031_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV032 | Passenger Ferry | Events | P4 | ART_EV032_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV033 | Rescue Supplies | Events | P4 | ART_EV033_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV034 | Prototype Sail | Events | P4 | ART_EV034_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV035 | Shared Delivery | Events | P4 | ART_EV035_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV036 | Airship Parade | Events | P4 | ART_EV036_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV037 | Long-Distance Order | Events | P4 | ART_EV037_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV038 | Empty-Return Opportunity | Events | P4 | ART_EV038_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV039 | Dock Open Day | Events | P4 | ART_EV039_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV040 | Navigation Trial | Events | P4 | ART_EV040_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV041 | New Neighbor | Events | P4 | ART_EV041_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV042 | Birthday Letter | Events | P4 | ART_EV042_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV043 | Family Reunion | Events | P4 | ART_EV043_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV044 | Apprentice Request | Events | P4 | ART_EV044_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV045 | Builder's Dream | Events | P4 | ART_EV045_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV046 | Homesick Traveler | Events | P4 | ART_EV046_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV047 | Picnic | Events | P4 | ART_EV047_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV048 | Lost Keepsake | Events | P4 | ART_EV048_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV049 | Letter of Thanks | Events | P4 | ART_EV049_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV050 | Retirement Celebration | Events | P4 | ART_EV050_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV051 | Cloud Rabbit Visit | Events | P4 | ART_EV051_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV052 | Sky Whale Sighting | Events | P4 | ART_EV052_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV053 | Paper Butterfly Migration | Events | P4 | ART_EV053_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV054 | Nesting Birds | Events | P4 | ART_EV054_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV055 | Curious Fox | Events | P4 | ART_EV055_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV056 | Cloud Jelly Drift | Events | P4 | ART_EV056_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV057 | Rare Moth | Events | P4 | ART_EV057_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV058 | Tiny Dragon Visit | Events | P4 | ART_EV058_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV059 | Sky Turtle Migration | Events | P4 | ART_EV059_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV060 | Creature Photography | Events | P4 | ART_EV060_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV061 | Lantern Night | Events | P4 | ART_EV061_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV062 | Harvest Fair | Events | P4 | ART_EV062_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV063 | Kite Festival | Events | P4 | ART_EV063_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV064 | Tea Ceremony | Events | P4 | ART_EV064_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV065 | Paper Boat Day | Events | P4 | ART_EV065_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV066 | Cloud Music | Events | P4 | ART_EV066_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV067 | Winter Lights | Events | P4 | ART_EV067_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV068 | Spring Blossoms | Events | P4 | ART_EV068_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV069 | Starwatch Party | Events | P4 | ART_EV069_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV070 | Airship Anniversary | Events | P4 | ART_EV070_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV071 | Broken Sign | Events | P4 | ART_EV071_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV072 | Old Bridge Plan | Events | P4 | ART_EV072_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV073 | Forgotten Garden | Events | P4 | ART_EV073_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV074 | Lighthouse Lens | Events | P4 | ART_EV074_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV075 | Windmill Blueprint | Events | P4 | ART_EV075_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV076 | Lost Mosaic | Events | P4 | ART_EV076_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV077 | Archive Restoration | Events | P4 | ART_EV077_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV078 | Fountain Repair | Events | P4 | ART_EV078_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV079 | Observatory Lens | Events | P4 | ART_EV079_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV080 | Community Mural | Events | P4 | ART_EV080_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV081 | Mysterious Letter | Events | P4 | ART_EV081_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV082 | Singing Crystal | Events | P4 | ART_EV082_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV083 | Clockwork Feather | Events | P4 | ART_EV083_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV084 | Constellation Clue | Events | P4 | ART_EV084_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV085 | Sealed Paper Chest | Events | P4 | ART_EV085_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV086 | Ancient Inscription | Events | P4 | ART_EV086_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV087 | Fragmented Melody | Events | P4 | ART_EV087_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV088 | Sleeping Monument | Events | P4 | ART_EV088_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV089 | Echo from the Ruins | Events | P4 | ART_EV089_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV090 | Lost Sky Language | Events | P4 | ART_EV090_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV091 | Garden Contest | Events | P4 | ART_EV091_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV092 | Balloon Paint Request | Events | P4 | ART_EV092_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV093 | Postcard Exchange | Events | P4 | ART_EV093_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV094 | Housewarming | Events | P4 | ART_EV094_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV095 | Market Decoration | Events | P4 | ART_EV095_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV096 | Photo Opportunity | Events | P4 | ART_EV096_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV097 | Miniature Exhibition | Events | P4 | ART_EV097_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV098 | Cloud Sculptor | Events | P4 | ART_EV098_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV099 | Seasonal Outfit | Events | P4 | ART_EV099_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| EV100 | Gratitude Wall | Events | P4 | ART_EV100_CARD; reuse scene/props; FX only if specified | [Catalog](07_EVENT_CATALOG.md) |
| CR001 | Cloud Rabbit | Creatures | P3 | ART_CR001_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR002 | Sky Whale | Creatures | P3 | ART_CR002_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR003 | Paper Butterfly | Creatures | P3 | ART_CR003_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR004 | Nest Finch | Creatures | P3 | ART_CR004_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR005 | Mist Fox | Creatures | P3 | ART_CR005_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR006 | Cloud Jelly | Creatures | P3 | ART_CR006_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR007 | Moon Moth | Creatures | P3 | ART_CR007_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR008 | Pocket Dragon | Creatures | P3 | ART_CR008_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR009 | Sky Turtle | Creatures | P3 | ART_CR009_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR010 | Dew Mouse | Creatures | P3 | ART_CR010_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR011 | Wind Wren | Creatures | P3 | ART_CR011_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR012 | Wheat Hare | Creatures | P3 | ART_CR012_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR013 | Pine Sprite | Creatures | P3 | ART_CR013_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR014 | Lantern Beetle | Creatures | P3 | ART_CR014_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR015 | Prism Snail | Creatures | P3 | ART_CR015_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR016 | Stone Pika | Creatures | P3 | ART_CR016_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR017 | Copper Cricket | Creatures | P3 | ART_CR017_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR018 | Gearbird | Creatures | P3 | ART_CR018_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR019 | Rain Otter | Creatures | P3 | ART_CR019_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR020 | Lotus Koi | Creatures | P3 | ART_CR020_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR021 | Petal Bee | Creatures | P3 | ART_CR021_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR022 | Reef Ray | Creatures | P3 | ART_CR022_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR023 | Market Gecko | Creatures | P3 | ART_CR023_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR024 | Star Owl | Creatures | P3 | ART_CR024_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR025 | Comet Fish | Creatures | P3 | ART_CR025_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR026 | Crescent Cat | Creatures | P3 | ART_CR026_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR027 | Frost Puff | Creatures | P3 | ART_CR027_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR028 | Icewing | Creatures | P3 | ART_CR028_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR029 | Echo Bat | Creatures | P3 | ART_CR029_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR030 | Rune Tortoise | Creatures | P3 | ART_CR030_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR031 | Ribbon Swallow | Creatures | P3 | ART_CR031_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR032 | Silk Spider | Creatures | P3 | ART_CR032_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR033 | Aether Wisp | Creatures | P3 | ART_CR033_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR034 | Coil Lizard | Creatures | P3 | ART_CR034_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR035 | Garden Fawn | Creatures | P3 | ART_CR035_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR036 | Garland Bird | Creatures | P3 | ART_CR036_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR037 | Crown Dove | Creatures | P3 | ART_CR037_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR038 | Loomling | Creatures | P3 | ART_CR038_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR039 | Aurora Stag | Creatures | P3 | ART_CR039_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| CR040 | Horizon Manta | Creatures | P3 | ART_CR040_BODY / _ICON; shared clip family | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V01 | Scout Balloon | Vehicles | P0 | ART_V01_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V02 | Cargo Balloon | Vehicles | P1 | ART_V02_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V03 | Swift Glider | Vehicles | P3 | ART_V03_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V04 | Merchant Airship | Vehicles | P3 | ART_V04_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V05 | Cloud Surveyor | Vehicles | P3 | ART_V05_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V06 | Skykeeper Flagship | Vehicles | P3 | ART_V06_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V07 | Garden Hopper | Vehicles | P1 | ART_V07_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V08 | Ridge Skipper | Vehicles | P3 | ART_V08_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V09 | Stone Hauler | Vehicles | P3 | ART_V09_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V10 | Harbor Ferry | Vehicles | P3 | ART_V10_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V11 | Lantern Shuttle | Vehicles | P3 | ART_V11_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V12 | Habitat Tender | Vehicles | P3 | ART_V12_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V13 | Night Cartographer | Vehicles | P3 | ART_V13_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V14 | Frost Explorer | Vehicles | P3 | ART_V14_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V15 | Silk Courier | Vehicles | P3 | ART_V15_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| V16 | Aether Ark | Vehicles | P3 | ART_V16_BASE; envelope/hull parts, sockets, shared clips | [Catalog](10_CREATURE_AND_AIRSHIP_CATALOG.md) |
| DEC001 | Dockside Bench | Decorations | P0 | ART_DEC001_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC002 | Waterfall Bench | Decorations | P4 | ART_DEC002_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC003 | Picnic Blanket | Decorations | P4 | ART_DEC003_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC004 | Harvest Table | Decorations | P4 | ART_DEC004_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC005 | Tea Garden Set | Decorations | P4 | ART_DEC005_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC006 | Window Seat | Decorations | P4 | ART_DEC006_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC007 | Reading Chair | Decorations | P4 | ART_DEC007_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC008 | Cloud Hammock | Decorations | P4 | ART_DEC008_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC009 | Potter's Stool | Decorations | P4 | ART_DEC009_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC010 | Traveler's Trunk | Decorations | P4 | ART_DEC010_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC011 | Garden Swing | Decorations | P4 | ART_DEC011_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC012 | Workshop Stool | Decorations | P4 | ART_DEC012_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC013 | Fisherman's Seat | Decorations | P4 | ART_DEC013_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC014 | Starwatch Mat | Decorations | P4 | ART_DEC014_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC015 | Frost Seat | Decorations | P4 | ART_DEC015_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC016 | Silk Cushion | Decorations | P4 | ART_DEC016_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC017 | Crown Lounger | Decorations | P4 | ART_DEC017_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC018 | Flower Reading Nook | Decorations | P4 | ART_DEC018_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC019 | Little Lunch Basket | Decorations | P4 | ART_DEC019_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC020 | Twin Visitor Seats | Decorations | P4 | ART_DEC020_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC021 | Welcome Pennant | Decorations | P1 | ART_DEC021_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC022 | Woodland Sign | Decorations | P4 | ART_DEC022_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC023 | Market Sign | Decorations | P4 | ART_DEC023_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC024 | Sanctuary Banner | Decorations | P4 | ART_DEC024_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC025 | Sky Network Pennant | Decorations | P4 | ART_DEC025_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC026 | Flagship Pennant | Decorations | P4 | ART_DEC026_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC027 | Timber Champion Banner | Decorations | P4 | ART_DEC027_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC028 | Festival Banner | Decorations | P4 | ART_DEC028_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC029 | Market Banner | Decorations | P4 | ART_DEC029_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC030 | Parade Ribbon | Decorations | P4 | ART_DEC030_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC031 | Garden Ribbon | Decorations | P4 | ART_DEC031_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC032 | Gratitude Wall | Decorations | P4 | ART_DEC032_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC033 | Motto Scroll | Decorations | P4 | ART_DEC033_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC034 | Windmill Marker | Decorations | P4 | ART_DEC034_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC035 | Prism Marker | Decorations | P4 | ART_DEC035_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC036 | Copper Wayfinder | Decorations | P4 | ART_DEC036_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC037 | Moon Archive Sign | Decorations | P4 | ART_DEC037_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC038 | Frostbell Flag | Decorations | P4 | ART_DEC038_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC039 | Silk Road Flag | Decorations | P4 | ART_DEC039_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC040 | Aether Crest | Decorations | P4 | ART_DEC040_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC041 | Forest Flower | Decorations | P1 | ART_DEC041_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC042 | Petal Path | Decorations | P4 | ART_DEC042_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC043 | Starflower Patch | Decorations | P4 | ART_DEC043_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC044 | Harmony Flower Arch | Decorations | P4 | ART_DEC044_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC045 | Spring Blossom Arch | Decorations | P4 | ART_DEC045_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC046 | Sage Herb Pot | Decorations | P4 | ART_DEC046_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC047 | Amber Wheat Pot | Decorations | P4 | ART_DEC047_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC048 | Lotus Planter | Decorations | P4 | ART_DEC048_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC049 | Cloud Fern | Decorations | P4 | ART_DEC049_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC050 | Crystal Blossom | Decorations | P4 | ART_DEC050_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC051 | Copper Succulent | Decorations | P4 | ART_DEC051_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC052 | Slate Moss Tray | Decorations | P4 | ART_DEC052_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC053 | Reed Planter | Decorations | P4 | ART_DEC053_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC054 | Moonflower Pot | Decorations | P4 | ART_DEC054_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC055 | Snowdrop Pot | Decorations | P4 | ART_DEC055_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC056 | Silk Orchid | Decorations | P4 | ART_DEC056_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC057 | Aether Lily | Decorations | P4 | ART_DEC057_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC058 | Crown Rose | Decorations | P4 | ART_DEC058_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC059 | Marigold Basket | Decorations | P4 | ART_DEC059_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC060 | Tiny Topiary | Decorations | P4 | ART_DEC060_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC061 | Beacon Ornament | Decorations | P4 | ART_DEC061_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC062 | Prism Lamp | Decorations | P4 | ART_DEC062_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC063 | Star Lamp | Decorations | P4 | ART_DEC063_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC064 | Festival Lantern | Decorations | P4 | ART_DEC064_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC065 | Snow Lantern | Decorations | P4 | ART_DEC065_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC066 | Dock Candle | Decorations | P4 | ART_DEC066_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC067 | Forest Glow Jar | Decorations | P4 | ART_DEC067_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC068 | Harvest Lamp | Decorations | P4 | ART_DEC068_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC069 | Wind Lantern | Decorations | P4 | ART_DEC069_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC070 | Copper Desk Lamp | Decorations | P4 | ART_DEC070_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC071 | Stone Pillar Light | Decorations | P4 | ART_DEC071_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC072 | Gear Lantern | Decorations | P4 | ART_DEC072_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC073 | Rain Pearl Lamp | Decorations | P4 | ART_DEC073_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC074 | Lotus Light | Decorations | P4 | ART_DEC074_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC075 | Cloud Nightlight | Decorations | P4 | ART_DEC075_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC076 | Market Street Lamp | Decorations | P4 | ART_DEC076_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC077 | Moon Lantern | Decorations | P4 | ART_DEC077_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC078 | Silk Pendant | Decorations | P4 | ART_DEC078_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC079 | Aether Orb Lamp | Decorations | P4 | ART_DEC079_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC080 | Crown Chandelier | Decorations | P4 | ART_DEC080_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC081 | Tool Rack | Decorations | P4 | ART_DEC081_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC082 | Pottery Display | Decorations | P4 | ART_DEC082_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC083 | Collector Shelf | Decorations | P4 | ART_DEC083_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC084 | Market Charm | Decorations | P4 | ART_DEC084_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC085 | Miniature Sawbench | Decorations | P4 | ART_DEC085_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC086 | Weaving Basket | Decorations | P4 | ART_DEC086_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC087 | Compass Stand | Decorations | P4 | ART_DEC087_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC088 | Crystal Display | Decorations | P4 | ART_DEC088_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC089 | Anvil Ornament | Decorations | P4 | ART_DEC089_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC090 | Clay Wheel | Decorations | P4 | ART_DEC090_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC091 | Gear Sculpture | Decorations | P4 | ART_DEC091_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC092 | Rain Gauge | Decorations | P4 | ART_DEC092_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC093 | Dye Pots | Decorations | P4 | ART_DEC093_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC094 | Nest Basket | Decorations | P4 | ART_DEC094_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC095 | Ticket Punch | Decorations | P4 | ART_DEC095_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC096 | Mini Telescope | Decorations | P4 | ART_DEC096_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC097 | Map Cabinet | Decorations | P4 | ART_DEC097_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC098 | Glass Display | Decorations | P4 | ART_DEC098_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC099 | Archive Tablet | Decorations | P4 | ART_DEC099_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC100 | Sail Spindle | Decorations | P4 | ART_DEC100_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC101 | Waterfall Fountain | Decorations | P4 | ART_DEC101_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC102 | Paper Boat | Decorations | P4 | ART_DEC102_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC103 | Rain Barrel | Decorations | P4 | ART_DEC103_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC104 | Lotus Pond | Decorations | P4 | ART_DEC104_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC105 | Pebble Stream | Decorations | P4 | ART_DEC105_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC106 | Cloud Bowl | Decorations | P4 | ART_DEC106_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC107 | Wind Chime | Decorations | P4 | ART_DEC107_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC108 | Cloud Pinwheel | Decorations | P4 | ART_DEC108_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC109 | Crescent Mobile | Decorations | P4 | ART_DEC109_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC110 | Star Mobile | Decorations | P4 | ART_DEC110_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC111 | Sail Miniature | Decorations | P4 | ART_DEC111_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC112 | Kite Ornament | Decorations | P4 | ART_DEC112_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC113 | Snow Bell | Decorations | P4 | ART_DEC113_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC114 | Mistwater Wheel | Decorations | P4 | ART_DEC114_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC115 | Prism Windcatcher | Decorations | P4 | ART_DEC115_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC116 | Reef Shell | Decorations | P4 | ART_DEC116_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC117 | Moon Tide Bowl | Decorations | P4 | ART_DEC117_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC118 | Frostflake Stand | Decorations | P4 | ART_DEC118_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC119 | Aether Ring | Decorations | P4 | ART_DEC119_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC120 | Crown Sky Globe | Decorations | P4 | ART_DEC120_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC121 | Door Wreath | Decorations | P4 | ART_DEC121_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC122 | Seasonal Scarf Display | Decorations | P4 | ART_DEC122_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC123 | Welcome Mat | Decorations | P4 | ART_DEC123_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC124 | Forest Mailbox | Decorations | P4 | ART_DEC124_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC125 | Harvest Mailbox | Decorations | P4 | ART_DEC125_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC126 | Windmill Mailbox | Decorations | P4 | ART_DEC126_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC127 | Prism Mailbox | Decorations | P4 | ART_DEC127_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC128 | Copper Mailbox | Decorations | P4 | ART_DEC128_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC129 | Slate Mailbox | Decorations | P4 | ART_DEC129_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC130 | Workshop Mailbox | Decorations | P4 | ART_DEC130_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC131 | Rain Mailbox | Decorations | P4 | ART_DEC131_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC132 | Lotus Mailbox | Decorations | P4 | ART_DEC132_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC133 | Cloud Mailbox | Decorations | P4 | ART_DEC133_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC134 | Market Mailbox | Decorations | P4 | ART_DEC134_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC135 | Star Mailbox | Decorations | P4 | ART_DEC135_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC136 | Moon Mailbox | Decorations | P4 | ART_DEC136_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC137 | Frost Mailbox | Decorations | P4 | ART_DEC137_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC138 | Archive Mailbox | Decorations | P4 | ART_DEC138_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC139 | Silk Mailbox | Decorations | P4 | ART_DEC139_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC140 | Crown Mailbox | Decorations | P4 | ART_DEC140_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC141 | Community Mural | Decorations | P4 | ART_DEC141_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC142 | Welcome Nest | Decorations | P4 | ART_DEC142_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC143 | Cloud Rabbit Statue | Decorations | P4 | ART_DEC143_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC144 | Sky Whale Statue | Decorations | P4 | ART_DEC144_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC145 | Paper Butterfly Statue | Decorations | P4 | ART_DEC145_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC146 | Pocket Dragon Statue | Decorations | P4 | ART_DEC146_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC147 | Windmill Model | Decorations | P4 | ART_DEC147_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC148 | Scout Balloon Model | Decorations | P4 | ART_DEC148_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC149 | Merchant Ship Model | Decorations | P4 | ART_DEC149_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC150 | Forest Diorama | Decorations | P4 | ART_DEC150_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC151 | Amber Diorama | Decorations | P4 | ART_DEC151_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC152 | Prism Diorama | Decorations | P4 | ART_DEC152_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC153 | Copper Diorama | Decorations | P4 | ART_DEC153_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC154 | Mistwater Diorama | Decorations | P4 | ART_DEC154_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC155 | Lantern Diorama | Decorations | P4 | ART_DEC155_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC156 | Starpetal Diorama | Decorations | P4 | ART_DEC156_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC157 | Echo Arch Model | Decorations | P4 | ART_DEC157_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC158 | Silk Loom Model | Decorations | P4 | ART_DEC158_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC159 | Harmony Model | Decorations | P4 | ART_DEC159_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC160 | Sky Loom Model | Decorations | P4 | ART_DEC160_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC161 | Sage Fence | Decorations | P4 | ART_DEC161_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC162 | Forest Fence | Decorations | P4 | ART_DEC162_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC163 | Harvest Fence | Decorations | P4 | ART_DEC163_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC164 | Wind Ridge Fence | Decorations | P4 | ART_DEC164_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC165 | Prism Fence | Decorations | P4 | ART_DEC165_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC166 | Copper Fence | Decorations | P4 | ART_DEC166_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC167 | Stone Border | Decorations | P4 | ART_DEC167_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC168 | Gear Fence | Decorations | P4 | ART_DEC168_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC169 | Rain Garden Fence | Decorations | P4 | ART_DEC169_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC170 | Lotus Fence | Decorations | P4 | ART_DEC170_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC171 | Cloud Fence | Decorations | P4 | ART_DEC171_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC172 | Market Fence | Decorations | P4 | ART_DEC172_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC173 | Star Path | Decorations | P4 | ART_DEC173_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC174 | Moon Path | Decorations | P4 | ART_DEC174_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC175 | Frost Path | Decorations | P4 | ART_DEC175_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC176 | Archive Path | Decorations | P4 | ART_DEC176_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC177 | Silk Border | Decorations | P4 | ART_DEC177_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC178 | Aether Path | Decorations | P4 | ART_DEC178_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC179 | Harmony Path | Decorations | P4 | ART_DEC179_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC180 | Crown Fence | Decorations | P4 | ART_DEC180_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC181 | Spring Garland | Decorations | P4 | ART_DEC181_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC182 | Harvest Wreath | Decorations | P4 | ART_DEC182_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC183 | Autumn Leaf Stand | Decorations | P4 | ART_DEC183_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC184 | Winter Garland | Decorations | P4 | ART_DEC184_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC185 | Rainbow Arch | Decorations | P4 | ART_DEC185_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC186 | Birthday Cake Stand | Decorations | P4 | ART_DEC186_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC187 | Market Gift Tower | Decorations | P4 | ART_DEC187_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC188 | Tea Ceremony Banner | Decorations | P4 | ART_DEC188_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC189 | Paper Bell Tower | Decorations | P4 | ART_DEC189_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC190 | Starwatch Bunting | Decorations | P4 | ART_DEC190_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC191 | Moon Festival Fan | Decorations | P4 | ART_DEC191_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC192 | Cloud Picnic Flag | Decorations | P4 | ART_DEC192_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC193 | Crystal Festival Garland | Decorations | P4 | ART_DEC193_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC194 | Foundry Celebration Flag | Decorations | P4 | ART_DEC194_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC195 | Pottery Fair Stand | Decorations | P4 | ART_DEC195_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC196 | Gearhaven Parade Flag | Decorations | P4 | ART_DEC196_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC197 | Silk Festival Ribbon | Decorations | P4 | ART_DEC197_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC198 | Aether Celebration Ring | Decorations | P4 | ART_DEC198_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC199 | Harmony Celebration Arch | Decorations | P4 | ART_DEC199_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| DEC200 | Skykeeper Festival Crest | Decorations | P4 | ART_DEC200_BASE / _ICON; optional _FX | [Catalog](10A_DECORATION_CATALOG.md) |
| SK001 | Pip's Own Sail | Skins | P1 | ART_SK001_MASK_V01; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK002 | Wren's Parade | Skins | P4 | ART_SK002_MASK_V01, ART_SK002_MASK_V08; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK003 | Copper's Gift | Skins | P4 | ART_SK003_MASK_V02, ART_SK003_MASK_V04; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK004 | Ribbon's Color Study | Skins | P4 | ART_SK004_MASK_V15; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK005 | Cloudhaven Cream | Skins | P4 | ART_SK005_MASK_V01; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK006 | Mosswood Scout | Skins | P4 | ART_SK006_MASK_V01; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK007 | Amber Scout | Skins | P4 | ART_SK007_MASK_V01; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK008 | Teal Ridge | Skins | P4 | ART_SK008_MASK_V01; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK009 | Honey Cargo | Skins | P4 | ART_SK009_MASK_V02; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK010 | Forest Haul | Skins | P4 | ART_SK010_MASK_V02; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK011 | Ridge Freight | Skins | P4 | ART_SK011_MASK_V02; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK012 | Prism Cargo | Skins | P4 | ART_SK012_MASK_V02; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK013 | Prism Swift | Skins | P4 | ART_SK013_MASK_V03; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK014 | Sunbeam Glider | Skins | P4 | ART_SK014_MASK_V03; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK015 | Copper Swift | Skins | P4 | ART_SK015_MASK_V03; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK016 | Mist Glider | Skins | P4 | ART_SK016_MASK_V03; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK017 | Foundry Merchant | Skins | P4 | ART_SK017_MASK_V04; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK018 | Gearhaven Trader | Skins | P4 | ART_SK018_MASK_V04; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK019 | Lantern Merchant | Skins | P4 | ART_SK019_MASK_V04; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK020 | Silk Merchant | Skins | P4 | ART_SK020_MASK_V04; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK021 | Rain Surveyor | Skins | P4 | ART_SK021_MASK_V05; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK022 | Lotus Surveyor | Skins | P4 | ART_SK022_MASK_V05; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK023 | Reef Surveyor | Skins | P4 | ART_SK023_MASK_V05; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK024 | Astral Surveyor | Skins | P4 | ART_SK024_MASK_V05; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK025 | Crown Jubilee | Skins | P4 | ART_SK025_MASK_V06; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK026 | Fivefold Harmony | Skins | P4 | ART_SK026_MASK_V06; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK027 | Moonlit Flagship | Skins | P4 | ART_SK027_MASK_V06; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK028 | Garden Flagship | Skins | P4 | ART_SK028_MASK_V06; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK029 | Lotus Hopper | Skins | P4 | ART_SK029_MASK_V07; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK030 | Fern Hopper | Skins | P4 | ART_SK030_MASK_V07; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK031 | Petal Hopper | Skins | P4 | ART_SK031_MASK_V07; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK032 | Sunset Hopper | Skins | P4 | ART_SK032_MASK_V07; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK033 | Amber Skipper | Skins | P4 | ART_SK033_MASK_V08; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK034 | Prism Skipper | Skins | P4 | ART_SK034_MASK_V08; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK035 | Frost Skipper | Skins | P4 | ART_SK035_MASK_V08; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK036 | Slate Hauler | Skins | P4 | ART_SK036_MASK_V09; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK037 | Copper Hauler | Skins | P4 | ART_SK037_MASK_V09; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK038 | Cloud Hauler | Skins | P4 | ART_SK038_MASK_V09; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK039 | Harbor Red | Skins | P4 | ART_SK039_MASK_V10; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK040 | Lotus Ferry | Skins | P4 | ART_SK040_MASK_V10; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK041 | Moon Ferry | Skins | P4 | ART_SK041_MASK_V10; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK042 | Lantern Gold | Skins | P4 | ART_SK042_MASK_V11; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK043 | Lantern Rose | Skins | P4 | ART_SK043_MASK_V11; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK044 | Frost Shuttle | Skins | P4 | ART_SK044_MASK_V11; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK045 | Reef Tender | Skins | P4 | ART_SK045_MASK_V12; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK046 | Rain Tender | Skins | P4 | ART_SK046_MASK_V12; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK047 | Garden Tender | Skins | P4 | ART_SK047_MASK_V12; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK048 | Star Cartographer | Skins | P4 | ART_SK048_MASK_V13; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK049 | Moon Cartographer | Skins | P4 | ART_SK049_MASK_V13; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK050 | Echo Cartographer | Skins | P4 | ART_SK050_MASK_V13; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK051 | Ice Explorer | Skins | P4 | ART_SK051_MASK_V14; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK052 | Aurora Explorer | Skins | P4 | ART_SK052_MASK_V14; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK053 | Archive Explorer | Skins | P4 | ART_SK053_MASK_V14; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK054 | Blush Courier | Skins | P4 | ART_SK054_MASK_V15; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK055 | Golden Courier | Skins | P4 | ART_SK055_MASK_V15; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK056 | Harmony Courier | Skins | P4 | ART_SK056_MASK_V15; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK057 | Teal Ark | Skins | P4 | ART_SK057_MASK_V16; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK058 | Crown Ark | Skins | P4 | ART_SK058_MASK_V16; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK059 | Aurora Ark | Skins | P4 | ART_SK059_MASK_V16; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| SK060 | Festival Ark | Skins | P4 | ART_SK060_MASK_V16; _SWATCH | [Catalog](10B_AIRSHIP_SKIN_CATALOG.md) |
| COL001 | Cloud Gap Postcard | Travel collection | P1 | ART_COL001_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL002 | Drifting Map | Travel collection | P4 | ART_COL002_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL003 | Rainbow over Whisperwood | Travel collection | P4 | ART_COL003_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL004 | Aurora Ribbon | Travel collection | P4 | ART_COL004_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL005 | Rabbit-Shaped Cloud | Travel collection | P4 | ART_COL005_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL006 | Dock Open Day | Travel collection | P4 | ART_COL006_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL007 | Millie's Birthday | Travel collection | P4 | ART_COL007_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL008 | Mint's Keepsake | Travel collection | P4 | ART_COL008_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL009 | Creature Portrait | Travel collection | P4 | ART_COL009_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL010 | Cloud Music | Travel collection | P4 | ART_COL010_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL011 | First Flight Anniversary | Travel collection | P4 | ART_COL011_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL012 | Market Memories | Travel collection | P4 | ART_COL012_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL013 | A Beautiful Sky | Travel collection | P4 | ART_COL013_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL014 | Cloud Sculpture | Travel collection | P4 | ART_COL014_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL015 | Windmill Postcard | Travel collection | P4 | ART_COL015_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL016 | Prism Postcard | Travel collection | P4 | ART_COL016_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL017 | Stone Arch Postcard | Travel collection | P4 | ART_COL017_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL018 | Waterfall Postcard | Travel collection | P4 | ART_COL018_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL019 | Lotus Postcard | Travel collection | P4 | ART_COL019_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL020 | Star Survey Postcard | Travel collection | P4 | ART_COL020_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL021 | Moonlit Map | Travel collection | P4 | ART_COL021_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL022 | Frost Postcard | Travel collection | P4 | ART_COL022_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL023 | Silk Road Postcard | Travel collection | P4 | ART_COL023_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL024 | Crown View | Travel collection | P4 | ART_COL024_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL025 | Prism Tone Postcard | Travel collection | P4 | ART_COL025_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL026 | Cloudhaven at Dawn | Travel collection | P4 | ART_COL026_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL027 | Whisperwood Canopy | Travel collection | P4 | ART_COL027_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL028 | Amber Harvest | Travel collection | P4 | ART_COL028_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL029 | Copperwind Hearth | Travel collection | P4 | ART_COL029_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL030 | Gearhaven Workshop | Travel collection | P4 | ART_COL030_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL031 | Rainheart Falls | Travel collection | P4 | ART_COL031_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL032 | Cloudreef Haven | Travel collection | P4 | ART_COL032_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL033 | Lantern Bay at Dusk | Travel collection | P4 | ART_COL033_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL034 | Starpetal Night | Travel collection | P4 | ART_COL034_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL035 | Echo Ruins | Travel collection | P4 | ART_COL035_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL036 | Aether Launch | Travel collection | P4 | ART_COL036_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL037 | Harmony Gardens | Travel collection | P4 | ART_COL037_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL038 | Sky Loom at Sunrise | Travel collection | P4 | ART_COL038_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL039 | Compass Sketch | Travel collection | P4 | ART_COL039_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL040 | Echo Beacon Note | Travel collection | P4 | ART_COL040_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL041 | Cartographer's Sketch | Travel collection | P4 | ART_COL041_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL042 | Waterfall Memory | Travel collection | P4 | ART_COL042_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL043 | Lost Expedition Journal | Travel collection | P4 | ART_COL043_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL044 | Letter of Thanks | Travel collection | P4 | ART_COL044_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL045 | Mysterious Star Letter | Travel collection | P4 | ART_COL045_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL046 | Singing Crystal Note | Travel collection | P4 | ART_COL046_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL047 | Clockwork Feather | Travel collection | P4 | ART_COL047_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL048 | Constellation Clue | Travel collection | P4 | ART_COL048_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL049 | Folded Chest | Travel collection | P4 | ART_COL049_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL050 | Ancient Inscription | Travel collection | P4 | ART_COL050_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL051 | Echo of the Arch | Travel collection | P4 | ART_COL051_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL052 | Sky Language Page | Travel collection | P4 | ART_COL052_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL053 | Fern's Seed Note | Travel collection | P4 | ART_COL053_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL054 | Rune's Sketch | Travel collection | P4 | ART_COL054_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL055 | Mira's Introduction | Travel collection | P4 | ART_COL055_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL056 | Community Badge | Travel collection | P4 | ART_COL056_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL057 | Old Dock Token | Travel collection | P4 | ART_COL057_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL058 | Forest Keeper Seal | Travel collection | P4 | ART_COL058_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL059 | Amber Mill Cog | Travel collection | P4 | ART_COL059_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL060 | Ridge Wind Dial | Travel collection | P4 | ART_COL060_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL061 | Copper Foundry Stamp | Travel collection | P4 | ART_COL061_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL062 | Slate Tile | Travel collection | P4 | ART_COL062_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL063 | Rainheart Glass Drop | Travel collection | P4 | ART_COL063_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL064 | Lotus Seed Case | Travel collection | P4 | ART_COL064_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL065 | Moon Archive Seal | Travel collection | P4 | ART_COL065_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL066 | Frostbell Chime | Travel collection | P4 | ART_COL066_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL067 | Aether Tuning Disc | Travel collection | P4 | ART_COL067_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
| COL068 | Loom Keeper Seal | Travel collection | P4 | ART_COL068_CARD; _ICON if needed | [Catalog](10C_COLLECTION_CATALOG.md) |
## Handoff
Asset producer reports ID, version, source/export, exact canvas and pivot, sockets, screenshot at native and compact scale, license/provenance, status. QA reports ART-Qxx case and actual evidence. Do not mark VERIFIED without runtime placement. If asset is blocked, preserve ID and report reason, never silently substitute third-party art. All rows are currently SPECIFIED. No code changes or asset generation in this commit.
