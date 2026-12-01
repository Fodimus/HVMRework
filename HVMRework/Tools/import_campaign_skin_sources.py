"""Index campaign skin references against the recovered static data and local art.

Run from any directory. An optional --skins-json accepts an array of published
skin_def rows with id, hero_id and skelet. A similarly named rig alone never
establishes a numeric skin binding.
"""

import argparse
import hashlib
import json
from collections import defaultdict
from pathlib import Path


PROJECT = Path(__file__).resolve().parents[1]
DEFAULT_ARCHIVE = PROJECT.parent / "BattleArenaRPG-184531"
CAMPAIGN = "Assets/BattleArena/Resources/BattleArena/CampaignStages.json"


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def index_by_id(rows):
    result = {}
    for row in rows:
        identifier = row["id"]
        if type(identifier) is not int or identifier in result:
            raise ValueError(f"Invalid or duplicated source ID: {identifier!r}")
        result[identifier] = row
    return result


def index_positions(stages):
    positions = defaultdict(list)
    seen = set()
    for stage in stages:
        for wave in stage["Waves"]:
            for enemy in wave["Enemies"]:
                if not enemy["SkinId"]:
                    continue
                location = (stage["Id"], wave["Id"], enemy["Slot"])
                if location in seen:
                    raise ValueError(f"Repeated campaign position: {location}")
                seen.add(location)
                positions[enemy["UnitId"], enemy["SkinId"]].append(location)
    return positions


def index_rigs(archive):
    roots = [archive / "port-assets" / name for name in ("additional", "main")]
    rigs = {}
    for root in roots:
        for skeleton in sorted((root / "gamedata/anim").glob("*/skeleton.bin")):
            rigs.setdefault(skeleton.parent.name, skeleton)
    bundles = {}
    with (archive / "animation-info/skeletons.jsonl").open(encoding="utf-8") as source:
        for line in source:
            logical = json.loads(line)["logical_asset"]
            logical_path = Path(logical)
            if logical_path.suffix == ".nxa" and logical_path.parent.as_posix() == "gamedata/anim":
                bundles[logical_path.stem] = logical
    return roots, rigs, bundles


def rig_files(archive, roots, skeleton, logical_bundle):
    def relative(path):
        return path.relative_to(archive).as_posix() if path and path.is_file() else None

    atlas = skeleton.with_name("skeleton.atlas")
    pages = []
    if atlas.is_file():
        lines = atlas.read_text(encoding="utf-8-sig").splitlines()
        for i in range(len(lines) - 1):
            label = lines[i].strip()
            if not label or not lines[i + 1].lstrip().startswith("size:"):
                continue
            if label.startswith("@"):
                png = Path(label[1:]).with_suffix(".png")
                page = next((root / png for root in roots if (root / png).is_file()), None)
            elif label.casefold().endswith(".png"):
                page = atlas.parent / label
            else:
                continue
            pages.append({"atlasEntry": label, "path": relative(page)})
    return {"logicalBundle": logical_bundle, "skeleton": relative(skeleton),
            "atlas": relative(atlas), "pages": pages}


