"""Inline the atlas into the HTML. Runtime frames are selected using SVG viewBox."""
atlas=base64.b64encode((root/'Pip-Sheet.png').read_bytes()).decode()
section('const reelPoses={',"""$('reel-buttons').innerHTML=""",r"""
const reelPoses={
 idle:['Idle','A quiet blink and curious ears.'],
 wave:['Wave','Tap Pip in the yard.'],
 walk:['Walk','Four separately drawn footfalls.'],
 inspect:['Inspect','Pip reaches to check the coupling.'],
 board:['Climb','Pip steps up into the cab.'],
 ride:['Ride','Pip looks out as the train rolls.'],
 brace:['Brake','Pip pulls back on the brake.'],
 pull:['Pull','Pip leans into clearing the branch.'],
 win:['Celebrate','Pip raises a paw in celebration.']
};
const png='data:image/png;base64,__ATLAS__';
const atlas=__META__;
const aliases={inspect:'pull',win:'wave'};
const noLoop=new Set(['board','inspect','wave','win','brace']);
function clonePip(){
 const node=document.createElementNS(svg.namespaceURI,'svg');
 const img=document.createElementNS(svg.namespaceURI,'image');
 node.setAttribute('data-actor','pip');
 node.setAttribute('aria-hidden','true');
 node.setAttribute('viewBox','0 0 96 96');
 img.setAttribute('width',atlas.width);img.setAttribute('height',atlas.height);
 img.setAttribute('href',png);
 node.append(img);return node;
}
function poseFrame(node,p,dt){
 if(node.dataset.pose!==p){node.dataset.pose=p;node._age=0;}
 node._age+=dt*1000;
 const clip=atlas.clips[aliases[p]||p], timing=clip.timingsMs;
 const total=timing.reduce((a,b)=>a+b,0);
 const preview=node===reelPip;
 let t=isCalm()?0:preview&&noLoop.has(p)?Math.min((node._age%(total+560)),total-1):noLoop.has(p)?Math.min(node._age,total-1):node._age%total;
 let frame=0;
 while(frame<timing.length-1&&t>=timing[frame])t-=timing[frame++];
 const key=clip.row+':'+frame;
 if(node.dataset.frame!==key){
   node.dataset.frame=key;
   node.setAttribute('viewBox',frame*atlas.tile+' '+clip.row*atlas.tile+' '+atlas.tile+' '+atlas.tile);
 }
}
const gamePip=clonePip();
gamePip.setAttribute('x','-30');gamePip.setAttribute('y','-40');
gamePip.setAttribute('width','60');gamePip.setAttribute('height','60');
$('pip-figure').append(gamePip);
const reelPip=clonePip();reelPip.setAttribute('width','108');reelPip.setAttribute('height','108');$('reel-art').append(reelPip);
let reelPose='idle';
function setReel(p){
 if(!Object.hasOwn(reelPoses,p))return;
 reelPose=p;
 reelPip._age=0;
 // isCalm is declared later in the bootstrap.
 $('motion-caption').textContent=reelPoses[p][1];
 $('reel-buttons').querySelectorAll('button').forEach(x=>x.setAttribute('aria-pressed',String(x.dataset.show===p)));
}
""".replace('__ATLAS__',atlas).replace('__META__',(root/'Pip-Sheet.json').read_text().strip()))
change(" const signature=[phase,x,feet,size,mode].join(':');", """ poseFrame(gamePip,mode,dt);
 if($('reel').open)poseFrame(reelPip,reelPose,dt);
 const signature=[phase,x,feet,size,mode].join(':');""")
change(" if(gamePip.getAttribute('data-pose')!==mode)gamePip.setAttribute('data-pose',mode);","")
change('Pip’s animation reel','Pip’s spritesheet preview')
