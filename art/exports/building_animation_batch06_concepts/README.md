# Building Animation Batch 06 — Food and craft stations

Status: four provider-hosted static PNG concept sheets, using Batch 05 Pottery Studio as style anchor. Two facing directions and detached moving pieces were requested. Neither runtime PNG sheets nor GIFs have been exported; no binary art is checked into this commit. Bakery provider preview reopened successfully. Visual geometry, transparency, scale and pivots are unverified.

| Building | Clip family | Concept source | Planned motion | Cycle |
|---|---|---|---|---|
| B36 Bakery | AN_B_CRAFT | [PNG](https://nebulacafe.studio/api/image/cmx5v36po001hib089axcywcw?i=0&download=1) | Oven door hinge, bread tray in/out | 1.5 s |
| B41 Dye Workshop | AN_B_CRAFT | [PNG](https://nebulacafe.studio/api/image/cmx5v3dnp001jib08cjjaz2sg?i=0&download=1) | Stir paddle and subtle liquid ripple | 1.5 s |
| B46 Habitat Workshop | AN_B_CRAFT | [PNG](https://nebulacafe.studio/api/image/cmx5v3k39001lib088ml65nzd?i=0&download=1) | Small straw/shuttle weaving motion | 1.5 s |
| B55 Florist | AN_B_CRAFT | [PNG](https://nebulacafe.studio/api/image/cmx5v3qu3001qib083zfgxt95?i=0&download=1) | Wrap/fold bouquet paper flaps | 1.5 s |

## Runtime handoff
L/R footprints and ground pivots must match; author separate interaction sockets and preserve upper-left light. Idle and blocked states use a resting pose; working clip only when actual production is active. No baked workers, duplicated output goods or simulation effects. Keep fixed geometry stationary. Validate alpha and silhouettes at taskbar scale, then export transparent uniform cells, timing manifest and GIFs for both directions. No gameplay code modified; Godot tests pending. See ../building_animation_batch05_concepts/README.md for common direction requirements.
