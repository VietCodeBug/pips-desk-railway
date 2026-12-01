import {chromium} from 'playwright';
import assert from 'node:assert/strict';
import {pathToFileURL} from 'node:url';
import path from 'node:path';
const [file,out]=process.argv.slice(2);
const b=await chromium.launch({executablePath:process.env.CHROMIUM_EXECUTABLE||undefined,headless:true,args:['--no-sandbox','--disable-dev-shm-usage']});
const url=pathToFileURL(path.resolve(file)).href;
const errors=[];
async function check(mode){
 const small=mode==='help';
 const c=await b.newContext({viewport:{width:small?390:640,height:small?650:420}});
 const p=await c.newPage();p.on('pageerror',e=>errors.push(e.stack));
 const l=id=>p.locator('#'+id);
 const click=id=>l(id).click({timeout:6000});
 const at=(a)=>l('scene').evaluate((n,[x,y])=>{const q=new DOMPoint(x,y).matrixTransform(n.getScreenCTM());return [q.x,q.y]},a);
 async function drag(from,to){
  await p.mouse.move(...await at(from));await p.mouse.down();await p.mouse.move(...await at(to),{steps:8});await p.mouse.up();
 }
 await p.goto(url);
 if(!file.includes('coach-dev')){
  await p.waitForFunction(()=>document.querySelector('#pip-figure svg image')?.getAttribute('href')?.startsWith('data:image/png;'));
  await p.locator('#reel summary').click();
  await p.locator('[data-show="walk"]').click();
  const current=await p.locator('#reel-art svg').getAttribute('data-frame');
  await p.waitForFunction(f=>document.querySelector('#reel-art svg').dataset.frame!==f,current);
  await p.locator('#reel summary').click();
 }
 await click('coach-practice');await l('coach-guide').waitFor();
 assert.match(await l('coach-hint').textContent(),/drag me to a W seat/);
 assert.equal(await l('coach-count').textContent(),'0 / 3 seated');
 if(mode==='drag'){
  await drag([618,137],[559,94]);
  await drag([656,137],[608,94]);await drag([694,137],[683,94]);
  assert.match(await l('coach-title').textContent(),/siblings are apart/);
  assert.equal(await l('coach-count').textContent(),'3 / 3 seated');
  assert.equal(await l('coach-depart').isVisible(),false);
  if(out)await p.screenshot({path:path.join(out,'Coach-split.png')});
  await drag([683,94],[559,94]);
  assert.match(await l('coach-title').textContent(),/Lyn needs a window/);
  await drag([683,94],[732,94]);
 }else if(mode==='help'){
  await click('coach-help');
  await l('coach-options').waitFor();await click('coach-right');
 }else{
  for(const [r,s] of [[0,0],[1,2],[2,3]]){
   const rider=p.locator('[data-rider="'+r+'"]');await rider.focus();await p.keyboard.press('Enter');
   const seat=p.locator('[data-slot="'+s+'"]');await seat.focus();await p.keyboard.press('Enter');
  }
  assert.equal(await l('coach-depart').evaluate(n=>n===document.activeElement),true);
 }
 assert.equal(await l('coach-title').textContent(),'All aboard. Ready to leave.');
 assert.equal(await l('coach-depart').isVisible(),true);
 if(out&&mode==='drag')await p.screenshot({path:path.join(out,'Coach-depart.png')});
 await click('coach-depart');
 await p.waitForFunction(()=>document.body.dataset.phase==='follow');
 await p.waitForFunction(()=>document.body.dataset.phase==='done',null,{timeout:12500});
 assert.match(await l('body-text').textContent(),/does not affect the campaign/);
 assert.equal(await p.evaluate(()=>localStorage.getItem('ianlab.pip.willow-line.v05')),null);
 await click('coach-practice');await p.waitForFunction(()=>document.body.dataset.chapter==='1');
 await c.close();
}
try{
 await Promise.all(['drag','help','keyboard'].map(check));
 assert.deepEqual(errors,[]);
 console.log('PASS: actual mouse drags, split/full and wrong window recovery, compact helper, keyboard, clear departure, complete trip, practice save isolation.');
}finally{await b.close();}
