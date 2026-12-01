# Pip’s Desk Railway: Switchyard V03

Launch `Pips-Switchyard.html` directly in Chrome or Edge. No server, install,
network connection, or dependency is needed to play. Session rewards are
stored locally by the browser when it permits storage for this file.

## One scene, two consequences

1. Drag a wagon into the dashed bay behind the engine. Click/tap a wagon or
   use the buttons to play without dragging.
2. Click the track lever: Wood Cut for repair, Market for bakery. The railway
   refuses to depart for an incompatible route.
3. Release the engine. Apply and release the brake to stop near the gold
   marker; a safety catch stops the train if you let it coast.
4. At Wood Cut, pull the branch up off the track, or use the keyboard button.
   At Market, drag a bun to each guest, or use the buttons.
5. Run a follow-up to see which change persists. Replay preserves unlocked
   yard-log entries, but resets the scene so the other job can be tested.

The 400×96 view previews true-sized composition in a *browser*. It does not
create a Windows taskbar overlay. The original Windows project, Stage A,
and V02 are unchanged. This is a decision/playability prototype, not Store
art or a Store build.

## QA

`playtest.mjs` exercises the distributed HTML via Playwright and Chromium.
It drives the physical drag controls as well as keyboard fallback and checks
both rewards and replay. Example with Playwright installed:

```sh
node playtest.mjs Pips-Switchyard.html ./artifacts
```

Create the output folder first. Chromium can be supplied through
`CHROMIUM_EXECUTABLE`. The test includes browser behavior only; Windows
overlay focus, clicks, DPI, monitor behavior and resource use are untested.
