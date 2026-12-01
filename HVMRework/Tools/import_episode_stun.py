"""Bake the rotating head effect seen on Thunder after the Dark Lord's strike."""
import shutil
import tempfile
import uuid
from pathlib import Path

import numpy as np
from PIL import Image

from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, Rig, render


def bake():
    folder = DEFAULT_ARCHIVE / "port-assets/main/gamedata/anim/effects_common"
    with tempfile.TemporaryDirectory() as temp:
        working = Path(temp)
        for suffix in (".atlas", ".bin"):
            shutil.copyfile(folder / ("animation_stun" + suffix), working / ("skeleton" + suffix))
        shutil.copyfile(folder / "skeleton.png", working / "skeleton.png")
        rig = Rig(DEFAULT_ARCHIVE, "effects_common", {"start", "loop"}, folder=working)
        assert not rig.unsupported and rig.clips["start"][0] == .5 and rig.clips["loop"][0] == 2
        poses = [rig.pose(clip, frame / 24, allow_empty=True)
                 for clip, count in (("start", 12), ("loop", 48)) for frame in range(count)]
        vertices = np.concatenate([draw.vertices for pose in poses for draw in pose])
        lo, hi = vertices.min(axis=0), vertices.max(axis=0)
        cells = np.array([128, 96])
        scale = min((cells - 4) / (hi - lo))
        lo = (lo + hi) / 2 - cells / (2 * scale)
        hi = lo + (cells - .01) / scale
        sheet = Image.new("RGBA", (1024, 768))
        for index, pose in enumerate(poses):
            sheet.paste(render(pose, scale, lo, hi), (index % 8 * 128, index // 8 * 96))

    dest = PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation/EpisodeBattle/Stun.png"
    sheet.save(dest)
    meta = dest.with_suffix(".png.meta")
    if not meta.exists():
        source = dest.with_name("LichAura.png.meta").read_text(encoding="utf-8")
        guid = uuid.uuid5(uuid.NAMESPACE_URL, dest.relative_to(PROJECT).as_posix()).hex
        meta.write_text("\n".join("guid: " + guid if line.startswith("guid: ") else line
                                  for line in source.splitlines()) + "\n", encoding="utf-8")


if __name__ == "__main__":
    bake()
