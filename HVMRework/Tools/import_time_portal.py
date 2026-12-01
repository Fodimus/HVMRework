"""Regenerate or verify the Time Portal map entries and their archived background textures."""
import argparse
import csv
import hashlib
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / 'Assets/BattleArena'
RESOURCE = ASSETS / 'Resources/BattleArena'
SNAPSHOT = ASSETS / 'Portals/Source~/time-portal.json'
ARCHIVE = ROOT.parent / 'BattleArenaRPG-184531'


def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def write(path, data, check):
    if path.is_file() and path.read_bytes() == data:
        return
    if check:
        raise ValueError(f'Content differs from archived source: {path}')
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)


def json_bytes(value, indent=None):
    separators = None if indent else (',', ':')
    return (json.dumps(value, ensure_ascii=False, indent=indent, separators=separators) + '\n').encode('utf-8')


def capture(folder, archive):
    tables = archive / 'game-tables'
    nodes = read(tables / 'embedded/portal_map_time.json')
    ids = {node['id'] for node in nodes}
    building, = (r for r in read(tables / 'embedded/building_types.json') if r['name'] == 'timeportal')
    key, = building['unlock']
    level, = (r for r in read(folder / 'campaign-team_levels.json') if key in r.get('unlocks', []))
    daily = [r for r in read(folder / 'quests-raw.json')['quests_daily']
             if r['unlock'] == key and r['progress_type'] == 'event_exercise_complete' and any(x in ids for x in r.get('progress_data', []))]
    locale = read(folder / 'quests-translations.json')
    battles = [r for r in read(folder / 'pdf-enemy-sample.json')['special_battles'] if r['id'] in ids]
    if {b['id'] for b in battles} != ids:
        raise ValueError('Missing full battle row for a Time Portal map node')
    enums = {x['declaration']['name']: x['declaration'] for x in read(tables / 'schemas.json')['constants']}
    images = {}
    with (archive / 'additional-content/logical-paths.csv').open(encoding='utf-8-sig', newline='') as f:
        paths = {r['path_hash']: r for r in csv.DictReader(f)}
    for fight in battles:
        for wave in fight['waves']:
            logical = f"gamedata/art/backgrounds/{wave['bg']}.jpg"
            key_hash = hashlib.md5(logical.encode()).hexdigest()
            row = paths[key_hash]
            images[wave['bg']] = dict(path=logical, path_hash=key_hash, content_md5=row['content_md5'], size=int(row['bytes']))
    return {
        'building_types': [{k: building[k] for k in ('id', 'name', 'unlock')}],
        'team_levels': [{k: level[k] for k in ('level', 'unlocks')}],
        'portal_map_time': [{k: n[k] for k in ('id', 'image', 'position', 'origin')} for n in nodes],
        'special_battles': battles, 'quests_daily': daily,
        'ru': {k: locale[k] for q in daily for suffix in ('name', 'descr') for k in [f"quest.daily.{q['id']}.{suffix}"]},
        'exercise_is_active': enums['quest_trigger_type']['values'].index('exercise_is_active') + 1,
        'backgrounds': images}


def make_wave(row, fighters):
    enemies = []
    for slot, mob in enumerate(row['monsters'], 1):
        unit_id = mob['id']
        if unit_id != mob['def']['id'] or fighters.get(unit_id) != mob['def']['name']:
            raise ValueError(f"Unresolved unit {mob['def']}")
        boss = slot == row['boss_position']
        hp = row['boss_hp_mod'] if boss else row['hp_mod']
        damage = row['boss_pd_mod'] if boss else row['pd_mod']
        enemies.append(dict(UnitId=unit_id, Level=mob['level'], Stars=mob['stars'], Slot=slot,
                            StartingEnergy=mob['mp'], Money=mob['money'], IsBoss=boss,
                            VisualSizePercent=row['boss_size_mod'] if boss else 0,
                            HealthMultiplier=hp / 100 if hp else 1, DamageMultiplier=damage / 100 if damage else 1))
    if not enemies or not 0 <= row['boss_position'] <= len(enemies):
        raise ValueError('Invalid portal enemy formation')
    return dict(Id=row['id'], Background=row['bg'], Enemies=enemies)


def build(src):
    building, = src['building_types']
    unlock, = building['unlock']
    level, = (r['level'] for r in src['team_levels'] if unlock in r['unlocks'])
    stages = []
    for node in src['portal_map_time']:
        stage_id = node['id']
        quest, = (q for q in src['quests_daily'] if q.get('progress_data') == [stage_id])
        base = f"quest.daily.{quest['id']}"
        pos, origin = node['position'], node['origin']
        stages.append(dict(ExerciseId=stage_id, DailyQuestId=quest['id'], DailyQuestTarget=quest['progress_target'],
                           DailyQuestDescription=src['ru'][base + '.descr'], MapImage=node['image'],
                           MapX=pos['x'], MapY=pos['y'], OriginX=origin['x'], OriginY=origin['y']))
    return dict(BuildingId=building['id'], UnlockKey=unlock, RequiredTeamLevel=level, Stages=stages)


def images(src, archive, check):
    for name, row in src['backgrounds'].items():
        path_hash = hashlib.md5(row['path'].encode()).hexdigest()
        if row['path'] != f'gamedata/art/backgrounds/{name}.jpg' or path_hash != row['path_hash']:
            raise ValueError('Invalid logical background path')
        destination = RESOURCE / 'Presentation/Fields' / (name + '.jpg')
        original = archive / 'additional-content/objects' / path_hash
        data = (original if original.is_file() else destination).read_bytes()
        if len(data) != row['size'] or hashlib.md5(data).hexdigest() != row['content_md5'] or data[:2] != b'\xff\xd8':
            raise ValueError(f'Archived JPEG hash mismatch: {name}')
        write(destination, data, check)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--capture', type=Path, help='directory containing the public JSON table snapshots')
    parser.add_argument('--archive', type=Path, default=ARCHIVE)
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()
    if args.capture:
        source = capture(args.capture, args.archive)
        write(SNAPSHOT, json_bytes(source, 2), args.check)
    else:
        source = read(SNAPSHOT)
    data = build(source)
    write(RESOURCE / 'TimePortal.json', json_bytes(data), args.check)
    images(source, args.archive, args.check)
    print(f"{len(data['Stages'])} time portal map entries. Battle data: import_island_battles.py.")


if __name__ == '__main__':
    main()
