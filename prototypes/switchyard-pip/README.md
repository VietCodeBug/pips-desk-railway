# Switchyard V04: Pip’s Motion Pass

This browser playtest preserves the V03 railway loop: couple a wagon, throw
the lever, brake, clear the tree or serve two buns, then run the follow-up.
It is not the native Windows build.

## What to review

- Pip is a 60 × 68 layered vector rig with an amber tabby silhouette, brass
  badge, work coat, scarf, cheek fur and distinct paws. The same character
  is used in the yard, cab and repair scene.
- In-game poses: idle blink/breath/tail/ear, tap-to-wave, trot, inspect the
  coupling, climb, ride, brace on braking, pull and celebrate. His placement
  follows the cab and changes on dismount; the brake and drag states drive
  the gesture rather than playing an unrelated cutscene.
- Open **Pip’s animation reel** to compare the nine poses up close. **400×96
  view** shows play at taskbar scale in the browser. **Calm motion** disables
  decorative keyframes and jump arcs without removing the actions.
- Nell and the other assets are untouched on purpose. V03 and its browser
  save are unaffected; V04 uses a separate save slot.

## Files

- `Pips-Switchyard-V04.html`: self-contained browser entry point (open the
  downloaded file directly in Chrome or Edge).
- `pip-rig.svg` / `pip-motion.css`: source character art and motion layers;
  the exact contents are embedded in the delivered HTML. CSS is stored
  separately so an artist can edit it without editing gameplay.
- `playtest.mjs`: actual Chromium mouse/keyboard test, with a screen capture
  of the animation reel. Run with Playwright installed, passing the HTML
  and an existing artifact directory. Set `CHROMIUM_EXECUTABLE` if needed.

Review readability on the actual 400 × 96 strip, especially Pip’s hat,
grip and raised hands. Asset style and Windows integration are subject to
owner review.
