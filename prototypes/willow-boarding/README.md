# Willow Line V07 · Taskbar dialogue playtest

Open the standalone HTML with Chromium/Edge, offline. **Coach practice** jumps to the coach at the Market in the 400×96 scene preview without altering campaign progress.
Lyn asks for a W seat. Moss and Fern share either bench. You can drag, click/select seats, or reveal the two context help choices. A valid seating shows Pip's line and Depart *inside* the scene. It starts the return trip; no check button or page scrolling needed. The chosen bench still affects the night route in the campaign.

V07 removes the Pip SVG-body rig rather than reskinning it. The transparent PNG atlas is 384×672, 28 cells, 96×96. JSON lists anchors, rows and frame durations. Inspect/celebrate reuse pull/wave instead of pretending to be unique animations. The HTML embeds the sheet; a second raster drawing sheet was used for cab/brace/climb states. Setting Calm motion freezes Pip's pose frames.

Rebuild: `python prototypes/willow-boarding/build.py` from the repo root. Asset packing (`pack_atlas.py`) uses Pillow and the two original art boards. Runtime needs neither Python nor network. Browser tests require playwright; pass the HTML, screenshot output folder, optionally set CHROMIUM_EXECUTABLE.

Scope: in-browser scene and sprite prototype only. Native taskbar positioning, hit-testing, Windows scaling, the station/background overhaul, and Store readiness are not covered.
