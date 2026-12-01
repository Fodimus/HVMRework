"""Extract named UI sprite rectangles from the published images.lua mapping (without executing it)."""
from pathlib import Path
import csv
import re
import sys
from functools import lru_cache
from PIL import Image

def extract(root):
    assets = root/'port-assets/main/images'
    mapping = (root/'extracted/main/data/images/images.lua').read_text(encoding='utf-8')
    out = root/'port-assets/ui-sprites'
    out.mkdir(exist_ok=True)
    # Each texture definition optionally includes a relative path as its first field.
    textures = {key: sub or key for key,sub in re.findall(r"^  (\w+) = \{(?:'([^']+)',)?[^\n]+\},$",mapping,re.M)}
    entries = re.findall(r'^  (\w+)=\{textures\.(\w+),rect=\{([^}]+)\}(.*)$',mapping,re.M)
    @lru_cache(maxsize=32)
    def atlas(key):
        prefix = assets/textures[key]
        for scale, stem in ((1,prefix.name),(2,prefix.name+'_x2')):
            for suffix in ('.png','.jpg'):
                path=prefix.parent/(stem+suffix)
                if path.is_file():
                    with Image.open(path) as im:
                        return path,scale,im.copy()
        return None
    with (out/'sprite-index.csv').open('w',encoding='utf-8-sig',newline='') as f:
        log=csv.writer(f)
        log.writerow(['sprite','source','atlas_scale','rect_logical_xywh','source_properties','status'])
        for name,key,rect,fields in entries:
            tex=atlas(key)
            if not tex:
                log.writerow([name,textures[key],'',rect,fields,'missing atlas'])
                continue
            path,scale,img=tex
            x,y,w,h=(int(v)*scale for v in rect.split(','))
            box=(x,y,x+w,y+h)
            status='exported'
            if x<0 or y<0 or box[2]>img.width or box[3]>img.height:
                status='outside texture bounds'
            else:
                img.crop(box).save(out/(name+'.png'),compress_level=3)
            log.writerow([name,path.relative_to(assets).as_posix(),scale,rect,fields,status])
if __name__=='__main__':
    extract(Path(sys.argv[1]))
