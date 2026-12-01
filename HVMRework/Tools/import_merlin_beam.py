"""Bake the six-tick Start animation for Merlin's skill 5163 into eight RGBA frames."""
import argparse
from pathlib import Path
import shutil
import tempfile

import numpy as np
from PIL import Image

from battle_figure_rig import Rig
from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, render


def bake(archive, output):
    source = archive / "port-assets/additional/gamedata/anim/HeroMerlin"
    with tempfile.TemporaryDirectory() as scratch:
        # Effects have separate rig and atlas names and share the base unit's texture.
        root = Path(scratch)
        target = root / "port-assets/additional/gamedata/anim/Beam"
        target.mkdir(parents=True)
        for extension in ("bin", "atlas"):
            shutil.copyfile(source / f"animation_HeroMerlin_sp3_laser.{extension}", target / f"skeleton.{extension}")
        shutil.copyfile(source / "skeleton.png", target / "skeleton.png")
        rig = Rig(root, "Beam", {"start"})
        duration = rig.clips["start"][0]
        if rig.unsupported or abs(duration - .2) > .0001:
            raise ValueError("Unexpected effect rig or clip duration")
        frames = [rig.pose("start", (i + .5) * duration / 8) for i in range(8)]
        points = np.concatenate([part.vertices for pose in frames for part in pose])
        # The beam travels along positive X; keep the caster's origin at the same Y in every cell.
        low = np.array([np.floor(points[:, 0].min()) - 3, -np.ceil(abs(points[:, 1]).max()) - 3])
        high = np.array([np.ceil(points[:, 0].max()) + 3, -low[1]])
        sheet = Image.new("RGBA", (512, 512))
        for i, pose in enumerate(frames):
            image = render(pose, .20, low, high).resize((512, 64), Image.Resampling.LANCZOS)
            if not image.getchannel("A").getbbox():
                raise ValueError(f"Empty frame {i}")
            sheet.paste(image, (0, i * 64))
        output.parent.mkdir(parents=True, exist_ok=True)
        sheet.save(output, optimize=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument("--output", type=Path, default=PROJECT /
                        "Assets/BattleArena/Resources/BattleArena/Presentation/Effects/MerlinBeam5163.png")
    args = parser.parse_args()
    bake(args.archive, args.output)
