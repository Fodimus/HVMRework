"""Bake both additional Hydra forms from their authored animation clips."""
import json
from pathlib import Path
from tempfile import TemporaryDirectory

from import_battle_figures import DEFAULT_ARCHIVE, bake
from import_guild_boss import RESOURCES, build


if __name__ == "__main__":
    config = build()
    unit = config["UnitId"]
    output = RESOURCES / "Presentation/HydraForms"
    output.mkdir(exist_ok=True)
    with TemporaryDirectory() as scratch:
        staging = Path(scratch)
        clips = []
        for form in sorted({row["Skin"] for row in config["Levels"]} - {0}):
            entry, notes = bake((unit, "BossHydra", f"atk_{form}"), DEFAULT_ARCHIVE, staging,
                                idle_key=f"idle_{form}", stem=f"{unit}_{form}")
            clips.append(dict(entry, form=form))
            print(f"Form {form}: {entry}, rig notes: {notes}", flush=True)
        (staging / "Clips.json").write_text(json.dumps({"actors": clips}, indent=2) + "\n", encoding="utf-8")
        for source in staging.iterdir():
            (output / source.name).write_bytes(source.read_bytes())
