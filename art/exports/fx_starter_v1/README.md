# Paper Sky Islands — FX Starter V1

Seven original procedural paper-cut animation sprite sheets, 72 frames in total, with transparent RGBA PNG exports and editable SVG sprite-sheet masters. This is a candidate auxiliary pack, not approved main art. No gameplay source changed. No external media or paid credits used. Source SVGs contain separate frame groups with vector shapes. 

## Live animation gallery

These GIFs are browser previews generated from the **actual PNG frames**, shown on a dark background for visibility. One-shot clips repeat in the gallery with a short pause; the runtime manifest still marks them non-looping. GIF color quantization and timing rounding are preview-only. Import the original transparent PNG, not the GIF. Click a PNG link to inspect the full sprite sheet.

| Animation | Live preview | Runtime sheet | Frame / duration |
|---|---|---|---|
| Cloud Puff | <img src="previews/cloud_puff.gif" width="256" alt="Cloud Puff animation" /> | [PNG](cloud_puff.png) · [SVG](source/cloud_puff.svg) | 8 frames · 2.4s · Loop |
| Golden Wind Ribbon | <img src="previews/wind_ribbon.gif" width="256" alt="Golden Wind Ribbon animation" /> | [PNG](wind_ribbon.png) · [SVG](source/wind_ribbon.svg) | 12 frames · 1.8s · Loop |
| Gentle Rain | <img src="previews/gentle_rain.gif" width="128" alt="Gentle Rain animation" /> | [PNG](gentle_rain.png) · [SVG](source/gentle_rain.svg) | 8 frames · 2s · Loop |
| Snow Flurries | <img src="previews/snow_flurries.gif" width="128" alt="Snow Flurries animation" /> | [PNG](snow_flurries.png) · [SVG](source/snow_flurries.svg) | 12 frames · 3s · Loop |
| Falling Star | <img src="previews/falling_star.gif" width="256" alt="Falling Star animation" /> | [PNG](falling_star.png) · [SVG](source/falling_star.svg) | 12 frames · 1.5s · One-shot |
| Delivery Pulse | <img src="previews/delivery_pulse.gif" width="128" alt="Delivery Pulse animation" /> | [PNG](delivery_pulse.png) · [SVG](source/delivery_pulse.svg) | 8 frames · 0.4s · One-shot |
| Restoration Confetti | <img src="previews/restore_confetti.gif" width="256" alt="Restoration Confetti animation" /> | [PNG](restore_confetti.png) · [SVG](source/restore_confetti.svg) | 12 frames · 1.2s · One-shot |

## Integration status

- **File-level verified:** all seven PNGs were fetched back from the committed branch, parsed as 8-bit RGBA PNG, decompressed and checked for valid chunk CRC and Adler checksum, matching sheet dimensions and both transparent and nontransparent pixels.
- **Pending engine verification:** frame slicing, playback timing, visual seams, filtering/alpha, pivot placement, reduced motion, and actual desktop performance in Godot. No Godot scene has been run for this pack.
- **Usage:** use [manifest.json](manifest.json) to import each frame rectangle, duration and pivot. The previews are not runtime assets.

## Import
Read manifest.json. Each PNG is a 4-column grid; use frame rectangles in the manifest, in row-major order. Logical display size is half source frame dimensions. Use per-frame duration and normalized pivot. Loop only clips marked loop=true. No runtime animation is embedded in PNG or SVG. Use SpriteFrames/AtlasTexture or equivalent, not a single stretched image. Use linear filtering for paper-cut look, disable mipmaps for fixed UI-scale sprites if appropriate, and test edges. Rain and snow are small transparent loop tiles; avoid overlapping excessive instances. Cloud translation is external to clip. Trigger delivery pulse only after real cargo unload, confetti only after restoration confirmation. Falling star and confetti fade at the beginning/end. No gameplay timers are driven by FX.

## Review
Original vector art with Art Bible-inspired muted palette. Source and runtime exports are supplied; visual style approval and Godot integration testing remain pending. Verify frame slices, alpha, pivot, loop continuity, reduced motion, and readable compact band. Reduced motion disables ambient loops or uses a static frame; one-shot effects may be skipped without gameplay changes. The confetti is only an overlay component for FX_RESTORE_UNFOLD, not a landmark folding animation. Do not count this as approved P0 or as completion of existing asset production.
