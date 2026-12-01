# Willow Line V05 · Review candidate

Download `Pips-Willow-Line-V05.html` and open it in Chrome or Edge. The file
is self-contained. It is a complete **three-chapter HTML playtest**, not a
Windows taskbar binary or a release candidate for the Store.

## Campaign, not a list of chores

| Chapter | Action | What carries forward |
| --- | --- | --- |
| After the storm | Couple a repair wagon or a bakery wagon, switch the points and brake. Physically pull the branch or serve both guests. | Repair opens Wood Cut. Bakery brings a group of regulars to Supper siding. |
| Room for three | Drag travellers between four seats. Lyn needs a window; Moss and Fern share a bench. Either bench layout can work. | The siblings’ bench determines which track the parked coach blocks later. |
| Lantern Express | Read the three pieces of information from the current run. Set the entrance, bypass the parked coach and route the final delivery to the correct crew. | Incorrect routes stay held at red. A valid route runs the finale and lights the station. |

When not interacting, the short train movement runs by itself. No timed
response is required. The scene can be examined in a 400 × 96 browser
preview. Keyboard buttons are available for the interactive work. Saving
is local and only records completed work; a reload restores the next
chapter, not a half-completed train move. Replaying from the finale resets
this file’s campaign after confirmation.

## Pip and the world

The protagonist is now a layered character rig, not a single outline.
In the yard he blinks, breathes, flicks his ear and waves back. He trots to
the train, checks the coupling, climbs into the cab, rides, braces on the
brake, plants his feet while pulling, and celebrates. The same poses are
isolated in the in-page motion reel. New art includes the coach, lantern
car, a sleepy passenger, seating board, signal diagram, lit lamps, bunting
and fireflies. Nell remains the earlier asset in this pass.

## Reproduce

`python3 build.py` assembles the standalone HTML by extending the exact
V04 source in `../switchyard-pip/`. No runtime network dependencies.
For browser QA, install Playwright/Chromium separately and run
`node playtest.mjs Pips-Willow-Line-V05.html /path/to/artifacts`.
The test covers two complete campaigns with different benches, error
recovery, alternate route constraints, ending reload, replay, and layout.

## Before charging

Test with people who have not seen earlier versions. Do they notice that
their earlier choice changed a later trip without explanation, and do
they want to repeat the other route? Native Windows still needs a verified
build, art legibility at 100%/150% DPI, focus and click-through, tray
behavior, asset/audio handoff, and performance with the game open for a
working session. No sale readiness is claimed by this HTML.
