"""Build the standalone Willow Boarding playtest from V06 and the raster atlas."""
import base64
import re
from pathlib import Path
root=Path(__file__).resolve().parent
html=(root.parent/'willow-clearance'/'Pips-Willow-Line-V06.html').read_text()
def change(a,b):
 global html
 assert html.count(a)==1, (a,html.count(a))
 html=html.replace(a,b,1)
def section(a,b,repl=''):
 global html
 i=html.index(a)
 j=html.index(b,i)
 html=html[:i]+repl+html[j:]

change('CLEARANCE PLAYTEST · V06','TASKBAR BOARDING · V07')
section('/* Layer coordinates','\n#night-wash')
section('<template id="pip-template">','<script>')
change('<div class="tools">','<div class="tools"><button id="coach-practice">Coach practice</button>')
change('</svg></div>\n<section class="board"', '''</svg>
<section id="coach-guide" aria-label="Coach instructions" hidden>
 <div class="coach-copy">
  <div class="coach-label"><span id="coach-speaker">LYN</span><span id="coach-count"></span></div>
  <strong id="coach-title" class="assist"></strong>
  <p id="coach-hint" aria-live="polite"></p>
 </div>
 <div class="coach-buttons">
  <button id="coach-depart" class="major" hidden>Depart</button>
  <button id="coach-help" aria-expanded="false">Help seat them</button>
 </div>
 <div id="coach-options" hidden>
  <p>Choose a bench for Moss and Fern. Lyn gets the window on the other side.</p>
  <button id="coach-left">Left bench</button><button id="coach-right">Right bench</button>
 </div>
</section></div>
<section class="board"''')
change('</style></head>','''
[hidden]{display:none!important}
[data-actor="pip"]{overflow:hidden;pointer-events:none;image-rendering:pixelated}
#coach-guide{position:absolute;left:2.8%;top:21%;width:48%;padding:7px 9px;background:#1b3029f7;border:1px solid #beab77;border-radius:9px;box-shadow:0 4px 15px #14201d88;z-index:4}
#coach-guide[data-valid="true"]{border-color:#e5cf8d;background:#244337f8}
.coach-label{display:flex;justify-content:space-between;gap:5px;align-items:center;color:#ffdc9b;font-size:10px;letter-spacing:.10em;text-transform:uppercase;font-weight:850}
#coach-count{white-space:nowrap;letter-spacing:.03em;border-radius:20px;padding:1px 5px;background:#132520;color:#e0ecce}
.assist{position:absolute;width:1px;height:1px;padding:0;overflow:hidden;clip-path:inset(50%);white-space:nowrap}
#coach-hint,#coach-options p{margin:3px 0;color:#fff3d8;font-size:clamp(11px,2vw,15px);line-height:1.18;font-weight:600}
.coach-buttons{display:flex;gap:5px;flex-wrap:wrap}
.coach-buttons button,#coach-options button{font-size:11px;padding:3px 7px}
.coach-buttons button#coach-help{background:#34453a;border-color:#746c51;color:#efe4c5}
#coach-options{border-top:1px solid #c9c29e55;padding-top:3px;margin-top:3px}
#coach-options button{margin-right:4px}
body[data-chapter="2"][data-phase="work"] #arrival-dot{display:none}
@media(max-width:550px){#coach-guide{top:19%;padding:4px 6px;width:51%}.coach-label{font-size:9px}#coach-hint{font-size:11px}.coach-buttons button,#coach-options button{font-size:10px;padding:2px 5px}}
@media(max-width:440px){body[data-chapter="2"][data-phase="work"] .stamp{display:none}#coach-guide{top:5%}}
body.size #coach-guide{top:5%;padding:4px 6px;width:51%;border-radius:6px}
body.size .coach-label{font-size:9px}
body.size #coach-hint{font-size:11px;line-height:1.13}
body.size .coach-buttons button,body.size #coach-options button{font-size:10px;padding:2px 5px}
body.size #coach-options p{display:none}
body.size #coach-guide:has(#coach-options:not([hidden])) #coach-hint{display:none}
body.size[data-chapter="2"] :is(.title,.board,.statusbar){display:none}
body.size[data-chapter="2"][data-phase="done"] .board:not(:has(#practice-again)){display:none}
body.size[data-chapter="2"] #scene-action{min-height:20px}
</style></head>''')
change('WINDOW + TWO BENCHES','W = WINDOW  ·  LEFT / RIGHT BENCH')
change("let log=readSave();","const practice=location.hash==='#coach-practice';\nlet log=practice?{shortcut:false,regulars:false,last:1,coachSide:null}:readSave();")
change("function writeSave(){try", "function writeSave(){if(practice)return;try")
change("if(chapter>1)branchStart=!log.shortcut;\nhud();pipTick(0);requestAnimationFrame(update);","""if(chapter>1)branchStart=!log.shortcut;
if(practice){cart='coach';route='down';tx=CART.coach.stop;phase='work';document.body.classList.add('size');$('view').setAttribute('aria-pressed','true');}
$('coach-practice').textContent=practice?'Exit practice':'Coach practice';
$('coach-practice').onclick=()=>{
 location.hash=practice?'':'coach-practice';
 location.reload();
};
hud();pipTick(0);requestAnimationFrame(update);""")
change("else if(chapter===2)hint='Drag travellers into the seats';","""else if(chapter===2){
    hint='';cmd=null; // boarding dialogue lives inside the scene
  }""")
