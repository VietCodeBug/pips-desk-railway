"""Build the offline Willow Line playtest from the previous Switchyard slice."""
from pathlib import Path
root=Path(__file__).resolve().parent
html=(root.parent/'switchyard-pip'/'Pips-Switchyard-V04.html').read_text()

def replace(a,b):
 global html
 assert a in html,a
 html=html.replace(a,b,1)

replace('Switchyard • Pip’s Motion Pass','Willow Line')
replace('Switchyard playtest · V04','Willow Line · Chapter 1 / 3')
replace('<p class="eyebrow">Willow Line · Chapter 1 / 3</p><h1>After the storm</h1></div><p>A blocked line. Two wagons.<br>What will you do with the afternoon?</p>',
 '<p class="eyebrow" id="chapter-kicker">Willow Line · Chapter 1 / 3</p><h1 id="chapter-title">After the storm</h1></div><p id="chapter-sub">A blocked line. Two wagons.</p>')
replace('<span class="stamp">WILLOW HALT · 16:40</span>','<span class="stamp" id="chapter-stamp">WILLOW HALT · 16:40</span>')
replace('<button id="restart">Replay event</button>','<button id="restart">Restart chapter</button>')
replace('<span class="last">HTML PLAYTEST · NOT WINDOWS OVERLAY</span>','<span class="token" id="riders-reward">◇ Coach cleared</span><span class="token" id="lights-reward">◇ Lanterns lit</span><span class="last">CAMPAIGN PLAYTEST · V05</span>')
replace('</defs>', (root/'extra-stock.svg').read_text()+'</defs>')
replace('<!-- Station elements and rails. -->','''<rect id="night-wash" width="800" height="192" fill="#152b4b" opacity="0" pointer-events="none"/>
<!-- Station elements and rails. -->''')
replace('<g aria-hidden="true"><text x="39"',(root/'campaign-ui.svg').read_text()+'<g aria-hidden="true"><text x="39"')
replace('</style></head>','''
#night-wash{transition:opacity 1.5s}body[data-chapter="2"] #night-wash{opacity:.18}body[data-chapter="3"] #night-wash{opacity:.6}
.map-label,.map-note,.rider-name{fill:#f5dda8;font-family:system-ui,sans-serif;font-weight:750;paint-order:stroke;stroke:#283932;stroke-width:1.05;pointer-events:none}
.map-label{font-size:9px;letter-spacing:.10em}.map-note{font-size:8px}.rider-name{font-size:8px}
[data-rider],[data-slot],[data-point]{cursor:pointer}[data-rider]:active{cursor:grabbing}[data-slot]:hover rect,[data-point]:hover{stroke:#fff5c8;stroke-width:2}
.warm-lamp{filter:drop-shadow(0 0 6px #f6b66e)}#fireflies{animation:lit-glance 3s ease-in-out infinite;transform-origin:50% 50%}
@keyframes lit-glance{50%{opacity:.25;transform:translate(4px,-5px)}}
@media(max-width:460px){body.size .scene-wrap{width:calc(100vw - 24px)}}
</style></head>''')
replace("const KEY='ianlab.pip.switchyard.v04';","const KEY='ianlab.pip.willow-line.v05';")
replace(" bakery:{name:'Bakery wagon',route:'down',label:'Market',node:'yard-bakery',href:'#bakeryCart',yx:88,xx:429,stop:617}\n",
""" bakery:{name:'Bakery wagon',route:'down',label:'Market',node:'yard-bakery',href:'#bakeryCart',yx:88,xx:429,stop:617},
 coach:{name:'Passenger coach',route:'down',label:'Market',node:'yard-repair',href:'#coachCart',yx:91,xx:325,stop:617},
 lamp:{name:'Lantern car',route:'down',label:'Market',node:'yard-repair',href:'#lampCart',yx:91,xx:325,stop:590}
""")
replace("return {shortcut:o.shortcut===true,regulars:o.regulars===true};}catch{return {shortcut:false,regulars:false};}",
"return {shortcut:o.shortcut===true,regulars:o.regulars===true,last:[0,1,2,3].includes(o.last)?o.last:0,coachSide:o.coachSide==='west'?'west':o.coachSide==='east'?'east':null};}catch{return {shortcut:false,regulars:false,last:0,coachSide:null};}")
replace("""let log=readSave();
let phase='couple'""", """let log=readSave();
let chapter=Math.min(3,log.last+1);
let phase=log.last===3?'done':'couple'""")
replace(" const step=allowed[phase];"," campaignHud();\n const step=allowed[phase];")
replace("   buttons=button('fit-repair','Couple repair wagon')+button('fit-bakery','Couple bakery wagon');","""   buttons=button('fit-repair','Couple repair wagon')+button('fit-bakery','Couple bakery wagon');
   if(chapter===2){title='Pick up the coach';caption='Lyn is worn out and will only take the window. Moss and Fern want to share one bench.';buttons=button('fit-coach','Couple passenger coach',true);}
   if(chapter===3){title='Bring light to the line';caption=log.shortcut?'The Wood Cut you cleared is available tonight. Haul the lantern car there.':'The Wood Cut is still blocked. Haul the lantern car via Market.';buttons=button('fit-lamp','Couple lantern car',true);}""")
