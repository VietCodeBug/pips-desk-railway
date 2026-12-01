"""Pack drawn animation panels into a regular transparent atlas, without redrawing."""
import json, sys
from pathlib import Path
from PIL import Image
root=Path(__file__).resolve().parent
atlas=Image.new('RGBA',(4*96,7*96))
if len(sys.argv)!=3: raise SystemExit('Usage: pack_atlas.py FIRST_SHEET SECOND_SHEET')
metadata={"width":384,"height":672,"tile":96,"origin":[48,88],"clips":{}}
labels=['idle','walk','pull','wave','board','ride','brace']
timings=[[1680,105,290,540],[115,100,115,100],[100,130,190,110],[120,150,210,180],[145,175,170,250],[680,270,480,110],[110,170,160,180]]
row=0
for source, nrows in zip(sys.argv[1:],[4,3]):
 art=Image.open(source).convert('RGBA')
 W,H=art.size
 for r in range(nrows):
  for c in range(4):
   cell=art.crop((round(c*W/4),round(r*H/nrows),round((c+1)*W/4),round((r+1)*H/nrows)))
   alpha=cell.getchannel('A').point(lambda a:0 if a<40 else min(255,int(a*1.03)))
   cell.putalpha(alpha)
   box=alpha.point(lambda a:255 if a>=130 else 0).getbbox()
   assert box and box[2]-box[0]>100 and box[3]-box[1]>100,(row,c,box)
   panel=cell.crop(box)
   scale=79/max(W/4*.87,H/nrows*.87)
   if row==4: scale=min(scale,82/panel.height)
   vis=panel.resize((round(panel.width*scale),round(panel.height*scale)),Image.Resampling.LANCZOS)
   assert vis.width<=94 and vis.height<=85,(row,c,vis.size)
   dx=(96-vis.width)//2
   dy=88-vis.height
   atlas.paste(vis,(c*96+dx,row*96+dy))
  metadata['clips'][labels[row]]={'row':row,'timingsMs':timings[row]}
  row+=1
atlas.save(root/'Pip-Sheet.png',optimize=True)
(root/'Pip-Sheet.json').write_text(json.dumps(metadata,indent=2)+'\n')
