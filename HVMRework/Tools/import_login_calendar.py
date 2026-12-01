"""Build the Unity monthly login calendar from the archived declarative reward tables."""

import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "Assets" / "BattleArena"
RESOURCE = ASSETS / "Resources" / "BattleArena"


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def main():
    published = read_json(ASSETS / "LoginCalendar" / "Source~" / "calendar-published.json")
    items = read_json(RESOURCE / "ItemsCatalog.json")["Items"]
    years = published["daily_gift"]
    types = published["daily_gift_types"]
    assert all([row["day"] for row in t["days"]] == list(range(1, 32)) for t in types)
    assert len({(y["year"], m["month"]) for y in years for m in y["months"]}) == 112
    assert all(row["count"] % 5 == 0 for t in types for row in t["days"] if row.get("drop_type") == 31)
    pairs = []
    for row in published["pair_chests"]:
        level, = row["level"]
        rounds, = level["level_pairs"]
        amount, = level["quantums"]
        assert row["type"] == "daily_gift" and not row["pet"] and not row["titan"] and not row["legend"]
        pairs.append({"id": row["id"], "rounds": rounds, "amount": amount})
    item_rows = []
    for kind, category in ((2, 9), (3, 7), (8, 8)):
        for quality in (2, 3, 4):
            item, = [r for r in items if r["Category"] == category and r["Quality"] == quality]
            item_rows.append({"kind": kind, "quality": quality, "id": item["Id"]})
    data = {"Years": years, "Types": types, "Pairs": pairs, "Items": item_rows}
    (RESOURCE / "LoginCalendar.json").write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
