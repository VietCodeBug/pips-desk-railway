# Decoration Catalog — 200 named items
Version 0.4 | English (US) | Authored content draft; expanded economy V0.3 approved by owner
All 200 items are individually named cosmetics with a visual brief and deterministic acquisition or specified reward source. No functional effects, stats, extra production, housing, slot expansion or collision. Separate cosmetic anchors from functional slots (3 on activation, +2 on first landmark, optional B71/B77 additional anchors). Ground and upright are visual anchor tags: each cosmetic anchor accepts either; upright may not overlap a dock/landmark silhouette; preview invalid positions and permit moving to another compatible anchor. Render behind workers unless tagged foreground by art review. No player needs to buy cosmetics to finish story. No real-money currency or paid rolls. 
## Ownership and shop rules
- Unlock is account/save-wide permanent ownership, not a consumable stack. One instance of each owned decoration per island, limited by local anchors; reusable across islands. Place/move/remove freely, including after save/load. Shop purchases deduct Coins once atomically; already-owned item never charged again. No resale/refund, no duplicate reward conversion except explicitly defined repeat Coin payouts in event catalog. 
- Decor Shop is a tab in Journal/Build panel from W01 start, no new functional building. W-gated entries unlock purchase at listed island activation; no actual travel needed. Quest/event rewards grant ownership once, show preview when locked. Event-only decorative rewards have a guaranteed post-finale fallback: after MSQ036, a "Memories Shop" offers any missing EV-sourced DEC for 25 Coins, no randomness. If event later completes, already-owned reward is skipped, any separately listed repeat payout follows event rules; no second cosmetic.
- NPC outfit EV099 is represented by a placeable display stand, not a new character equipment system; name Seasonal Scarf Display. EV036 ribbon is decor, not Wren's Parade skin. EV091 garden ribbon decor is distinct from EV092 paint skin. Existing quest/event semantics preserved except explicit cosmetic reward representation and fallback; reward mapping in 10D_REWARD_BINDINGS.md.
- UI: name, source hint, preview, owned/locked/placed state; show exact Coins and region/quest gate. No baked words on assets: sign motifs abstract, motto displayed in UI only. Placed items save ID and anchor, not asset filename. 
## Art specification (concept only)
Asset IDs ART_DEC###_BASE, _ICON (crop of base), optional _FX for lights/moving paper. True side-on layered matte cardstock, soft offset shadows, paper grain, transparent background, readable at taskbar scale, no background rectangle. Shared family modules for pots, seats, signs, mailboxes, lights and pavers; vary silhouette and motif meaningfully. Lamp glow separate overlay with reduced-motion static variant. All 200 are authored concepts, not 200 completed PNGs. Final dimensions and pivots pending Art Direction.
| ID | English name | Family | Anchor tag | Unlock / acquisition | English visual brief |
|---|---|---|---|---|---|
| DEC001 | Dockside Bench | Seating & everyday life | ground | First completion of RST001; free via reward | Honey-brown plank seat, two sage legs |
| DEC002 | Waterfall Bench | Seating & everyday life | ground | First completion of RST017; free via reward | Blue curved seat and cream stone feet |
| DEC003 | Picnic Blanket | Seating & everyday life | ground | First completion of NPCQ012; free via reward | Coral gingham cloth with folded corners |
| DEC004 | Harvest Table | Seating & everyday life | ground | First completion of RST006; free via reward | Ochre table, bread basket and wheat sprig |
| DEC005 | Tea Garden Set | Seating & everyday life | ground | First completion of END005; free via reward | Two cream cups on a low mint table |
| DEC006 | Window Seat | Seating & everyday life | ground | Decor Shop after W01 active; 10 Coins | Cream stool with dusty rose cushion |
| DEC007 | Reading Chair | Seating & everyday life | ground | Decor Shop after W14 active; 25 Coins | Indigo chair, folded cream book |
| DEC008 | Cloud Hammock | Seating & everyday life | ground | Decor Shop after W11 active; 20 Coins | Ivory cloth sling between two sage posts |
| DEC009 | Potter's Stool | Seating & everyday life | ground | Decor Shop after W07 active; 15 Coins | Terracotta round stool with blue cushion |
| DEC010 | Traveler's Trunk | Seating & everyday life | ground | Decor Shop after W12 active; 20 Coins | Rust suitcase with brass latch |
| DEC011 | Garden Swing | Seating & everyday life | ground | Decor Shop after W10 active; 20 Coins | Sage A-frame, cream hanging seat |
| DEC012 | Workshop Stool | Seating & everyday life | ground | Decor Shop after W08 active; 15 Coins | Copper legs and wooden circular seat |
| DEC013 | Fisherman's Seat | Seating & everyday life | ground | Decor Shop after W09 active; 20 Coins | Pale blue folding stool and water flask |
| DEC014 | Starwatch Mat | Seating & everyday life | ground | Decor Shop after W13 active; 25 Coins | Indigo rug with scattered gold stars |
| DEC015 | Frost Seat | Seating & everyday life | ground | Decor Shop after W15 active; 25 Coins | White wooden bench with blue wool cushion |
| DEC016 | Silk Cushion | Seating & everyday life | ground | Decor Shop after W17 active; 30 Coins | Blush square floor cushion with golden seam |
| DEC017 | Crown Lounger | Seating & everyday life | ground | Decor Shop after W20 active; 30 Coins | Cream chaise with gold paper trim |
| DEC018 | Flower Reading Nook | Seating & everyday life | ground | Decor Shop after W19 active; 30 Coins | Rose chair beneath leaf-shaped canopy |
| DEC019 | Little Lunch Basket | Seating & everyday life | ground | Decor Shop after W03 active; 10 Coins | Woven tan basket with folded napkin |
| DEC020 | Twin Visitor Seats | Seating & everyday life | ground | Decor Shop after W12 active; 20 Coins | Two matching red and cream chairs |
| DEC021 | Welcome Pennant | Signs & banners | upright | First completion of RST002; free via reward | Sage triangular flag with cream stitched edge |
| DEC022 | Woodland Sign | Signs & banners | upright | First completion of NPCQ009; free via reward | Rust wooden arrow with cut leaf emblem |
| DEC023 | Market Sign | Signs & banners | upright | First completion of RST021; free via reward | Striped red hanging sign with basket icon |
| DEC024 | Sanctuary Banner | Signs & banners | upright | First completion of NPCQ024; free via reward | Mint pennant with cloud rabbit silhouette |
| DEC025 | Sky Network Pennant | Signs & banners | upright | First completion of LOG018; free via reward | Five tiny colored flags joined by thread |
| DEC026 | Flagship Pennant | Signs & banners | upright | First completion of END001; free via reward | Ivory gold flag with crown emblem |
| DEC027 | Timber Champion Banner | Signs & banners | upright | First completion of END003; free via reward | Moss banner with crossed log motif |
| DEC028 | Festival Banner | Signs & banners | upright | First completion of END006; free via reward | Five-color scalloped bunting |
| DEC029 | Market Banner | Signs & banners | upright | First completion of EV095; free via reward | Crimson striped horizontal fabric |
| DEC030 | Parade Ribbon | Signs & banners | upright | First completion of EV036; free via reward | Gold ribbon with small wing emblem |
| DEC031 | Garden Ribbon | Signs & banners | upright | First completion of EV091; free via reward | Pink rosette and two ribbon tails |
| DEC032 | Gratitude Wall | Signs & banners | upright | First completion of EV100; free via reward | Five cream note cards pinned to wood panel |
| DEC033 | Motto Scroll | Signs & banners | upright | First completion of NPCQ030; free via reward | Gold-edged blank scroll with abstract border |
| DEC034 | Windmill Marker | Signs & banners | upright | Decor Shop after W04 active; 10 Coins | Teal sign with radial sail icon |
| DEC035 | Prism Marker | Signs & banners | upright | Decor Shop after W05 active; 15 Coins | Lavender sign topped by faceted crystal |
| DEC036 | Copper Wayfinder | Signs & banners | upright | Decor Shop after W06 active; 15 Coins | Copper arrow with anvil silhouette |
| DEC037 | Moon Archive Sign | Signs & banners | upright | Decor Shop after W14 active; 25 Coins | Indigo sign and pale crescent |
| DEC038 | Frostbell Flag | Signs & banners | upright | Decor Shop after W15 active; 25 Coins | Silver-blue pennant with bell emblem |
| DEC039 | Silk Road Flag | Signs & banners | upright | Decor Shop after W17 active; 30 Coins | Blush flag with folded golden hem |
| DEC040 | Aether Crest | Signs & banners | upright | Decor Shop after W18 active; 30 Coins | Teal shield-shaped sign with concentric rings |
| DEC041 | Forest Flower | Flowers & plants | ground | First completion of RST004; free via reward | Three tiny coral flowers on moss paper patch |
| DEC042 | Petal Path | Flowers & plants | ground | First completion of RST019; free via reward | Blush petal border on cream path |
| DEC043 | Starflower Patch | Flowers & plants | ground | First completion of RST022; free via reward | Indigo five-point blossoms with gold centers |
| DEC044 | Harmony Flower Arch | Flowers & plants | ground | First completion of RST029; free via reward | Five-color flowers over sage arch |
| DEC045 | Spring Blossom Arch | Flowers & plants | ground | First completion of EV068; free via reward | Pale pink flower arch with ivory petals |
| DEC046 | Sage Herb Pot | Flowers & plants | ground | Decor Shop after W02 active; 10 Coins | Cream pot with three green sprigs |
| DEC047 | Amber Wheat Pot | Flowers & plants | ground | Decor Shop after W03 active; 10 Coins | Terracotta pot and upright golden wheat |
| DEC048 | Lotus Planter | Flowers & plants | ground | Decor Shop after W10 active; 20 Coins | Blue bowl with pink folded lotus |
| DEC049 | Cloud Fern | Flowers & plants | ground | Decor Shop after W11 active; 20 Coins | Mint scalloped fern fronds in round pot |
| DEC050 | Crystal Blossom | Flowers & plants | ground | Decor Shop after W05 active; 15 Coins | Purple flower with angular crystalline petals |
| DEC051 | Copper Succulent | Flowers & plants | ground | Decor Shop after W06 active; 15 Coins | Copper pot with layered teal leaves |
| DEC052 | Slate Moss Tray | Flowers & plants | ground | Decor Shop after W07 active; 15 Coins | Grey shallow tray with green moss islands |
| DEC053 | Reed Planter | Flowers & plants | ground | Decor Shop after W09 active; 20 Coins | Blue vase with three brown-green stems |
| DEC054 | Moonflower Pot | Flowers & plants | ground | Decor Shop after W14 active; 25 Coins | Indigo pot, white crescent blossoms |
| DEC055 | Snowdrop Pot | Flowers & plants | ground | Decor Shop after W15 active; 25 Coins | Cream pot and drooping white flowers |
| DEC056 | Silk Orchid | Flowers & plants | ground | Decor Shop after W17 active; 30 Coins | Blush blossoms with cream silk ribbon |
| DEC057 | Aether Lily | Flowers & plants | ground | Decor Shop after W18 active; 30 Coins | Teal lily, small gold center |
| DEC058 | Crown Rose | Flowers & plants | ground | Decor Shop after W20 active; 30 Coins | Ivory rose with gold-cut leaf |
| DEC059 | Marigold Basket | Flowers & plants | ground | Decor Shop after W19 active; 30 Coins | Ochre and coral blooms in wicker basket |
| DEC060 | Tiny Topiary | Flowers & plants | ground | Decor Shop after W01 active; 10 Coins | Round sage foliage on short brown trunk |
| DEC061 | Beacon Ornament | Lights & lanterns | upright | First completion of RST008; free via reward | Teal miniature beacon lantern on compass stand |
| DEC062 | Prism Lamp | Lights & lanterns | upright | First completion of RST010; free via reward | Cyan faceted shade on violet pedestal |
| DEC063 | Star Lamp | Lights & lanterns | upright | First completion of NPCQ027; free via reward | Indigo five-point star on brass stand |
| DEC064 | Festival Lantern | Lights & lanterns | upright | First completion of EV061; free via reward | Crimson round lantern with cream glow |
| DEC065 | Snow Lantern | Lights & lanterns | upright | First completion of EV067; free via reward | Icy blue lantern with warm ivory center |
| DEC066 | Dock Candle | Lights & lanterns | upright | Decor Shop after W01 active; 10 Coins | Short cream candle inside wooden cup |
| DEC067 | Forest Glow Jar | Lights & lanterns | upright | Decor Shop after W02 active; 10 Coins | Mint glass jar with gold paper light dots |
| DEC068 | Harvest Lamp | Lights & lanterns | upright | Decor Shop after W03 active; 10 Coins | Amber lamp with wheat-pattern cutouts |
| DEC069 | Wind Lantern | Lights & lanterns | upright | Decor Shop after W04 active; 10 Coins | Teal hanging lamp with ribbon tail |
| DEC070 | Copper Desk Lamp | Lights & lanterns | upright | Decor Shop after W06 active; 15 Coins | Bent copper stem and cream circular shade |
| DEC071 | Stone Pillar Light | Lights & lanterns | upright | Decor Shop after W07 active; 15 Coins | Slate plinth and small amber cutout |
| DEC072 | Gear Lantern | Lights & lanterns | upright | Decor Shop after W08 active; 15 Coins | Copper toothed frame around teal glow |
| DEC073 | Rain Pearl Lamp | Lights & lanterns | upright | Decor Shop after W09 active; 20 Coins | Blue droplet light on curved stem |
| DEC074 | Lotus Light | Lights & lanterns | upright | Decor Shop after W10 active; 20 Coins | Coral lotus cup with warm cream center |
| DEC075 | Cloud Nightlight | Lights & lanterns | upright | Decor Shop after W11 active; 20 Coins | Scalloped ivory cloud with pastel glow |
| DEC076 | Market Street Lamp | Lights & lanterns | upright | Decor Shop after W12 active; 20 Coins | Tall red pole and striped lantern |
| DEC077 | Moon Lantern | Lights & lanterns | upright | Decor Shop after W14 active; 25 Coins | Pale crescent within indigo ring |
| DEC078 | Silk Pendant | Lights & lanterns | upright | Decor Shop after W17 active; 30 Coins | Blush pleated paper lampshade |
| DEC079 | Aether Orb Lamp | Lights & lanterns | upright | Decor Shop after W18 active; 30 Coins | Teal orb held in gold rings |
| DEC080 | Crown Chandelier | Lights & lanterns | upright | Decor Shop after W20 active; 30 Coins | Short five-point gold lamp on ivory stand |
| DEC081 | Tool Rack | Crafts & workshop props | ground | First completion of RST012; free via reward | Teal wrench and wooden hammer on cream shelf |
| DEC082 | Pottery Display | Crafts & workshop props | ground | First completion of RST014; free via reward | Three cream jars with blue leaf motifs |
| DEC083 | Collector Shelf | Crafts & workshop props | ground | First completion of END007; free via reward | Wood shelf with empty display nooks |
| DEC084 | Market Charm | Crafts & workshop props | ground | First completion of EV027; free via reward | Red tassel and small cream wing charm on stand |
| DEC085 | Miniature Sawbench | Crafts & workshop props | ground | Decor Shop after W02 active; 10 Coins | Brown sawbuck with rounded paper saw |
| DEC086 | Weaving Basket | Crafts & workshop props | ground | Decor Shop after W03 active; 10 Coins | Ivory thread spools and tan wicker bowl |
| DEC087 | Compass Stand | Crafts & workshop props | ground | Decor Shop after W04 active; 10 Coins | Brass circle on small teal plinth |
| DEC088 | Crystal Display | Crafts & workshop props | ground | Decor Shop after W05 active; 15 Coins | Three purple shards on slate tray |
| DEC089 | Anvil Ornament | Crafts & workshop props | ground | Decor Shop after W06 active; 15 Coins | Copper anvil silhouette on low block |
| DEC090 | Clay Wheel | Crafts & workshop props | ground | Decor Shop after W07 active; 15 Coins | Terracotta wheel and half-shaped pot |
| DEC091 | Gear Sculpture | Crafts & workshop props | ground | Decor Shop after W08 active; 15 Coins | Two interlocked copper paper gears |
| DEC092 | Rain Gauge | Crafts & workshop props | ground | Decor Shop after W09 active; 20 Coins | Blue graduated flask without text |
| DEC093 | Dye Pots | Crafts & workshop props | ground | Decor Shop after W10 active; 20 Coins | Three shallow coral blue ochre bowls |
| DEC094 | Nest Basket | Crafts & workshop props | ground | Decor Shop after W11 active; 20 Coins | Straw bowl and mint folded blanket |
| DEC095 | Ticket Punch | Crafts & workshop props | ground | Decor Shop after W12 active; 20 Coins | Cream ticket stack and red punch tool |
| DEC096 | Mini Telescope | Crafts & workshop props | ground | Decor Shop after W13 active; 25 Coins | Indigo tube on tiny gold tripod |
| DEC097 | Map Cabinet | Crafts & workshop props | ground | Decor Shop after W14 active; 25 Coins | Navy cabinet with three rolled charts |
| DEC098 | Glass Display | Crafts & workshop props | ground | Decor Shop after W15 active; 25 Coins | Three pale blue panes in wooden rack |
| DEC099 | Archive Tablet | Crafts & workshop props | ground | Decor Shop after W16 active; 25 Coins | Violet tablet with abstract glyphs |
| DEC100 | Sail Spindle | Crafts & workshop props | ground | Decor Shop after W17 active; 30 Coins | Wood spindle with blush and gold thread |
| DEC101 | Waterfall Fountain | Water & sky ornaments | ground | First completion of NPCQ021; free via reward | Blue paper water ribbons in cream basin |
| DEC102 | Paper Boat | Water & sky ornaments | ground | First completion of EV065; free via reward | Ivory folded boat with teal keel |
| DEC103 | Rain Barrel | Water & sky ornaments | ground | Decor Shop after W09 active; 20 Coins | Blue tank with scalloped paper water edge |
| DEC104 | Lotus Pond | Water & sky ornaments | ground | Decor Shop after W10 active; 20 Coins | Flat blue oval with two pink lotus discs |
| DEC105 | Pebble Stream | Water & sky ornaments | ground | Decor Shop after W07 active; 15 Coins | Grey pebble path with thin blue ribbon |
| DEC106 | Cloud Bowl | Water & sky ornaments | ground | Decor Shop after W11 active; 20 Coins | Ivory scalloped clouds in shallow mint bowl |
| DEC107 | Wind Chime | Water & sky ornaments | ground | Decor Shop after W04 active; 10 Coins | Teal frame with three gold dangling tubes |
| DEC108 | Cloud Pinwheel | Water & sky ornaments | ground | Decor Shop after W01 active; 10 Coins | Cream four-blade pinwheel on sage pole |
| DEC109 | Crescent Mobile | Water & sky ornaments | ground | Decor Shop after W14 active; 25 Coins | Indigo frame with hanging pale crescents |
| DEC110 | Star Mobile | Water & sky ornaments | ground | Decor Shop after W13 active; 25 Coins | Gold paper stars on thin rods |
| DEC111 | Sail Miniature | Water & sky ornaments | ground | Decor Shop after W08 active; 15 Coins | Tiny blue sail on wood stand |
| DEC112 | Kite Ornament | Water & sky ornaments | ground | First completion of EV063; free via reward | Diamond teal coral kite on upright stand |
| DEC113 | Snow Bell | Water & sky ornaments | ground | First completion of RST025; free via reward | Silver bell suspended in blue arch |
| DEC114 | Mistwater Wheel | Water & sky ornaments | ground | Decor Shop after W09 active; 20 Coins | Small blue waterwheel on cream base |
| DEC115 | Prism Windcatcher | Water & sky ornaments | ground | Decor Shop after W05 active; 15 Coins | Violet radial shard fan on gold stand |
| DEC116 | Reef Shell | Water & sky ornaments | ground | Decor Shop after W11 active; 20 Coins | Mint scalloped shell with pearl center |
| DEC117 | Moon Tide Bowl | Water & sky ornaments | ground | Decor Shop after W14 active; 25 Coins | Indigo bowl with silver wave cutout |
| DEC118 | Frostflake Stand | Water & sky ornaments | ground | Decor Shop after W15 active; 25 Coins | Angular white snowflake on blue base |
| DEC119 | Aether Ring | Water & sky ornaments | ground | Decor Shop after W18 active; 30 Coins | Gold concentric rings around teal disk |
| DEC120 | Crown Sky Globe | Water & sky ornaments | ground | Decor Shop after W20 active; 30 Coins | Ivory globe with five colored route ribbons |
| DEC121 | Door Wreath | Homes & personal touches | ground | First completion of EV094; free via reward | Round sage leaf wreath and coral bow on stand |
| DEC122 | Seasonal Scarf Display | Homes & personal touches | ground | First completion of EV099; free via reward | Blush folded scarf over cream display hook |
| DEC123 | Welcome Mat | Homes & personal touches | ground | Decor Shop after W01 active; 10 Coins | Tan rectangular mat with leaf emblem |
| DEC124 | Forest Mailbox | Homes & personal touches | ground | Decor Shop after W02 active; 10 Coins | Rust mailbox with moss-green flag |
| DEC125 | Harvest Mailbox | Homes & personal touches | ground | Decor Shop after W03 active; 10 Coins | Ochre mailbox with wheat emblem |
| DEC126 | Windmill Mailbox | Homes & personal touches | ground | Decor Shop after W04 active; 10 Coins | Teal mailbox with radial sail motif |
| DEC127 | Prism Mailbox | Homes & personal touches | ground | Decor Shop after W05 active; 15 Coins | Violet box and cyan shard-shaped flag |
| DEC128 | Copper Mailbox | Homes & personal touches | ground | Decor Shop after W06 active; 15 Coins | Copper box with cream latch |
| DEC129 | Slate Mailbox | Homes & personal touches | ground | Decor Shop after W07 active; 15 Coins | Grey stone-like mailbox with blue door |
| DEC130 | Workshop Mailbox | Homes & personal touches | ground | Decor Shop after W08 active; 15 Coins | Mustard mailbox with gear flag |
| DEC131 | Rain Mailbox | Homes & personal touches | ground | Decor Shop after W09 active; 20 Coins | Blue box with droplet-shaped flag |
| DEC132 | Lotus Mailbox | Homes & personal touches | ground | Decor Shop after W10 active; 20 Coins | Pink box on sage post |
| DEC133 | Cloud Mailbox | Homes & personal touches | ground | Decor Shop after W11 active; 20 Coins | Cream scalloped mailbox with mint flag |
| DEC134 | Market Mailbox | Homes & personal touches | ground | Decor Shop after W12 active; 20 Coins | Crimson box with striped roof |
| DEC135 | Star Mailbox | Homes & personal touches | ground | Decor Shop after W13 active; 25 Coins | Indigo mailbox with gold star |
| DEC136 | Moon Mailbox | Homes & personal touches | ground | Decor Shop after W14 active; 25 Coins | Silver crescent on navy box |
| DEC137 | Frost Mailbox | Homes & personal touches | ground | Decor Shop after W15 active; 25 Coins | White mailbox with icy blue roof |
| DEC138 | Archive Mailbox | Homes & personal touches | ground | Decor Shop after W16 active; 25 Coins | Violet box with folded parchment symbol |
| DEC139 | Silk Mailbox | Homes & personal touches | ground | Decor Shop after W17 active; 30 Coins | Blush mailbox with gold seam |
| DEC140 | Crown Mailbox | Homes & personal touches | ground | Decor Shop after W20 active; 30 Coins | Ivory mailbox with small crown finial |
| DEC141 | Community Mural | Sculptures & miniature dioramas | ground | First completion of EV080; free via reward | Five-color paper wall art on cream frame |
| DEC142 | Welcome Nest | Sculptures & miniature dioramas | ground | First completion of RST020; free via reward | Straw ring nest with mint leaf |
| DEC143 | Cloud Rabbit Statue | Sculptures & miniature dioramas | ground | Decor Shop after W11 active; 20 Coins | Rounded ivory rabbit with cloud tail |
| DEC144 | Sky Whale Statue | Sculptures & miniature dioramas | ground | Decor Shop after W11 active; 20 Coins | Dusty blue whale on cloud pedestal |
| DEC145 | Paper Butterfly Statue | Sculptures & miniature dioramas | ground | Decor Shop after W10 active; 20 Coins | Coral folded wings on sage base |
| DEC146 | Pocket Dragon Statue | Sculptures & miniature dioramas | ground | Decor Shop after W18 active; 30 Coins | Tiny teal dragon with gold wings |
| DEC147 | Windmill Model | Sculptures & miniature dioramas | ground | Decor Shop after W04 active; 10 Coins | Teal four-sail miniature on wood base |
| DEC148 | Scout Balloon Model | Sculptures & miniature dioramas | ground | Decor Shop after W01 active; 10 Coins | Patched sage envelope on cream stand |
| DEC149 | Merchant Ship Model | Sculptures & miniature dioramas | ground | Decor Shop after W08 active; 15 Coins | Copper hull and ivory sail on trestle |
| DEC150 | Forest Diorama | Sculptures & miniature dioramas | ground | Decor Shop after W02 active; 10 Coins | Miniature moss trees on rounded shelf |
| DEC151 | Amber Diorama | Sculptures & miniature dioramas | ground | Decor Shop after W03 active; 10 Coins | Golden wheat and cream farm roof |
| DEC152 | Prism Diorama | Sculptures & miniature dioramas | ground | Decor Shop after W05 active; 15 Coins | Purple shards on slate shelf |
| DEC153 | Copper Diorama | Sculptures & miniature dioramas | ground | Decor Shop after W06 active; 15 Coins | Copper chimney and two paper gears |
| DEC154 | Mistwater Diorama | Sculptures & miniature dioramas | ground | Decor Shop after W09 active; 20 Coins | Blue waterfall over grey paper steps |
| DEC155 | Lantern Diorama | Sculptures & miniature dioramas | ground | Decor Shop after W12 active; 20 Coins | Red market awning with amber lantern |
| DEC156 | Starpetal Diorama | Sculptures & miniature dioramas | ground | Decor Shop after W13 active; 25 Coins | Indigo telescope and gold star field |
| DEC157 | Echo Arch Model | Sculptures & miniature dioramas | ground | Decor Shop after W16 active; 25 Coins | Violet arch with tiny abstract tablet |
| DEC158 | Silk Loom Model | Sculptures & miniature dioramas | ground | Decor Shop after W17 active; 30 Coins | Blush thread and miniature cream loom |
| DEC159 | Harmony Model | Sculptures & miniature dioramas | ground | Decor Shop after W19 active; 30 Coins | Five flower colors on round base |
| DEC160 | Sky Loom Model | Sculptures & miniature dioramas | ground | Decor Shop after W20 active; 30 Coins | Ivory gold monument with colored ribbons |
| DEC161 | Sage Fence | Fences & paths | ground | Decor Shop after W01 active; 10 Coins | Three cream pickets with sage rail |
| DEC162 | Forest Fence | Fences & paths | ground | Decor Shop after W02 active; 10 Coins | Rust twig posts and green leaf joins |
| DEC163 | Harvest Fence | Fences & paths | ground | Decor Shop after W03 active; 10 Coins | Ochre rails with wheat cutouts |
| DEC164 | Wind Ridge Fence | Fences & paths | ground | Decor Shop after W04 active; 10 Coins | Teal railing with windmill motif |
| DEC165 | Prism Fence | Fences & paths | ground | Decor Shop after W05 active; 15 Coins | Violet posts topped by cyan shards |
| DEC166 | Copper Fence | Fences & paths | ground | Decor Shop after W06 active; 15 Coins | Copper hoops on slate base |
| DEC167 | Stone Border | Fences & paths | ground | Decor Shop after W07 active; 15 Coins | Three offset grey stone slabs |
| DEC168 | Gear Fence | Fences & paths | ground | Decor Shop after W08 active; 15 Coins | Copper cog-shaped joints and wood rails |
| DEC169 | Rain Garden Fence | Fences & paths | ground | Decor Shop after W09 active; 20 Coins | Blue scalloped railing and cream posts |
| DEC170 | Lotus Fence | Fences & paths | ground | Decor Shop after W10 active; 20 Coins | Pink petal panels between sage posts |
| DEC171 | Cloud Fence | Fences & paths | ground | Decor Shop after W11 active; 20 Coins | Ivory scallop panels and mint rails |
| DEC172 | Market Fence | Fences & paths | ground | Decor Shop after W12 active; 20 Coins | Crimson rails and cream posts |
| DEC173 | Star Path | Fences & paths | ground | Decor Shop after W13 active; 25 Coins | Three indigo stepping discs with gold stars |
| DEC174 | Moon Path | Fences & paths | ground | Decor Shop after W14 active; 25 Coins | Pale crescent-shaped stepping stones |
| DEC175 | Frost Path | Fences & paths | ground | Decor Shop after W15 active; 25 Coins | Three pale blue angular tiles |
| DEC176 | Archive Path | Fences & paths | ground | Decor Shop after W16 active; 25 Coins | Violet flat slabs with abstract marks |
| DEC177 | Silk Border | Fences & paths | ground | Decor Shop after W17 active; 30 Coins | Blush ribbon stretched between two posts |
| DEC178 | Aether Path | Fences & paths | ground | Decor Shop after W18 active; 30 Coins | Teal discs with concentric gold rings |
| DEC179 | Harmony Path | Fences & paths | ground | Decor Shop after W19 active; 30 Coins | Five pastel flower-shaped pavers |
| DEC180 | Crown Fence | Fences & paths | ground | Decor Shop after W20 active; 30 Coins | Ivory gold arch-shaped railing |
| DEC181 | Spring Garland | Seasonal & celebration | upright | Decor Shop after W10 active; 20 Coins | Pink flowers on sage ribbon |
| DEC182 | Harvest Wreath | Seasonal & celebration | upright | Decor Shop after W03 active; 10 Coins | Golden wheat circle and cream bow |
| DEC183 | Autumn Leaf Stand | Seasonal & celebration | upright | Decor Shop after W02 active; 10 Coins | Rust leaves on moss-green branches |
| DEC184 | Winter Garland | Seasonal & celebration | upright | Decor Shop after W15 active; 25 Coins | White snowflake cutouts on blue ribbon |
| DEC185 | Rainbow Arch | Seasonal & celebration | upright | Decor Shop after W04 active; 10 Coins | Five pastel paper arcs over cream base |
| DEC186 | Birthday Cake Stand | Seasonal & celebration | upright | Decor Shop after W01 active; 10 Coins | Two-layer ivory cake with coral candle |
| DEC187 | Market Gift Tower | Seasonal & celebration | upright | Decor Shop after W12 active; 20 Coins | Three red and cream folded gift boxes |
| DEC188 | Tea Ceremony Banner | Seasonal & celebration | upright | Decor Shop after W09 active; 20 Coins | Blue pennant with steaming cup emblem |
| DEC189 | Paper Bell Tower | Seasonal & celebration | upright | Decor Shop after W15 active; 25 Coins | Small silver bell under pale roof |
| DEC190 | Starwatch Bunting | Seasonal & celebration | upright | Decor Shop after W13 active; 25 Coins | Gold stars on indigo thread |
| DEC191 | Moon Festival Fan | Seasonal & celebration | upright | Decor Shop after W14 active; 25 Coins | Navy pleated fan with cream crescent |
| DEC192 | Cloud Picnic Flag | Seasonal & celebration | upright | Decor Shop after W11 active; 20 Coins | Mint triangular flag with ivory cloud |
| DEC193 | Crystal Festival Garland | Seasonal & celebration | upright | Decor Shop after W05 active; 15 Coins | Violet and cyan diamond cutouts |
| DEC194 | Foundry Celebration Flag | Seasonal & celebration | upright | Decor Shop after W06 active; 15 Coins | Copper and cream striped pennant |
| DEC195 | Pottery Fair Stand | Seasonal & celebration | upright | Decor Shop after W07 active; 15 Coins | Terracotta jars on a cream pedestal |
| DEC196 | Gearhaven Parade Flag | Seasonal & celebration | upright | Decor Shop after W08 active; 15 Coins | Mustard flag with teal gear |
| DEC197 | Silk Festival Ribbon | Seasonal & celebration | upright | Decor Shop after W17 active; 30 Coins | Blush and gold curled ribbon on pole |
| DEC198 | Aether Celebration Ring | Seasonal & celebration | upright | Decor Shop after W18 active; 30 Coins | Teal gold ring with small paper stars |
| DEC199 | Harmony Celebration Arch | Seasonal & celebration | upright | Decor Shop after W19 active; 30 Coins | Five region-colored strips over flower arch |
| DEC200 | Skykeeper Festival Crest | Seasonal & celebration | upright | Decor Shop after W20 active; 30 Coins | Gold crest and five colorful ribbons |
