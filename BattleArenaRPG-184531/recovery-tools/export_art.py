"""Export published NxP archives and nXi textures. Usage: python export_art.py input_dir output_dir"""
import argparse
import csv
from io import BytesIO
from pathlib import Path, PurePosixPath
import re
import struct
import zlib
from PIL import Image

PNG = b'\x89PNG\r\n\x1a\n'
JPEG = b'\xff\xd8\xff'
ARCHIVES = {'.nxa', '.bgp', '.nxp'}
COPY = {'.atlas', '.layout', '.xml', '.jpg', '.jpeg', '.png', '.bin'}
def entries(data):
    if data[:8] != b'NxP\x08\x00\x01\x01\x00':
        raise ValueError('Unknown NxP header')
    pos = 8
    while pos < len(data):
        marker, name_len, start, size, flags = struct.unpack_from('<BBIII', data, pos)
        end = start + size
        if marker != 14 or start != pos+14+name_len or end > len(data) or flags not in (0,1,6,7):
            raise ValueError(f'Invalid entry at {pos}')
        name = data[pos+14:start].decode('utf-8')
        path = PurePosixPath(name)
        if path.is_absolute() or '..' in path.parts or any(c in name for c in '\\:*?"<>|'):
            raise ValueError(f'Invalid entry name {name!r}')
        item = data[start:end]
        if flags & 6:
            length = struct.unpack_from('<I', item)[0]
            item = zlib.decompress(item[4:])
            if len(item) != length:
                raise ValueError(f'Incorrect decompressed length for {name}')
        yield path, item
        pos = end
    if pos != len(data):
        raise ValueError('Truncated archive')
def texture(data):
    if data.startswith((PNG, JPEG)):
        with Image.open(BytesIO(data)) as im:
            im.verify()
            return ('.png' if data.startswith(PNG) else '.jpg'),data
    if not data.startswith(b'nXi\0') or data[12:14] != b'\x03\x03':
        raise ValueError('Unknown nXi encoding')
    w,h = struct.unpack_from('<II',data,4)
    payload,jpeg_length = struct.unpack_from('<II',data,22)
    if payload!=len(data)-26 or data[30:33]!=JPEG or data[30+jpeg_length:38+jpeg_length]!=PNG:
        raise ValueError('Invalid nXi JPEG/alpha boundaries')
    with Image.open(BytesIO(data[30:30+jpeg_length])) as color, Image.open(BytesIO(data[30+jpeg_length:])) as alpha:
        if color.size!=(w,h) or alpha.size!=color.size or alpha.mode!='L':
            raise ValueError('Incompatible color and alpha planes')
        rgba = color.convert('RGB')
        rgba.putalpha(alpha)
        output = BytesIO()
        rgba.save(output,'PNG',compress_level=2)
        return '.png',output.getvalue()
def write_file(base, path, content, kind, source, log):
    p = base/path
    p.parent.mkdir(parents=True,exist_ok=True)
    p.write_bytes(content)
    log.writerow([source,path.as_posix(),kind,len(content)])
def export(source,dest):
    dest.mkdir(parents=True,exist_ok=True)
    errors=[]
    with (dest/'asset-index.csv').open('w',encoding='utf-8-sig',newline='') as out:
        log=csv.writer(out);log.writerow(['source','file','kind','bytes'])
        for f in sorted(source.rglob('*')):
            ext=f.suffix.lower()
            if not f.is_file() or ext not in COPY|ARCHIVES|{'.nxi'}:
                continue
            rel=f.relative_to(source)
            try:
                data=f.read_bytes()
                items=dict(entries(data)) if ext in ARCHIVES else {rel:data}
                base=rel.with_suffix('') if ext in ARCHIVES else Path()
                aliases={}
                for name,item in items.items():
                    if name.suffix.lower()!='.nxi':
                        continue
                    suffix,image=texture(item)
                    destname=name.with_suffix(suffix)
                    write_file(dest,base/destname,image,'texture',str(rel),log)
                    aliases[name.as_posix()]=destname.as_posix()
                    aliases[name.with_suffix('.png').as_posix()]=destname.as_posix()
                for name,item in items.items():
                    if name.suffix.lower()=='.nxi':
                        continue
                    if name.suffix.lower()=='.atlas' and aliases:
                        # Only standalone page-name lines match; sprite names and coordinates are unchanged.
                        item=re.sub(rb'(?m)^([^\r\n]+)(?=\r?$)',lambda m: aliases.get(m[1].decode(),m[1].decode()).encode(),item)
                    if name.suffix=='' and item.startswith(b'\x1bnxs'):
                        name=name.with_suffix('.lua')
                    write_file(dest,base/name,item,name.suffix.lstrip('.'),str(rel),log)
            except (OSError,ValueError,zlib.error,struct.error) as e:
                errors.append((rel.as_posix(),str(e)))
    if errors:
        for error in errors[:20]: print('ERROR',*error)
        raise RuntimeError(f'{len(errors)} files failed')
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input_dir',type=Path)
    parser.add_argument('output_dir',type=Path)
    args=parser.parse_args()
    export(args.input_dir,args.output_dir)
