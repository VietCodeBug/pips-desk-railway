"""Build V06, a clearance/UX-only patch on Willow Line V05."""
from pathlib import Path
root=Path(__file__).resolve().parent
html=(root.parent/'willow-line'/'Pips-Willow-Line-V05.html').read_text()

def change(a,b):
 global html
 assert a in html,a
 html=html.replace(a,b,1)

change("CAMPAIGN PLAYTEST · V05","CLEARANCE PLAYTEST · V06")
change('<span class="stamp" id="chapter-stamp">WILLOW HALT · 16:40</span>','''<span class="stamp" id="chapter-stamp">WILLOW HALT · 16:40</span>
<div class="scene-quick"><span id="scene-hint"></span><button id="scene-action" hidden></button></div>''')
change('</style></head>','''
/* Keyboard outlines stay visible, mouse input will not outline the moving locomotive. */
#scene :focus-visible{outline:0}
body.keys #scene :focus-visible{outline:2px solid #ffe3ab;outline-offset:2px}
.scene-quick{position:absolute;top:8px;left:50%;transform:translateX(-50%);z-index:3;display:flex;align-items:center;gap:6px;max-width:76%;pointer-events:none;font-size:11px;color:#fff0cb;white-space:nowrap}
.scene-quick span:not(:empty){background:#26342bea;border:1px solid #ceab6e;border-radius:100px;padding:3px 8px}.scene-quick button{pointer-events:auto;font-size:11px;padding:4px 8px;color:#24290f;background:#f5cb84;border-color:#dec184;white-space:nowrap}
body.size .scene-quick{top:3px;font-size:8px}body.size .scene-quick span:not(:empty){padding:1px 4px}body.size .scene-quick button{font-size:8px;padding:2px 4px}
[data-phase="drive"] #spot .stop-line{fill:#f0c66b}
[data-phase="drive"][data-approach="near"] #spot .stop-line{fill:#eff4aa}
#arrival-dot{display:none}body[data-phase="work"] #arrival-dot{display:block}
@media(max-height:535px){main{padding-top:7px}.title{margin:8px 0}.title h1{font-size:32px}.board{margin-top:7px;padding:8px 10px}.steps{padding-bottom:4px;margin-bottom:5px}.operation{min-height:0;gap:7px}.instr h2{font-size:21px}.instr p,.control-line button{font-size:12px}.statusbar{margin-top:7px}.motion-reel{margin-top:9px}}
@media(max-width:450px){.scene-quick{left:69%;max-width:59%;font-size:8px}.scene-quick button{font-size:8px;padding:2px 4px}}
</style></head>''')
change('<g id="spot" class="hidden"><path d="M-16 7h32v4h-32z" fill="#e5ba64"/>','<g id="spot" class="hidden"><path class="stop-line" d="M-16 7h32v4h-32z" fill="#e5ba64"/>')
change('<g id="seat-plane"','<circle id="arrival-dot" class="hint-ring" cx="0" cy="0" r="7" fill="none" stroke="#f7d995" stroke-width="1.7" pointer-events="none"/>\n<g id="seat-plane"')
change("let ended=false, missionTimer=0, doneWork=false", "let brakeAge=0, autoDock=false;\nlet ended=false, missionTimer=0, doneWork=false")
change("function hud(){","""const sceneDescriptions={
 couple:['1 · Pick a wagon',null],switch:['2 · Match the label','Flip lever'],
 drive:['3 · Approaching stop','Auto dock'],work:['4 · Work at the stop',null],
 return:['5 · Job done','Run next trip'],follow:['Running the next trip',null],done:['At Willow Halt',null]
};
function sceneGuide(){
 const [label,action]=sceneDescriptions[phase];
 let hint=label, cmd=action;
 if(phase==='drive'&&braking&&!autoDock)hint='Braking · safe resume enabled';
 if(phase==='drive'&&autoDock){hint='Auto dock · rolling in';cmd=null;}
 if(phase==='switch'&&route===CART[cart].route){hint='Track ready';cmd='Depart';}
 if(phase==='work'){
  if(chapter===1&&cart==='repair'){hint='Pull the branch up';cmd='Clear branch';}
  else if(chapter===1)hint='Give each guest a bun';
  else if(chapter===2)hint='Drag travellers into the seats';
  else hint='Check the three points';
 }
 const el=$('scene-hint'), b=$('scene-action');
 if(el.textContent!==hint)el.textContent=hint;
 if(b.textContent!==(cmd||''))b.textContent=cmd||'';
 b.hidden=!cmd;
}
function hud(){""")
change("   a='01 / The yard';title='Build your train';\n   caption='Drag a wagon into the dotted space behind the engine. Repair opens a blocked shortcut. Bakery serves the market.';",
"""   a='01 / The yard';title='Connect one wagon';
   caption='Drag a wagon into the outline behind the engine, or click its button. Repair opens the shortcut; Bakery serves the market.';""")
