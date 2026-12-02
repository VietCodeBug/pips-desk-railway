# Building Animation Batch 03 — Concept Gallery

Status: CONCEPT — NOT EXPORTED. Game Asset Studio returned four saved PNG concept references. Original PNG bytes could not be retrieved from the media endpoint in the current environment. No runtime spritesheet or GIF has been produced in this batch. Links are provider-hosted and may require access; they are not repository image files. Do not import them into the engine.

Canonical animation families from [Animation Spec](../../../docs/paper-sky-islands/11_ANIMATION_SPEC.md). Art direction: approved textured cardstock, rich teal, golden ochre, coral and cream, upper-left shadows. These are representative modules, not a unique prop for every listed building.

| Canonical ID | Concept | Preview | Source PNG | Target loop | Building family | Planned motion |
|---|---|---|---|---|---|---|
| AN_B_CROP | Crop Tending | [View](https://nebulacafe.studio/api/image/cmx5tidta002ojm08f4nx1ppz?i=0) | [Download](https://nebulacafe.studio/api/image/cmx5tidta002ojm08f4nx1ppz?i=0&download=1) | 2.4s | Gardens, fields, nurseries | Leaf sway; fixed planter |
| AN_B_LOOM | Working Loom | [View](https://nebulacafe.studio/api/image/cmx5tilw3002qjm08mly1vd1k?i=0) | [Download](https://nebulacafe.studio/api/image/cmx5tilw3002qjm08mly1vd1k?i=0&download=1) | 1.3s | B08/B44/B52/B57 | Shuttle/spool movement; fixed frame |
| AN_B_QUARRY | Quarry Lift | [View](https://nebulacafe.studio/api/image/cmx5tiu8r002sjm08c9prwhby?i=0) | [Download](https://nebulacafe.studio/api/image/cmx5tiu8r002sjm08c9prwhby?i=0&download=1) | 1.8s | B09/B11/B12/B27/B28 | Hoist and bucket/cart; fixed support |
| AN_B_DESK | Archive Desk | [View](https://nebulacafe.studio/api/image/cmx5tj2an002ujm08v7klhyj7?i=0) | [Download](https://nebulacafe.studio/api/image/cmx5tj2an002ujm08v7klhyj7?i=0&download=1) | 2.2s | B18/B45/B47/B48/B56 | Page turn variant; fixed desk |

## Required export after source retrieval
Use the approved concepts without replacing with generic vector art. Preserve stationary base, separate moving pieces, create stable animation around documented anchors, export transparent uniform frames (160 × 160 candidate; use scale/pivot verified against actual art), GIF preview, JSON frame metadata. Inspect at 40 logical pixels, validate alpha/bounds/loop and actual Godot integration before approval. AN_B_DESK is a page-turn variant; telescope/press variants remain separate. No gameplay code or existing packs changed.


## Follow-up source concept candidates

Game Asset Studio returned four further matching source concepts (not runtime textures). Provider preview successfully reopened for AN_B_CROP. Download from the processing environment failed DNS resolution. Preserve earlier alternatives and choose a source after visual review. No new PNG or GIF binaries from these concepts have been committed.

| ID | Preview | Source download | Visual cycle | Intended motion |
|---|---|---|---|---|
| AN_B_CROP | [View](https://nebulacafe.studio/api/image/cmx5uluf2004xjm08604n0lqi?i=0) | [PNG](https://nebulacafe.studio/api/image/cmx5uluf2004xjm08604n0lqi?i=0&download=1) | 2.4s | Leaf sway, fixed planter |
| AN_B_LOOM | [View](https://nebulacafe.studio/api/image/cmx5um2jd004zjm08g8mpjy8e?i=0) | [PNG](https://nebulacafe.studio/api/image/cmx5um2jd004zjm08g8mpjy8e?i=0&download=1) | 1.3s | Shuttle back and forth, fixed loom |
| AN_B_QUARRY | [View](https://nebulacafe.studio/api/image/cmx5um8gr0053jm08y5kwzjhc?i=0) | [PNG](https://nebulacafe.studio/api/image/cmx5um8gr0053jm08y5kwzjhc?i=0&download=1) | 1.8s | Ore trolley rolls on track |
| AN_B_DESK | [View](https://nebulacafe.studio/api/image/cmx5umfvu0057jm08q926cstg?i=0) | [PNG](https://nebulacafe.studio/api/image/cmx5umfvu0057jm08q926cstg?i=0&download=1) | 2.2s | Page turn, fixed desk |

Completed binary animation pack: [Dock V4](../dock_animation_v4/README.md), 80 demonstration frames and separate parts atlas; use the one-shot cargo handling clips rather than perpetual lifting. Engine verification pending.
