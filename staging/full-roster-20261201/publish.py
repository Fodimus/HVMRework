from pathlib import Path
import hashlib, json, shutil
root=Path(r'D:\Ripoff\HVMRework\HVMRework')
staging=root.parent/'staging/full-roster-20261201'
destination=root/'Assets/BattleArena/Resources/BattleArena/Presentation/Actors'
units=json.loads((root.parent/'BattleArenaRPG-184531/game-tables/live-balance/units.json').read_text(encoding='utf-8-sig'))
expected={row['id'] for row in units}
catalog=json.loads((staging/'Clips.json').read_bytes())['actors']
records=json.loads((staging/'Sources.json').read_bytes())['figures']
assert len(expected)==len(catalog)==len(records)==477
assert expected=={row['unitId'] for row in catalog}=={row['unit'] for row in records}
def digest(path): return hashlib.sha256(path.read_bytes()).hexdigest()
verified=[]
for record in records:
    for suffix,sha in record['sheets'].items():
        asset=staging/f"{record['unit']}_{suffix}.png"
        assert asset.is_file() and digest(asset)==sha, asset
        if not (destination/asset.name).is_file() or digest(destination/asset.name)!=sha:
            verified.append(asset)
assert len(list(staging.glob('*.png')))==954
for asset in verified: shutil.copy2(asset,destination/asset.name)
shutil.copy2(staging/'Clips.json',destination/'Clips.json')
shutil.copy2(staging/'Sources.json',root/'Tools/roster_figure_sources.json')
print(f'{len(expected)} IDs; {len(verified)} changed sheets copied; 954 checksums matched.')
