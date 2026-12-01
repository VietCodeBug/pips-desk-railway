import fs from 'node:fs/promises';
const base=new URL('../',import.meta.url);
const read=(p)=>fs.readFile(new URL(p,base),'utf8');
let html=await read('index.html');
const css=await read('style.css');
const js=await read('game.js');
html=html.replace('<link rel="stylesheet" href="style.css">',()=>'<style>\n'+css+'</style>');
html=html.replace('<script defer src="game.js"></script>','');
html=html.replace('</body>',()=>'<script>\n'+js+'</script>\n</body>');
for(const p of ['harbor','pip','nell','train']){
 const svg=await read('assets/'+p+'.svg');
 html=html.replace('<!-- @'+p+' -->',()=>svg.trim());
}
await fs.writeFile(process.argv[2]||new URL('The-Last-Light.html',base),html);
