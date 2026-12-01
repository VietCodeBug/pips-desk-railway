# Sunrise Bakery: taskbar playtest

An isolated experiment on top of Stage A, not a store build. The core question:
can the train be pleasant to look at and offer a little something to **do**
without pulling someone away from their desktop?

![Sunrise playtest visual contact sheet; simulated desktop backgrounds](sunrise-preview.png)

## What changed

- A jade-and-brass kettle engine, striped carriage awnings, a lit depot and
  hand-drawn cutaway carriage shell. These are new, editable SVG assets at the
  original sprite dimensions. Nell, Pip, the animated wheels and the two
  story outcomes retain the existing sprite animations.
- The first delivery is 8 seconds instead of 30 on new trips; in-flight saves
  retain their recorded duration. Pick Dock Keeper or Birds as before.
- After the first trip, click **Bake Order** on the depot. Click the same
  button when it says **Lift Now!** (the marker is in the gold band).
  A successful Honey Bun adds a gold plaque; a Berry Roll adds a berry plaque.
  Mistimed or unattended bakes cost nothing. You can retry or bake again for
  fun, with no repeated rewards. The larger Controls window has the same
  action as a keyboard-focusable button.
- No new notifications or native window regions. The order button is within
  the existing depot hitbox, not over the Dock Keeper's bell. Hidden station
  time does not progress a bake; no order is active until requested.
- The experiment uses `user://sunrise_stage_a_save.json`, so a normal run
  does not overwrite the original branch's `stage_a_save.json`.

## Try it on Windows

Open this branch's `project.godot` with Godot **4.7.2** and press **F5** to run the project. Build the
carriage (place the oven and choose the awning), pick a delivery, then wait
for the train to return. Use **Bake Order** on the roof. Click the mailbox or
use the tray for the existing station options.

For a quick, isolated smoke playtest from PowerShell:

```powershell
& 'C:\path\to\Godot.exe' --path . -- --stage-a-preset=bell "--save-path=user://sunrise_bell_demo.json"
```

Replace `bell` with `birds` and use a different save path to preview the other
outcome. Presets intentionally reset the specified demo save.

## QA and decision

Linux Godot 4.7.2 validated the original Stage A smoke suite (49 checks) and
the new Sunrise suite (21 checks), including the actual station scene, click
handler, Controls button, persistence and hidden animation pause. The 20
platform-independent overlay checks ran too; the required Windows
GDExtension assertion cannot run on Linux. Do not treat this as native
Windows certification.

On Windows, test at 100% and 150% DPI: type in Notepad while the train
returns; verify no focus steal, and make sure clicks above/below the two
gameplay areas still reach the desktop. Compare the two delivery outcomes
with **the same** awning and oven position. Ask a tester who has not seen
the project to play for two minutes, then ask what their choice changed and
whether they wanted to bake the second order. That is more useful than
adding another map in this pass.
