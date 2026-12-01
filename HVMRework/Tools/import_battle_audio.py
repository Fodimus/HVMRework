"""Import the sound keys and times authored in the fighters' animation rigs."""
import json
import math
import re
import shutil
import struct
from pathlib import Path

from battle_figure_rig import RigReader
from import_battle_figures import DEFAULT_ARCHIVE, PROJECT


def read_actions(path, recordings, missing):
    reader = RigReader(path)
    pos, tag, _, _, bones, ik, transforms, slots, skins, events, clips, constraints = struct.unpack_from('<HHff8H', reader.data)
    if pos != 28 or tag not in (0, 305, 308):
        raise ValueError(f'Unknown rig format: {path}')
    for _ in range(bones + ik + slots):
        pos = reader.next(pos)
    for _ in range(skins):
        attachments = reader.shorts(pos, 4)[2]
        for _ in range(1 + attachments):
            pos = reader.next(pos)
    sounds = []
    for _ in range(events):
        sounds.append(reader.text(pos, reader.shorts(pos + 12, 1)[0]) or '')
        pos = reader.next(pos)
    for _ in range(constraints + transforms):
        pos = reader.next(pos)
    actions = []
    for _ in range(clips):
        _, name_offset, _, _, _, tracks = reader.shorts(pos, 6)
        action = reader.text(pos, name_offset)
        duration = reader.floats(pos + 4, 1)[0]
        pos = reader.next(pos)
        cues = []
        for _ in range(tracks):
            size, kind, count, _ = reader.shorts(pos, 4)
            if kind == 8:
                if 8 + count * 16 > size:
                    raise ValueError(f'Truncated event track in {path}: {action}')
                for index in range(count):
                    seconds, _, _, event_id, override = struct.unpack_from('<fifHH', reader.data, pos + 8 + 16 * index)
                    name = (reader.text(pos, override) if override else sounds[event_id]) or ''
                    if not math.isfinite(seconds) or seconds < 0 or seconds > duration + .01:
                        raise ValueError(f'Invalid event time in {path}: {action}')
                    key = name.strip().casefold()
                    if key and key not in recordings:
                        tokens = re.findall(r'\bsnd_[a-z0-9_]+\b', key)
                        key = tokens[0] if len(tokens) == 1 else 'snd_' + key
                    if key in recordings:
                        cues.append(dict(time=round(seconds, 6), clip=recordings[key].stem))
                    elif name:
                        missing.add(name)
            pos = reader.next(pos)
        if cues:
            actions.append(dict(action=action, cues=sorted(cues, key=lambda c: c['time'])))
    if pos != len(reader.data):
        raise ValueError(f'Unconsumed rig bytes in {path}')
    return actions


def main():
    out = PROJECT / 'Assets/BattleArena/Resources/BattleArena/Audio'
    roots = [DEFAULT_ARCHIVE/'port-assets'/group for group in ('additional','main')]
    recordings = {}
    for root in roots:
        for p in sorted((root/'gamedata/sounds').glob('*')):
            if p.suffix.lower() in ('.wav','.ogg'):
                recordings.setdefault(p.stem.casefold(),p)
    units = json.loads((DEFAULT_ARCHIVE/'game-tables/live-balance/units.json').read_text('utf-8-sig'))
    rigs = sorted({r['skelet'] for r in units if r.get('skelet')})
    entries, missing = [], set()
    for rig in rigs:
        path = next((r/'gamedata/anim'/rig/'skeleton.bin' for r in roots if (r/'gamedata/anim'/rig/'skeleton.bin').is_file()), None)
        if path is None:
            raise FileNotFoundError(rig)
        actions = read_actions(path,recordings,missing)
        if actions:
            entries.append(dict(rig=rig, actions=actions))
    used = {c['clip'] for r in entries for a in r['actions'] for c in a['cues']}
    (out/'Actors').mkdir(parents=True, exist_ok=True)
    for name in sorted(used):
        p = recordings[name.casefold()]
        shutil.copyfile(p, out/'Actors'/p.name)
    fixed = roots[0]/'sound'
    for name in ('city_music.ogg','battle_theme.ogg','tap_arena.wav','tap_market.wav','tap_aliance.wav','tap_portal.wav','purchase_item.wav','tap_gui.wav'):
        shutil.copyfile(fixed/name,out/name)
    (out/'Cues.json').write_text(json.dumps(dict(rigs=entries), ensure_ascii=False, separators=(',',':')),encoding='utf-8')
    count = sum(len(a['cues']) for r in entries for a in r['actions'])
    print(f'{len(entries)}/{len(rigs)} rigs, {sum(len(r["actions"]) for r in entries)} actions, {count} sound cues, {len(used)} recordings')
    print(f'Unresolved event strings: {sorted(missing)}')


if __name__ == '__main__':
    main()
