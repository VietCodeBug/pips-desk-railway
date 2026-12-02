# Asset Technical Specification — Paper Sky Islands
Version 0.5 | Proposed production contract; no files generated | English
Applies to all content catalogs in 00_CONTENT_INDEX.md. Finalize after style proof. Do not assume engine-specific texture import, coordinate API or sprite atlas layout. Artist exports source layers and lossless PNGs; engineering owns integration. 2x pixels = twice logical design size; never resample repeatedly.

## 1. Deliverable and naming contract
Each logical asset has stable catalog ID, English display name, source catalog path, region, family, state, scale, canvas, actual bounds, pivot/socket metadata, license/provenance, version and review status. File basename lower_snake_case; logical ID uppercase in metadata. Example ART_B04_BASE maps to b04_lumber_camp_base_v001.png. Names use ASCII letters, digits, underscores; no spaces, non-ASCII or platform-reserved characters. Variant state suffix before version, animation frame number zero-padded. Version increments only when approved source changes; integration points to exact version. Never change ID for cosmetic correction.
Suggested future project paths (not created now):
- art/source/world/w01/ (layered editable master)
- art/source/buildings/b04/
- art/source/characters/npc001/
- art/source/vehicles/v01/
- art/source/items/r01/
- art/source/creatures/cr001/
- art/source/cosmetics/dec001/, skins/sk001/, collections/col001/
- art/source/ui/, effects/, audio/
- art/export/2x/[same families]/
- art/manifests/ and art/review/
These are proposed paths, not permission to modify existing project layout. Developer may choose another root with same IDs. Every layered master must remain editable (e.g. ORA, PSD, SVG for appropriate vector layers, or tool-native file plus interchange). PNG transparent RGBA 8-bit sRGB, straight alpha (engine premultiplication decision separate); no white matte, JPEG, watermarked preview, flattened background or EXIF personal data. Export at integer dimensions, consistent frame canvas, preserve alpha. SVG may be master, but raster PNG is runtime delivery baseline; avoid live SVG fonts/external URLs. Audio deliver PCM WAV 48kHz 16/24-bit source; optional engine-compressed runtime format by engineering; loop points and rights recorded.
Source and export must contain original/appropriately licensed content. Record creator/tool/provider and terms at time of production, prompt/reference IDs, creation date, commercial usage rights evidence, file hash (SHA-256), source file and review notes. Do not assert generated asset automatically copyright-clear; verify provider terms and reference licenses. No borrowed franchise imagery, watermarks or trademarks. No secrets in metadata. If licensing unclear, mark BLOCKED and do not integrate.

## 2. Coordinate convention and pivots
Image coordinates x right, y down, origin top-left. Canvas includes transparent margin; logical origin is separate. Pivots specified in export physical px and normalized [0,1], exact values based on table; world placement point fixed across all states. For resident/ground props/buildings, pivot at feet/contact baseline; bottom margin enough for anti-alias. Ship pivot at geometric center for travel, separate docking/attachment sockets. For island modules pivot at top-left walk surface; land extends down. Icons centered. A 2x export with pivot (32,72) maps to logical (16,36). Mirroring swaps x across canvas; pivot/socket x mirrored too, semantic left/right hand updated. Do not trim animation frames differently. When atlas packing trims transparent areas, retain original source rect and pivot. At least 2 physical px transparent padding between packed sprites, 2px extruded edge if needed (engine decides), no color bleed. 
| Group | 2x canvas px W×H | Default pivot px | Critical sockets / notes |
|---|---|---|---|
| NPC world | 64×80 | (32,72) | hand/tool, carry, head/hat; feet y72 |
| NPC portrait | 192×192 | (96,96) | same face/species and costume |
| B regular | 96×144 | (48,132) | worker, prop pivot, entry, shadow |
| B Dock | 96×96 | (48,84) | loading, berth, worker entry |
| B fixed landmark | 192×224 | (96,212) | restoration layers, glow, hero anchor |
| V01 | 112×128 | (56,64) | basket, cargo, pilot, dock |
| V02–V05, V07–V15 typical | 192×144 | (96,72) | cargo, pilot/seat, berth, sail pivot |
| V06/V16 large | 256×176 | (128,88) | cargo, crew, berth, ring/engine |
| CR small | 64×64 | (32,56) ground or (32,32) flight | wing, tail; declare ground/air |
| CR large | 320×160 | (160,80) | background path, tail |
| DEC | 64×64 | (32,56) | ground/upright tag, optional FX |
| R icon / Coin | 64×64 | (32,32) | 24 logical UI display, no frame |
| R cargo | 32×32 | (16,16) | 12–16 logical display; center |
| EV / postcard card | 448×256 | (224,128) | center safe composition; UI frame separate |
| KEY / COL relic icon | 128×128 | (64,64) | transparent centered silhouette |
| World middle tile | 68×144 | (0,8) | walk surface y8; tile width 68, repeat seam |
| World end cap | 128×144 | (0,8) | walk surface y8; left/right variant |
| UI icon | 48×48 | (24,24) | 24 logical display, consistent stroke |
| UI panel 9-slice | 96×96 | (48,48) | border 16 physical px (8 logical) |
| UI button 9-slice | 72×48 | (36,24) | border 12 physical px (6 logical) |
All default canvases may be extended if needed with documented pivot and approved exception, not by distorting proportions. Standard B body visible max width ~64 physical px, canvas 96 includes overhang/padding; slot pitch 68 physical. NPC body height target 52–60 physical px; canvas 80 includes margins. Landmark max height 200 physical. Island module visible depth 130 physical; top baseline at y8 leaves 6px bottom. End caps each 64 logical px may be partially overlapped by central seam: combined width uses 32 logical padding each side plus slot pitch; author caps with 32 logical overlap zone, not additive 128px padding. Ensure alpha overlap does not double shadow; use seam guides. Ship visible basket y below envelope but within canvas. No baked payload count or status.

