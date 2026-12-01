"""Index published hero scripts and their explicit skill identifiers (no game execution)."""
import argparse
import csv
import re
from collections import defaultdict
from pathlib import Path
from normalize_nxs import NxsChunk

class Identifiers(NxsChunk):
    def __init__(self,data):
        super().__init__(data)
        self.values=set()
    def string(self):
        start=self.offset+4
        super().string()
        if self.offset>start:
            value=bytes(self.data[start:self.offset-1])
            if re.fullmatch(rb'Hero[A-Za-z0-9_]+',value):
                self.values.add(value.decode('ascii'))

def names(f):
    chunk=Identifiers(f.read_bytes())
    chunk.normalize()
    return chunk.values

def build(root):
    scripts=root/'extracted/main/data/gamedata/scripts'
    assets=root/'port-assets/main/gamedata'
    cdn=root/'port-assets/additional/gamedata'
    cdn_portraits=sorted((cdn/'art/avatar').glob('*'))
    cdn_anims=sorted((cdn/'anim').glob('*'))
    abilities=defaultdict(set)
    for source in sorted(scripts.glob('Ability*.lua')):
        for name in names(source):
            abilities[name].add(source.name)
    with (root/'hero-logic-index.csv').open('w',encoding='utf-8-sig',newline='') as stream:
        writer=csv.writer(stream)
        writer.writerow(['hero_script','decompiled_or_listing','skill_identifiers_in_script','ability_scripts_sharing_these_ids','base_build_portraits','base_build_animation_directories','cdn_portraits','cdn_animation_directories','updated_script','partial_script'])
        for f in sorted(scripts.glob('Hero*.lua')):
            actor=f.stem
            prefix=actor+'_'
            skill_ids=sorted(n for n in names(f) if n.startswith(prefix) and re.fullmatch(r'.+_(?:atk\d*|ult\d*|pasv\d*|skill\d*|attack\d*)',n,re.I))
            extra=sorted({file for skill in skill_ids for file in abilities.get(skill,())})
            portraits=sorted(x for x in (assets/'art/avatar').glob(actor+'*') if x.stem==actor or x.stem.startswith(prefix))
            anims=sorted(x for x in (assets/'anim').glob(actor+'*') if x.is_dir() and (x.name==actor or x.name.startswith(prefix)))
            sub=Path('main/data/gamedata/scripts')/f.name
            path=root/'decompiled'/sub
            if not path.exists():
                opts=list((root/'decompiled/disassembly'/sub.parent).glob(f.stem+'.*'))
                path=opts[0] if opts else root/'extracted'/sub
            update=root/'decompiled-updates/gamedata/scripts'/f.name
            partial=root/'partial-logic'/sub
            writer.writerow([actor,path.relative_to(root).as_posix(),' | '.join(skill_ids),' | '.join(extra),
                             ' | '.join(x.relative_to(root).as_posix() for x in portraits),
                             ' | '.join(x.relative_to(root).as_posix() for x in anims),
                             ' | '.join(x.relative_to(root).as_posix() for x in cdn_portraits if x.stem==actor or x.stem.startswith(prefix)),
                             ' | '.join(x.relative_to(root).as_posix() for x in cdn_anims if x.is_dir() and (x.name==actor or x.name.startswith(prefix))),
                             update.relative_to(root).as_posix() if update.exists() else '',
                             partial.relative_to(root).as_posix() if partial.exists() else ''])
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('root',type=Path)
    build(parser.parse_args().root)
