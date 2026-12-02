# Animation & Effects Specification — V0.8 pixel art
Native pixel frame production contract; old paper cutout rig rules superseded.
No engine code or generated frames in this document. Use native sprite frames and fixed integer pivots, nearest filtering. Existing clip IDs, durations and simulation triggers below are retained as design defaults. Paper/fold references describe lore or visual intent only: redraw as pixel frame transitions, not paper rigs. Player and walking residents require N/S/E/W idle and walk; 4–8 poses per direction at 6–10 fps proposed. Click-to-move path playback follows actual navigation; on arrival trigger interaction only once, never create rewards from animation.

## 1. Shared resident animation clips
| Clip ID | State | Duration / loop | Motion and prop contract | Trigger / exit |
|---|---|---|---|---|
| AN_NPC_IDLE | Idle | 2.0s loop | torso shifts ≤1px, blink every 3–6s independent cosmetic timer | unassigned or resting; exit on walk/work |
| AN_NPC_WALK | Walk | 0.8s loop | alternate pixel leg poses 4–6 poses; arm counter-swing, head stable; ground baseline fixed | actual movement; visual rate adapts to speed |
| AN_NPC_WORK | Work | 1.2s loop | short repeated job gesture, use tool socket; no exaggerated bounce | production active only |
| AN_NPC_CARRY | Carry walk | 0.8s loop | hold cargo icon at carry socket; lower arm swing; no floating object | visual delivery handling, no extra resource changes |
| AN_NPC_GREET | Greet | 0.7s once | raise hand/wing and return to rest | optional nearby greeting cooldown |
| AN_NPC_CELEBRATE | Celebrate | 1.0s once | ears/arms lift, 1px hop, tiny pixel confetti | chapter restoration, not repeat rewards |
| AN_NPC_SIT | Seated | 2.0s loop | seat socket, no leg clipping, subtle head movement | passenger job / pilot cabin visual |
| AN_NPC_POINT | Point | 0.8s once | point toward nearby landmark or map | tutorial scene only |
Shared rig families: mammal biped (incl. long ears/tail), short-bodied/quadruped, bird, winged insect, aquatic/serpentine. Winged residents can use short flutter in place of walking but must preserve gameplay ground positions. Use species-specific profile, no recolor-only generic head. Separate left source if costume/prop asymmetry matters. No mandatory combat/jump/attack/death animations. Props only when relevant; workers never appear to collect goods while station blocked.

## 2. Shared job gesture and prop sets (20 roles)
Roles are cosmetic assignment categories, not restrictions on which NPC can work. Existing one resident/one assignment and Home pilot rules remain. Mapping below is proposed 20-role visual vocabulary; building IDs from V0.3. Research/info/community buildings with zero workers remain zero-worker even if NPC story actor shown. 
| Role ID | English role | Station / use | Gesture & detachable prop |
|---|---|---|---|
| JOB01 | Grower | B03/B06/B07/B26 | reach, tend, collect; watering can or wheat basket |
| JOB02 | Woodcutter | B04 | small saw/axe stroke, log prop |
| JOB03 | Crafter | B05/B43/B51/B57/B58 | workbench reach, wooden tool |
| JOB04 | Miner | B09/B11/B12/B27/B28 | gentle pick tap, small stone basket |
| JOB05 | Engineer | B42/B53/B54/B50 | wrench turn, gear or coil |
| JOB06 | Collector | B15/B29/B34 | scoop/fill gesture, flask or tray |
| JOB07 | Pilot | active route / expedition | seated, scarf/goggle accessory |
| JOB08 | Researcher | B18/B48 | telescope or chart inspection |
| JOB09 | Weaver | B08/B44/B52 | shuttle/spool motion |
| JOB10 | Smith | B13/B14 | anvil tap and tongs |
| JOB11 | Refiner | B10 | turn valve, crystal tray |
| JOB12 | Baker | B35/B36 | stir/knead, flour bowl |
| JOB13 | Potter | B37/B38 | shape clay, small wheel |
| JOB14 | Glassmaker | B39/B49 | polish pane/lens, cloth |
| JOB15 | Botanist | B16/B30/B31/B32/B33 | tend sprouts, seed tray |
| JOB16 | Tea Maker | B17 | pour cup, kettle |
| JOB17 | Papermaker | B40/B41/B45 | press sheet or mix pigment/ink |
| JOB18 | Habitat Keeper | B46 | weave nest, carry soft fiber |
| JOB19 | Archivist | B56 | turn record, ink pen |
| JOB20 | Community Artisan | B47/B55 | ticket punch or bouquet wrap |
One common work loop may support variants by socket/prop replacement; not 40×20 hand-authored sheets. B47/B55 actual workers; optional narrative vendor can reuse role. Ship crew pose no independent AI movement. Role choice follows station, no skill stats.

