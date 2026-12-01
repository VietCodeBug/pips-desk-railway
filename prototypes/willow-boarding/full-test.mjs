import { chromium } from 'playwright';
import assert from 'node:assert/strict';
import path from 'node:path';
import { pathToFileURL } from 'node:url';
const [html,out]=process.argv.slice(2);
const browser=await chromium.launch({executablePath:process.env.CHROMIUM_EXECUTABLE||undefined,headless:true,args:['--no-sandbox','--disable-dev-shm-usage']});
const url=pathToFileURL(path.resolve(html)).href;
const errors=[];
async function route(first){
 const ctx=await browser.newContext({viewport:{width:1280,height:800}});
 const p=await ctx.newPage();p.on('pageerror',e=>errors.push(e.stack));
 const click=id=>p.locator('#'+id).click({timeout:6000});
 const title=()=>p.locator('#heading').textContent();
 const phase=s=>p.waitForFunction(v=>document.body.dataset.phase===v,s,{timeout:18000});
 const feedback=()=>p.locator('#feedback').textContent();
 const world=([x,y])=>p.locator('#scene').evaluate((n,[x,y])=>{const o=new DOMPoint(x,y).matrixTransform(n.getScreenCTM());return [o.x,o.y];},[x,y]);
 async function drag(from,to){
  await p.mouse.move(...await world(from));await p.mouse.down();await p.mouse.move(...await world(to),{steps:12});await p.mouse.up();
 }
 async function finish(alreadyDeparted=false){
  if(!alreadyDeparted)await click('follow');await phase('follow');await phase('done');
 }
 async function ride(target){
  await phase('switch');await click('launch');assert.match(await feedback(),/first/);
  await click('set-switch');if(target==='down')await click('set-switch');
  await click('launch');await phase('drive');await phase('work');
 }
 await p.goto(url);await phase('couple');assert.equal(await p.locator('body').getAttribute('data-chapter'),'1');
 if(first==='repair'){
  await drag([347,115],[154,111]);
  await ride('up');await drag([688,104],[735,56]);await phase('return');
  assert.equal(await p.locator('#open-sign').evaluate(n=>getComputedStyle(n).display),'inline');
 }else{
  await drag([454,109],[153,110]);await ride('down');
  await drag([619,140],[686,142]);await drag([644,140],[714,141]);await phase('return');
 }
 await finish();await click('next-chapter');await phase('couple');assert.equal(await p.locator('body').getAttribute('data-chapter'),'2');
 assert.equal(await p.locator('#yard-repair').getAttribute('data-cart'),'coach');
 await drag([347,115],[154,111]);await ride('down');
 assert.match(await title(),/Room for three/);
 await drag([618,137],[559,94]);await drag([656,137],[608,94]);await drag([694,137],[683,94]);
 assert.match(await p.locator('#coach-title').textContent(),/siblings are apart/);
 assert.equal(await p.locator('#coach-depart').isVisible(),false);
 if(first==='repair')await drag([608,94],[732,94]);
 else{
  await drag([559,94],[732,94]);
  await drag([683,94],[559,94]);
 }
 await p.screenshot({path:path.join(out,first+'-coach.png')});
 await click('coach-depart');await finish(true);await click('next-chapter');await phase('couple');
 assert.equal(await p.locator('body').getAttribute('data-chapter'),'3');
 assert.match(await p.locator('#body-text').textContent(),first==='repair'?/available tonight/:/still blocked/);
 await drag([347,115],[154,111]);await ride(first==='repair'?'up':'down');
 assert.match(await title(),/Clear all three points/);
 await click('dispatch');assert.match(await feedback(),/Hold at red/);
 assert.match(await p.locator('#body-text').textContent(),first==='repair'?/goods siding/:/platform road/);
 if(first==='repair'){await click('point-1');await click('point-2');}else await click('point-0');
 assert.match(await feedback(),/Green signal/);
 await p.screenshot({path:path.join(out,first+'-signal.png')});
 await click('dispatch');await phase('return');
 await finish();assert.match(await title(),/Lantern Night/);
 assert.equal(await p.locator('.token.got').count(),3);
 await p.screenshot({path:path.join(out,first+'-final.png')});
 await p.reload();await phase('done');assert.match(await title(),/Lantern Night/);
 await click('view');assert.equal(Math.round((await p.locator('.scene-wrap').boundingBox()).width),400);
 await click('view');await p.setViewportSize({width:390,height:844});
 assert.equal(await p.evaluate(()=>document.documentElement.scrollWidth),390);
 await p.locator('#reel summary').click();await p.locator('[data-show="win"]').click();
 await p.waitForFunction(()=>document.querySelector('#reel-art svg')?.dataset.pose==='win');
 p.once('dialog',d=>d.accept());await click('campaign-replay');await phase('couple');assert.equal(await p.locator('.token.got').count(),0);
 await ctx.close();
 return first+' route: complete, rejected incorrect seating and routing, preserved distinct consequences, reload and confirmed reset passed.';
}
try{
 const results=await Promise.all([route('repair'),route('bakery')]);
 assert.deepEqual(errors,[]);
 console.log(results.join('\n'));
 console.log('Both full three-chapter campaigns passed in Chromium. No page errors.');
} finally {await browser.close();}