change("   a='02 / Set the track';title='Throw the points';\n   caption='Use the red lever beside the fork. Take '+C.label+' with the '+C.name.toLowerCase()+'.';\n   buttons=button('set-switch','Throw lever: '+(route?routeName[route]:'unset'))+button('launch','Release engine',true)+button('uncouple','Change wagon');",
"""   const ready=route===C.route;
   a='02 / Set the track';title=ready?'Track ready: depart':'Set the track to '+C.label;
   caption=ready?'The track points to '+C.label+'. Press Depart.':'Click the red lever by the fork until it points to '+C.label+'.';
   buttons=button('set-switch',route?'Flip lever · '+routeName[route]:'Flip lever',!ready)+button('launch','Depart',ready)+button('uncouple','Change wagon');""")
change("   caption='Let the train roll. Click the engine to apply the brake near the gold marker. Too early? Release it and roll closer.';\n   buttons=button('brake',braking?'Release brake':'Apply brake',true);",
"""   caption=autoDock?'Automatic docking is on. The train will stop at the marker.':'Press Brake near the gold marker or use Auto dock. A brake applied too early releases itself.';
   buttons=button('brake',braking?'Release brake':'Apply brake',!autoDock)+button('auto-dock',autoDock?'Auto dock active':'Auto dock',false);""")
change("buttons=button('clear-branch','Pull with keyboard / tap',true);","buttons=button('clear-branch','Clear branch',true);")
change(" document.body.dataset.phase=phase;\n render();"," document.body.dataset.phase=phase;\n sceneGuide();\n render();")
change(" move('trainset',tx,y);",""" move('trainset',tx,y);
 if(phase==='drive')document.body.dataset.approach=C.stop-tx<70?'near':'far';
 if(phase==='work')move('arrival-dot',cart==='repair'?649:chapter===1?621:510,cart==='repair'?87:chapter===1?139:68);
""")
change(" phase='drive';vx=0;braking=false;note='The gold marker is the stopping point.';hud();focusId('brake');",
" phase='drive';vx=0;braking=false;brakeAge=0;autoDock=false;note='Brake near the gold marker, or let the train dock itself.';hud();focusId('brake');")
change("function brake(){if(phase!=='drive')return;braking=!braking;brakePulse=.2;note=braking?'Brake applied.':'Brake released.';hud();focusId('brake');}",
"""function brake(){
 if(phase!=='drive'||autoDock)return;
 braking=!braking;brakeAge=0;brakePulse=.2;
 note=braking?'Brake applied. If the stop is still ahead, the train resumes automatically.':'Brake released.';
 hud();focusId('brake');
}
function automaticDock(reason){
 if(phase!=='drive')return;
 autoDock=true;braking=false;brakeAge=0;
 note=reason||'Auto dock on. No further input needed.';
 hud();if(document.activeElement===document.body&&document.body.classList.contains('keys'))focusId('auto-dock');
}
$('scene-action').onclick=()=>{
 if(phase==='switch'){if(route===CART[cart].route)depart();else throwSwitch();}
 else if(phase==='drive')automaticDock();
 else if(phase==='work'&&chapter===1&&cart==='repair')repair();
 else if(phase==='return')followup();
};
window.addEventListener('keydown',e=>{if(['Tab','Enter',' '].includes(e.key))document.body.classList.add('keys');});
window.addEventListener('pointerdown',()=>document.body.classList.remove('keys'));
function cancelDrag(){
 const captures=[drag?.id,riderDrag?.id];
 if(!drag&&!riderDrag)return;
 drag=null;riderDrag=null;ropeTip=null;$('rider-trio')._current=null;
 for(const id of captures)if(id!==undefined&&svg.hasPointerCapture(id))svg.releasePointerCapture(id);
 note='Drag cancelled. Try again or use the buttons.';hud();
}
window.addEventListener('blur',cancelDrag);
document.addEventListener('visibilitychange',()=>{if(document.hidden)cancelDrag();});
""")
change("   const rem=stop-tx;\n   const desired=braking?0:Math.min(112,Math.sqrt(22*rem*2)+8);",
"""   const rem=stop-tx;
   // Brake is a timed intervention unless the train completes the stop.
   // Early presses cannot leave the only exit hidden below the fold.
   if(braking){
     brakeAge+=dt;
     if(brakeAge>=1.15&&rem>=16)automaticDock('Braked early. Auto dock resumed and will bring you to the stop.');
   }
   const desired=braking?0:Math.min(112,Math.sqrt(22*rem*2)+8);""")
change("tx=stop;vx=0;braking=false;phase='work';note=chapter===2?'Assign the four coach seats.':chapter===3?'Check the routes on the diagram.':cart==='repair'?'Grab the branch and pull it off the rail.':'Drag one bun to each marked guest.';",
"""tx=stop;vx=0;braking=false;phase='work';note=chapter===2?'Arrived. Assign seats for three travellers.':chapter===3?'Arrived. Check the three points.':cart==='repair'?'Arrived. Pull the branch or press Clear branch.':'Arrived. Drag one bun to each guest.';""")
change("case 'brake':brake();break;case 'clear-branch'","case 'brake':brake();break;case 'auto-dock':automaticDock();break;case 'clear-branch'")
change("if($('serve-a'))", "if($('brake'))$('brake').disabled=autoDock;\n if($('auto-dock'))$('auto-dock').disabled=autoDock;\n if($('serve-a'))")
(root/'Pips-Willow-Line-V06.html').write_text(html)
