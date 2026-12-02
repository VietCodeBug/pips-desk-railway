# V0.8.1 — Human NPC Map Behavior & Sprite Action Registry
Owner direction: all player and named resident sprites are human, not anthropomorphic animals. Original NPC IDs, names, personality, homes, dialogue and story remain. This registry supplies proposed map activities and visual eligibility; production economy remains role-based and existing worker assignment is not silently restricted. Fishing is a NEW optional activity candidate, not an existing recipe or guaranteed resource source. No game implementation or finished sprite exports.

## Shared state machine and movement
Every human: IDLE N/E/S/W (2–4 frames, 2s), WALK N/E/S/W (6 frames at 8fps), TALK/GREET (4–6 poses), SIT (2–4), POINT, CELEBRATE. Carry walk 4 directions only for avatar or active delivery roles. Native canvas 24×32; foot pivot (12,29) candidate; tool/action canvas 48×48 where needed with same world foot anchor. Uniform frame bounds, nearest pixel filtering, no body drift. Four directions for traversal; workstation actions only authored for permitted facing at interaction socket, E/W mirrored only if safe. Animation keys state/facing/role, actual movement and action state authoritative. No baked tool on base sprite.

## Map actions by named NPC (proposed)
| ID | Name | Story profession | Where on map | Specialty actions | Fishing allowed |
|---|---|---|---|---|---|
| NPC001 | Pip | caretaker | village square; dock; garden | inspect map; point; greet; repair assistance | yes |
| NPC002 | Wren | pilot | dock; balloon berth | board; seated controls; carry cargo | no |
| NPC003 | Fern | woodcutter | forest; lumber camp | chop; saw; carry log | no |
| NPC004 | Bramble | botanist | grove; herb garden | kneel; inspect; collect seeds | no |
| NPC005 | Millie | grower | field; garden | hoe; sow; water; harvest | no |
| NPC006 | Flax | weaver | fiber farm; loom | weave; wind spool; carry cloth | no |
| NPC007 | Reed | wind engineer | beacon; dock | adjust vane; wrench; inspect | no |
| NPC008 | Gale | navigator | dock; chart table | read map; point; inspect compass | no |
| NPC009 | Luma | crystal researcher | quarry edge; refinery | inspect crystal; record readings | no |
| NPC010 | Quartz | miner | crystal quarry; cart track | pick strike; load cart; push cart | no |
| NPC011 | Copper | smith | forge; anvil | hammer; grip tongs; carry tools | no |
| NPC012 | Ember | foundry keeper | foundry | stoke furnace; pour; turn valve | no |
| NPC013 | Slate | stoneworker | stone pit; stone bench | chisel; lift stone | no |
| NPC014 | Moss | potter | clay pit; pottery studio | scoop clay; shape pot | no |
| NPC015 | Tinker | engineer | gear workshop; test stand | tighten gear; wrench; inspect | no |
| NPC016 | Bolt | mechanic | hull workshop; dock | screw; repair; carry parts | no |
| NPC017 | Brook | waterkeeper | reservoir; pond; water collector | fill flask; check water; fish | yes |
| NPC018 | Mint | tea maker | tea house | pour tea; stir kettle; serve | no |
| NPC019 | Lotus | gardener | greenhouse; flower beds | water; prune; collect flowers | no |
| NPC020 | Petal | botanist | nectar garden; nursery | inspect flowers; collect nectar | no |
| NPC021 | Reef | habitat keeper | sanctuary; shore | weave nest; feed wildlife | no |
| NPC022 | Skye | wildlife observer | lookout; sanctuary | observe; take notes; point | no |
| NPC023 | Lantern | merchant | market; trade kiosk | display goods; weigh; hand over | no |
| NPC024 | Ferry | ferry captain | terminal; dock; shore | check tickets; board; steer; fish | yes |
| NPC025 | Nova | astronomer | observatory | adjust telescope; look through; record | no |
| NPC026 | Comet | surveyor | survey post; trails | scan; measure; sketch | no |
| NPC027 | Selene | archivist | night archive | read; turn page; write | no |
| NPC028 | Quill | cartographer | chart hall | draw map; unroll map; point | no |
| NPC029 | Frost | glassmaker | glasshouse; lens bench | polish; inspect glass | no |
| NPC030 | Bell | instrument maker | instrument bench | assemble; tune; test bell | no |
| NPC031 | Echo | historian | ruins; archive | brush relic; inspect; write | no |
| NPC032 | Rune | translator | inscription site; desk | read inscription; transcribe | no |
| NPC033 | Silkie | master weaver | silk loom | weave; stitch; fold sail | no |
| NPC034 | Ribbon | tailor | tailor bench | cut; sew; fold fabric | no |
| NPC035 | Aster | aether engineer | resonance lab; spire | adjust coil; calibrate; wrench | no |
| NPC036 | Spark | prototype pilot | airship yard; dock | preflight check; board; steer | no |
| NPC037 | Clover | community keeper | community hall; plaza | organize gifts; greet; carry | no |
| NPC038 | Marigold | festival designer | festival pavilion; florist | hang garland; wrap bouquet | no |
| NPC039 | Sol | loom keeper | Sky Loom | tune; restore; gesture | no |
| NPC040 | Mira | loom historian | Sky Loom; archive | read records; explain; write | no |
Player avatar is a distinct human controller; may walk, talk, inspect, collect quest items, open chest, restore, carry quest prop and fish if fishing feature enabled. Pip is a named NPC, not automatically the avatar. NPC fishing candidate whitelist Pip, Brook, Ferry only. Others do not select fishing points autonomously. Do not assign fishing on every NPC; wildlife remain non-human creatures.

## Fishing optional feature candidate
Clickable shore socket, only eligible character with rod, safe path to bank, facing water. State approach → cast (6 frames, one-shot) → wait (4-frame loop) → bite signal (3 frames) → reel (6 frames) → catch/release pose (4 frames) → idle. Rod, line, bobber, fish separate layers; line endpoint fixed to rod tip and water bobber; left/right bank variants only where needed. Cancel/retarget returns to idle and cleans up rod/line. No random mandatory gate, no repeat reward on reload. Fishing does not add a 49th production resource or change existing balance until separately approved; initial proof cosmetic or existing event reward only. Exact rewards, unlocks and timings pending owner review.
## Work and interaction clips
FARM hoe/sow/water/harvest; WOOD chop/saw/carry; MINE pick/load/push; SMITH hammer/tongs; CRAFT reach/assemble; WEAVE shuttle/spool; COLLECT fill/scoop; PILOT board/seat/controls; RESEARCH observe/write; BAKER knead/oven; POTTER shape; GLASS polish; BOTANY tend; TEA pour; PAPER press/mix; HABITAT weave/feed; ARCHIVE read/turn/write; TRADE handover/weigh/ticket; FESTIVAL hang/wrap. Reuse base body/hand poses and tool overlays by role, not 40×20 full independent sheets. Named specialty defines autonomous ambient actions, not restriction on existing worker reassignment; if assigned different existing job, play its shared clip only when simulation active. No work while blocked. Tool attachment, station socket and actual transaction tested independently.
## First sprite batch
Player avatar (walk all 4 directions, inspect/talk, fishing prototype), Wren pilot, Millie farmer, Copper smith, Fern woodcutter, Brook waterkeeper, Quartz miner. Produce actual native sheets + frame manifest + GIF preview only after visual approval. Game Asset Studio contact sheets are concept references, not runtime animations. Do not use paid generation without authorization. Verify no foot drift, no wrong facing, no tool clipping, animation state transitions, idle cancel, fishing whitelist and non-duplication.