def generate(archive, project, skins_path):
    tables = archive / "game-tables"
    units_path = tables / "live-balance/units.json"
    schema_path = tables / "schemas.json"
    campaign_path = project / CAMPAIGN
    units = index_by_id(read_json(units_path))
    declarations = {row["declaration"]["name"]: row["declaration"]
                    for row in read_json(schema_path)["skin_def"] if row["kind"] == "field"}
    if declarations["hero_id"]["table"] != "units" or declarations["skelet"]["type"] != "string":
        raise ValueError("Unexpected skin_def schema")
    stages = read_json(campaign_path)["Stages"]
    positions = index_positions(stages)
    skins = index_by_id(read_json(skins_path)) if skins_path else {}
    roots, rigs, bundles = index_rigs(archive)
    referenced_rigs = set()
    heroes = []
    for unit_id in sorted({unit_id for unit_id, _ in positions}):
        unit = units[unit_id]
        base = unit["skelet"]
        related = sorted(key for key in rigs if key == base or key.startswith(base + "_"))
        heroes.append({"unitId": unit_id, "unitKey": unit["name"], "baseRig": base,
                       "localRigsWithBaseName": related})
        referenced_rigs.update(related)

    variants = []
    for (unit_id, skin_id), locations in sorted(positions.items()):
        row = skins.get(skin_id)
        declared = row.get("skelet") if row else None
        owner = row.get("hero_id") if row else None
        if isinstance(owner, dict):
            owner = owner["id"]
        bound_rig = None
        if not row:
            status = "no-skin-row"
        elif owner != unit_id:
            status = "hero-id-mismatch"
        elif not declared:
            status = "no-declared-rig"
        elif declared not in rigs:
            status = "missing-local-skeleton"
        elif not rigs[declared].with_name("skeleton.atlas").is_file():
            status = "missing-local-atlas"
        else:
            status = "resolved"
            bound_rig = declared
            referenced_rigs.add(bound_rig)
        variants.append({"unitId": unit_id, "unitKey": units[unit_id]["name"], "skinId": skin_id,
                         "status": status, "skinRowHeroId": owner, "skinRowRig": declared,
                         "rig": bound_rig,
                         "positions": [{"stageId": stage, "waveId": wave, "slot": slot}
                                       for stage, wave, slot in sorted(locations)]})
    assets = {key: rig_files(archive, roots, rigs[key], bundles.get(key))
              for key in sorted(referenced_rigs)}
    return {
        "formatVersion": 1,
        "sources": {"projectCampaign": CAMPAIGN, "projectCampaignSha256": digest(campaign_path),
                    "archiveUnits": "game-tables/live-balance/units.json", "unitsSha256": digest(units_path),
                    "archiveSchema": "game-tables/schemas.json", "schemaSha256": digest(schema_path),
                    "archivePackedTables": "runtime/tables_binary_v4.bin",
                    "packedTablesSha256": digest(archive / "runtime/tables_binary_v4.bin"),
                    "archiveRigIndex": "animation-info/skeletons.jsonl",
                    "decodedSkinRowsSha256": digest(skins_path) if skins_path else None},
        "binding": "Campaign enemy UnitId and SkinId identify a pair. Bind only when skins.id equals "
                   "SkinId, skins.hero_id equals UnitId and skins.skelet names an available skeleton and atlas. "
                   "File paths are relative to the recovery archive. localRigsWithBaseName is a filename index "
                   "and supplies no skin ID. no-skin-row means the decoded input has no row for this ID.",
        "summary": {"campaignStages": len(stages), "stagesWithSkins": len({p[0] for group in positions.values() for p in group}),
                    "heroes": len(heroes), "skinIds": len({s for _, s in positions}), "pairs": len(variants),
                    "positions": sum(map(len, positions.values())), "localRigsIndexed": len(assets),
                    "resolvedPairs": sum(v["rig"] is not None for v in variants),
                    "resolvedPositions": sum(len(v["positions"]) for v in variants if v["rig"])},
        "variants": variants, "heroes": heroes, "assets": assets,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument("--project", type=Path, default=PROJECT)
    parser.add_argument("--skins-json", type=Path, help="Decoded published skin_def rows (JSON array)")
    parser.add_argument("--output", type=Path, default=PROJECT / "Tools/campaign_skin_sources.json")
    args = parser.parse_args()
    skins_path = args.skins_json
    if skins_path is None:
        default_skins = args.archive / "game-tables/live-balance/skins.json"
        skins_path = default_skins if default_skins.is_file() else None
    report = generate(args.archive, args.project, skins_path)
    with args.output.open("w", encoding="utf-8", newline="\n") as output:
        json.dump(report, output, indent=2, ensure_ascii=False)
        output.write("\n")
    print(json.dumps(report["summary"]))


if __name__ == "__main__":
    main()
