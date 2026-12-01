import {chromium} from 'playwright';
import assert from 'node:assert/strict';
import {pathToFileURL} from 'node:url';
import path from 'node:path';
const [file,out]=process.argv.slice(2);
const b=await chromium.launch({executablePath:process.env.CHROMIUM_EXECUTABLE||undefined,headless:true,args:['--no-sandbox','--disable-dev-shm-usage']});
const errors=[];
async function check(job,zoom,manual){
 const ctx=await b.newContext({viewport:{width:640,height:420}});
 const p=await ctx.newPage();p.on('pageerror',e=>errors.push(e.message));
 const click=id=>p.locator('#'+id).click({timeout:6500});
 const state=(name)=>p.waitForFunction(x=>document.body.dataset.phase===x,name,{timeout:12000});
 const at=(a)=>p.locator('#scene').evaluate((n,[x,y])=>{const q=new DOMPoint(x,y).matrixTransform(n.getScreenCTM());return [q.x,q.y]},a);
 await p.goto(pathToFileURL(path.resolve(file)).href);
 await p.evaluate(z=>{document.body.style.zoom=z},zoom);
 // Start a drag, simulate losing the window, and verify that keyboard remains usable.
 const [x,y]=await at([347,113]);
 await p.mouse.move(x,y);await p.mouse.down();await p.mouse.move(x-12,y-12);
 await p.evaluate(()=>window.dispatchEvent(new Event('blur')));await p.mouse.up();
 assert.match(await p.locator('#feedback').textContent(),/Drag cancelled/);
 await p.locator('#fit-'+job).focus();await p.keyboard.press('Enter');
 await state('switch');
 assert.match(await p.locator('#heading').textContent(),/Set the track/);
 if(job==='bakery'){
   await click('set-switch');await click('launch');
   assert.match(await p.locator('#feedback').textContent(),/Wrong line/);
 }
 await click('scene-action');assert.equal(await p.locator('#scene-action').textContent(),'Depart');
 await click('scene-action');await state('drive');
 if(manual){
  await p.waitForFunction(()=>document.body.dataset.approach==='near',null,{timeout:12000});
  await click('brake');
 }else{
  await click('brake');assert.match(await p.locator('#scene-hint').textContent(),/safe resume/i);
  await p.waitForFunction(()=>document.querySelector('#feedback').textContent.includes('Braked early'),null,{timeout:5000});
  await p.screenshot({path:path.join(out,'Brake-resumed.png')});
 }
 await state('work');
 assert.match(await p.locator('#scene-hint').textContent(),job==='repair'?/Pull/:/bun/);
 if(job==='repair')await click('scene-action');
 else{await click('serve-a');await click('serve-b');}
 await state('return');
 await click('scene-action');await state('done');
 assert.match(await p.locator('#heading').textContent(),/first job is done/i);
 await ctx.close();
 return (manual?'manual approach':'automatic early-brake recovery')+' · '+job+' · 640×420 at '+zoom+'× CSS scale';
}
try{
 const results=await Promise.all([check('repair',1,false),check('bakery',1.5,false),check('repair',1,true)]);
 assert.deepEqual(errors,[]);
 console.log(results.join('\n')+'\nPASS: both arms, narrow viewport and 150% CSS scale; early braking, manual approach, misrouting, drag loss, keyboard and completion.');
}finally{await b.close();}