## 3. Building loops
| Clip ID | Asset group | Duration | Motion |
|---|---|---:|---|
| AN_B_SAW | B04/B05/B43 | 1.4s | short saw slide; optional chips 2–3 particles |
| AN_B_CROP | gardens/fields/nurseries | 2.4s | leaves sway ≤2px, active harvest prop separate |
| AN_B_LOOM | B08/B44/B52/B57 | 1.3s | shuttle/spool moves across short hinge |
| AN_B_MILL | B35, windmill landmarks | 3.0s | radial sails rotate steadily; ambient windmill may rotate when not producing, distinguish from machine status |
| AN_B_FORGE | B10/B13/B14/B37/B39/B54 | 1.8s | warm glow pulse, small mechanical arm where relevant |
| AN_B_QUARRY | B09/B11/B12/B27/B28 | 1.8s | cart or lift hinge; no explosive particles |
| AN_B_WATER | B15/B40 | 2.0s | segmented blue ribbons / wheel |
| AN_B_GEAR | B42/B50/B53 | 1.6s | two pixel gears or coil ring slow turn |
| AN_B_DESK | B18/B45/B47/B48/B56 | 2.2s | page flip, telescope tilt or print press |
| AN_B_CRAFT | B17/B36/B38/B41/B46/B49/B55/B58/B51 | 1.5s | station-specific prop motion; no baked worker |
| AN_B_GATHER | B29/B32/B33/B34 | 2.0s | reeds/nectar/silk/dust prop reveal |
| AN_B_DOCK | B01/B75 | 0.6s visual loop during handling | hook lowers, crate travels socket to socket; complete visual state on actual handling end |
| AN_B_LANDMARK | fixed restoration | 1.2s once | successive folded layers open; dormant fades, restored layer retained |
A station may use one family plus static active indicator. Do not animate all buildings every frame if invisible. Storage/housing/services idle unless an actual corresponding interaction exists. Building output/cargo count always reflects simulation transactions.

