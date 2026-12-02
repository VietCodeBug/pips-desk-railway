# Dock Animation V4 — functional handling candidates

Original approved textured paper-cut artwork reused and manually cropped into fixed bases, hooks, ropes, crates and crane arm. New Game Asset Studio rig concepts are references only.

| ID | Motion preview | PNG demonstration sheet |
|---|---|---|
| AN_B_DOCK_PULLEY | <img src="previews/dock_loading_pulley.gif" width="240"/> | [PNG](dock_loading_pulley.png) |
| AN_B_DOCK_CRANE | <img src="previews/cargo_loading_crane.gif" width="240"/> | [PNG](cargo_loading_crane.png) |

Pulley: lower attached cargo onto deck, release, return empty. Crane: approach, pick up, lift and pivot to a distinct deck socket, lower and release, return empty. 40 frames per sheet, 160×160 cells, 4.8 seconds at 8.33 fps. GIF repeats for review only, with a hold at the end; game clips are one-shot. Frames depict a sample local dock operation, not an actual ship. Use actual cargo state and socket positions; avoid duplicated cargo. Idle should display fixed base and empty hook; separate parts atlas and track in [manifest.json](manifest.json). [Parts atlas](dock_parts.png). Pulley wheel spokes remain fixed in this version; ropes and hooks move, crane arm rotates. Manual raster masks may show seams. Not engine-tested. No source code modified.

Game Asset Studio concepts: [Pulley](https://nebulacafe.studio/api/image/cmx5u46xb000djw08fyii6qno?i=0), [Crane](https://nebulacafe.studio/api/image/cmx5u4dlv000jjw08xp1xuowe?i=0).