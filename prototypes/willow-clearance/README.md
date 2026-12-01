# Willow Line V06 · Clearance pass
Open the standalone `Pips-Willow-Line-V06.html` in Chrome/Edge. This patch
does not change the V05 art, chapter design, or save slot. It targets BUG-01
and UX-01. No Windows overlay certification is included.

- An early brake that cannot reach the stop now releases automatically after
  a short hold. Auto dock completes the approach; manually braking near the
  marker is still supported.
- An action above the railway remains visible in a short browser window
  (lever, depart, auto dock, clear the branch, next trip).
- Keyboard focus is visible after keyboard input. Clicking the moving
  locomotive does not draw a tilted focus rectangle around it.
- Losing the tab/window while dragging cancels the drag safely and keeps
  keyboard and button alternatives available.

Known feedback: a V05 early-brake stall was reproduced at 640 × 420.
The user's specific exact input sequence was not available. No human
usability playtest has been run, and CSS scale tests are not native DPI
certification.

Rebuild via `python3 build.py`. With Playwright installed, run
`node clearance-test.mjs Pips-Willow-Line-V06.html ./artifacts` (make the
directory first). The full Willow Line playtest in the adjacent folder
also runs against the V06 HTML.