## 4. Vehicle animation and cargo
| Clip ID | Duration | State | Behavior |
|---|---:|---|---|
| AN_V_DOCKED | static / 2.5s bob | IDLE_DOCKED, waiting | tied rope, envelope small sway ≤1px |
| AN_V_REPOSITION | sim duration | REPOSITIONING | move along path; maintain heading |
| AN_V_LOAD | sim handling duration | LOADING | crate icon moves into cargo socket; render payload only after atomic load |
| AN_V_TRAVEL | sim travel duration | OUTBOUND/RETURNING | position interpolated by route progress, 1.5px bob / 2.5s cycle, optional sail flap 1.2s |
| AN_V_UNLOAD | sim handling duration | UNLOADING | crate moves to dock; payload removed only at completed unload |
| AN_V_EXPLORE | 0.8s departure/arrival | EXPLORING | exit into cloud edge; off-map mission represented by UI timer |
| AN_V_PARADE | 3s cosmetic | visual-only event | separate non-gameplay silhouette passes background; no active ship moved |
| AN_V_PASSENGER | sim trip | passenger job | seat silhouettes, no cargo token; board/unboard based on job state |
No arbitrary visual route teleport on save/load; interpolate current authoritative position if known, otherwise fade in at current path progress. Stop/edit after loading retains old payload and destination. Empty return shows no cargo. Flight is not animation-driven travel. 
Vehicle class groups: envelope balloons V01,V02,V05,V07,V09,V11,V12; wing/sail gliders V03,V08,V13; hull airships V04,V06,V10,V14,V15,V16. Exact layer availability per asset; ring engine only where specified. Skins inherit all clips.
## 5. Wildlife, weather and atmosphere
| Clip ID | Target | Duration | Behavior |
|---|---|---:|---|
| AN_CR_HOP | rabbit/hare/pika | 1.2s | 1–3px hop, rest pause |
| AN_CR_WALK | fox/cat/fawn/stag/tortoise | 1.0s | short leg cycle, tail sway |
| AN_CR_FLUTTER | butterfly/moth/bird/bee | 0.65s | wing hinge, slow path independent |
| AN_CR_GLIDE | whale/ray/fish/dove | 3.0s | broad slow fin/wings, gentle bob |
| AN_CR_DRIFT | jelly/wisp/sprite | 2.4s | layered pulse and drift |
| AN_CR_CRAWL | snail/beetle/gecko/spider | 1.4s | slow body movement, no fast leg clutter |
| AN_CR_IDLE | all | 2.5s | calm resting pose |
| FX_CLOUD_FAR/MID/NEAR | 3 cloud layers | path-based | drift 3/5/8 logical px/s; alpha low, seamless repeat |
| FX_RAIN | EV011 | 2s loop | sparse blue strokes within band; no heavy occlusion |
| FX_SNOW | EV015 | 3s loop | sparse cream flakes |
| FX_AURORA | EV017 | 5s loop | slow ribbon shift; no flash |
| FX_RAINBOW | EV012 | static / 0.5s fade | two soft pastel arcs |
| FX_STARS | EV016 | 1.5s once | one small star trail; reduced motion static |
| FX_FOG | EV019 | 4s loop | pale cloud band behind important art |
| FX_SUNSET | EV018 | 2s tint transition | atmosphere only |
| FX_WATERFALL | W09 | 2s loop | blue pixel ribbons, seam hidden |
| FX_LANTERN | night/festival | 3s loop | gentle glow opacity ≤10% variance |
| FX_WIND | EV013 | 1.8s loop | small gold ribbons around selected route |
Weather never blocks inputs, icons or other desktop apps. Limit simultaneous particles; target max 32 small ambient particles visible in Standard, reduced motion off. These are design budgets, not measured performance.
## 6. Interaction feedback and story effects
| ID | Trigger | Duration | Art |
|---|---|---:|---|
| FX_BUILD_UNFOLD | building placement | 0.7s | unfold roof/walls from flat paper |
| FX_RESTORE_UNFOLD | landmark restore | 1.2s | 2–4 layers open, tiny confetti |
| FX_ISLAND_REVEAL | exploration complete | 0.8s | cloud halves part, revealed silhouette |
| FX_SLOT_EXPAND | paid/landmark expansion | 0.6s | middle shelf module unfolds |
| FX_DELIVERY | atomic unload | 0.4s | small check or resource icon pulse, no text animation required |
| FX_JOURNAL | first entry | 0.5s | journal page corner fold |
| FX_QUEST_COMPLETE | claim | 0.4s | check and warm border |
| FX_FINAL_LOOM | MSQ036 | 6–10s skippable | five colored ribbons harmonize; no repeat rewards |
| FX_SELECTION | inspect/build | static | thin focus outline outside silhouette |
## 7. Sound brief (not created)
AUD_AMBIENT_01: 60–120s seamless soft wind/soft ambience, no vocals, subtle and non-fatiguing. Six UI/gameplay SFX AUD_TAP, AUD_DOCK, AUD_DELIVERY, AUD_UNFOLD, AUD_PAGE, AUD_MILESTONE, each 0.15–1.5s; milestone may be 2s. No overlapping repeated chimes for every cargo tick: user-selectable sound level, throttle routine delivery sound (default off or quiet), major milestones optional. Separate music/ambient and SFX volume, mute persistent. Audio licensing/provenance required. No audio cue essential for quest success.
## 8. Acceptance
Test seamless loop, pivot, prop socket, readable silhouette, actual gameplay state mapping, mirror correctness, stop/edit mid-flight, blocked producer, saved movement, reduced motion and mute. No frame count inflation to reach asset targets. Frame sequences only for reviewed exceptions. Full animation list is a shared clip vocabulary, not proof of authored animation files.
