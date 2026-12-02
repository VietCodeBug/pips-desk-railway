# Building Animation Pack V1 — Live Gallery

Four original vivid paper-cut mechanism animations. Each PNG is transparent RGBA, 320×240, 4 columns × 3 rows, 12 uniform 80×80 frames. Source SVG is editable. GIFs below are derived from the actual frame pixels on a dark preview background; use the PNG, not GIF, in the game.

| Animation | Live GIF | Runtime PNG / source | Timing |
|---|---|---|---|
| Circular Saw | <img src="previews/circular_saw.gif" width="160" alt="Circular Saw" /> | [PNG](circular_saw.png) · [SVG](source/circular_saw.svg) | 12 frames, 1.4s, loop |
| Windmill Rotor | <img src="previews/windmill_rotor.gif" width="160" alt="Windmill Rotor" /> | [PNG](windmill_rotor.png) · [SVG](source/windmill_rotor.svg) | 12 frames, 3s, loop |
| Waterwheel | <img src="previews/waterwheel.gif" width="160" alt="Waterwheel" /> | [PNG](waterwheel.png) · [SVG](source/waterwheel.svg) | 12 frames, 2s, loop |
| Forge Flame | <img src="previews/forge_flame.gif" width="160" alt="Forge Flame" /> | [PNG](forge_flame.png) · [SVG](source/forge_flame.svg) | 12 frames, 1.8s, loop |

## Integration
Read [manifest.json](manifest.json). Slice row-major at 80×80, use clip FPS and pivot; render at 40×40 logical maximum, scale uniformly to fit the building. These are separate overlay components, not whole buildings. Saw and forge include their own stationary mount; avoid duplicating equivalent base art. Windmill and waterwheel pivot at (40,40); forge pivot at (40,66). Do not drive resource production from animation. Use only when active (windmill ambient motion may be cosmetic). Original brighter teal, orange and gold palette intentionally differs from muted V0.5 swatches; review in context before mass adoption. No engine code or main branch changes. Source vectors and animation frames are original procedural designs. Frame bounds checked on generation; no engine playback, scale or visual QA yet.