replace("""   buttons=button('brake',braking?'Release brake':'Apply brake',true);
 }else if(phase==='work'&&cart==='repair'){""","""   buttons=button('brake',braking?'Release brake':'Apply brake',true);
 }else if(phase==='work'&&chapter===2){
   a='04 / Board the coach';title='Seat the travellers';
   caption='Lyn needs either W seat. Moss and Fern share a bench; their bench decides where the coach parks tonight.';
   buttons=button('confirm-seat','Check seats',true)+button('seat-next','Seat next guest');
 }else if(phase==='work'&&chapter===3){
   const want=targetPoints();
   a='04 / Wire the route';title='Clear all three points';
   caption=(log.shortcut?'The Wood Cut is open. ':'The Wood Cut is blocked. ')+'The coach is parked on '+occupiedTrack()+'. '+(log.regulars?'The regulars are waiting at Supper siding.':'The only evening crew is at Willow depot.');
   buttons=dial.map((v,i)=>button('point-'+i,(i+1)+'. '+POINTS[i][v])).join('')+button('dispatch','Set departure signal',true);
 }else if(phase==='work'&&cart==='repair'){""")
replace("   buttons=button('follow','Run the follow-up',true)+button('again','Try the other wagon');","""   buttons=button('follow','Run the follow-up',true)+button('again','Restart chapter');
   if(chapter===2){title='All aboard';caption='The siblings exit by their bench. The coach will park on '+occupiedTrack()+', so steer around it on the night run.';}
   if(chapter===3){title='Green signal';caption='Run the Lantern Express to bring the evening lights on.';}
""")
replace("   caption=cart==='repair'?'The branch and red approach marker are gone. This train can carry on through.':'The two regulars are waiting again. What you do changes the next trip, not just a score.';",
"""   caption=cart==='repair'?'The branch is gone. This train can carry on through.':'The two regulars are waiting again. What you do changes the next trip, not just a score.';
   if(chapter===2){title='A seat for every traveller';caption='A full coach is on the move, headed back to Willow Halt.';}
   if(chapter===3){title='Lanterns along the line';caption='Look at the station: lit windows, platform lamps and bunting.';}
""")
replace("   buttons=button('again','Replay event',true);",
"""   if(chapter<3){title=chapter===1?'The first job is done':'The coach is home';
     caption=chapter===1?'Next, bring the evening travellers home. Your decision after the storm stays in the world.':'Next, get the lantern train through the points before dark.';
     buttons=button('next-chapter',chapter===1?'Chapter 2 · Board the coach':'Chapter 3 · Lantern Express',true)+button('again','Replay chapter');}
   else{a='FINISH / WILLOW HALT';title='Lantern Night';caption='The railway is open for the evening. Your yard log remembers the shortcut or the market regulars. Try the other storm job to see the different night route.';buttons=button('campaign-replay','Replay from the storm',true);}
""")
replace(" const h=cart==='bakery'?46:42;", " const h=cart==='bakery'?46:cart==='coach'||cart==='lamp'?45:42;")
replace(" $('cart-use').setAttribute('height',cart==='bakery'?48:44);"," $('cart-use').setAttribute('height',cart==='bakery'?48:cart==='coach'||cart==='lamp'?47:44);")
replace(" hidden('guest-table',!(cart==='bakery'&&doneWork||phase==='follow'&&log.regulars));"," hidden('guest-table',!(cart==='bakery'&&doneWork||chapter>1&&log.regulars||phase==='follow'&&log.regulars));\n campaignRender();")
replace(" if(!outcomeCommitted){log[cart==='repair'?'shortcut':'regulars']=true;writeSave();outcomeCommitted=true;}",
""" if(!outcomeCommitted){
   if(chapter===1)log[cart==='repair'?'shortcut':'regulars']=true;
   log.last=Math.max(chapter,log.last);writeSave();outcomeCommitted=true;
 }""")
