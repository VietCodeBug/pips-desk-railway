/* Campaign rules, separate from the reusable railway movement and Pip rig. */
const CHAPTERS=[
 {title:'After the storm',subtitle:'A blocked line. Two wagons.',stamp:'WILLOW HALT · 16:40'},
 {title:'Room for three',subtitle:'Two siblings. One tired traveller.',stamp:'MARKET PLATFORM · 17:55'},
 {title:'Lantern Express',subtitle:'Set a safe route before night falls.',stamp:'WILLOW SIGNAL BOX · 20:10'}
];
const RIDERS=[
 {name:'Lyn',kind:'window',sprite:'#lyn',origin:[618,137],tone:'#aa93b3',mark:'L'},
 {name:'Moss',kind:'twin',sprite:'#guest',origin:[656,137],tone:'#9fba79',mark:'M'},
 {name:'Fern',kind:'twin',sprite:'#guest',origin:[694,137],tone:'#d89976',mark:'F'}
];
const SEATS=[[559,94],[608,94],[683,94],[732,94]];
const POINTS=[
 ['Wood Cut','Market'],['Goods siding','Clear platform'],['Supper siding','Willow depot']
];
let seats=[null,null,null,null],dial=[0,0,0],selectedRider=null,riderDrag=null;
let dispatchEnd=false;
function resetPuzzle(){
 seats=[null,null,null,null];dial=[0,0,0];selectedRider=null;riderDrag=null;
 CART.lamp.route=log.shortcut?'up':'down';CART.lamp.label=log.shortcut?'Wood Cut':'Market';
}
function advanced(){return chapter>1;}
function targetPoints(){return [log.shortcut?0:1,log.coachSide==='west'?0:1,log.regulars?0:1];}
function occupiedTrack(){return log.coachSide==='west'?'the platform road':'the goods siding';}
function placeRider(index,slot) {
 if(phase!=='work'||chapter!==2||index<0||index>=3||slot<0||slot>=4)return;
 const from=seats.indexOf(index), prior=seats[slot];
 if(from===slot){seats[slot]=null;}
 else {
  if(from>=0)seats[from]=prior;
  seats[slot]=index;
 }
 selectedRider=null;
 if(document.activeElement?.dataset?.slot!==undefined)document.activeElement.blur();
 note=RIDERS[index].name+' '+(from===slot?'is back on the platform.':'is seated.');hud();
}
function autoSeat(){
 if(phase!=='work'||chapter!==2)return;
 const i=RIDERS.findIndex((_,i)=>!seats.includes(i));const j=seats.indexOf(null);
 if(i>=0&&j>=0)placeRider(i,j);
}
function seatsReady() {
 if(seats[0]!==0&&seats[3]!==0){note='Lyn needs a marked window seat. Swap guests or drag Lyn again.';hud();return;}
 const a=seats.indexOf(1),b=seats.indexOf(2);
 if(a<0||b<0||Math.floor(a/2)!==Math.floor(b/2)){note='Moss and Fern need to share one bench.';hud();return;}
 log.coachSide=a<2?'west':'east';
 finishWork();
}
function cyclePoint(i){
 if(phase!=='work'||chapter!==3)return;
 dial[i]=1-dial[i];
 const wanted=targetPoints();const live=dial.findIndex((v,i)=>v!==wanted[i]);
 note=live===-1?'Green signal. The route is clear.':'Route stops at Point '+(live+1)+'. Check the instructions above.';hud();
}
function dispatch(){
 if(phase!=='work'||chapter!==3)return;
 if(dial.some((v,i)=>v!==targetPoints()[i])){note='Hold at red. The complete route must be clear to depart.';hud();return;}
 finishWork();
}
function nextChapter(){
 if(phase!=='done'||chapter>=3)return;
 chapter++;
 restart();
}
function startAgain(replay=false){
 if(replay){if(!window.confirm('Start a fresh campaign? This resets this file’s yard log.'))return;chapter=1;log={shortcut:false,regulars:false,last:0,coachSide:null};writeSave();}
 restart();
}
function riderMarkup(){
 return RIDERS.map((r,i)=>{
  const seat=seats.indexOf(i);const [x,y]=seat>=0?SEATS[seat]:r.origin;
  return '<g data-rider="'+i+'" transform="translate('+x+' '+y+')" role="button" tabindex="0" aria-label="'+r.name+'"><circle r="16" fill="#2e403c" stroke="'+r.tone+'" stroke-width="1.6"/>'+
    '<use href="'+r.sprite+'" x="-10" y="-12" width="21" height="24" pointer-events="none"/><text class="rider-name" text-anchor="middle" x="0" y="23">'+r.name+'</text></g>';
 }).join('');
}
function seatMarkup(){
 return SEATS.map(([x,y],i)=>'<g data-slot="'+i+'" transform="translate('+(x-531)+' '+(y-57)+')" tabindex="0" role="button" aria-label="Seat '+(i+1)+'"><rect x="-20" y="-16" width="40" height="31" rx="4" fill="#344f43" stroke="'+(i===0||i===3?'#e2bf77':'#b4ae7e')+'" stroke-dasharray="3 2"/><text class="map-label" text-anchor="middle" x="0" y="3">'+(i===0||i===3?'W':i+1)+'</text></g>').join('');
}
function signalMarkup(){
 let good=true, out='';
 for(let i=0;i<3;i++){
  good=good&&dial[i]===targetPoints()[i];
  const x=44+i*87;
  out+='<g transform="translate('+x+' 0)"><path d="M-30 62h20l20 '+(dial[i]?'19':'-20')+'h18" fill="none" stroke="'+(good?'#b8d88b':'#f0b984')+'" stroke-width="3" stroke-linecap="round"/>'+
   '<rect x="-26" y="20" width="65" height="15" rx="4" data-point="'+i+'" fill="'+(good?'#526c4a':'#6b6153')+'" stroke="#c4b48a"/>'+
   '<text class="map-note" x="6" y="30.5" text-anchor="middle" pointer-events="none">'+POINTS[i][dial[i]]+'</text></g>';
 }
 return out;
}
function campaignRender() {
 const work=phase==='work';
 hidden('seat-plane',!(work&&chapter===2));
 hidden('rider-trio',!(work&&chapter===2));
 hidden('signal-panel',!(work&&chapter===3));
 hidden('lamp-row',chapter!==3&&log.last<3);
 hidden('fireflies',log.last<3);
 hidden('final-decoration',log.last<3);
 if(chapter===2&&work&&!riderDrag){
  setMarkup('seat-spots',seatMarkup());
  setMarkup('rider-trio',riderMarkup());
 }
 if(chapter===3&&work)setMarkup('signal-markers',signalMarkup());
 if(chapter>=2&&phase==='couple'){
  $('cart-caption').textContent=chapter===2?'COACH':'LANTERN CAR';
  $('yard-repair').dataset.cart=chapter===2?'coach':'lamp';
  $('yard-repair').querySelector('use').setAttribute('href',chapter===2?'#coachCart':'#lampCart');
  hidden('yard-bakery',true);hidden('cart-caption-b',true);
 }else{
  $('cart-caption').textContent='REPAIR';
  $('yard-repair').dataset.cart='repair';
  $('yard-repair').querySelector('use').setAttribute('href','#repairCart');
 }
}
function setMarkup(id,s){const n=$(id);if(n._current!==s){n._current=s;n.innerHTML=s;}}
function campaignHud(){
 const data=CHAPTERS[chapter-1];
 $('chapter-title').textContent=data.title;
 $('chapter-sub').textContent=data.subtitle;
 $('chapter-stamp').textContent=data.stamp;
 $('chapter-kicker').textContent='WILLOW LINE · CHAPTER '+chapter+' / 3';
 document.body.dataset.chapter=String(chapter);
 $('riders-reward').classList.toggle('got',log.last>=2);
 $('riders-reward').textContent=(log.last>=2?'◆ ':'◇ ')+'Coach cleared';
 $('lights-reward').classList.toggle('got',log.last>=3);
 $('lights-reward').textContent=(log.last>=3?'◆ ':'◇ ')+'Lanterns lit';
}
function beginRider(e) {
 if(phase!=='work'||chapter!==2||riderDrag||e.button!==0)return;
 const n=e.target.closest('[data-rider]');
 if(!n)return;
 const [x,y]=point(e);
 riderDrag={id:e.pointerId,index:Number(n.dataset.rider),x,y,n};
 svg.setPointerCapture(e.pointerId);e.preventDefault();
}
function moveRider(e) {
 if(!riderDrag||riderDrag.id!==e.pointerId)return;
 const [x,y]=point(e);
 riderDrag.n.setAttribute('transform','translate('+x+' '+y+')');
}
function endRider(e) {
 if(!riderDrag||riderDrag.id!==e.pointerId)return;
 const search=riderDrag;riderDrag=null;
 const [x,y]=point(e);
 const target=SEATS.findIndex(([a,b])=>Math.abs(a-x)<24&&Math.abs(b-y)<18);
 $('rider-trio')._current=null;
 if(e.type!=='pointercancel'&&target>=0){placeRider(search.index,target);return;}
 if(e.type!=='pointercancel'&&Math.hypot(search.x-x,search.y-y)<8){
  selectedRider=search.index;note='Selected '+RIDERS[search.index].name+'. Click or tab to a seat.';
 }else note='Drop a traveller onto one of the four outlined seats.';
 hud();
}
svg.addEventListener('pointerdown',beginRider);
svg.addEventListener('pointermove',moveRider);
svg.addEventListener('pointerup',endRider);
svg.addEventListener('pointercancel',endRider);
svg.addEventListener('click',e=>{
 const slot=e.target.closest('[data-slot]')?.dataset.slot;
 const p=e.target.closest('[data-point]')?.dataset.point;
 if(slot!==undefined&&selectedRider!==null)placeRider(selectedRider,+slot);
 if(p!==undefined)cyclePoint(+p);
});
svg.addEventListener('keydown',e=>{
 if(e.key!=='Enter'&&e.key!==' '||phase!=='work'||chapter!==2)return;
 const rider=e.target.closest('[data-rider]')?.dataset.rider;
 const slot=e.target.closest('[data-slot]')?.dataset.slot;
 if(rider!==undefined){e.preventDefault();selectedRider=+rider;note='Selected '+RIDERS[+rider].name+'. Choose a seat.';hud();}
 else if(slot!==undefined&&selectedRider!==null){e.preventDefault();placeRider(selectedRider,+slot);}
});
