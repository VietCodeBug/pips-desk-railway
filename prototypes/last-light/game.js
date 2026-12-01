"use strict";
const SAVE = "ianlab.pip.lastlight.v02";
const ROUTES = {
  beacon:{label:"Beacon Point", need:"oil", button:"Light the lighthouse", line:"The rocks are invisible by dusk. Mara can light the lens with one fresh flask.", reward:"The Beacon", quote:"Mara: ‘That beam is for everyone still trying to find home.’", result:"A beam sweeps across the water. The station windows come on."},
  dock:{label:"Quay Kitchen", need:"flour", button:"Reopen the quay kitchen", line:"The ovens survived, but the pantry did not. Nell needs flour before the fishers come in.", reward:"The Quay Bell", quote:"Nell: ‘First loaf’s for the harbor. Second’s for whoever’s late.’", result:"A bell rings by the depot; paper flags mark the kitchen’s reopening."}
};
const SUPPLIES={
  oil:["Lamp oil","Fuel for the lens"],
  flour:["Flour sack","Enough for a warm batch"],
  tea:["Tin of tea","A little extra warmth"]
};
const $=(id)=>document.getElementById(id);
const idOk=(x)=>Object.hasOwn(ROUTES,x);
let saveError=false;
function restore(){
  try{
    const v=JSON.parse(localStorage.getItem(SAVE)||"null");
    if(!v || !Array.isArray(v.done)) return {done:[],last:null,gift:false};
    const done=[...new Set(v.done.filter(idOk))];
    return {done,last:done.includes(v.last)?v.last:(done.at(-1)??null),gift:v.gift===true};
  }catch{return {done:[],last:null,gift:false};}
}
let saved=restore();
let stage=saved.done.length===2?"final":saved.done.length?"return":"mail";
let route=saved.last, packed=[], feedback="", trip=null;
function commit(){
 try{localStorage.setItem(SAVE,JSON.stringify(saved));saveError=false;}
 catch{saveError=true;}
}
function option(id,label,sub,opts={}){
  return '<button id="'+id+'"'+(opts.primary?' class="primary"':'')+(opts.pressed!==undefined?' aria-pressed="'+opts.pressed+'"':'')+(opts.disabled?' disabled':'')+'><strong>'+label+'</strong>'+(sub?'<span class="sub">'+sub+'</span>':'')+'</button>';
}
function story(chapter,title,line){
  $("chapter").textContent=chapter;$("headline").textContent=title;$("dialogue").textContent=line;
  $("status").textContent=title;
}
function render(restoreFocus){
  const active=document.activeElement?.id;
  document.body.dataset.scene=stage;
  for(const r of Object.keys(ROUTES))document.body.dataset[r]=saved.done.includes(r)?"on":"off";
  document.body.dataset.finished=saved.done.length===2?"on":"off";
  $("weather").textContent=saved.done.length===2?"LANTERN SUPPER":saved.done.length?"THE HARBOR WAKES":"AFTER THE STORM";
  $("track").hidden=stage!=="rolling";
  $("cards").innerHTML=Object.entries(ROUTES).map(([key,r])=>'<span class="card '+(saved.done.includes(key)?"earned":"")+'">'+(saved.done.includes(key)?"✦ ":"◇ ")+r.reward+'</span>').join("");
  const r=ROUTES[route];
  const buttons=$("action");let markup="";
  if(stage==="mail"){
    story("01 / TWO LETTERS","Which stop gets help first?","One carriage, two calls for help. The first stop changes what comes alive on your desk.");
    markup='<div class="options">'+option("beacon","↗  Beacon Point","Light the channel for arriving boats")+option("dock","✤  Quay Kitchen","Bring the kitchen back before supper")+"</div>";
  }else if(stage==="load"){
    story("02 / PACK THE CAR","Pack for "+r.label,r.line);
    markup='<div class="options cargo">'+Object.entries(SUPPLIES).map(([k,[label,sub]])=>option(k,label,sub,{pressed:packed.includes(k)})).join("")+"</div>"+
      '<div class="bar"><p id="hint">'+(feedback||packed.length+" / 2 supplies loaded.")+'</p>'+option("depart","Depart →","",{primary:true,disabled:packed.length!==2})+"</div>";
  }else if(stage==="rolling"){
    story("03 / ON THE LINE","Rolling to "+r.label,"The loaded carriage is on its way. No inputs needed while Pip drives.");
    markup='<p class="kicker">✦ NEXT STOP · '+r.label.toUpperCase()+'</p>';
  }else if(stage==="unload"){
    story("04 / ARRIVAL",r.label,"Pip brakes at the platform. Unload when you’re ready.");
    markup=option("deliver",r.button,"Unload the carriage",{primary:true});
  }else if(stage==="return"){
    story("05 / FIRST POSTCARD",r.label+" is back",r.result+" "+(saved.gift?"Someone puts the kettle on.":""));
    markup='<div class="options">'+option("next","Read the second letter","The other stop is still waiting",{primary:true})+option("quote","Read the postcard","A note from "+r.label)+'</div><div class="bar"><p id="hint">'+(feedback||(saveError?"Storage is unavailable; keep this tab open.":""))+"</p></div>";
  }else{
    story("06 / CHAPTER COMPLETE","Lantern Supper","The lens is lit, the quay bell rings, and the harbor shares a table. Both postcards stay in your book."+(saveError?" Storage unavailable.":""));
    markup='<div class="options">'+option("beacon-note","The Beacon","Read Mara’s postcard")+option("dock-note","The Quay Bell","Read Nell’s postcard")+'</div><div class="bar"><p id="hint">'+(feedback||"Chapter one is complete. Leave Pip on your desk.")+"</p></div>";
  }
  buttons.innerHTML=markup;
  if(restoreFocus && active && $(active) && !$(active).disabled) $(active).focus({preventScroll:true});
}
function choose(key){
 if(saved.done.includes(key))return;
 route=key;packed=[];feedback="";stage="load";render();$("oil")?.focus({preventScroll:true});
}
function focusFirst(id){$(id)?.focus({preventScroll:true});}
function startTrip(){
 if(packed.length!==2)return;
 if(!packed.includes(ROUTES[route].need)){
    feedback="Missing "+SUPPLIES[ROUTES[route].need][0].toLowerCase()+". Swap one supply; nothing is lost.";
    render(true);return;
 }
 feedback="";stage="rolling";render();
 trip=setTimeout(()=>{stage="unload";trip=null;render();focusFirst("deliver");},4400);
}
$("action").addEventListener("click",(e)=>{
  const id=e.target.closest("button")?.id;
  if(!id)return;
  if(stage==="mail" && idOk(id)){choose(id);return;}
  if(stage==="load" && Object.hasOwn(SUPPLIES,id)){
    if(packed.includes(id)){packed=packed.filter(x=>x!==id);feedback="";}
    else if(packed.length<2){packed=[...packed,id];feedback="";}
    else feedback="Two slots are full. Remove one supply first.";
    render(true);return;
  }
  if(stage==="load" && id==="depart"){startTrip();return;}
  if(stage==="unload" && id==="deliver"){
    saved.done.push(route);saved.last=route;saved.gift=packed.includes("tea");commit();
    stage=saved.done.length===2?"final":"return";render();
    focusFirst(stage==="final"?"beacon-note":"next");return;
  }
  if(stage==="return" && id==="next"){choose(Object.keys(ROUTES).find(x=>!saved.done.includes(x)));return;}
  if(stage==="return" && id==="quote"){feedback=ROUTES[route].quote;render(true);return;}
  if(stage==="final" && id.endsWith("-note")){
    feedback=ROUTES[id.split("-")[0]].quote;render(true);
  }
});
$("desk").addEventListener("click",()=>{
 const checked=document.body.classList.toggle("desk");
 $("desk").setAttribute("aria-pressed",String(checked));
});
$("motion").addEventListener("click",()=>{
 const checked=document.body.classList.toggle("calm");
 $("motion").setAttribute("aria-pressed",String(checked));
});
$("reset").addEventListener("click",()=>{
 if(!window.confirm("Start a new playtest? This clears only The Last Light’s local postcards."))return;
 if(trip)clearTimeout(trip);
 trip=null;saved={done:[],last:null,gift:false};stage="mail";route=null;packed=[];feedback="";commit();render();focusFirst("beacon");
});
if(matchMedia("(prefers-reduced-motion: reduce)").matches){document.body.classList.add("calm");$("motion").setAttribute("aria-pressed","true");}
render();