replace(" phase='return';note=cart==='repair'?'Shortcut restored and recorded in the yard log.':'Both orders served and recorded in the yard log.';hud();focusId('follow');",
""" phase='return';note=chapter===2?'All seating requests satisfied.':chapter===3?'All three points are clear.':cart==='repair'?'Shortcut restored and recorded in the yard log.':'Both orders served and recorded in the yard log.';hud();focusId('follow');""")
replace(" outcomeCommitted=false;note='';doneWork=false;missionTimer=0;ended=false;follow=false;served=[false,false];branchX=692;branchY=103;waveFor=0;hud();pipTick(0);",
""" outcomeCommitted=false;note='';doneWork=false;missionTimer=0;ended=false;follow=false;served=[false,false];branchX=692;branchY=103;waveFor=0;
 if(chapter>1)branchStart=!log.shortcut;
 resetPuzzle();hud();pipTick(0);""")
replace("phase='work';note=cart==='repair'?'Grab the branch and pull it off the rail.':'Drag one bun to each marked guest.';hud();focusId(cart==='repair'?'clear-branch':'serve-a');",
"""phase='work';note=chapter===2?'Assign the four coach seats.':chapter===3?'Check the routes on the diagram.':cart==='repair'?'Grab the branch and pull it off the rail.':'Drag one bun to each marked guest.';hud();focusId(chapter===2?'confirm-seat':chapter===3?'point-0':cart==='repair'?'clear-branch':'serve-a');""")
replace("note='Follow-up complete. Both branch outcomes can be compared by replaying.';hud();","note=chapter<3?'Chapter complete. You can take the next job.':'All three chapters complete. The station is lit.';hud();")
replace(" case 'fit-repair':couple('repair');break;case 'fit-bakery':couple('bakery');break;",
""" case 'fit-repair':couple('repair');break;case 'fit-bakery':couple('bakery');break;
 case 'fit-coach':couple('coach');break;case 'fit-lamp':couple('lamp');break;
 case 'confirm-seat':seatsReady();break;case 'seat-next':autoSeat();break;
 case 'point-0':cyclePoint(0);break;case 'point-1':cyclePoint(1);break;case 'point-2':cyclePoint(2);break;
 case 'dispatch':dispatch();break;case 'next-chapter':nextChapter();break;case 'campaign-replay':startAgain(true);break;
""")
replace("hud();pipTick(0);requestAnimationFrame(update);", (root/'campaign.js').read_text()+"""
resetPuzzle();
if(chapter>1)branchStart=!log.shortcut;
hud();pipTick(0);requestAnimationFrame(update);""")
(root/'Pips-Willow-Line-V05.html').write_text(html)
