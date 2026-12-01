"""Bake original battle figures from the recovered archive into transparent Unity texture sheets.

Requires Python 3.9+, numpy and Pillow. Example, from the Unity project:
  python Tools/import_battle_figures.py --chapter 1 --difficulty 1 --output ../FigureStaging
  python Tools/import_battle_figures.py --units 1 2 45 168 --output ../FigureStaging
  python Tools/import_battle_figures.py --all --output ../FigureStaging --jobs 5

The destination receives Clips.json and two 1024×512 PNGs per unit. With --reuse, complete
existing sheets in the supplied directory are validated and copied. Outputs can be staged
outside Assets, then copied into Resources/BattleArena/Presentation/Actors together.
"""
import argparse
from concurrent.futures import ProcessPoolExecutor, as_completed
from functools import partial
import hashlib
import json
import os
from pathlib import Path
import shutil
import tempfile

import numpy as np
from PIL import Image

from battle_figure_rig import Rig


PROJECT = Path(__file__).resolve().parents[1]
DEFAULT_ARCHIVE = PROJECT.parent / 'BattleArenaRPG-184531'
STARTING_PARTY = (1, 2, 45)
FRAMES = 8
CELL = 256
FRAME_PIXELS = CELL - 2
# These summoned objects declare an "atk" action in their skill, but their
# published rigs contain only idle and life-cycle clips. Keep combat data intact.
IDLE_ONLY_SUMMONS = {1532, 1534, 1535, 1536, 1537, 1539}


def sample(texture, uv):
    height, width = texture.shape[:2]
    position = np.clip(uv, 0, 1) * [width-1, height-1]
    base = position.astype(int)
    x, y = base.T
    next_x = np.minimum(x+1, width-1)
    next_y = np.minimum(y+1, height-1)
    dx, dy = (position-base).T
    return (texture[y,x] * ((1-dx)*(1-dy))[:,None] +
            texture[next_y,x] * ((1-dx)*dy)[:,None] +
            texture[y,next_x] * (dx*(1-dy))[:,None] +
            texture[next_y,next_x] * (dx*dy)[:,None])


def draw_triangles(draw, points, lower, upper):
    layer = np.zeros((upper[1]-lower[1], upper[0]-lower[0], 4), np.float32)
    for indices in draw.triangles:
        triangle = points[indices]
        low = np.maximum(np.floor(triangle.min(axis=0)).astype(int), lower)
        high = np.minimum(np.ceil(triangle.max(axis=0)).astype(int), upper)
        edges = (triangle[1:] - triangle[0]).T
        if np.any(high <= low) or abs(np.linalg.det(edges)) < .00001:
            continue
        yy, xx = np.mgrid[low[1]:high[1], low[0]:high[0]]
        relative = np.stack((xx+.5-triangle[0,0], yy+.5-triangle[0,1]), axis=-1)
        barycentric = relative @ np.linalg.inv(edges).T
        inside = (barycentric[:,:,0] >= -.00001) & (barycentric[:,:,1] >= -.00001) & (
            barycentric.sum(axis=2) <= 1.00001)
        if inside.any():
            uv = draw.uvs[indices]
            mapped = barycentric[inside] @ (uv[1:] - uv[0]) + uv[0]
            colors = sample(draw.pixels, mapped) * (draw.color / 255)
            layer[yy[inside]-lower[1], xx[inside]-lower[0]] = colors
    return layer


def render(draws, scale, minimum, maximum):
    width, height = np.ceil((maximum-minimum)*scale).astype(int)
    if not 0 < width < 4096 or not 0 < height < 4096:
        raise ValueError(f'Invalid raster dimensions {width}×{height}')
    canvas = np.zeros((height,width,4), np.float32)
    for draw in draws:
        vertices = (draw.vertices-minimum)*scale
        lower = np.maximum(np.floor(vertices.min(axis=0)).astype(int), 0)
        upper = np.minimum(np.ceil(vertices.max(axis=0)).astype(int), [width,height])
        if np.any(upper <= lower):
            continue
        # One layer per attachment prevents dark seams where two of its triangles touch.
        layer = draw_triangles(draw, vertices, lower, upper)
        tile = canvas[lower[1]:upper[1], lower[0]:upper[0]]
        alpha = layer[:,:,3,None]
        tile[:,:,:3] = layer[:,:,:3]*alpha + tile[:,:,:3]*(1-alpha)
        tile[:,:,3:] = alpha + tile[:,:,3:]*(1-alpha)
    canvas[:,:,:3] /= np.maximum(1e-8, canvas[:,:,3,None])
    return Image.fromarray(np.uint8(np.clip(canvas*255+.5, 0, 255)))


