"""Bake original battle projectiles, e.g. --skills 21 121 --output ../ProjectileStaging."""
import argparse
import dataclasses
import json
from pathlib import Path
import shutil
import tempfile

import numpy as np
from PIL import Image
from battle_figure_rig import Rig
from import_battle_figures import render, visible_bounds
from import_raven_impacts import DEFAULT_ARCHIVE, PROJECT, bake
from projectile_blend_layers import bake_layers


def bake_ordered(archive,output,entry,tile):
    base=archive/"port-assets"
    relative=Path("gamedata/anim")/entry["rig"]/(tile+".bin")
    source=next(base/group/relative for group in ("additional","main") if (base/group/relative).is_file())
    with tempfile.TemporaryDirectory() as temp:
        folder=Path(temp)
        for suffix in (".bin",".atlas"):
            shutil.copyfile(source.with_suffix(suffix),folder/("skeleton"+suffix))
        shutil.copyfile(source.parent/"skeleton.png",folder/"skeleton.png")
        rig=Rig(archive,entry["rig"],{"loop"},folder=folder)
        if rig.unsupported or abs(rig.clips["loop"][0]-entry["seconds"])>.00001:
            raise ValueError(f"Unknown or altered flight timeline: {tile}")
        actual=bake_layers(rig,source,output,entry["skillId"])
        if "landing" in entry:
            landing=entry["landing"]
            body=source.parent/(landing["rigFile"]+".bin")
            for suffix in (".bin",".atlas"):
                shutil.copyfile(body.with_suffix(suffix),folder/("skeleton"+suffix))
            impact=Rig(archive,entry["rig"],{"start"},folder=folder)
            if impact.unsupported or abs(impact.clips["start"][0]-landing["seconds"])>.0001:
                raise ValueError("Unknown landing clip: "+landing["rigFile"])
            groups=bake_layers(impact,body,output,entry["skillId"],clip="start",prefix="Impact")
            if groups!=landing["blendLayers"]:
                raise ValueError("Source landing layers changed: "+landing["rigFile"])
    if actual!=entry["blendLayers"]:
        raise ValueError(f"Published layer order changed for {tile}: {actual}")