change("if(phase==='return')followup();\n};","if(phase==='return')followup();\n else if(phase==='done'&&practice)location.reload();\n else if(phase==='done'&&chapter<3&&!practice)nextChapter();\n};")
change("if(phase==='switch'&&route===CART[cart].route)", """if(phase==='return'&&chapter===2){hint='All aboard';cmd='Depart for Willow Halt';}
 if(phase==='done'&&practice){hint='Pip: Everyone’s home!';cmd='Practice again';}
 if(phase==='done'&&chapter<3&&!practice){hint=chapter===2?'Pip: Everyone’s home!':'Trip complete';cmd='Next chapter';}
 if(phase==='follow'&&chapter===2)hint='Pip: Next stop, Willow Halt.';
 if(phase==='switch'&&route===CART[cart].route)""")
change("""   a='04 / Board the coach';title='Seat the travellers';
   caption='Lyn needs either W seat. Moss and Fern share a bench; their bench decides where the coach parks tonight.';
   buttons=button('confirm-seat','Check seats',true)+button('seat-next','Seat next guest');""","""   a='04 / Board the coach';title='Room for three';
   caption='The boarding guide above the railway controls shows what each passenger needs. Your choice of bench decides where the coach parks tonight.';""")
change(" sceneGuide();\n render();"," sceneGuide();\n renderCoachGuide();\n render();")
change("if(chapter===2){title='The coach is home';","if(chapter===2){title='The coach is home';") if False else None
change("   if(chapter<3){title=chapter===1?", """   if(practice){a='PRACTICE COMPLETE';title='The coach is home';caption='You brought all three travellers back. Practice does not affect the campaign.';buttons=button('practice-again','Practise boarding again',true);}
   else if(chapter<3){title=chapter===1?""")
change("case 'confirm-seat':seatsReady();break;case 'seat-next':autoSeat();break;","case 'practice-again':location.reload();break;")
change("chapter===2?'confirm-seat':chapter===3", "chapter===2?'coach-help':chapter===3")
section('function autoSeat(){','function cyclePoint(i)', '''function coachState(){
 const n=seats.filter(r=>r!==null).length;
 const lyn=seats[0]===0||seats[3]===0;
 const a=seats.indexOf(1), b=seats.indexOf(2);
 const pair=a>=0&&b>=0&&Math.floor(a/2)===Math.floor(b/2);
 const valid=lyn&&pair;
 let title='Seat Lyn by a window';
 let speaker='Lyn';
 let hint='Could you drag me to a W seat?';
 if(valid){
  title='All aboard. Ready to leave.';
  speaker='Pip';hint='All aboard! Ready for Willow Halt?';
 }else if(selectedRider!==null){
  title='Now choose a seat for '+RIDERS[selectedRider].name;
  speaker=RIDERS[selectedRider].name;
  hint=selectedRider===0?'A window seat, please. It’s marked W.':'Can we share the same bench?';
 }else if(n===3&&!lyn){
  title='Three seated, but Lyn needs a window';
  speaker='Lyn';hint='Could we swap? I need a seat marked W.';
 }else if(n===3&&!pair){
  title='Three seated, but the siblings are apart';
  speaker='Fern';hint='Can I sit next to Moss? The fourth seat can stay empty.';
 }else if(lyn){
  title='Seat Moss and Fern together';
  speaker='Moss';hint='Can Fern sit next to me? Either bench works.';
 }
 return {n,valid,title,hint,a,speaker};
}
function renderCoachGuide(){
 const show=chapter===2&&phase==='work';
 $('coach-guide').hidden=!show;
 if(!show){$('coach-options').hidden=true;$('coach-help').setAttribute('aria-expanded','false');return;}
 const {n,valid,title,hint,speaker}=coachState();
 function say(id,s){if($(id).textContent!==s)$(id).textContent=s;}
 say('coach-speaker',speaker);
 say('coach-count',n+' / 3 seated');
 say('coach-title',title);
 say('coach-hint',hint);
 $('coach-guide').dataset.valid=valid;
 $('coach-depart').hidden=!valid;
 $('coach-help').hidden=valid;
 if(valid){$('coach-options').hidden=true;$('coach-help').setAttribute('aria-expanded','false');}
}
$('coach-help').onclick=()=>{
 const help=$('coach-options');
 help.hidden=!help.hidden;
 $('coach-help').setAttribute('aria-expanded',String(!help.hidden));
};
function applyCoachPlan(side){
 if(phase!=='work'||chapter!==2)return;
 seats=side==='west'?[1,2,null,0]:[0,null,1,2];
 selectedRider=null;note='All three travellers are seated.';hud();focusId('coach-depart');
}
$('coach-left').onclick=()=>applyCoachPlan('west');
$('coach-right').onclick=()=>applyCoachPlan('east');
$('coach-depart').onclick=()=>{
 if(phase!=='work'||chapter!==2)return;
 const {valid,a}=coachState();
 if(!valid)return;
 log.coachSide=a<2?'west':'east';
 finishWork();
 followup();
 focusId('coach-practice');
};
''')
change("note=RIDERS[index].name+' '+(from===slot?'is back on the platform.':'is seated.');hud();","note=RIDERS[index].name+' '+(from===slot?'is back on the platform.':'is seated.');hud();\n if(coachState().valid)focusId('coach-depart');")
change("if(e.type!=='pointercancel'&&target>=0){placeRider(search.index,target);return;}\n if(e.type!=='pointercancel'&&Math.hypot(search.x-x,search.y-y)<8){\n  selectedRider=search.index;note='Selected '+RIDERS[search.index].name+'. Click or tab to a seat.';\n }else note='Drop a traveller onto one of the four outlined seats.';", """if(e.type!=='pointercancel'){
  const moved=Math.hypot(search.x-x,search.y-y)>=8;
  if(moved&&target>=0){placeRider(search.index,target);return;}
  if(!moved&&target>=0&&selectedRider!==null&&selectedRider!==search.index){placeRider(selectedRider,target);return;}
  if(!moved){
   selectedRider=selectedRider===search.index?null:search.index;
   note=selectedRider===null?'Passenger deselected.':'Selected '+RIDERS[search.index].name+'. Click or tab to a seat.';
  }else note='Drop a traveller onto one of the four outlined seats.';
 }else note='Drag cancelled.';""")
