# Building Animation Batch 04 — Concept Gallery

Status: CONCEPT only. Game Asset Studio saved the following original paper-cut concepts. Provider-hosted image references are not runtime sprite sheets; no PNG or GIF binaries are claimed in this commit.

| Canonical ID | Concept | Preview | Download | Intended motion |
|---|---|---|---|---|
| AN_B_CRAFT | Tea station | [View](https://nebulacafe.studio/api/image/cmx5u0hfj005kkx07a57h58dr?i=0) | [PNG](https://nebulacafe.studio/api/image/cmx5u0hfj005kkx07a57h58dr?i=0&download=1) | Tilt kettle, pour, return, steam; 1.5s working clip |
| AN_B_GATHER | Nectar station | [View](https://nebulacafe.studio/api/image/cmx5u0qw4005vkx07od42fmwp?i=0) | [PNG](https://nebulacafe.studio/api/image/cmx5u0qw4005vkx07od42fmwp?i=0&download=1) | Sway flower, drop nectar, return; 2s loop |
| AN_B_LANDMARK | Docklight restoration | [View](https://nebulacafe.studio/api/image/cmx5u0y9o005xkx076nyroexl?i=0) | [PNG](https://nebulacafe.studio/api/image/cmx5u0y9o005xkx076nyroexl?i=0&download=1) | Fold panels out, reveal light, hold restored pose; 1.2s one-shot |

## Motion direction after owner review
AN_B_DOCK pulley variant should only wind/unwind its rope and hold cargo when needed. Crane variant needs distinct idle, pickup, lift, transfer, release and return states. Current V3 raster clips remain candidates, not the completed state machine; no new crane animation exported here. Runtime animation follows actual cargo state, with no duplicate decorative crate and no movement while idle. Do not loop pickup/drop as an idle effect. Keep stationary geometry and pivot fixed. AN_B_WATER V3.1 has reduced playback speed at 7.5 FPS, 3.2s per 24-frame cycle. Shape deformation remains subject to visual review.

See [animation specification](../../../docs/paper-sky-islands/11_ANIMATION_SPEC.md). No gameplay code modified.
