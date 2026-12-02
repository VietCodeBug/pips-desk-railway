# Mechanical Animation Pack V1 — Textured Cardstock

Companion to Building Animation V2. Three original generated raster sprite sheets, standardized and baseline-aligned. No gameplay code changed.

| Asset | Animated preview | Runtime sheet | Playback |
|---|---|---|---|
| Gear Assembly | <img src="previews/gear_assembly.gif" width="240" alt="Gear Assembly" /> | [PNG](gear_assembly.png) | 8 frames; 1.6s; loop |
| Dock Loading Pulley | <img src="previews/dock_loading_pulley.gif" width="240" alt="Dock Loading Pulley" /> | [PNG](dock_loading_pulley.png) | 8 frames; 1.6s; loop |
| Cargo Loading Crane | <img src="previews/cargo_loading_crane.gif" width="240" alt="Cargo Loading Crane" /> | [PNG](cargo_loading_crane.png) | 8 frames; 1.2s; one-shot lift; reverse to lower |

## Import
Read [manifest.json](manifest.json). PNGs are RGBA 640×320 with 4 columns and 2 rows, 160×160 pixels per frame. Pivot (80,152), suggested 40×40 logical display. GIFs use a dark background for review only. Do not import GIFs as textures. Crane preview plays forward and backward; runtime sheet is a non-looping lift. Pulley and crane contain decorative cargo and a dock base: use as complete visual modules, not separate overlays on another dock with duplicate cargo. Animation does not change gameplay inventory. No separated rig layers; gear poses are generated, not physically exact angular rotation. Full-resolution source sheets are in the separate downloadable ZIP, not this Git runtime pack. Godot import, visual loop continuity and actual gameplay placement remain untested.