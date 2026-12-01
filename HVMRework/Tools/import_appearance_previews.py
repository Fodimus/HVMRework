"""Bake the collection's startup and observed hero previews from their own costume rigs."""
from concurrent.futures import ProcessPoolExecutor
from tempfile import TemporaryDirectory
from pathlib import Path
import argparse
import json
import re
import uuid

from import_first_stage_motion import PRESENTATION, PROJECT, bake, read
from import_battle_figures import DEFAULT_ARCHIVE, file_digest


OUT = PRESENTATION / "AppearanceMotion"
PREVIEWS = [(3, "HeroFlame_rare_1"), (4, "HeroRaven_rare_1"),
            (576, "HeroSamuraiDemon_heroic_1"),
            *((666, f"HeroRichard_epic_{i}") for i in range(1, 5))]


def generate(entry):
    unit, key = entry
    with TemporaryDirectory() as staging:
        folder = Path(staging)
        clip = bake((DEFAULT_ARCHIVE, folder, (unit, key, "idle", 0, 0, False)))
        assert "detailSize" not in clip, key
        source = folder / (clip["texture"] + ".png")
        return key, clip, source.read_bytes()


def motion(key, clip, asset):
    return dict(key=key, asset=asset, sha256=clip["sha256"],
                **{k:clip[k] for k in ("duration","columns","rows","frames","sideToHeight","footX","footY")})


def meta(path, template):
    dest = Path(str(path)+".meta")
    if not dest.exists():
        guid = uuid.uuid5(uuid.NAMESPACE_URL,path.relative_to(PROJECT).as_posix()).hex
        dest.write_text(re.sub(r"(?m)^guid: .*$","guid: "+guid,template.read_text()), encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    if args.check:
        clips = read(OUT/"Clips.json")["clips"]
        for c in clips:
            assert file_digest(PRESENTATION/(c["asset"]+".png")) == c["sha256"], c["key"]
        assert {c["key"] for c in clips if c["asset"].startswith("AppearanceMotion/")} == {k for _,k in PREVIEWS}
        print(f"{len(clips)} preview motions verified")
        return
    OUT.mkdir(exist_ok=True)
    meta(OUT,PRESENTATION/"ActorMotion.meta")
    clips = [motion(c["rig"],c,"ActorMotion/"+c["texture"])
             for c in read(PRESENTATION/"ActorMotion/Clips.json")["clips"]
             if c["firstEpisodeLook"] and c["action"]=="idle"]
    with ProcessPoolExecutor(max_workers=2) as pool:
        for key,clip,data in pool.map(generate,PREVIEWS):
            file=OUT/(key+".png")
            file.write_bytes(data)
            meta(file,PRESENTATION/"ActorMotion/1_rare_1_idle.png.meta")
            clips.append(motion(key,clip,"AppearanceMotion/"+key))
    manifest=OUT/"Clips.json"
    manifest.write_text(json.dumps({"clips":clips},separators=(",",":"))+"\n",encoding="utf-8")
    meta(manifest,PRESENTATION/"ActorMotion/Clips.json.meta")
    print(f"{len(clips)} motions")


if __name__=="__main__":
    main()
