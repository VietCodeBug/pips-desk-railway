# Production Recipe Catalog — 90 distinct recipes
Version 0.3 | English design | 49 baseline acquisition recipes + 41 alternative recipes | Values provisional
Recipe IDs P001–P090 are canonical expanded IDs. P001–P016 retain the original production order, except expanded locations/unlock gates follow building catalog. All inputs and outputs refer to R01–R48 in item catalog; '-' = no material input (renewable collection, still needs time/worker/space). Cycle is simulation seconds at L1. One worker, one active recipe per station. Alternative recipes are genuine choices with different inputs/outputs/time, not cosmetic or upgrade duplicates; they never remove access to the baseline. E.g. reed rope replaces fiber with reeds at a slower rate; tool-assisted logging trades Tools for greater output. All alternative recipes require chapter + station activation + all input sources unlocked; if later inputs not yet available, the recipe stays locked with reason. Baseline acquisition graph must not rely on alternates. All output items stack locally. No global inventory, random yield, spoilage, or mandatory power/fuel. At start atomically reserve local inputs and output capacity, complete by consuming inputs and adding output, cancel releases reservations. Recipe switch and upgrade follow GDD. Every recipe uses the station base/active art plus input/output icons; separate art for new machine motions only when necessary. UI displays English recipe name, input/output amounts, base seconds and per-minute rates. No new art per recipe required.
## Recipes
| ID | Station | Unlock | English recipe | Input | Output | Base seconds | Base output/min |
|---|---|---|---|---|---|---:|---:|
| P001 | B03 | C01 | Garden Harvest | - | 3 R02 | 30 | 6.00 |
| P002 | B06 | C02 | Field Harvest | - | 6 R02 | 45 | 8.00 |
| P003 | B04 | C01 | Forest Harvest | - | 4 R01 | 30 | 8.00 |
| P004 | B05 | C01 complete | Saw Planks | 3 R01 | 2 R03 | 45 | 2.67 |
| P005 | B07 | C02 | Gather Fiber | - | 3 R04 | 45 | 4.00 |
| P006 | B08 | C02 | Weave Cloth | 3 R04 | 2 R05 | 60 | 2.00 |
| P007 | B09 | C03 | Gather Raw Crystal | - | 3 R06 | 60 | 3.00 |
| P008 | B10 | C03 | Refine Crystal | 3 R06 | 2 R07 | 60 | 2.00 |
| P009 | B11 | C03 | Quarry Stone | - | 4 R08 | 60 | 4.00 |
| P010 | B12 | C04 | Mine Ore | - | 3 R09 | 60 | 3.00 |
| P011 | B13 | C04 | Smelt Ingots | 3 R09 | 2 R10 | 75 | 1.60 |
| P012 | B14 | C04 | Forge Tools | 2 R10 + 2 R03 | 2 R11 | 90 | 1.33 |
| P013 | B15 | C05 | Collect Rainwater | - | 4 R12 | 45 | 5.33 |
| P014 | B16 | C05 | Gather Herbs | - | 3 R13 | 45 | 4.00 |
| P015 | B17 | C05 | Brew Tea | 2 R13 + 2 R12 | 2 R14 | 60 | 2.00 |
| P016 | B18 | C08 | Relic Survey | 4 R02 + 2 R07 | 1 R15 | 120 | 0.50 |
| P017 | B26 | C02 | Harvest Grain | - | 4 R16 | 45 | 5.33 |
| P018 | B27 | C03 | Gather Clay | - | 4 R17 | 60 | 4.00 |
| P019 | B28 | C03 | Quarry Sand | - | 4 R18 | 60 | 4.00 |
| P020 | B29 | C05 | Harvest Reeds | - | 4 R19 | 45 | 5.33 |
| P021 | B30 | C05 | Collect Seeds | - | 3 R20 | 60 | 3.00 |
| P022 | B31 | C05 | Grow Petals | 1 R20 + 2 R12 | 4 R21 | 60 | 4.00 |
| P023 | B32 | C05 | Gather Nectar | 2 R21 | 3 R22 | 60 | 3.00 |
| P024 | B33 | C10 | Gather Silk | - | 3 R23 | 75 | 2.40 |
| P025 | B34 | C10 | Collect Aether Dust | - | 3 R24 | 90 | 2.00 |
| P026 | B35 | C02 | Mill Flour | 3 R16 | 2 R25 | 45 | 2.67 |
| P027 | B36 | C02 | Bake Bread | 2 R25 | 3 R26 | 60 | 3.00 |
| P028 | B37 | C03 | Fire Bricks | 3 R17 | 3 R27 | 60 | 3.00 |
| P029 | B38 | C03 | Shape Ceramics | 3 R17 | 2 R28 | 75 | 1.60 |
| P030 | B39 | C09 | Make Glass | 3 R18 | 2 R29 | 75 | 1.60 |
| P031 | B40 | C05 | Press Paper | 3 R19 + 1 R12 | 3 R30 | 60 | 3.00 |
| P032 | B41 | C05 | Make Pigment | 3 R21 | 2 R31 | 60 | 2.00 |
| P033 | B42 | C04 | Machine Gears | 3 R10 | 2 R32 | 75 | 1.60 |
| P034 | B43 | C04 | Shape Hull Panels | 3 R03 + 1 R10 | 2 R33 | 90 | 1.33 |
| P035 | B44 | C02 | Twist Rope | 3 R04 | 2 R34 | 45 | 2.67 |
| P036 | B45 | C09 | Mix Archive Ink | 2 R31 + 1 R12 | 2 R35 | 60 | 2.00 |
| P037 | B46 | C06 | Weave Nesting Fiber | 2 R04 + 2 R19 | 3 R36 | 60 | 3.00 |
| P038 | B47 | C07 | Print Passenger Tickets | 2 R30 | 4 R37 | 45 | 5.33 |
| P039 | B48 | C08 | Draw Star Charts | 2 R30 + 1 R07 | 1 R38 | 75 | 0.80 |
| P040 | B49 | C09 | Polish Lens | 2 R29 + 1 R10 | 1 R39 | 90 | 0.67 |
| P041 | B50 | C02 | Assemble Wind Compass | 2 R01 + 1 R05 | 1 R40 | 75 | 0.80 |
| P042 | B51 | C04 | Assemble Sail Kit | 2 R05 + 1 R34 + 1 R03 | 1 R41 | 75 | 0.80 |
| P043 | B52 | C10 | Weave Reinforced Cloth | 2 R23 + 2 R05 | 2 R42 | 90 | 1.33 |
| P044 | B53 | C10 | Wind Resonant Coil | 2 R10 + 1 R07 | 1 R43 | 90 | 0.67 |
| P045 | B54 | C10 | Forge Aether Core | 3 R24 + 1 R43 | 1 R44 | 120 | 0.50 |
| P046 | B55 | C11 | Arrange Garden Bouquet | 3 R21 + 1 R30 | 2 R45 | 60 | 2.00 |
| P047 | B56 | C09 | Copy Archive Record | 2 R30 + 1 R35 + 1 R15 | 1 R46 | 90 | 0.67 |
| P048 | B57 | C10 | Make Loom Shuttle | 2 R03 + 1 R23 | 1 R47 | 75 | 0.80 |
| P049 | B58 | C11 | Craft Harmony Emblem | 1 R45 + 1 R05 + 1 R07 | 1 R48 | 90 | 0.67 |
| P050 | B03 | C02 | Packed Bread Lunch | 2 R26 | 5 R02 | 30 | 10.00 |
| P051 | B06 | C05 | Herbal Provisions | 2 R13 + 2 R16 | 7 R02 | 45 | 9.33 |
| P052 | B04 | C04 | Tool-Assisted Logging | 1 R11 | 12 R01 | 45 | 16.00 |
| P053 | B05 | C04 | Precision Planks | 6 R01 + 1 R11 | 5 R03 | 60 | 5.00 |
| P054 | B07 | C05 | Seeded Fiber Crop | 1 R20 + 2 R12 | 8 R04 | 60 | 8.00 |
| P055 | B08 | C05 | Reed Blend Cloth | 2 R04 + 3 R19 | 3 R05 | 75 | 2.40 |
| P056 | B09 | C04 | Tool-Assisted Crystal Cutting | 1 R11 | 8 R06 | 75 | 6.40 |
| P057 | B10 | C04 | Precision Crystal Batch | 5 R06 + 1 R11 | 4 R07 | 90 | 2.67 |
| P058 | B11 | C04 | Tool-Assisted Stone Cutting | 1 R11 | 12 R08 | 75 | 9.60 |
| P059 | B12 | C04 complete | Deep Ore Survey | 1 R11 + 2 R02 | 8 R09 | 90 | 5.33 |
| P060 | B13 | C05 | Water-Cooled Ingots | 5 R09 + 2 R12 | 4 R10 | 90 | 2.67 |
| P061 | B14 | C05 | Reed-Grip Tools | 2 R10 + 2 R19 | 2 R11 | 105 | 1.14 |
| P062 | B15 | C09 | Glass Rain Funnel | 1 R29 | 12 R12 | 60 | 12.00 |
| P063 | B16 | C05 | Watered Herb Beds | 2 R12 | 7 R13 | 60 | 7.00 |
| P064 | B17 | C05 | Flower Tea | 2 R21 + 2 R12 | 3 R14 | 75 | 2.40 |
| P065 | B18 | C09 | Archival Relic Survey | 2 R02 + 1 R39 | 2 R15 | 150 | 0.80 |
| P066 | B26 | C05 | Seeded Grain Crop | 1 R20 + 2 R12 | 10 R16 | 60 | 10.00 |
| P067 | B27 | C05 | Washed Clay | 2 R12 | 10 R17 | 75 | 8.00 |
| P068 | B28 | C04 | Tool-Assisted Sand Collection | 1 R11 | 12 R18 | 75 | 9.60 |
| P069 | B29 | C05 | Seeded Reed Bed | 1 R20 | 9 R19 | 75 | 7.20 |
| P070 | B30 | C05 | Petal Seed Saving | 3 R21 | 6 R20 | 90 | 4.00 |
| P071 | B31 | C05 | Water-Rich Petal Beds | 1 R20 + 4 R12 | 7 R21 | 90 | 4.67 |
| P072 | B32 | C05 | Herbal Nectar Blend | 2 R13 + 1 R21 | 4 R22 | 90 | 2.67 |
| P073 | B33 | C10 | Nectar-Fed Silk Garden | 2 R22 | 8 R23 | 90 | 5.33 |
| P074 | B34 | C10 | Crystal-Assisted Aether Collection | 1 R07 | 7 R24 | 105 | 4.00 |
| P075 | B35 | C05 | Herb Flour Mix | 3 R16 + 1 R13 | 3 R25 | 60 | 3.00 |
| P076 | B36 | C05 | Watered Dough Bread | 3 R25 + 2 R12 | 6 R26 | 90 | 4.00 |
| P077 | B37 | C03 | Stone-Reinforced Bricks | 2 R17 + 2 R08 | 4 R27 | 90 | 2.67 |
| P078 | B38 | C05 | Pigmented Ceramics | 3 R17 + 1 R31 | 3 R28 | 90 | 2.00 |
| P079 | B39 | C09 | Crystal Glass | 2 R18 + 1 R06 | 3 R29 | 90 | 2.00 |
| P080 | B40 | C05 | Fiber Paper | 3 R04 + 1 R12 | 3 R30 | 75 | 2.40 |
| P081 | B41 | C05 | Herb Pigment | 3 R13 | 2 R31 | 90 | 1.33 |
| P082 | B42 | C04 | Tool-Assisted Gear Cutting | 4 R10 + 1 R11 | 4 R32 | 105 | 2.29 |
| P083 | B43 | C05 | Rope-Bound Hull Panels | 3 R03 + 2 R34 | 2 R33 | 105 | 1.14 |
| P084 | B44 | C05 | Reed Rope | 4 R19 | 3 R34 | 75 | 2.40 |
| P085 | B45 | C09 | Crystal Archive Ink | 2 R31 + 1 R06 | 3 R35 | 90 | 2.00 |
| P086 | B46 | C06 | Cloth Nesting Fiber | 2 R05 + 1 R19 | 4 R36 | 75 | 3.20 |
| P087 | B47 | C07 | Inkless Pressed Tickets | 3 R30 + 1 R31 | 8 R37 | 75 | 6.40 |
| P088 | B48 | C09 | Lens-Assisted Star Charts | 3 R30 + 1 R39 | 3 R38 | 120 | 1.50 |
| P089 | B52 | C10 | Reed-Reinforced Cloth | 2 R23 + 3 R19 | 2 R42 | 120 | 1.00 |
| P090 | B58 | C11 | Silk Harmony Emblem | 1 R45 + 1 R42 + 1 R07 | 2 R48 | 120 | 1.00 |
## Example chains
- C01 Timber P003 → Planks P004 at W01; Garden P001 supplies expeditions. Keep one source active.
- C02 Fiber P005 → Cloth P006 → optional Wind Compass P041; Grain P017 → Flour P026 → Bread P027. No requirement for later materials.
- C03 Raw Crystal P007 → Refined Crystal P008; Stone P009; Clay P018 → Bricks P028 / Ceramics P029.
- C04 Ore P010 → Ingots P011 → Tools P012/Gears P033/Hull Panels P034; Rope P035 and Cloth feed Sail Kit P042.
- C05 Seeds P021 + Water P013 → Flower Petals P022 → Nectar P023/Pigment P032; Reeds P020 + Water → Paper P031. Herbs P014 + Water → Tea P015.
- C06 Fiber + Reeds → Nesting Fiber P037; C07 Paper → Passenger Ticket P038; C08 Paper + Refined Crystal → Star Chart P039; Provisions + Refined Crystal → Relic Fragments P016.
- C09 Sand → Glass P030 → Lens P040; Pigment + Water → Archive Ink P036; Paper + Ink + Relic Fragments → Archive Record P047.
- C10 Silk P024 + Cloth → Reinforced Cloth P043; Ingots + Refined Crystal → Resonant Coil P044; Aether Dust P025 + Coil → Aether Core P045; Planks + Silk → Loom Shuttle P048.
- C11 Petals + Paper → Garden Bouquet P046; Bouquet + Cloth + Refined Crystal → Harmony Emblem P049.
IDs in table authoritative. No main objective depends on an alternate recipe. A recipe whose material is locked must never consume stock or reserve capacity until unlock. Derived output/min is theoretical at uninterrupted L1, not measured in play. The expanded economy matrix supplies island activation, ship recipes, coin sinks and population/slot recovery.
