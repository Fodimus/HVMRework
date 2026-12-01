"""Build the star milestones from the published campaign_trophy_road snapshot."""
import argparse
from collections import Counter
import json
from pathlib import Path


ASSET_ROOT = Path(__file__).resolve().parents[1] / "Assets/BattleArena"
SOURCE = ASSET_ROOT / "Campaign/TrophyRoad/Source~/campaign_trophy_road.json"
RES = ASSET_ROOT / "Resources/BattleArena"


def build():
    rows = json.loads(SOURCE.read_text(encoding="utf-8"))
    items = {i["Id"]: i for i in json.loads((RES / "ItemsCatalog.json").read_text(encoding="utf-8"))["Items"]}
    assert [r["id"] for r in rows] == list(range(1, 113))
    assert Counter(r["reward_type"] for r in rows) == {0:53, 1:6, 3:5, 9:11, 22:6, 23:6, 24:6, 25:5, 26:5, 100:9}
    assert all(a["stars_target"] < b["stars_target"] for a, b in zip(rows, rows[1:]))
    milestones = []
    for r in rows:
        kind, rid = r["reward_type"], r.get("reward_id", 0)
        chest = r.get("chest_type", {}).get("id", 0)
        assert r["reward_amount"] > 0 and r["stars_target"] > 0
        assert (kind == 0) == bool(chest) == bool(r["reward_chest"])
        assert (kind in (1,100)) == bool(rid)
        if kind == 1:
            assert rid in items
        milestones.append(dict(Id=r["id"], Stars=r["stars_target"], Type=kind, RewardId=rid,
                               ChestId=chest, ChestKey=r["reward_chest"], Amount=r["reward_amount"],
                               Major=r["is_big"]))
    return {"Milestones": milestones}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    path = RES / "CampaignTrophyRoad.json"
    text = json.dumps(build(), ensure_ascii=False, indent=2) + "\n"
    if args.check:
        if path.read_text(encoding="utf-8") != text:
            raise SystemExit("The campaign trophy road resource is out of date.")
    else:
        path.write_text(text, encoding="utf-8")
    print("112 verified campaign star milestones.")
