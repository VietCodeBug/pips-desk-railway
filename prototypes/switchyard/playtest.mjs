import { chromium } from 'playwright';
import assert from 'node:assert/strict';
import path from 'node:path';
import {pathToFileURL} from 'node:url';
const [html,out]=process.argv.slice(2);
const browser=await chromium.launch({executablePath:process.env.CHROMIUM_EXECUTABLE||undefined,headless:true,args:['--no-sandbox','--disable-dev-shm-usage']});
const url=pathToFileURL(path.resolve(html)).href;
const errors=[];
try{
 const ctx=await browser.newContext({viewport:{width:1280,height:800}});
 const p=await ctx.newPage(); p.on('pageerror',e=>errors.push(e.message));
 await p.goto(url);
 const phase=(s)=>p.waitForFunction(x=>document.body.dataset.phase===x,s,{timeout:15000});
 const click=(id)=>p.locator('#'+id).click();
 async function world(x,y){
  return p.locator('#scene').evaluate((n,[x,y])=>{const p=new DOMPoint(x,y).matrixTransform(n.getScreenCTM());return [p.x,p.y]},[x,y]);
 }
 async function drag(x,y,u,v){
  const from=await world(x,y), to=await world(u,v);
  await p.mouse.move(...from);await p.mouse.down();await p.mouse.move(...to,{steps:16});await p.mouse.up();
 }
 async function worldClick(x,y){await p.mouse.click(...await world(x,y));}
 await phase('couple');
 await p.screenshot({path:path.join(out,'Switchyard-Dock.png')});
 await drag(347,115,65,67);await phase('couple');
 assert.match(await p.locator('#feedback').textContent(),/dotted coupling bay/);
 await drag(347,115,154,111);await phase('switch');
 await click('launch');assert.match(await p.locator('#feedback').textContent(),/first/);
 await worldClick(547,104);await click('launch');await phase('drive');
 await click('brake');await p.waitForTimeout(460);await phase('drive');await click('brake');
 await p.waitForFunction(()=>+document.getElementById('trainset').getAttribute('transform').match(/translate\(([^ ]+)/)[1]>553,null,{timeout:12000});
 await click('brake');await phase('work');
 await drag(687,104,691,97);await phase('work');
 assert.match(await p.locator('#feedback').textContent(),/further clear/);
 await drag(687,104,734,57);await phase('return');
 assert.match(await p.locator('#shortcut').textContent(),/◆/);
 await click('follow');await phase('follow');
 assert.equal(await p.locator('#branch').evaluate(n=>getComputedStyle(n).display),'none');
 assert.notEqual(await p.locator('#open-sign').evaluate(n=>getComputedStyle(n).display),'none');
 await phase('done');await click('again');await phase('couple');
 await drag(454,109,153,110);await phase('switch');
 await worldClick(547,105);await click('launch');assert.match(await p.locator('#feedback').textContent(),/Wrong line/);
 await worldClick(546,107);await click('launch');await phase('drive');await phase('work');
 await p.screenshot({path:path.join(out,'Switchyard-Serve.png')});
 await drag(619,140,568,159);assert.match(await p.locator('#feedback').textContent(),/next to a customer/);
 await drag(619,140,686,142);await phase('work');await drag(644,140,714,141);await phase('return');
 assert.equal(await p.locator('.token.got').count(),2);
 assert.notEqual(await p.locator('#guest-table').evaluate(n=>getComputedStyle(n).display),'none');
 await click('follow');await phase('follow');await phase('done');
 await p.reload();await phase('couple');assert.equal(await p.locator('.token.got').count(),2);
 await click('view');assert.equal(Math.round((await p.locator('.scene-wrap').boundingBox()).width),400);
 await p.screenshot({path:path.join(out,'Switchyard-400.png')});
 await click('motion');assert.equal(await p.locator('#motion').getAttribute('aria-pressed'),'true');
 await p.setViewportSize({width:390,height:844});await click('view');
 assert.equal(await p.evaluate(()=>document.documentElement.scrollWidth),390);
 await p.locator('#fit-repair').focus();await p.keyboard.press('Enter');await phase('switch');
 assert.deepEqual(errors,[]);
 console.log('PASS 17 groups: offline startup, invalid and valid physical coupling, unset and wrong routing interlocks, SVG lever, early brake and manual arrival stop, invalid/valid branch pull, two valid deliveries and invalid drop, route-specific outcomes, follow-up trips, persistence, 400 px mode, calm mode, mobile width, keyboard and no runtime exceptions.');
}finally{await browser.close();}
