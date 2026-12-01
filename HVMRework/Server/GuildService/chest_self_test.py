"""Real HTTP league-chest awards, timers, full slots, retries and offline automatic opening."""

from contextlib import ExitStack
import json
import os
from pathlib import Path
import socket
import subprocess
import tempfile
from unittest.mock import patch

from arena_self_test import Client, QUEUE, SQUAD, exchange, squad
from self_test import HERE, request, running

CHESTS = "/arena/chests"
JOIN = "/arena/chest-queue"
RANKED = "/arena/ranked-queue"


def fight(left, right, queue=JOIN, winner=0, other_queue=None):
    assert left.call("POST", queue)["status"] == "queued"
    match = right.call("POST", other_queue or queue)["matchId"]
    path = "/arena/matches/" + match
    exchange(left, right, path, 1)
    report = {"turn": 1, "winnerSeat": winner, "stateHash": "f" * 64}
    left.call("POST", path + "/result", report)
    result = right.call("POST", path + "/result", report)
    assert right.call("POST", path + "/result", report) == result
    return result


def chest_action(client, chest, action, status=200):
    return client.call("POST", CHESTS + "/" + chest["id"] + "/" + action, None, status)


def verify_loot_tables():
    data = json.loads((HERE / "ArenaChestLoot.json").read_text("utf-8"))
    rules = json.loads((HERE / "ArenaChests.json").read_text("utf-8"))
    slots = {s["id"]: s for s in data["slots"]}
    types = {t["id"]: t for t in data["types"]}
    assert len(slots) == 113 and len(types) == 6 and len(rules["types"]) == 7
    assert sum(t["weight"] for t in rules["types"]) == 1000
    items = json.loads((HERE / "bin/Release/net10.0/ItemsCatalog.json").read_text("utf-8-sig"))["Items"]
    categories = {3: 7, 7: 2, 8: 8, 50: 15}
    for slot in slots.values():
        if slot.get("action"):
            continue
        assert sum(r["probe"] for r in slot["drop"]) > 0 and slot["level_count"]
        for row in slot["drop"]:
            kind = row["drop_type"]
            assert kind in (3, 4, 7, 8, 9, 12, 16, 24, 50)
            if kind in categories:
                assert any(i["Category"] == categories[kind] and i["Quality"] == row["quality"] for i in items)
            if kind == 9:
                assert any(i["Id"] == row["quality"] for i in items)
    for t in rules["types"]:
        for level in range(1, 17):
            definition = types[t["loot"]]
            band = max((b for b in definition["levels"] if b["level_from"] <= level), key=lambda b: b["level_from"])
            assert all(key in slots for key in band["slots"])
            if t["id"] != 0:
                assert any(r["type"] == 6 and r["amount"] > 0 and r["level_from"] <= level <= r.get("level_to", 16)
                           for r in definition["rewards"])


