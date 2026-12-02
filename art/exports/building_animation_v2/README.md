# Building Animation V2 — Textured Cardstock

**Visual replacement candidate for V1.** Original generated textured paper-cut illustrations, not the simplified V1 vector art. V1 stays intact for comparison. No gameplay code changed.

## Live animation gallery

| Animation | Actual animated preview | Transparent PNG sheet | Frames / loop |
|---|---|---|---|
| circular saw | <img src="previews/circular_saw.gif" width="240" alt="circular_saw animation" /> | [PNG](circular_saw.png) | 8 frames · 1.4s |
| windmill rotor | <img src="previews/windmill_rotor.gif" width="240" alt="windmill_rotor animation" /> | [PNG](windmill_rotor.png) | 48 frames · 3s |
| waterwheel | <img src="previews/waterwheel.gif" width="240" alt="waterwheel animation" /> | [PNG](waterwheel.png) | 8 frames · 2s |
| forge flame | <img src="previews/forge_flame.gif" width="240" alt="forge_flame animation" /> | [PNG](forge_flame.png) | 8 frames · 1.8s |

## Import

Use [manifest.json](manifest.json). Each frame is 160 × 160 physical pixels; 4 columns, row-major. Suggested display size 40 × 40 logical pixels, uniform scale as appropriate. Runtime sheets preserve straight RGBA transparency. GIFs use a dark preview background and are not runtime textures. Windmill uses 48 rigid rotation frames around a fixed center; saw, waterwheel and forge use eight stabilized source poses. Saw and forge retain stationary outer structure. Waterwheel rotation still needs visual review.

Source is generated raster art, not editable vector layers. The separately delivered V2 ZIP includes original high-resolution source sheets; this Git pack contains runtime sheets, previews and metadata.

## Validation and limitations

Uniform frame sizes and nonempty alpha bounds inside each frame verified during export. GIF frame counts verified during export. Godot import, pivots/placement, loop appearance, licensing review and desktop readability remain pending. Do not mark production-approved until tested in an actual scene.
