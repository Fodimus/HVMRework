"""Bake Raven's and Nosferatu's published target effects from the original rigs and textures."""
import argparse
import shutil
import tempfile
from pathlib import Path

import numpy as np
from PIL import Image

from battle_figure_rig import Rig
from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, render, visible_bounds


def bake(archive, output, unit, name, skill, duration, *, clip="start", prefix="RavenImpact", fit_visible=False):
    source = archive / "port-assets/additional/gamedata/anim" / unit
    if not (source / f"animation_{name}.bin").is_file():
        source = archive / "port-assets/main/gamedata/anim" / unit
    with tempfile.TemporaryDirectory() as folder:
        root = Path(folder)
        target = root / "port-assets/additional/gamedata/anim/Impact"
        target.mkdir(parents=True)
        for extension in ("bin", "atlas"):
            shutil.copyfile(source / f"animation_{name}.{extension}", target / f"skeleton.{extension}")
        shutil.copyfile(source / "skeleton.png", target / "skeleton.png")
        common = Path("port-assets/main/gamedata/anim/common_sprites.png")
        (root / common).parent.mkdir(parents=True)
        shutil.copyfile(archive / common, root / common)
        rig = Rig(root, "Impact", {clip})
        seconds = rig.clips[clip][0]
        if abs(seconds - duration) > .001:
            raise ValueError(f"Unexpected duration for {name}: {seconds}")
        poses = [rig.pose(clip, seconds * (i + .5) / 16) for i in range(16)]
        if rig.unsupported:
            raise ValueError(f"Unsupported effect data: {rig.unsupported}")
        points = np.concatenate([part.vertices for pose in poses for part in pose])
        # Keep the attachment origin in the center of every cell, even as the effect moves.
        # The flame has a long overhead shaft. Fit its impact horizontally and clip
        # the shaft at the edge of the battle token instead of shrinking the contact.
        framing = points[:, 0] if skill == 43 else points
        if fit_visible:
            framing = np.asarray([visible_bounds(pose) for pose in poses])
        radius = np.ceil(np.max(np.abs(framing))) + 2
        side = np.array([radius, radius])
        cell = 160
        sheet = Image.new("RGBA", (cell * 4, cell * 4))
        visible = 0
        for i, pose in enumerate(poses):
            frame = render(pose, cell / (2 * radius), -side, side).resize((cell, cell), Image.Resampling.LANCZOS)
            visible += bool(frame.getchannel("A").getbbox())
            sheet.paste(frame, (i % 4 * cell, i // 4 * cell))
        if visible < 8:
            raise ValueError(f"Only {visible} visible frames for {name}")
        output.mkdir(parents=True, exist_ok=True)
        sheet.save(output / f"{prefix}{skill}.png", optimize=True)
        print(f"{skill}: {seconds:.4f}s, {visible}/16 visible frames, extent {2 * radius:g}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument("--output", type=Path, default=PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation/Effects")
    args = parser.parse_args()
    bake(args.archive, args.output, "HeroRaven_rare_1", "Raven_rare_1_sp2_goal", 42, 2)
    bake(args.archive, args.output, "HeroRaven", "Raven_sp3_explosion", 43, 1.6667)
    bake(args.archive, args.output, "HeroNosferatu", "HeroNosferatu_sp2_goal", 7002, 1.3333,
         prefix="BatImpact", fit_visible=True)
