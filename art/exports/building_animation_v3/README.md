# Building Animation V3 — Continuity candidate

Reuses the approved V2 / Mechanical V1 original raster art. No redesign. Six animations use fixed-region locking and optical-flow interpolation; windmill retains its 48 original rigid rotation frames. These are continuity candidates, not exact separated rigs. Preview GIFs show the actual exported PNG frames; crane plays forward and backward in preview only.

| ID | Preview | Runtime sheet | Frames |
|---|---|---|---|
| AN_B_SAW | <img src="previews/circular_saw.gif" width="200"/> | [PNG](circular_saw.png) | 24 |
| AN_B_MILL | <img src="previews/windmill_rotor.gif" width="200"/> | [PNG](windmill_rotor.png) | 48 |
| AN_B_WATER | <img src="previews/waterwheel.gif" width="200"/> | [PNG](waterwheel.png) | 24 |
| AN_B_FORGE | <img src="previews/forge_flame.gif" width="200"/> | [PNG](forge_flame.png) | 24 |
| AN_B_GEAR | <img src="previews/gear_assembly.gif" width="200"/> | [PNG](gear_assembly.png) | 24 |
| AN_B_DOCK_PULLEY | <img src="previews/dock_loading_pulley.gif" width="200"/> | [PNG](dock_loading_pulley.png) | 24 |
| AN_B_DOCK_CRANE | <img src="previews/cargo_loading_crane.gif" width="200"/> | [PNG](cargo_loading_crane.png) | 22 |

## Game Asset Studio rig concepts
- [AN_B_SAW](https://nebulacafe.studio/api/image/cmx5tn8n0003skx07fb20mykm?i=0) — separate-part concept, not imported.
- [AN_B_GEAR](https://nebulacafe.studio/api/image/cmx5tngu7003ukx0746zpm40t?i=0) — separate-part concept, not imported.
- [AN_B_WATER](https://nebulacafe.studio/api/image/cmx5tnnqg003wkx070lpvevmj?i=0) — separate-part concept, not imported.
- [AN_B_DOCK](https://nebulacafe.studio/api/image/cmx5tnuby0047kx07sfdaymqx?i=0) — separate-part concept, not imported.

## V3.1 waterwheel timing adjustment

AN_B_WATER: 24 unchanged frames, 3.2-second loop, 7.5 fps (62.5% of previous 12 fps). Preview timing updated to match. Visual timing only; production duration remains unchanged. This does not fix geometric interpolation errors or prove correct rotation.

## Import / QA
See [manifest.json](manifest.json). Frame size 160×160, 4 columns, display 40×40 logical px as appropriate. Use metadata FPS and loop flag, crane is one-shot and reverse playback is provided. Do not tie simulation to animation. Interpolation may introduce transient tooth or edge distortion; no exact gear physics, no guarantee of seamless rotation or runtime verification. Review against V2 in actual Godot scene before replacing. Source packs retained. No gameplay code changed.