## 3. Layer naming
World modules: base_far, earth_shadow, earth_middle, earth_front, top_lip, flora_back, flora_front; fixed landmark separate _DORMANT/_ACTIVE/_RESTORED overlays; dock/landing and anchor sheet separate. Source layers aligned to walk pivot. 
Building: base_wall, roof, door_window, sign_symbol, machine_prop, active_glow, shadow. Separate moving component with hinge point and shared _ACTIVE overlay. Base PNG includes internal cut shadows only; _SHADOW ground contact separate. Upgrade trims _L2_TRIM, _L3_TRIM are shared regional overlays when compatible, not new models.
NPC: head, ear_l, ear_r, torso, arm_l, arm_r, leg_l, leg_r, tail_or_wings, clothing, prop, contact_shadow. Not every species uses every part; declare absent layers. Use neutral rest pose, limb pivots at joints, no disconnected floating hands. Store profile and portrait, no required back view in side-on game. Right-facing source; left mirror if safe, otherwise _LEFT. 
Vehicle: envelope_or_sail, seam, rigging, hull_or_basket, propeller_or_ring, pennant, pilot_socket, cargo_socket, seat_socket, contact_or_air_shadow; skin masks only recolor marked parts. Cargo token and passengers separate. Default patched V01 livery source retained.
Creature: body, wing_or_fin, tail, eye, optional glow, shadow; shared ambient loops. Decor: base, optional hanging/moving component, glow. Resource: silhouette + small material details, no frame/text. Event: composited vignette plus optional separate world prop/FX; reuse base assets. 
All layer assets export aligned to same parent coordinate system or declare socket/pivot transforms explicitly. Source artist should provide one labeled layer sheet in review only; no labels in runtime export.

## 4. State and animation requirements
Use cutout transform animation as default, not hundreds of generated frames. Raster frame sequences accepted when genuinely needed (e.g. paper fold); uniform canvas, frame index 000..N-1, no baked text. See 11_ANIMATION_SPEC.md for exact loops. Body base never moves gameplay pivot independently. Animation state maps to authoritative gameplay state; not inverse. Pause/blocked production uses idle visual; no fake output animation if not producing. Use status glyphs separate. 
For building base/active, _BASE mandatory; _ACTIVE separate prop or transform where active; static storage/housing no fake work loop. Dock _EMPTY, _LOADING, _UNLOADING states reuse base. Landmark _DORMANT/_RESTORED layers share base footprint. L2/L3 use trim overlay, no extra hit bounds. Ship skin _MASK_V## for each compatible class; mask RGBA or grayscale channels documented (proposed separate grayscale masks for base/secondary/accent); no effect on alpha silhouette, sockets or collision. For two-class compatible SK, supply two masks, one swatch. Journal card can reuse composited scene; artifact icon transparent; UI frame not baked.
## 5. Required metadata fields (design schema, not executable code)
asset_id, parent_catalog_id, english_name, family, region, variant, state, facing, source_path, export_path, version, canvas_px [w,h], logical_visible_size [w,h], pivot_px [x,y], pivot_normalized, alpha_bounds_px [x,y,w,h], sockets {name:[x,y]}, animation_clip_id (if any), duration_ms, frame_count, fps_or_transform, loop, layer_order, atlas_group, reuse_parent, license, provenance, source_hash, export_hash, review_status, reviewer, review_notes. Optional fields may be null where not applicable; never invent file paths or hashes before export. Each record links gameplay catalog and source concept. 
Example design record (values proposed; files not produced): ART_NPC001_BODY; parent NPC001 Pip; family biped long-ear; right; canvas 64×80; pivot (32,72), normalized (0.5,0.9); visible target ~20×28 logical; sockets hand/carry/head to be measured on approved art; status SPECIFIED; source/export/hash null.
## 6. Asset production / review gates
1. DESIGN SPECIFIED: gameplay ID, use, brief, scale, palette, layers.
2. CONCEPT: small reference sheet with alternative shape/color if requested; no batch exports before approval.
3. REVIEW: style owner checks canonical silhouette, readable band, prompt provenance, no copied IP.
4. APPROVED: exact visual master, scale, pivot, states and rights accepted; version locked.
5. EXPORTED: valid PNG/source, metadata complete, hashes recorded; validate alpha, dimensions, naming.
6. INTEGRATED: developer places exact version in test scene and maps gameplay states.
7. VERIFIED: QA visual checks at Compact/Standard/Expanded, dark/light desktop, DPI, animation, focus/click-through, performance. Only this stage proves runtime use.
Rejected asset returns to REVIEW with issue ID; no silent overwrite approved version. No provider spend, CLI operation or asset generation authorized by this design document. 
## 7. Review checklist
ART-Q01 consistent side view and scale; ART-Q02 silhouette distinct at 140 px band; ART-Q03 2–4 paper layers, matte material, upper-left light; ART-Q04 palette fits region; ART-Q05 transparent background/clean edge no halo; ART-Q06 logical pivot/foot baseline stable; ART-Q07 animation frame canvas and sockets consistent; ART-Q08 no baked text/UI, watermark or third-party IP; ART-Q09 file name/ID/version valid; ART-Q10 source/license evidence/hash; ART-Q11 compatible skin masks preserve geometry; ART-Q12 tile seam no jump; ART-Q13 status UI still readable on varied desktop; ART-Q14 reduced-motion state retained; ART-Q15 no clipping at 125/150% DPI; ART-Q16 preview and actual world placement match. All are proposed acceptance checks, not executed results.
