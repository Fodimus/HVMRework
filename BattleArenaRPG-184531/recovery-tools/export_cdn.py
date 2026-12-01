"""Export verified public CDN objects to the most useful local format for each asset."""
import argparse
import csv
from hashlib import md5
from io import BytesIO
import json
from pathlib import Path, PurePosixPath
import re
import struct
import zlib
from concurrent.futures import ThreadPoolExecutor
from threading import Lock
from PIL import Image
from export_art import entries, texture, PNG, JPEG

def check_name(value):
    p=PurePosixPath(value)
    if p.is_absolute() or '..' in p.parts or any(c in value for c in '"<>:*?|\\') or not p.name:
        raise ValueError(f'Invalid resource name {value!r}')
    return Path(*p.parts)

def classify(d):
    if d.startswith(b'NxP'):return 'archive'
    if d.startswith((b'nXi\0',PNG,JPEG)):return 'texture'
    if d.startswith(b'RIFF') and d[8:12]==b'WEBP':return 'webp'
    if d.startswith(b'RIFF') and d[8:12]==b'WAVE':return 'wav'
    if d.startswith(b'OggS'):return 'ogg'
    if d.startswith(b'\x1bnxs'):return 'nxs'
    v=d[:64].lstrip(b'\xef\xbb\xbf \r\n\t')
    if v.startswith(b'<'):return 'xml'
    if v.startswith((b'[',b'{')):return 'json'
    return 'binary'

def export(root, path_index, jobs):
    source=root/'additional-content'
    dest=root/'port-assets/additional'
    dest.mkdir(parents=True,exist_ok=True)
    with path_index.open(encoding='utf-8-sig',newline='') as fp:
        names={row['path_hash']:row['logical_path'] for row in csv.DictReader(fp) if row['logical_path']}
    catalog={}
    for manifest in ('remote-catalog.json','manifest.json'):
        for row in json.loads((source/manifest).read_bytes()):
            catalog[row['id']]=row
    written=set()
    lock=Lock()
    def save(rel, data, key):
        with lock:
            case=rel.as_posix().casefold()
            if case in written:
                rel=rel.with_name(rel.stem+'-'+key+rel.suffix)
                case=rel.as_posix().casefold()
                if case in written:raise ValueError('Duplicate output '+str(rel))
            written.add(case)
        target=dest/rel
        target.parent.mkdir(parents=True,exist_ok=True)
        target.write_bytes(data)
        return rel.as_posix()
    def convert(row):
        key=row['id']
        label=names.get(key) or row.get('assetPath') or ''
        if label and md5(label.encode()).hexdigest()!=key:
            label=''
        rel=check_name(label) if label else Path('_by-hash')/key
        f=source/check_name(row['object'])
        if not f.exists():return [(key,label,'','','not downloaded')]
        data=f.read_bytes()
        if len(data)!=row['bytes'] or md5(data).hexdigest()!=row['md5']:
            raise ValueError('Integrity mismatch '+key)
        kind=classify(data)
        records=[]
        try:
            if kind=='archive':
                items=dict(entries(data))
                folder=rel.with_suffix('')
                aliases={}
                for name,item in items.items():
                    if name.suffix.lower()!='.nxi':continue
                    ext,pixels=texture(item)
                    newname=name.with_suffix(ext)
                    aliases[name.as_posix()]=newname.as_posix()
                    aliases[name.with_suffix('.png').as_posix()]=newname.as_posix()
                    out=save(folder/newname,pixels,key)
                    records.append((key,label,out,'texture','exported'))
                for name,item in items.items():
                    if name.suffix.lower()=='.nxi':continue
                    if name.suffix.lower()=='.atlas':
                        item=re.sub(rb'(?m)^([^\r\n]+)(?=\r?$)',lambda m:aliases.get(m[1].decode(),m[1].decode()).encode(),item)
                    out=save(folder/name,item,key)
                    records.append((key,label,out,name.suffix.lstrip('.') or classify(item),'exported'))
            elif kind=='texture':
                ext,pixels=texture(data)
                records.append((key,label,save(rel.with_suffix(ext),pixels,key),'texture','exported'))
            elif kind in ('webp','wav','ogg','xml','json'):
                suffix=rel.suffix if kind=='xml' and rel.suffix in ('.layout','.xml') else '.'+kind
                records.append((key,label,save(rel.with_suffix(suffix),data,key),kind,'exported'))
            else:
                records.append((key,label,'',kind,'see raw object'))
        except (ValueError,OSError,struct.error,zlib.error) as e:
            records.append((key,label,'',kind,'see raw object: '+str(e)))
        return records
    dest_index=dest/'asset-index.csv'
    partial_index=dest/'asset-index.csv.partial'
    with partial_index.open('w',encoding='utf-8-sig',newline='') as fp,ThreadPoolExecutor(max_workers=jobs) as pool:
        log=csv.writer(fp)
        log.writerow(['path_hash','logical_path','exported_file','kind','status'])
        for i,records in enumerate(pool.map(convert,catalog.values()),1):
            log.writerows(records)
            if i%1000==0:
                fp.flush()
                print(f'{i}/{len(catalog)} objects processed',flush=True)
    partial_index.replace(dest_index)
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('root',type=Path)
    parser.add_argument('path_index',type=Path)
    parser.add_argument('--jobs',type=int,default=4)
    a=parser.parse_args()
    export(a.root,a.path_index,a.jobs)