def visible_bounds(draws, *, allow_faint=False):
    vertices = np.concatenate([draw.vertices for draw in draws])
    low = np.floor(vertices.min(axis=0)) - 2
    high = np.ceil(vertices.max(axis=0)) + 2
    scale = min(.18, 1000 / max(high-low))
    preview = render(draws, scale, low, high)
    bounds = preview.getchannel('A').point(lambda a: 255 if a > 12 else 0).getbbox()
    if bounds is None and allow_faint:
        bounds = preview.getchannel('A').getbbox()
        if bounds is None:
            return None
    if not bounds:
        raise ValueError('Animation frame contains no visible pixels')
    return low + np.array(bounds[:2])/scale, low + np.array(bounds[2:])/scale


def validate_sheet(file):
    with Image.open(file) as sheet:
        if sheet.mode != 'RGBA' or sheet.size != (4*CELL, 2*CELL):
            raise ValueError(f'Invalid sheet {file}')
        for i in range(FRAMES):
            x, y = i%4*CELL, i//4*CELL
            frame = sheet.crop((x, y, x+CELL, y+CELL))
            if not frame.getchannel('A').getbbox() or frame.getchannel('A').getextrema()[0] != 0:
                raise ValueError(f'Invalid frame {i} of {file}')


def bake(unit, archive, output, idle_key='idle', stem=None):
    unit_id, rig_name, attack_key = unit
    stem = str(unit_id) if stem is None else stem
    rig = Rig(archive, rig_name, {idle_key, attack_key})
    if unit_id in IDLE_ONLY_SUMMONS and idle_key in rig.clips and attack_key not in rig.clips:
        attack_key = idle_key
        rig.unsupported.add('no authored attack clip; showing idle')
    if idle_key not in rig.clips or attack_key not in rig.clips:
        raise ValueError(f'{rig_name} has no {idle_key!r} or {attack_key!r} clip')
    poses = {}
    bounds = []
    for key in dict.fromkeys((idle_key, attack_key)):
        duration = rig.clips[key][0]
        if duration <= 0:
            raise ValueError(f'{rig_name} has a zero-length {key} clip')
        poses[key] = [rig.pose(key, duration*i/FRAMES) for i in range(FRAMES)]
        bounds.extend(visible_bounds(pose) for pose in poses[key])
    idle_min, idle_max = bounds[0]
    foot = np.array([(idle_min[0]+idle_max[0])/2, idle_max[1]])
    low = np.min([pair[0] for pair in bounds], axis=0)
    high = np.max([pair[1] for pair in bounds], axis=0)
    center = (high + low)/2
    side = max(high-low) + 18
    minimum, maximum = center - side/2, center + side/2
    scale = FRAME_PIXELS / side
    for key, suffix in ((idle_key,'idle'), (attack_key,'atk')):
        if key == idle_key and suffix == 'atk':
            shutil.copyfile(output/f'{stem}_idle.png', output/f'{stem}_atk.png')
            continue
        sheet = Image.new('RGBA', (4*CELL, 2*CELL))
        for i, pose in enumerate(poses[key]):
            frame = render(pose, scale, minimum, maximum).crop((0,0,FRAME_PIXELS,FRAME_PIXELS))
            sheet.paste(frame, (i%4*CELL+1, i//4*CELL+1))
        path = output / f'{stem}_{suffix}.png'
        sheet.save(path, optimize=True)
        validate_sheet(path)
    pivot = ((foot-minimum)*scale+1)/CELL
    return {'unitId': unit_id, 'idle': rig.clips[idle_key][0], 'attack': rig.clips[attack_key][0],
            'sideToHeight': float(side/(idle_max[1]-idle_min[1])), 'footX': float(pivot[0]),
            'footY': float(pivot[1])}, sorted(rig.unsupported)


def requested_units(args, units, skills):
    ids = set(units if getattr(args, 'all', False) else args.units or ())
    if args.chapter is not None:
        stages = json.loads(args.campaign.read_text(encoding='utf-8-sig'))['Stages']
        stages = [s for s in stages if s['ChapterId']==args.chapter and s['Level']==args.difficulty]
        if not stages:
            raise ValueError('No stages for the requested chapter and difficulty')
        enemies = [enemy for stage in stages for wave in stage['Waves'] for enemy in wave['Enemies']]
        if any(enemy.get('SkinId', 0) for enemy in enemies):
            raise ValueError('The selected chapter contains per-stage skin overrides')
        ids.update(enemy['UnitId'] for enemy in enemies)
        ids.update(STARTING_PARTY)
    selected = []
    for unit_id in sorted(ids):
        fighter = units[unit_id]
        actions = skills[fighter['basic_skill_id']]['actions']
        if not actions:
            raise ValueError(f'Unit {unit_id} does not specify a basic attack animation')
        selected.append((unit_id, fighter['skelet'], actions[0].lower()))
    return selected


def copied(row, source, dest):
    for suffix in ('idle','atk'):
        filename = f"{row['unitId']}_{suffix}.png"
        validate_sheet(source / filename)
        shutil.copy2(source / filename, dest / filename)
    return row, []


def file_digest(file):
    return hashlib.sha256(file.read_bytes()).hexdigest()


def write_sources(file, units, args):
    roots = [args.archive/'port-assets'/sub for sub in ('additional','main')]
    catalogue = []
    for unit_id, rig_name, attack in units:
        folder = next(p for p in (r/'gamedata/anim'/rig_name for r in roots) if (p/'skeleton.bin').is_file())
        atlas = folder/'skeleton.atlas'
        inputs = [folder/'skeleton.bin', atlas, folder/'skeleton.png']
        for line in atlas.read_text(encoding='utf-8-sig').splitlines():
            if line.startswith('@') and line.endswith('.nxi'):
                relative = Path(line[1:]).with_suffix('.png')
                resource = next((r/relative for r in roots if (r/relative).is_file()), None)
                if resource is not None and resource not in inputs:
                    inputs.append(resource)
        entry = {'unit':unit_id, 'skeleton':rig_name, 'attackClip':attack,
                          'inputs':{p.relative_to(args.archive).as_posix():file_digest(p) for p in inputs},
                          'sheets':{suffix:file_digest(args.output/f'{unit_id}_{suffix}.png')
                                    for suffix in ('idle','atk')}}
        if unit_id in IDLE_ONLY_SUMMONS:
            rig = Rig(args.archive.resolve(), rig_name, {'idle', attack})
            if attack not in rig.clips:
                entry.update(renderedAttackClip='idle', visualFallback='No attack clip in this summoned object rig.')
        catalogue.append(entry)
    data = args.archive/'game-tables/live-balance'
    document = {'hash':'SHA-256', 'archive':args.archive.name,
                'tables':{p.relative_to(args.archive).as_posix():file_digest(p)
                          for p in (data/'units.json', data/'skills.json')},
                'figures':catalogue}
    if args.chapter is not None:
        document['campaign'] = {'file':args.campaign.name, 'hash':file_digest(args.campaign),
                                'chapter':args.chapter, 'difficulty':args.difficulty}
    file.parent.mkdir(parents=True, exist_ok=True)
    file.write_text(json.dumps(document, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')


def bake_roster(args, units):
    # Keep successful units in the staging directory when an unrelated rig needs attention.
    # The Unity catalogue is published from this directory only after validating its coverage.
    output = args.output
    manifest = output/'Clips.json'
    exported = {}
    requested = set(args.rebake or ())
    force = {(rig, attack) for unit_id, rig, attack in units if unit_id in requested}
    excluded = {unit_id for unit_id, rig, attack in units if (rig, attack) in force}
    for source in (output, args.reuse):
        if source is None or not (source/'Clips.json').exists():
            continue
        for row in json.loads((source/'Clips.json').read_bytes())['actors']:
            if row['unitId'] in exported or row['unitId'] in excluded:
                continue
            if source.resolve() != output.resolve():
                copied(row, source, output)
            else:
                for suffix in ('idle','atk'):
                    validate_sheet(source/f"{row['unitId']}_{suffix}.png")
            exported[row['unitId']] = row

    def checkpoint():
        rows = sorted(exported.values(), key=lambda row: row['unitId'])
        temporary = manifest.with_suffix('.new')
        temporary.write_text(json.dumps({'actors':rows}, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
        temporary.replace(manifest)

    families = {}
    for unit in units:
        families.setdefault(unit[1:], []).append(unit[0])
    errors = []
    recorded = 0

    def include(family, row):
        nonlocal recorded
        for unit_id in families[family]:
            if unit_id in exported:
                continue
            if unit_id != row['unitId']:
                for suffix in ('idle','atk'):
                    shutil.copyfile(output/f"{row['unitId']}_{suffix}.png",output/f'{unit_id}_{suffix}.png')
            exported[unit_id] = dict(row, unitId=unit_id)
            recorded += 1
        if recorded >= 10:
            checkpoint()
            recorded = 0

    with ProcessPoolExecutor(max_workers=args.jobs) as pool:
        futures = {}
        for family, ids in families.items():
            previous = next((exported[i] for i in ids if i in exported), None)
            if previous:
                include(family, previous)
            else:
                job = pool.submit(bake, (ids[0], *family), args.archive.resolve(), output)
                futures[job] = family
        for job in as_completed(futures):
            family = futures[job]
            try:
                row, notes = job.result()
                include(family, row)
                print(f"Baked {row['unitId']} {family[0]}" + (': '+', '.join(notes) if notes else ''), flush=True)
            except (OSError, ValueError, KeyError, IndexError) as error:
                errors.append(f"{family[0]} {families[family]}: {error}")
                print('FAILED '+errors[-1], flush=True)
    checkpoint()
    print(f'{len(exported)}/{len(units)} units validated.', flush=True)
    if errors or len(exported) != len(units):
        raise SystemExit("Incomplete roster:\n"+'\n'.join(errors))
    if args.source_manifest:
        write_sources(args.source_manifest, units, args)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--archive', type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument('--campaign', type=Path, default=PROJECT/'Assets/BattleArena/Resources/BattleArena/CampaignStages.json')
    select = parser.add_mutually_exclusive_group(required=True)
    select.add_argument('--chapter', type=int)
    select.add_argument('--units', type=int, nargs='+')
    select.add_argument('--all', action='store_true', help='Bake the complete roster; resume from validated output sheets')
    parser.add_argument('--difficulty', type=int, default=1)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--reuse', type=Path, help='Directory containing already baked figures with Clips.json')
    parser.add_argument('--rebake', type=int, nargs='+', help='With --all, rebuild these units and units sharing their animation')
    parser.add_argument('--source-manifest', type=Path, help='Record SHA-256 of every input rig and resulting sheet')
    parser.add_argument('--jobs', type=int, default=min(3, os.cpu_count() or 1))
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('--jobs must be positive')
    if args.rebake and not args.all:
        parser.error('--rebake requires --all')
    data = args.archive/'game-tables/live-balance'
    def load(stem):
        return {row['id']:row for row in json.loads((data/(stem+'.json')).read_text(encoding='utf-8-sig'))}
    units = requested_units(args, load('units'), load('skills'))
    args.output.mkdir(parents=True, exist_ok=True)
    if args.all:
        bake_roster(args, units)
        return
    existing = {}
    if args.reuse:
        existing = {r['unitId']:r for r in json.loads((args.reuse/'Clips.json').read_bytes())['actors']}
    with tempfile.TemporaryDirectory(dir=args.output.parent, prefix='figure-bake-') as staging:
        staging = Path(staging)
        results = [copied(existing[i], args.reuse, staging) for i, _, _ in units if i in existing]
        pending = [row for row in units if row[0] not in existing]
        worker = partial(bake, archive=args.archive.resolve(), output=staging)
        with ProcessPoolExecutor(max_workers=args.jobs) as pool:
            for result in pool.map(worker, pending):
                row, notes = result
                print(f"Baked {row['unitId']}" + (': ' + ', '.join(notes) if notes else ''), flush=True)
                results.append(result)
        rows = sorted((row for row, _ in results), key=lambda row:row['unitId'])
        manifest = staging/'Clips.json'
        manifest.write_text(json.dumps({'actors':rows}, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
        for sheet in staging.glob('*.png'):
            sheet.replace(args.output/sheet.name)
        manifest.replace(args.output/manifest.name)
    print(f'{len(rows)} units, {len(rows)*2} sheets, {len(rows)*2*FRAMES} frames in {args.output}.')
    if args.source_manifest:
        write_sources(args.source_manifest, units, args)


if __name__ == '__main__':
    main()
