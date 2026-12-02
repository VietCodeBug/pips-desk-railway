# Paper Sky Islands — FX Starter V1

Seven original procedural paper-cut animation sprite sheets, 72 frames in total, with transparent RGBA PNG exports and editable SVG sprite-sheet masters. This is a candidate auxiliary pack, not approved main art. No gameplay source changed. No external media or paid credits used. Source SVGs contain separate frame groups with vector shapes. 

## Import
Read manifest.json. Each PNG is a 4-column grid; use frame rectangles in the manifest, in row-major order. Logical display size is half source frame dimensions. Use per-frame duration and normalized pivot. Loop only clips marked loop=true. No runtime animation is embedded in PNG or SVG. Use SpriteFrames/AtlasTexture or equivalent, not a single stretched image. Use linear filtering for paper-cut look, disable mipmaps for fixed UI-scale sprites if appropriate, and test edges. Rain and snow are small transparent loop tiles; avoid overlapping excessive instances. Cloud translation is external to clip. Trigger delivery pulse only after real cargo unload, confetti only after restoration confirmation. Falling star and confetti fade at the beginning/end. No gameplay timers are driven by FX.

## Review
Original vector art with Art Bible-inspired muted palette. Source and runtime exports are supplied; visual style approval and Godot integration testing remain pending. Verify frame slices, alpha, pivot, loop continuity, reduced motion, and readable compact band. Reduced motion disables ambient loops or uses a static frame; one-shot effects may be skipped without gameplay changes. The confetti is only an overlay component for FX_RESTORE_UNFOLD, not a landmark folding animation. Do not count this as approved P0 or as completion of existing asset production.
