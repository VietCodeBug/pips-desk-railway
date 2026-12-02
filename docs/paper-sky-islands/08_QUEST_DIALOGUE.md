# Quest Dialogue Script — 150 quests
Version 0.6 | English (US) | Authored dialogue, not voice recordings | Owner approved V0.5 direction to continue design
One original opening line and one completion line for every existing quest ID. Quest title, authoritative objective, gate and rewards remain in 07A_QUEST_CATALOG.md and subsequent economy/reward specifications. Dialogue is flavor and guidance, not an alternate condition or resource transaction. The journal always shows exact objective and quantity independently of prose. 
## Playback contract
Opening line plays on first intentional quest inspection (tutorial may show automatically if enabled); completion line plays only after authoritative objective completion/claim as appropriate. No blocking modal, no forced voice, no interruption of other desktop apps. A named NPC may speak as a journal message or visiting story identity even when not recruited; do not spawn an extra worker. Opening and completion may be replayed from journal, never grant rewards on replay. Persist seen flags separate from quest state. Skip all dialogue option keeps objectives, rewards, journal and gates intact. If completed before inspected, show completion line and preserve opening in history, no duplicate payout. Use one short bubble at a time; wrap to panel width, keep at most two visible lines per bubble by paging if needed. Never show raw IDs in UI. 
Localization keys quest.{ID}.title, quest.{ID}.intro, quest.{ID}.complete, quest.{ID}.objective (objective rendered from gameplay data). English title is copied from canonical quest catalog. Speaker ID maps to Character Bible portrait and name. All lines are original; no third-party quotes. Punctuation is US English. No need for unique portrait per dialogue. Exact costs in quest/economy catalog win over wording. 
| Quest ID | English title | Speaker | Opening dialogue | Completion dialogue |
|---|---|---|---|---|
| TUT001 | Welcome to Cloudhaven | NPC001 | Welcome, Skykeeper. Give our little settlement a name and choose how much sky you'd like on your screen. | There. It feels like home already. |
| TUT002 | A Little Garden | NPC001 | Let's start with something that grows. Build a Garden and assign someone to tend it. | A little green goes a long way. |
| TUT003 | Something to Share | NPC001 | The garden works while you do other things. Wait for its first harvest; there's nothing you need to collect. | Fresh provisions, ready for our first journey. |
| TUT004 | Into the Clouds | NPC002 | There's a forest beyond those clouds. Choose Explore and send our Scout Balloon to Whisperwood. | Off we go! I'll be back with a new place on the map. |
| TUT005 | A Place to Land | NPC003 | Our landing is a little worn. Use the timber waiting at Whisperwood to repair it. | That's a dock I'd be happy to come home to. |
| TUT006 | A Working Forest | NPC003 | Build a Lumber Camp here and give one resident the job of gathering timber. | The trees can share a little of what they grow. |
| TUT007 | Our First Route | NPC002 | Set my route from Whisperwood to Cloudhaven. Choose Timber, and keep four units here for the forest. | I'll carry what the forest can spare. |
| TUT008 | Home Again | NPC002 | Watch the basket arrive at Cloudhaven. The cargo goes straight into its depot. | First delivery! No collection button needed. |
| TUT009 | A Light at the Dock | NPC001 | The docklight has been dark for too long. Gather its materials here and restore it when you're ready. | Someone can find their way home tonight. |
| TUT010 | The Workshop | NPC001 | Now build a Workshop, assign a resident and let it turn Timber into Planks. | Look at those neat little boards! |
| TUT011 | Room for a Pilot | NPC002 | Two balloons need two pilots. Build a House, recruit someone and craft another Scout Balloon. | One balloon can keep working while the other explores. |
| TUT012 | A Wider Sky | NPC005 | Amberfields has room to grow. Activate our landing and establish a route carrying Provisions back home. | You've built a network. Let it grow while you get on with your day. |
| MSQ001 | Wood Beyond the Clouds | NPC002 | The forest beacon is still visible beyond the clouds. Let's find a safe place to land. | Whisperwood is on our map again. |
| MSQ002 | The First Shipment | NPC003 | We have timber here, but Cloudhaven needs it more. Send eight units over the sky. | A whole basket of possibilities, delivered. |
| MSQ003 | Light the Dock | NPC001 | Twelve timber and five provisions will help us relight the dock. Bring them here before you restore it. | The light is back. So are our hopes. |
| MSQ004 | Two Little Sails | NPC005 | Our fields are ready for a visit. With two Scout Balloons, you can keep your first route running. | Welcome to Amberfields. We'll grow something good together. |
| MSQ005 | The Windmill Road | NPC007 | Our ridge needs cloth for its sails. Open a landing here and send six units of Cloth. | Those sails look ready to meet the wind. |
| MSQ006 | Winds Return | NPC007 | The beacon needs eight planks and ten provisions at Windmill Reach. Can you bring them together? | Listen! The wind is carrying our signal again. |
| MSQ007 | Shards and Stone | NPC009 | Two islands hold the materials for a new lens. Let's reach Prismreach and Slatefall, then open their quarries. | Crystal and stone. A beautiful beginning. |
| MSQ008 | Different Tones | NPC009 | The refinery is ready. Make six Refined Crystal and we'll hear what the raw shards have been hiding. | Six clear tones, each a little different. |
| MSQ009 | Prism Lens | NPC009 | Bring planks, raw crystal and stone to the lens. Its old frame is waiting for a new voice. | The lens is singing. Copperwind can hear it. |
| MSQ010 | The Copper Road | NPC011 | We have ore beneath our feet and a forge waiting to work. Help us make the first six ingots. | Good metal, ready for good hands. |
| MSQ011 | A Gear for Every Sail | NPC015 | Copper makes the tools; I'll make the gears. Let's see four of each come out of our workshops. | Everything fits! Well, almost everything. |
| MSQ012 | Harmony Engine | NPC015 | Bring the planks, ingots and gears together at Gearhaven. It's time to turn the engine. | Sturdy and quick. Copper was right, and so was I. |
| MSQ013 | Follow the Water | NPC017 | There's water behind the mist. Visit Mistwater and Lotus Drift, then collect twelve units here. | The reservoir remembers the sound of rain. |
| MSQ014 | Garden in the Mist | NPC019 | My seeds are ready. Grow six petals, and send four herbs to Mistwater for Brook. | The islands are beginning to smell like spring. |
| MSQ015 | Rainheart Reservoir | NPC017 | Stone, planks and water will repair the reservoir. Bring the materials here and we'll open its channels. | Look at the falls! The gardens can drink again. |
| MSQ016 | A Quiet Landing | NPC021 | The creatures need somewhere quiet to land. Let's reach Cloudreef and build a Habitat Workshop. | A little shelter is taking shape. |
| MSQ017 | Somewhere to Rest | NPC021 | Soft nesting fiber and fresh nectar will make this place welcoming. Prepare four of each for Cloudreef. | All that's left is to give our visitors time. |
| MSQ018 | Cloudreef Sanctuary | NPC021 | Bring six nesting fiber, six water and four cloth to the sanctuary. No cages, just a place to rest. | Our first Cloud Rabbit came all by itself. |
| MSQ019 | A Market in the Sky | NPC023 | A market needs more than goods. Build our ferry terminal and a ticket office, and let people visit. | The stalls are ready for their first guests. |
| MSQ020 | Friends Across the Clouds | NPC024 | Two friends are waiting at Cloudhaven. Give them two tickets and a seat on a ferry to Lantern Bay. | Everyone arrived comfortably. That's my favorite kind of trip. |
| MSQ021 | Lantern Market Gate | NPC023 | Bring cloth, tea and ceramics here for the market gate. We'll make a welcome worth the journey. | The lanterns are lit. Come back whenever you like. |
| MSQ022 | The Old Stars | NPC025 | The old stars may explain where the beacons once stood. Help us open Starpetal and Moonveil and build an observatory. | Now we have a place to ask the sky questions. |
| MSQ023 | Lines of Light | NPC025 | Three charts and three relic fragments should give us enough clues to connect the old positions. | The lines meet. It isn't a coincidence. |
| MSQ024 | Starpetal Observatory | NPC025 | Bring the tools, refined crystal and charts here. The observatory is ready for its final assembly. | The star map points to Frostbell and Echo Ruins. |
| MSQ025 | Light Through Glass | NPC029 | Old glass can still let light through. Open our landings and make four glass and two archive ink. | The records are almost ready to be read. |
| MSQ026 | Three Forgotten Pages | NPC031 | Make three archive records and inspect the three recovered pages. We should listen before we decide. | They tuned every beacon to a single note. Now we know why the sky went quiet. |
| MSQ027 | Echo Archive | NPC031 | Bring glass, ink and records to Echo Ruins. We can preserve what we've learned without repeating it. | The archive is whole. The next chapter is ours to write. |
| MSQ028 | New Kinds of Sails | NPC033 | A sail should know how to bend. Open Silkspire and Aether Forge and make four reinforced cloth. | Strong, flexible and ready for a different kind of flight. |
| MSQ029 | A Different Frequency | NPC035 | Make two coils and two cores, craft an advanced ship, and take it on a real delivery. | A different frequency works. And the cargo arrived safely! |
| MSQ030 | Aether Launch Spire | NPC035 | Bring the reinforced cloth, hull panels and cores to our launch spire. | The new sail is open. We can reach farther together. |
| MSQ031 | The Gathering | NPC037 | Harmony Gardens has a place for every craft. Open the landing and build the Florist and Community Workshop. | The plaza is ready for our neighbors. |
| MSQ032 | Gifts from Five Regions | NPC037 | Bring gifts from four regions and grow our own bouquets here. Every island has something special to offer. | Five different gifts. Not one of them needed to be the same. |
| MSQ033 | Harmony Circle | NPC037 | Gather bouquets, ceramics and harmony emblems for our circle. | Five little lights, shining together. Atlas Crown is calling. |
| MSQ034 | The Last Island | NPC039 | The Loom has been quiet for a long time. First, give our island a safe landing again. | Welcome to Atlas Crown, Skykeeper. |
| MSQ035 | All the Notes | NPC040 | Send four shuttles, cores, records and emblems here. These are the notes our old Loom was missing. | All the pieces have arrived. Leave them here for the final restoration. |
| MSQ036 | The Sky Loom | NPC039 | Bring the final materials together, including the refined crystal. Let's hear what the sky sounds like when every voice belongs. | We didn't restore a single note. We made room for a whole new song. |
| RST001 | A Bench by the Dock | NPC001 | Four timber would make a lovely bench by the dock. Somewhere to sit between journeys. | A small seat for a very big sky. |
| RST002 | A Brighter Welcome | NPC001 | Could we hang a welcome pennant? Two cloth should be plenty. | Now every arrival feels like a visit. |
| RST003 | Whisperwood Grove | NPC003 | The old grove needs eight timber and four provisions to help us restore its paths. | The trees have neighbors again. |
| RST004 | The Seedling Path | NPC004 | Bring two seeds from the nursery. I know just where they'll grow. | A little color along the woodland path. |
| RST005 | Amber Mill | NPC005 | Our mill needs eight timber and six planks. It has a few more harvests in it yet. | The old mill turns as smoothly as ever. |
| RST006 | Harvest Table | NPC005 | Four loaves for a shared harvest table? There's room for everyone. | Nothing tastes better than bread shared with friends. |
| RST007 | A Sail for the Ridge | NPC007 | Four cloth will finish a spare sail for the ridge. | A little more fabric, a little more wind. |
| RST008 | A Quiet Landing Light | NPC008 | Two wind compasses can help us make a tiny landing ornament. | Even the smallest beacon can say welcome. |
| RST009 | A Crystal Terrace | NPC010 | Four stone would make a steady terrace for these crystals. | Much better than balancing on the edge. |
| RST010 | A Place for the Light | NPC009 | Two refined crystals would make a lamp with a beautifully quiet glow. | A little light to listen to. |
| RST011 | Copper Foundry | NPC011 | Six planks and four ingots can restore our old foundry's entrance. | Now it looks ready to welcome another smith. |
| RST012 | The Tool Rack | NPC012 | Two tools for a proper rack. I'm tired of hunting for the wrench. | A place for every tool! |
| RST013 | Stone Arch | NPC013 | Eight stone and four bricks will support our old arch. | Steady as the island itself. |
| RST014 | The Potter's Corner | NPC014 | Three ceramics would make a lovely little display. | I think those pots belong together. |
| RST015 | A Neat Workshop | NPC016 | Four gears for a display wall. Even spare parts deserve a tidy home. | Look, I can actually find the gears now. |
| RST016 | Rainwater Steps | NPC017 | Six stone will repair the steps down to the rainwater. | A safe path to the sound of water. |
| RST017 | A Seat by the Falls | NPC017 | Four planks could become a seat beside the falls. | Sit a while. The water isn't going anywhere. |
| RST018 | Lotus Conservatory | NPC019 | Six water and four seeds will help our conservatory bloom. | The greenhouse has its color back. |
| RST019 | Petal Path | NPC020 | Four petals would make a pretty border along the path. | Tiny flowers, enormous happiness. |
| RST020 | A Welcome Nest | NPC021 | Two nesting fiber would make a soft little spare nest. | Ready for whoever happens to visit. |
| RST021 | A Little Ferry Sign | NPC023 | Four planks could give travelers a cheerful sign to follow. | No more wondering which way to the market. |
| RST022 | A Garden of Stars | NPC025 | Four flower petals for a garden beneath the stars. | Stars above and stars below. |
| RST023 | Moon Archive | NPC027 | Six paper and two star charts will restore our reading room. | The night archive has its pages again. |
| RST024 | Frostbell Glasshouse | NPC029 | Six glass and four stone will repair the old glasshouse. | A warm little place in all this frost. |
| RST025 | A Bell in the Snow | NPC030 | Two glass pieces can become a little winter bell. | One bright note in the snow. |
| RST026 | Archive Courtyard | NPC032 | Four bricks should make our courtyard a kinder place to walk. | The old stones have a new path beside them. |
| RST027 | Silk Loom | NPC033 | Six silk and four cloth will restore the old loom. | Those threads have been waiting a long time. |
| RST028 | A Place to Test | NPC036 | Four hull panels will give our test platform a neat new edge. | A little more room for careful experiments. |
| RST029 | Flower Walk | NPC038 | Four bouquets for the flower walk. Let's make the path feel festive. | Every step has a different color. |
| RST030 | Crown Terrace | NPC039 | Six stone and two glass will repair the crown terrace. | A good place to watch the sky we share. |
| NPCQ001 | Pip's Small Plan | NPC001 | I've been carrying this workshop sketch for ages. Could we finally build it? | It looks even better than my drawing. |
| NPCQ002 | Pip's New Tools | NPC001 | My old tools have done their best. Two new ones would help with the next little project. | I'll keep these somewhere I can actually find them. |
| NPCQ003 | Pip's Own Sail | NPC001 | I've always wanted a sail of my own. Two reinforced cloth should make one. | A little map on a little sail. That's mine! |
| NPCQ004 | Wren's First Flight | NPC002 | Every safe arrival makes me a better pilot. Let's finish three cargo deliveries. | Three journeys and not a single lost basket. |
| NPCQ005 | Wren's Compass | NPC002 | Could you bring me a wind compass? I'd like to learn the ridge's routes. | Now the wind has a little less mystery. |
| NPCQ006 | Wren's Parade | NPC002 | Pick one of our ships for a parade flyby. Just for fun, not another delivery. | Look at those colors! I saved a livery for us. |
| NPCQ007 | Fern's Little Grove | NPC003 | The grove used to be my favorite place. Help restore it, and I'll show you why. | It feels like the forest I remember. |
| NPCQ008 | Fern's Seed Gift | NPC003 | Two seeds from Lotus Drift would be a lovely gift for the grove. | Somebody else's garden will grow here too. |
| NPCQ009 | Fern's Quiet Path | NPC003 | Place two decorations along the forest. Nothing grand, just something welcoming. | A path worth taking slowly. |
| NPCQ010 | Millie's Harvest | NPC005 | Let's grow twelve grain. I want to share a proper harvest. | That's a generous little field. |
| NPCQ011 | Millie's Bread | NPC005 | Can our bakery make four loaves? I have a picnic in mind. | The whole island smells wonderful. |
| NPCQ012 | Millie's Picnic | NPC005 | Bring three loaves to our picnic spot. | There's a blanket waiting whenever you're free. |
| NPCQ013 | Luma's First Tone | NPC009 | Gather four raw crystals. I want to compare the sounds they make. | Four shards, four different voices. |
| NPCQ014 | Luma's Prism | NPC009 | Refine four crystals. Let's see whether the tones become clearer. | There it is. A tiny choir. |
| NPCQ015 | Luma's Song | NPC009 | Bring one star chart here. I think the crystals and stars have something in common. | I'll keep a postcard of this discovery. |
| NPCQ016 | Copper's Steady Hands | NPC011 | Make four ingots. A steady forge is the beginning of good work. | That's metal I can trust. |
| NPCQ017 | Copper's Good Tools | NPC011 | Now forge four tools. Keep a little of that good metal for yourself, too. | These should last a long while. |
| NPCQ018 | Copper's Gift | NPC011 | Send two tools to Gearhaven. Tinker's experiments deserve reliable equipment. | A little copper for your sails, as thanks. |
| NPCQ019 | Brook's Water Trail | NPC017 | Collect twelve water. I'd like to see the old channel flowing again. | The sound of rain never gets old. |
| NPCQ020 | Brook's Garden | NPC017 | Send eight water to Lotus Drift. A garden is waiting there. | A whole garden grew from that little journey. |
| NPCQ021 | Brook's Fountain | NPC017 | Bring four water and two stone to Harmony Gardens for a fountain. | Now the whole community can enjoy the sound. |
| NPCQ022 | Reef's Open Door | NPC021 | Build a Habitat Workshop. Our visitors need a place that feels safe. | Quiet work for a quiet corner of the sky. |
| NPCQ023 | Reef's First Visitor | NPC021 | Let's finish the sanctuary and see who chooses to visit. | A Cloud Rabbit! It seems to like the nest. |
| NPCQ024 | Reef's Quiet Place | NPC021 | Place three decorations at Cloudreef, as gently as you like. | A lovely little welcome for our wild neighbors. |
| NPCQ025 | Nova's Starry Notebook | NPC025 | Make two star charts. I want to record a constellation before I forget the lines. | The notebook finally has a proper map. |
| NPCQ026 | Nova's Telescope | NPC025 | One new lens would help me see the fainter stars. | Oh! There are so many more than I thought. |
| NPCQ027 | Nova's Favorite Star | NPC025 | Open the star scene in your journal. I found something I'd like to show you. | That little light is my favorite. |
| NPCQ028 | Mira's Missing Page | NPC040 | Read this page with me. It tells us what the last keepers hoped to leave behind. | Now we can add our own chapter. |
| NPCQ029 | Mira's New Record | NPC040 | Two archive records would help me preserve our new story here. | The future deserves a record, too. |
| NPCQ030 | Mira's Tomorrow | NPC040 | Choose a motto for our settlement, or keep the one we have. Either will do. | A little promise for all our tomorrows. |
| LOG001 | A Little Cargo | NPC002 | Try a full scout basket: eight timber in one delivery. | That's a well-packed little balloon. |
| LOG002 | Two Routes Together | NPC008 | Let two different routes deliver within five minutes of each other. | Two ribbons, one working network. |
| LOG003 | A Full Basket | NPC002 | Can a Cargo Balloon bring twenty units in one trip? | A big basket makes a big difference. |
| LOG004 | Keep a Little | NPC003 | Keep four units at the source and make a delivery without dipping into that reserve. | Thank you for leaving the forest a little of its own wood. |
| LOG005 | A Busy Dock | NPC007 | Let two separate dock jobs finish through the same queue. | A tidy queue makes everyone else's trip easier. |
| LOG006 | Faster Handling | NPC007 | Upgrade a dock, then watch it handle a load. | A few seconds saved, over and over again. |
| LOG007 | Across the Belt | NPC011 | Send eight ore from Copperwind to Gearhaven over as many trips as you need. | That ore has found another useful home. |
| LOG008 | A Tool for the Trees | NPC003 | Four tools from Copperwind would help our forest workers. | Good tools, kindly delivered. |
| LOG009 | A Cloth Road | NPC006 | Send eight cloth from Amberfields to Gearhaven. | Our weaving is traveling farther than I expected. |
| LOG010 | The Water Route | NPC019 | Twelve water from Mistwater will help our gardens grow. | The flowers have their own little supply line. |
| LOG011 | A Long Little Flight | NPC008 | Take at least four provisions from Cloudhaven to Starpetal in a single delivery. | A long flight, and a perfectly safe arrival. |
| LOG012 | A Passenger's Visit | NPC024 | Two guests would like to return from Lantern Bay to Cloudhaven. Two tickets, two seats. | Home again. I never tire of saying that. |
| LOG013 | A Crystal Delivery | NPC025 | Eight refined crystals from Prismreach would help our observatory. | The telescope has a new supply of light. |
| LOG014 | A Window for the Night | NPC027 | Send four glass from Frostbell to Moonveil for our windows. | Now the moonlight can come in. |
| LOG015 | A Route for Records | NPC031 | Three archive records from Echo Ruins should make their way to Starpetal. | The old knowledge is traveling again. |
| LOG016 | A Stronger Sail | NPC033 | Deliver six reinforced cloth from Silkspire to Aether Forge. | Those sails are going to fly beautifully. |
| LOG017 | Four Working Routes | NPC008 | See whether four different routes can deliver within five minutes. | Four little journeys, all working together. |
| LOG018 | Five Regions Connected | NPC037 | Make at least one delivery into every region. Take them one at a time if you like. | The entire sky is connected by your journeys. |
| EXP001 | The First Cloud Gap | NPC002 | There's a lovely cloud gap near Whisperwood. Send a survey and bring back a picture. | A postcard from our first little adventure. |
| EXP002 | A Cartographer's Mark | NPC008 | Inspect the windmill landmark. I'd like to mark it on our map. | A landmark worth remembering. |
| EXP003 | The Brightest Shard | NPC009 | Send a small survey to Prismreach. There's a shard I think you'll enjoy seeing. | The brightest shard, saved in a postcard. |
| EXP004 | A Stone Memory | NPC013 | Take a look at the Stone Arch. Notice how each layer supports the next. | Old stone, a new memory. |
| EXP005 | Behind the Waterfall | NPC017 | Send a survey behind the waterfall. There's a quieter view on the other side. | A little hidden world, just for our journal. |
| EXP006 | Flowers in the Air | NPC019 | Visit the conservatory and look at its folded flowers. | A flower can carry the memory of a whole island. |
| EXP007 | A Sanctuary Visitor | NPC022 | Open the Cloud Rabbit's journal entry. No need to disturb our visitor. | A new friend in the book. |
| EXP008 | Market Memories | NPC023 | Inspect the market gate. It looks lovely from this side of the dock. | A postcard to remember our welcoming little market. |
| EXP009 | The Star Survey | NPC025 | Send a star survey with provisions and refined crystal. The night has more to tell us. | A piece of the sky, mapped at last. |
| EXP010 | A Moonlit Map | NPC027 | Make two star charts and bring one here. I'd like to compare it with our moon records. | Our maps agree in the most beautiful way. |
| EXP011 | A Glassy Horizon | NPC029 | Look at the glasshouse. The warm light makes the frost seem almost friendly. | A tiny winter memory. |
| EXP012 | The Old Inscription | NPC032 | Bring one archive ink here. I'll sketch an inscription for your journal. | One more message from a very old sky. |
| EXP013 | A Sail in Five Colors | NPC033 | Make two reinforced cloth. I'll show you how the colors come together. | A sail worth keeping in a picture. |
| EXP014 | The Crown View | NPC039 | Inspect our lookout. You can see a little of every journey you've made. | Look how far a small balloon can take you. |
| END001 | A Little Flagship | NPC002 | Ready for a larger flight? Craft the Skykeeper Flagship whenever you've gathered its materials. | A grand ship with the same little spirit. |
| END002 | A Living Archipelago | NPC008 | Let five separate routes deliver within five minutes. No need to rush; plan a network that works for you. | The sky is busy in the gentlest way. |
| END003 | The Timber Century | NPC003 | Try delivering a hundred timber, one basket at a time. | A hundred pieces of useful wood, kindly carried. |
| END004 | Friends in Every Region | NPC024 | Take visitors through each of the five regions. A single ferry is enough if you go in turn. | So many familiar faces in so many places. |
| END005 | A Tea for Everyone | NPC018 | Bring eight tea to Harmony Gardens. Let's make enough for everyone. | There's a cup waiting for you, too. |
| END006 | The Festival of Lights | NPC038 | Six cloth and six tea at Atlas Crown will make a lovely festival. | A thousand small lights, and a very good evening. |
| END007 | The Collector's Shelf | NPC040 | Find ten unique entries in your story and travel collections. The little memories add up. | A shelf full of journeys you chose to take. |
| END008 | Little Homes Everywhere | NPC037 | Place at least one decoration on every island. Make each feel a little more like home. | Twenty islands, twenty small acts of care. |
| END009 | The Sky at Rest | NPC023 | Finish ten of our renewable contracts. The market will still be here afterward. | Steady little trades make a lasting community. |
| END010 | Keep Flying | NPC001 | You've made a world worth visiting. Read our last journal page when you're ready. | And tomorrow? Another little flight. |
## Notes
TUT009 and MSQ003 both describe Docklight, but only authoritative MSQ003 restores/rewards it. TUT008 first delivery can precede MSQ002 eight-unit threshold; journal continues tracking. Main quests and optional quests may share actions without duplicating the same landmark grant. NPCQ030 completion motto uses existing finale preference, no forced typing. END010 is optional epilogue; game remains playable.