def bake_action_swarm(archive, output, entry):
    """Isolate the full moving swarm from the casting rig, anchored to the leader."""
    rig = Rig(archive, entry["rig"], {entry["action"], "idle"})
    slots = entry["actionSlots"]
    spider_frames = {f"Tarantul_2_{n:02}" for n in range(10)}
    spiders = {id(a.uvs): slot for (slot, name), a in rig.attachments.items()
               if slot in slots and name in spider_frames}
    if any(sum(slot == s for s in spiders.values()) != len(spider_frames) for slot in slots):
        raise ValueError("A spider is missing an authored animation attachment")
    active = dict(spiders)
    for (slot, name), attachment in rig.attachments.items():
        if slot in entry["trailSlots"] and name in {"Blot","shadow"}:
            active[id(attachment.uvs)] = slot
    if len(active) - len(spiders) != len(entry["trailSlots"]):
        raise ValueError("Missing an authored swarm trail slot")
    low_body, high_body = visible_bounds(rig.pose("idle", 0))
    body_height = high_body[1]-low_body[1]
    all_uvs = {id(a.uvs): (slot,name) for (slot,name),a in rig.attachments.items()}
    seen_spiders = set()
    for tick in range(int(np.ceil(rig.clips[entry["action"]][0]*30))):
        for part in rig.pose(entry["action"], (tick+.05)/30):
            slot, name = all_uvs[id(part.uvs)]
            if name in spider_frames:
                seen_spiders.add(slot)
            if part.vertices.mean(axis=0)[0]>body_height and id(part.uvs) not in active:
                raise ValueError(f"Unaccounted for travelling attachment {slot}/{name}")
    if seen_spiders != set(slots):
        raise ValueError(f"Swarm slots in source action: {sorted(seen_spiders)}")
    poses = []
    for index in range(entry["frames"]):
        seconds = (entry["releaseTick"] + index + 0.01) / 30
        parts = [(active[id(part.uvs)], part) for part in rig.pose(entry["action"], seconds)
                 if id(part.uvs) in active]
        first = next(part for slot, part in parts if slot == slots[0])
        origin = (first.vertices.max(axis=0) + first.vertices.min(axis=0)) * .5
        if index == 0:
            height_at_release = -origin[1]
        poses.append([dataclasses.replace(part, vertices=part.vertices-origin) for _, part in parts])

    low, high = np.array([visible_bounds(pose) for pose in poses]).transpose(1, 0, 2)
    low, high = low.min(axis=0)-10, high.max(axis=0)+10
    # Keep the leader at the projectile tip and the other spiders at their
    # original distances behind it. The green ground trail also stays at its
    # original position relative to the moving swarm between consecutive frames.
    extent = float(np.ceil(high[0]-low[0]))
    cell_width, cell_height = 512, 128
    height = extent * cell_height / cell_width
    if max(abs(low[1]),abs(high[1])) > height/2:
        raise ValueError("Swarm outside vertical frame")
    minimum = np.array([low[0], -height/2])
    maximum = minimum + (extent,height)
    sheet = Image.new("RGBA", (entry["columns"]*cell_width, entry["rows"]*cell_height))
    for i, pose in enumerate(poses):
        frame = render(pose, cell_width/extent, minimum, maximum)
        sheet.paste(frame.crop((0,0,cell_width,cell_height)),
                    (i%entry["columns"]*cell_width, i//entry["columns"]*cell_height))
    output.mkdir(parents=True, exist_ok=True)
    sheet.save(output/f"Projectile{entry['skillId']}.png", optimize=True)
    size = extent / body_height
    pivot = -minimum[0]/extent
    lift = height_at_release / body_height
    if (abs(entry["size"] - size) > .005 or abs(entry["pivotX"] - pivot) > .002 or
            abs(entry["heightAboveFoot"] - lift) > .001):
        raise ValueError(f"Update swarm size/pivotX/heightAboveFoot to {size:.4f}/{pivot:.4f}/{lift:.4f}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument("--output", type=Path, default=PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation/Effects")
    parser.add_argument("--skills", type=int, nargs="+", help="Rebuild the selected skill IDs")
    args = parser.parse_args()
    manifest = PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation/Effects/ProjectileClips.json"
    clips = json.loads(manifest.read_text(encoding="utf-8"))["clips"]
    skills = {row["id"]: row for row in json.loads(
        (args.archive / "game-tables/live-balance/skills.json").read_text(encoding="utf-8-sig"))}
    if args.skills and set(args.skills) - {clip["skillId"] for clip in clips}:
        parser.error("A requested skill has no declared projectile clip")
    args.output.mkdir(parents=True,exist_ok=True)
    for clip in clips:
        skill = clip["skillId"]
        if args.skills and skill not in args.skills:
            continue
        tile = skills[skill]["tile_art"]
        if clip.get("primaryRendering")=="staticStraightAlpha":
            relative=Path("gamedata/art/effect")/(tile+".png")
            source=next(args.archive/"port-assets"/group/relative for group in ("main","additional")
                        if (args.archive/"port-assets"/group/relative).is_file())
            shutil.copyfile(source,args.output/f"Projectile{skill}.png")
            continue
        if clip.get("blendLayers"):
            bake_ordered(args.archive,args.output,clip,tile)
            continue
        if "actionSlots" in clip:
            if tile or not skills[skill]["tile_piercing"]:
                raise ValueError(f"Unexpected independent projectile in skill {skill}")
            bake_action_swarm(args.archive, args.output, clip)
            continue
        if "textureSkillId" in clip:
            shared = clip["textureSkillId"]
            if tile != skills[shared]["tile_art"]:
                raise ValueError(f"Different projectile art in {skill} and {shared}")
            if not args.skills or shared in args.skills or (args.output / f"Projectile{shared}.png").is_file():
                continue
            skill = shared
        if not tile.startswith("animation_"):
            raise ValueError(f"Unexpected tile_art for skill {skill}: {tile}")
        bake(args.archive, args.output, clip["rig"], tile.removeprefix("animation_"), skill,
             clip["seconds"], clip="loop", prefix="Projectile", fit_visible=clip.get("fitVisible", False))
    staged_manifest=args.output/"ProjectileClips.json"
    if staged_manifest.resolve()!=manifest.resolve():
        current=json.loads(staged_manifest.read_text(encoding="utf-8"))["clips"] if staged_manifest.is_file() else []
        included={row["skillId"] for row in current}|(set(args.skills) if args.skills else {row["skillId"] for row in clips})
        staged_manifest.write_text(json.dumps({"clips":[r for r in clips if r["skillId"] in included]},
                                              ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
