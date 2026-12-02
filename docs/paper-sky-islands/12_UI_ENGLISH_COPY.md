# English UI Copy & Notification Specification
Version 0.6 | English (US) | 197 authored string keys | Not code
Use these strings for expanded campaign. Gameplay rule sources remain authoritative. Text keys are stable; placeholder tokens in braces are runtime substitutions from trusted gameplay data (English localized display names, integers, formatted duration). Never show raw IDs, negative missing quantities, unfilled placeholders or developer exception text. Format numbers for en-US, singular/plural via locale-aware unit formatter; "×" permits invariant item labels in quantity strings. Multi-resource objectives render one material row per item using exact catalog amounts; complex objectives (rolling windows, multi-step inspections, passenger jobs, distinct unlocks) need their own structured progress widgets and existing quest record wording. Do not treat generic objective templates as complete UI implementation. All copy is original.
Notification policy: normal successful user actions use a concise in-band status, major chapter/island/quest/collection/achievement notifications optional, routine deliveries disabled by default or grouped; no intrusive system notifications, no alert when other apps are focused, no forced modal for optional events. Quiet mode suppresses toasts but journal and progress remain. Error messages only when user action fails or inspected state requires explanation; do not spam idle waits. Show exact cause from authoritative state and offer relevant available action. No text baked in assets. Save errors must not imply successful recovery unless verified; if previous valid save is not available, use no_valid_save and preserve files. Reset is a two-step proposed UX, engineering must not silently delete backup. 
All quest intros/completions and event copy remain separate in dialogue and event catalogs. Button labels should use the same vocabulary across panels. English UI proofreading and truncation testing remain necessary in integrated game.
| Key | English string |
|---|---|
| nav.build | Build |
| nav.routes | Routes |
| nav.fleet | Fleet |
| nav.map | World Map |
| nav.journal | Sky Journal |
| nav.contracts | Contracts |
| nav.events | Events |
| nav.decor | Decor Shop |
| nav.skins | Fleet Cosmetics |
| nav.achievements | Achievements |
| nav.settings | Settings |
| action.confirm | Confirm |
| action.cancel | Cancel |
| action.later | Later |
| action.dismiss | Dismiss |
| action.inspect | Inspect |
| action.restore | Restore |
| action.explore | Explore |
| action.assign | Assign |
| action.recruit | Recruit |
| action.claim | Claim |
| action.deliver | Deliver |
| action.deliver_once | Deliver Once |
| action.new_route | New Route |
| action.stop_route | Stop Route |
| action.edit_route | Edit Route |
| action.pause | Pause |
| action.resume | Resume |
| action.buy | Buy |
| action.place | Place |
| action.move | Move |
| action.remove | Remove |
| action.equip | Equip |
| action.default_skin | Default Livery |
| action.view_all | View All |
| action.keep_flying | Keep Flying |
| action.skip | Skip |
| action.replay | Replay |
| action.close | Close |
| state.locked | Locked |
| state.active | Active |
| state.restored | Restored |
| state.dormant | Landing not repaired |
| state.concealed | Unexplored |
| state.working | Producing |
| state.idle | Idle |
| state.unassigned | No worker assigned |
| state.paused | Paused |
| state.storage_full | Storage full |
| state.wait_stock | Waiting for stock |
| state.wait_destination | Waiting for destination space |
| state.wait_batch | Waiting for minimum load |
| state.queued_load | Waiting to load |
| state.loading | Loading cargo |
| state.outbound | Flying to destination |
| state.queued_unload | Waiting to unload |
| state.unloading | Unloading cargo |
| state.returning | Returning to source |
| state.repositioning | Flying to source |
| state.exploring | Exploring |
| state.stop_pending | Stopping after this trip |
| state.owned | Owned |
| state.placed | Placed |
| state.not_discovered | Not yet discovered |
| inventory.on_hand | In stock |
| inventory.reserved_out | Reserved for pickup |
| inventory.reserved_in | Reserved incoming |
| inventory.available | Available |
| inventory.capacity | Storage capacity |
| route.source | Source island |
| route.destination | Destination island |
| route.cargo | Cargo |
| route.keep | Keep at source |
| route.minimum | Minimum load |
| route.eta | Estimated arrival |
| route.throughput | Delivered per minute |
| route.rate_hint | Estimated maximum rate. Actual deliveries depend on stock, dock queues and travel time. |
| route.empty_return | Returns empty. |
| route.keep_hint | Leave this amount at the source before loading cargo. |
| route.stop_hint | Loaded cargo will be delivered before the route stops. |
| route.edit_hint | Changes take effect after the current trip. |
| error.local_stock | Not enough {item} at {island}. Need {missing} more. |
| error.coins | Not enough Coins. Need {missing} more. |
| error.storage | {island} has only {free} free spaces for {item}. |
| error.no_worker | No available resident at {island}. Assign or recruit a worker. |
| error.no_pilot | No available pilot at Cloudhaven. Free a pilot or build more housing. |
| error.no_ship | No available ship. Stop a route or craft another ship. |
| error.fleet_full | Your fleet is full ({current}/{maximum} ships). |
| error.no_slot | No free building slot at {island}. Expand the island or move a building. |
| error.wrong_island | {building} cannot be built at {island}. |
| error.locked | Locked. Complete {requirement} first. |
| error.same_island | Choose a different destination island. |
| error.source_inactive | Repair the source landing before creating a route. |
| error.destination_hidden | Explore the destination island first. |
| error.bad_batch | Minimum load must be between 1 and {capacity}. |
| error.warehouse_remove | Storage would be too small for current stock and incoming cargo. |
| error.house_remove | Not enough housing for the residents who live here. |
| error.ship_busy | This ship must finish its current trip before you can use it. |
| error.skin_incompatible | This livery does not fit {ship}. |
| error.already_owned | You already own {item}. No Coins were spent. |
| error.no_anchor | No suitable decoration space is available at {island}. |
| error.duplicate_decor | This decoration is already placed on this island. |
| error.contract_cooldown | This contract will be available again in {time}. |
| error.save_failed | Your game could not be saved. Your previous valid save has been kept if available. |
| error.save_recovery | The latest save could not be loaded. A valid backup was recovered. |
| error.no_valid_save | No valid save could be loaded. Your files have not been replaced. |
| toast.delivery | Delivered {amount} × {item} to {island}. |
| toast.route_created | Route established: {source} to {destination}. |
| toast.route_stopped | Route stopped. Your ship and pilot are available. |
| toast.route_edit | Route changes saved for the next trip. |
| toast.build | {building} built at {island}. |
| toast.upgrade | {building} upgraded to Level {level}. |
| toast.island_reveal | New island discovered: {island}. |
| toast.island_active | Landing repaired: {island}. |
| toast.restored | {landmark} restored! |
| toast.chapter | Chapter {number}: {title} |
| toast.quest_complete | Quest complete: {title} |
| toast.event | A little something is happening at {island}. |
| toast.collectible | New journal entry: {name} |
| toast.creature | New creature discovered: {name} |
| toast.decoration | Decoration unlocked: {name} |
| toast.skin | Livery unlocked: {name} |
| toast.achievement | Achievement unlocked: {name} |
| toast.contract | Contract complete. Received {coins} Coins. |
| toast.saved | Game saved. |
| toast.recruited | {name} has joined {island}. |
| toast.offline_title | Welcome back, Skykeeper. |
| offline.elapsed | Time simulated while away: {time} |
| offline.limit | Offline progress is limited to 8 hours per absence. |
| offline.produced | Produced: {amount} × {item} |
| offline.used | Used: {amount} × {item} |
| offline.delivered | Delivered: {amount} × {item} |
| offline.blocked | Some stations are waiting for supplies or storage space. |
| offline.paused | Your world was paused. No offline progress was applied. |
| offline.no_progress | No offline time was applied. |
| offline.done | Your world is ready whenever you are. |
| confirm.build | Build {building} at {island} for the listed materials and Coins? |
| confirm.demolish | Remove {building}? The listed refund will go to local storage and your wallet. |
| confirm.demolish_overflow | Some refunded materials will not fit. Remove this building and discard the listed excess? |
| confirm.recipe_switch | Switch recipes? The unfinished cycle will be canceled and reserved materials released. |
| confirm.restore | Restore {landmark} using the listed materials at {island}? |
| confirm.explore | Send {ship} to {island} with the listed Provisions? |
| confirm.stop | Stop this route after its current loaded delivery and return? |
| confirm.shop | Unlock {name} permanently for {coins} Coins? |
| confirm.reset_1 | Start a new world? This will replace your current progress. |
| confirm.reset_2 | Type RESET to confirm. This cannot be undone through the game. |
| settings.band | Game height |
| settings.compact | Compact |
| settings.standard | Standard |
| settings.expanded | Expanded |
| settings.monitor | Display |
| settings.topmost | Keep above other windows |
| settings.clickthrough | Click-through mode |
| settings.clickthrough_hint | Use the tray menu or the configured shortcut to restore interaction. |
| settings.quiet | Quiet mode |
| settings.ambient_dialogue | Ambient conversations |
| settings.skip_dialogue | Skip quest dialogue |
| settings.reduced_motion | Reduced motion |
| settings.sound | Sound effects |
| settings.ambient | Ambient sound |
| settings.mute | Mute all audio |
| settings.toast | Milestone notifications |
| settings.fullscreen | Hide game while another app is full-screen |
| settings.save | Save now |
| settings.reset | Reset world |
| journal.objective | Objective |
| journal.reward | Reward |
| journal.progress | Progress: {current}/{target} |
| journal.source_hint | How to unlock |
| journal.missing | Not yet found |
| journal.collection | Story & Travel Collection |
| journal.creatures | Creature Journal |
| journal.memory_survey | Memory Survey |
| journal.memories_shop | Memories Shop |
| journal.no_events | Nothing new right now. Enjoy the view. |
| journal.no_quests | No new tasks here. Keep exploring. |
| journal.no_exp | Choose an unlocked destination. |
| journal.read_again | Read again |
| journal.no_deadline | Take your time. This opportunity will wait. |
| quest.produce | Produce {amount} × {item}. |
| quest.deliver | Deliver {amount} × {item} to {destination}. |
| quest.deliver_from | Deliver {amount} × {item} from {source} to {destination}. |
| quest.consume | Provide {amount} × {item} at {island}. |
| quest.activate | Repair the landing at {island}. |
| quest.build | Build {building} at {island}. |
| quest.own | Own {amount} distinct {category}. |
| quest.inspect | Inspect {target}. |
| quest.complete | Complete {title}. |
| quest.local_hint | Materials must be in storage at {island}. |
| event.inspect | Take a look |
| event.survey | Send a survey |
| event.accept | Accept |
| event.offer | Offer materials |
| event.no_penalty | You can come back later. |
| end.title | The Sky That Once Sang |
| end.subtitle | Different voices. One beautiful sky. |
| end.freeplay | Your islands, routes and collections are yours to keep. |
## Placeholder rules
{missing}, {free}, {current}, {maximum}, {amount}, {target}, {coins}, {capacity}, {level}, {number}: validated nonnegative integer (level/chapter positive). {time}: locale-formatted nonnegative duration. {item}, {name}, {title}, {building}, {ship}, {landmark}, {island}, {source}, {destination}, {requirement}, {target} (quest.inspect only), {category}: sanitized display strings; the quest.inspect target is a name, not a number. Player names and motto are plain text; no markup interpolation. Never substitute physical resource total across islands for local missing amount. 