def main():
    subprocess.run(["dotnet", "build", "GuildService.csproj", "-c", "Release", "--nologo", "-v:q"], cwd=HERE, check=True)
    verify_loot_tables()
    with socket.socket() as probe:
        probe.bind(("127.0.0.1", 0))
        port = probe.getsockname()[1]
    with tempfile.TemporaryDirectory(prefix="ba-chest-") as directory, ExitStack() as clients:
        db = Path(directory) / "guests.json"
        clock = Path(directory) / "now.txt"
        now = 1796000000
        clock.write_text(str(now), "ascii")
        clients.enter_context(patch.dict(os.environ, {"ARENA_TEST_CLOCK_FILE": str(clock)}))
        with running(port, db):
            a, b = Client(port, "Север"), Client(port, "Юг")
            clients.callback(a.close)
            clients.callback(b.close)
            request(port, "GET", CHESTS, status=401)
            for index, client in enumerate((a, b), 1):
                client.call("PUT", SQUAD, dict(squad(index), rulesVersion=8))
            assert not a.call("PUT", CHESTS + "/auto", {"enabled": False})["autoEnabled"]
            assert a.call("PUT", CHESTS + "/auto", {"enabled": True}, 409)["code"] == "chest_auto_locked"
            assert not fight(a, b, RANKED)["prizeChestAwarded"]
            assert not fight(a, b, winner=-1)["prizeChestAwarded"]
            assert not fight(a, b, other_queue=QUEUE)["prizeChestAwarded"]
            a.call("POST", JOIN)
            conceded = b.call("POST", JOIN)["matchId"]
            assert not b.call("POST", "/arena/matches/" + conceded + "/forfeit")["prizeChestAwarded"]
            a.call("POST", JOIN)
            conflict = "/arena/matches/" + b.call("POST", JOIN)["matchId"]
            exchange(a, b, conflict, 1)
            a.call("REPLAY", conflict)
            disputed = b.call("POST", conflict + "/result", {"turn": 1, "winnerSeat": 1, "stateHash": "a" * 64})
            assert disputed["status"] == "disputed" and not disputed["prizeChestAwarded"]
            assert not a.call("GET", CHESTS)["chests"]
            first_match = fight(a, b)
            assert first_match["prizeChestAwarded"]
            shelf = a.call("GET", CHESTS)
            chest = shelf["chests"][0]
            assert (shelf["capacity"], chest["typeId"], chest["slot"], chest["level"]) == (4, 1, 0, 1)
            assert chest["id"] == first_match["id"] and "contents" not in chest and not shelf["claims"]
            assert not b.call("GET", CHESTS)["chests"]
            assert chest_action(b, chest, "start", 404)["code"] == "chest_missing"
            assert chest_action(a, chest, "claim", 409)["code"] == "chest_not_ready"
            started = chest_action(a, chest, "start")
            assert chest_action(a, chest, "start") == started
            assert started["chests"][0]["readyAtUnixSeconds"] == now + 3600
            for _ in range(3):
                fight(a, b)
            full = a.call("GET", CHESTS)
            assert [c["typeId"] for c in full["chests"]] == [1, 1, 2, 1]
            assert a.call("POST", JOIN, None, 409)["code"] == "chest_slots_full"
            assert chest_action(a, full["chests"][1], "start", 409)["code"] == "chest_opening"
        with running(port, db):
            assert a.call("GET", CHESTS) == full
            clock.write_text(str(now + 3599), "ascii")
            assert chest_action(a, chest, "claim", 409)["code"] == "chest_not_ready"
            clock.write_text(str(now + 3600), "ascii")
            delivered = chest_action(a, chest, "claim")
            assert delivered == chest_action(a, chest, "claim") == chest_action(a, chest, "start")
            claim = delivered["claims"][0]
            assert claim["claimedAtUnixSeconds"] == now + 3600
            assert claim["id"] == "arena-chest/" + chest["id"] + "/" + a.profile["id"]
            assert {"type": 6, "itemId": 0, "amount": 30} in claim["rewards"]
            assert any(r["type"] == 1 for r in claim["rewards"]) and any(r["type"] == 10 for r in claim["rewards"])
            assert not b.call("GET", CHESTS)["claims"]
            # Advance in legacy ranked games with no chest drops; the same rating progression unlocks automatic opening.
            for _ in range(140):
                if a.call("GET", CHESTS)["autoAvailable"]:
                    break
                fight(a, b, RANKED)
            else:
                raise AssertionError("third league was not reached")
            auto = a.call("PUT", CHESTS + "/auto", {"enabled": True})
            assert auto["autoEnabled"] and sum(c["startedAtUnixSeconds"] > 0 for c in auto["chests"]) == 1
            now += 3600 + 3600 + 18000 + 3600
            clock.write_text(str(now), "ascii")
        with running(port, db):
            caught_up = a.call("GET", CHESTS)
            assert caught_up["autoEnabled"] and not caught_up["chests"] and len(caught_up["claims"]) == 4
            first_due = auto["chests"][0]["readyAtUnixSeconds"]
            assert [c["claimedAtUnixSeconds"] for c in caught_up["claims"][1:]] == [first_due, first_due+18000, first_due+21600]
            assert caught_up == a.call("GET", CHESTS)
            for expected, duration in [(1, 3600), (2, 18000), (1, 3600), (1, 3600), (100, 43200)]:
                assert fight(a, b)["prizeChestAwarded"]
                last = a.call("GET", CHESTS)["chests"][0]
                assert last["typeId"] == expected and last["readyAtUnixSeconds"] == now + duration and last["level"] >= 3
                now += duration
                clock.write_text(str(now), "ascii")
            final = a.call("GET", CHESTS)
            assert len(final["claims"]) == 9 and len({r["id"] for r in final["claims"]}) == 9
            coins = next(r["amount"] for r in final["claims"][-1]["rewards"] if r["type"] == 6)
            assert coins == 650
            assert not a.call("PUT", CHESTS + "/auto", {"enabled": False})["autoEnabled"]
        # Freeze a separate top-league boundary fixture in the isolated test database.
        snapshot = Path(str(db) + ".arena.json")
        database = json.loads(snapshot.read_text("utf-8"))
        old_claim = next(wallet for wallet in database["ChestWallets"] if wallet["GuestId"] == a.profile["id"])["Claims"][0]
        old_claim.pop("ClaimedAtUnixSeconds")
        last = next(m for m in reversed(database["Matches"]) if m.get("Receipts"))
        for seat in last["Receipts"]:
            seat["LeagueAfter"], seat["RatingAfter"] = 16, 15100
        snapshot.write_text(json.dumps(database, ensure_ascii=False), "utf-8")
        with running(port, db):
            restored_claims = a.call("GET", CHESTS)["claims"]
            assert restored_claims[0]["id"] == old_claim["Id"] and restored_claims[0]["claimedAtUnixSeconds"] == 0
            assert all(c["claimedAtUnixSeconds"] > 0 for c in restored_claims[1:])
            assert fight(b, a, other_queue=RANKED)["prizeChestAwarded"]
            top = b.call("GET", CHESTS)["chests"][0]
            assert (top["typeId"], top["level"]) == (1, 16)
            chest_action(b, top, "start")
            clock.write_text(str(now + 3600), "ascii")
            claim = chest_action(b, top, "claim")["claims"][0]
            assert {"type": 6, "itemId": 0, "amount": 300} in claim["rewards"]
    print("arena-chests-ok: nine original awards, one timer, four slots, offline auto, private durable loot, all source pools")


if __name__ == "__main__":
    main()
