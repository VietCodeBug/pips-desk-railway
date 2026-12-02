# Paper Sky Islands — Art Bible V0.8
Owner direction 2026-12-02: original cozy 16-bit pixel art and active-region exploration. Supersedes Paper-cut V2. See 18_REGION_EXPLORATION_REDESIGN.md for gameplay changes.
## Visual identity
Original crisp native pixel clusters, selective colored outlines, warm cream, teal, sage, ochre and coral. Upper-left light, 2–4 shades per material, no paper texture, smooth vector, anti-aliased edges, or pixelated old artwork. Reference screenshot informs composition and interaction only; do not copy sprites, UI skin or world layouts. All named residents and player are humans; wildlife remain animals. Preserve airships and restoration lore.
## Camera and desktop
Shallow elevated orthographic 3/4 view using square terrain tiles and visible roofs/front walls. One active continuous horizontal region at a time, camera scrolls with player; no three isolated islands displayed side-by-side as permanent gameplay. Map/airship travel switches regions. Show paths, villages, farms, forest, ruins, ponds and bridges within region boundaries; no floating shelf must be visible in every screen. Shared palette, scale and tile seams. Depth sort by foot anchor; use foreground occlusion without hiding interaction markers.
1920×1080 reference: 840 desktop, 192 game, 48 OS taskbar. Proposed compact 144 and expanded 320 game heights; actual OS work area and DPI determine final bounds. Native 16px tile, nearest-neighbor integer zoom 2× proposed at 1080p, 1× compact when appropriate. At standard 96 native pixels of view height; design camera to show walkable area, roofs and flight clearance without squashing. Transparent gaps or muted background restricted to band. UI independent of world zoom, panel collapsible.
## Native size targets
| Asset | Canvas target (native px) |
|---|---|
| Terrain, transitions, road | 16×16 |
| Resident | 24×32; visible 16×24 |
| Regular building | 48×64; visible 32–48 × 32–48 |
| Landmark | 96×80, dedicated anchor |
| Dock | 64×48 |
| Scout | 48×40 |
| Standard ship | 80×48 |
| Wildlife / decoration | 16×16 or 32×32 |
| Resource icon | 16×16 / 24×24 |
| Portrait | 64×64 |
Candidate sizes require P0 proof. Maintain stable contact points, no scaling to fit slots. Four-direction residents; L/R distinct where asymmetric. Moving building parts drawn frame-by-frame around fixed anchors. Original catalog IDs remain stable.
## Environment kits
Build tile modules before more individual buildings: grass, dirt paths, stone, shore/cliff edges, corners, water, bridges, fences, trees, flowers, background mountains/clouds, dock approaches, interaction anchors. Ground topology varies by region, not a cloned identical shelf. Region boundaries are logical; local bridges never bypass cross-region resource logistics. W01 Cloudhaven village, W02 Whisperwood woodland, W03 Amberfields farm are first playable. Other W01–W20 names/lore retained as destination catalog. Map shows links, not simultaneous full-size scenes.
## UI
Compact icon toolbar left and collapsible right management tabs (Production, Routes, Quests, Residents). Resource strip small; no constant giant popups. English system sans-serif, 12–14 logical px, contrast and focus, 32px target hit areas where feasible. Quest/event markers visible but quiet. Panel and map may expand only on explicit request. No baked text or fake desktop in assets.
## Motion and QA
Native sprite frames with nearest sampling; idle/walk/work/carry, four directions, actual path movement. Ships use integer render positions, cargo and loading anchors from simulation. Machinery stops when blocked; no arbitrary whole-building wobble. Reduced motion static feedback. P0: one coherent region at true desktop scale plus expanded crop; approve palette, tiles, player movement, panel, event interaction before bulk asset generation. Runtime testing and rights remain required.