change("const seat=seats.indexOf(i);const [x,y]=seat>=0?SEATS[seat]:r.origin;","const seat=seats.indexOf(i);const [x,y]=seat>=0?SEATS[seat]:r.origin;\n  const stroke=selectedRider===i?'#fff5bf':r.tone;")
change("stroke=\"'+r.tone+'\"", "stroke=\"'+stroke+'\"" )
change("""return SEATS.map(([x,y],i)=>'<g data-slot="'+i+'" transform="translate('+(x-531)+' '+(y-57)+')" tabindex="0" role="button" aria-label="Seat '+(i+1)+'"><rect x="-20" y="-16" width="40" height="31" rx="4" fill="#344f43" stroke="'+(i===0||i===3?'#e2bf77':'#b4ae7e')+'" stroke-dasharray="3 2"/><text class="map-label" text-anchor="middle" x="0" y="3">'+(i===0||i===3?'W':i+1)+'</text></g>').join('');""","""return SEATS.map(([x,y],i)=>{
  const windowSeat=i===0||i===3;
  const side=i<2?'left':'right';
  const label=(windowSeat?'Window':'Aisle')+' seat, '+side+' bench';
  const lit=selectedRider===0?windowSeat:(selectedRider!==null&&seats.indexOf(3-selectedRider)>=0&&Math.floor(seats.indexOf(3-selectedRider)/2)===Math.floor(i/2));
  return '<g data-slot="'+i+'" transform="translate('+(x-531)+' '+(y-57)+')" tabindex="0" role="button" aria-label="'+label+'"><rect x="-20" y="-16" width="40" height="31" rx="4" fill="'+(lit?'#6f7549':'#344f43')+'" stroke="'+(lit?'#fff0b2':windowSeat?'#e2bf77':'#b4ae7e')+'" stroke-width="'+(lit?2:1)+'" stroke-dasharray="3 2"/><text class="map-label" text-anchor="middle" x="0" y="3">'+(windowSeat?'W':i+1)+'</text></g>';
 }).join('');""")
# The coaching-only build lets browser tests run before final artwork arrives.
if not (root/'Pip-Sheet.png').exists():
 (root/'Pips-Willow-Line-V07-coach-dev.html').write_text(html.replace("const clonePip=()=>$('pip-template').content.querySelector('svg').cloneNode(true);","const clonePip=()=>document.createElementNS(svg.namespaceURI,'svg');"))
else:
 exec((root/'sprite_runtime.py').read_text())
 (root/'Pips-Willow-Line-V07.html').write_text(html)
