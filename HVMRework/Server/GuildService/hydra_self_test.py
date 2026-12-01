"""HTTP integration for two guild members, real Arena receipts, boss raids and durable prizes."""
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import socket
import subprocess
import tempfile
import time
from unittest.mock import patch
import uuid

from self_test import HERE, request, running


def hero(unit, level=100):
    return dict(unitId=unit, level=level, stars=5, rank=10, equipment=[], skills=[])


def main():
    with tempfile.TemporaryDirectory(prefix="guild-hydra-") as temp:
        work = Path(temp)
        db = work / "guests.json"
        binary = work / "server" / "GuildService.dll"
        subprocess.run(["dotnet", "build", "GuildService.csproj", "-c", "Release", "--nologo", "-v:q",
                        "-o", str(binary.parent)], cwd=HERE, check=True)
        clock = work / "clock"
        start_time = int(time.time())
        clock.write_text(str(start_time))
        with socket.socket() as s:
            s.bind(("127.0.0.1", 0))
            port = s.getsockname()[1]

        def api(who, verb, path, payload=None, expected=200):
            return request(port, verb, path, payload, who["token"] if who else None, expected)

        def raid(who, verb="GET", route="", body=None, status=200):
            return api(who, verb, "/hydra" + route, body, status)

        def roster(who, units):
            return raid(who, "PUT", "/roster", {"teamLevel": 120, "heroes": list(map(hero, units))})

        def arena(first, second, consensus=True):
            for who in (first, second):
                api(who, "PUT", "/arena/squad", {"heroes": [hero(1)]})
            api(first, "POST", "/arena/queue")
            mid = api(second, "POST", "/arena/queue")["matchId"]
            path = "/arena/matches/" + mid
            if consensus:
                for who in (first, second):
                    api(who, "POST", path + "/commands", {"turn": 1, "action": "advance", "unitId": 0})
                for who in (first, second):
                    result = api(who, "POST", path + "/result", {"turn": 1, "winnerSeat": 0, "stateHash": "a" * 64})
                assert result["reason"] == "consensus"
            else:
                api(first, "POST", path + "/forfeit")
            return mid

        with patch.dict(os.environ, {"HYDRA_TEST_CLOCK_FILE": str(clock)}):
            with running(port, db, binary):
                a, b, late = [api(None, "POST", "/guests", {"displayName": n}, 201) for n in ("Первый", "Второй", "Третий")]
                assert raid(a, status=409)["code"] == "guild_required"
                guild = api(a, "POST", "/guilds", {"name": "Зимняя гидра", "description": ""}, 201)["id"]
                api(b, "POST", "/guilds/" + guild + "/join")
                # The published starters are level 2 even in a new team-level-1 account.
                low = raid(a, "PUT", "/roster", {"teamLevel": 1, "heroes": [hero(1, 2), hero(2, 2), hero(45, 2)]})
                assert low["status"] == "idle"
                assert raid(a, "POST", "/start", {}, 409)["code"] == "team_level"
                all_ids = [h["UnitId"] for h in json.loads((binary.parent / "HeroCollection.json").read_text(encoding="utf-8-sig"))["Heroes"]]
                full = [dict(hero(unit), equipment=[102] * 6) for unit in all_ids]
                full_request = {"teamLevel": 120, "heroes": full}
                assert len(json.dumps(full_request).encode()) > 16 * 1024
                assert len(raid(a, "PUT", "/roster", full_request)["roster"]) == len(all_ids)
                for user in (a, b):
                    roster(user, [1, 2, 4, 45])
                linked = [hero(unit) for unit in (1, 2, 4, 45)]
                linked[1].update(bondPetId=5113, bondPetLevel=130, bondPetRank=12, bondLevel=3)
                assert raid(a, "PUT", "/roster", {"teamLevel":120, "heroes":linked}, 400)["code"] == "bond_invalid"
                raid(a, "PUT", "/roster", {"teamLevel":150, "heroes":linked})
                assert raid(a, "PUT", "/roster", {"teamLevel": 120, "heroes": [hero(15001)]}, 400)["code"] == "roster_invalid"
                assert raid(b, "POST", "/start", {}, 409)["code"] == "leader_required"
                before = arena(a, b)
                rival = api(None, "POST", "/guests", {"displayName": "Четвёртый"}, 201)
                rivals = api(rival, "POST", "/guilds", {"name": "Соперники", "description": ""}, 201)["id"]
                roster(rival, [1])
                clock.write_text(str(int(time.time())))
                event = raid(a, "POST", "/start", {"previousEventId": ""})
                eid = event["eventId"]
                other = raid(rival)
                other_id = other["eventId"]
                assert other_id != eid and other["eligible"] and other["closesAtUnixSeconds"] == event["closesAtUnixSeconds"]
                assert len(other["rankings"]) == 2 and {r["place"] for r in other["rankings"]} == {1}
                newcomer = api(None, "POST", "/guests", {"displayName": "Пятый"}, 201)
                api(newcomer, "POST", "/guilds", {"name": "Новая гильдия", "description": ""}, 201)
                roster(newcomer, [1])
                watching = raid(newcomer, "POST", "/start", {})
                assert watching["eventId"] is None and watching["rankings"] == other["rankings"]
                assert watching["nextRoundAtUnixSeconds"] == event["closesAtUnixSeconds"]
                assert [m["guestId"] for m in event["members"]] == [a["profile"]["id"], b["profile"]["id"]]
                assert raid(a, "POST", "/start", {})["eventId"] == eid and event["attemptsLeft"] == 0
                def claim_match(who, mid, status=200):
                    return raid(who, "POST", "/arena-chests/open", {"eventId": eid, "matchId": mid}, status)
                assert claim_match(a, before, 400)["code"] == "chest_unearned"
                api(late, "POST", "/guilds/" + guild + "/join")
                roster(late, [4])
                assert raid(late)["eligible"] is False
                assert claim_match(late, before, 409)["code"] == "not_enrolled"
                skipped = arena(a, b, False)
                assert claim_match(a, skipped, 400)["code"] == "chest_unearned"
                first = arena(a, b)
                outside = arena(a, late)
                assert claim_match(b, outside, 400)["code"] == "chest_unearned"
                with ThreadPoolExecutor(2) as pool:
                    assert [r["attemptsLeft"] for r in pool.map(lambda _: claim_match(a, first), range(2))] == [1, 1]
                assert claim_match(b, first)["attemptsLeft"] == 1
                def choose(ids):
                    return {"eventId": eid, "requestId": uuid.uuid4().hex, "heroIds": ids}
                def begin(who, body, status=200):
                    return raid(who, "POST", "/attempts", body, status)
                assert begin(a, choose([2, 2]), 400)["code"] == "team_invalid"
                assert begin(a, choose([8]), 400)["code"] == "hero_not_owned"
                frozen = roster(a, [1, 2, 4, 8, 45])
                assert 8 not in frozen["rosterHeroIds"] and [h["unitId"] for h in frozen["roster"]] == [1, 2, 4, 45]
                req = choose([1, 2])
                with ThreadPoolExecutor(2) as pool:
                    scenes = list(pool.map(lambda _: begin(a, req), range(2)))
                assert scenes[0]["active"] == scenes[1]["active"] and scenes[1]["attemptsLeft"] == 0
                mine = scenes[0]["active"]
                assert mine["heroes"][1] == linked[1]
                assert mine["startingHealth"] == 60000 and mine["bossLevel"] == 1 and mine["damageCap"] == 196170000
                assert begin(a, dict(req, heroIds=[1]), 409)["code"] == "attempt_changed"
                assert begin(a, choose([4]), 409)["code"] == "attempt_active"
                theirs = begin(b, choose([1, 2]))["active"]
                assert theirs["id"] != mine["id"] and theirs["startingHealth"] == 60000

            with running(port, db, binary):
                assert raid(a)["active"] == mine and raid(b)["active"] == theirs
                assert begin(a, req)["active"] == mine
                def finish(user, attempt, damage, status=200):
                    return raid(user, "POST", "/attempts/result", {"eventId": eid, "attemptId": attempt["id"],
                                                                 "damage": damage}, status)
                assert finish(b, mine, 1, 404)["code"] == "attempt_not_found"
                assert finish(a, mine, mine["damageCap"] + 1, 400)["code"] == "damage_invalid"
                assert finish(a, mine, -1, 400)["code"] == "damage_invalid"
                with ThreadPoolExecutor(3) as pool:
                    futures = [pool.submit(finish, a, mine, 170000), pool.submit(finish, b, theirs, 60000),
                               pool.submit(finish, a, mine, 170000)]
                    for f in futures:
                        assert f.result()["last"]["status"] == "finished"
                assert finish(a, mine, 11, 409)["code"] == "result_changed"
                rival_chest = arena(b, rival)
                raid(rival, "POST", "/arena-chests/open", {"eventId": other_id, "matchId": rival_chest})
                rival_run = raid(rival, "POST", "/attempts", {"eventId": other_id,
                                 "requestId": uuid.uuid4().hex, "heroIds": [1]})["active"]
                scores = raid(rival, "POST", "/attempts/result", {"eventId": other_id,
                              "attemptId": rival_run["id"], "damage": 60000})["rankings"]
                assert [(r["place"], r["guildId"], r["souls"]) for r in scores] == [(1, guild, 3), (2, rivals, 1)]
                assert raid(a)["rankings"] == scores
                for user in (a, b):
                    state = raid(user)
                    assert (state["totalDamage"], state["souls"], state["chestLevel"]) == (230000, 3, 2)
                    assert state["active"] is None and sorted(state["usedHeroIds"]) == [1, 2]
                    assert state["last"]["reachedLevel"] == (3 if user == a else 2)
                assert claim_match(a, outside)["attemptsLeft"] == 1
                assert begin(a, choose([2, 4]), 409)["code"] == "hero_used"
                third = begin(a, choose([4]))["active"]
                assert third["startingHealth"] == 60000 and third["bossLevel"] == 1
                assert raid(a, "POST", "/claim", {"eventId": eid}, 409)["code"] == "prize_locked"
                clock.write_text(str(state["closesAtUnixSeconds"]))

            with running(port, db, binary):
                assert finish(a, third, 1, 409)["code"] == "event_closed"
                assert not raid(a)["active"] and raid(b)["canClaim"] and raid(late)["canClaim"] is False
                def claim(who):
                    return raid(who, "POST", "/claim", {"eventId": eid})
                next_event = raid(a, "POST", "/start", {"previousEventId": eid})
                assert next_event["eventId"] != eid and next_event["totalDamage"] == 0 and next_event["usedHeroIds"] == []
                assert len(next_event["rankings"]) == 3 and all(r["place"] == 1 and r["souls"] == 0 for r in next_event["rankings"])
                assert raid(newcomer)["eligible"] and raid(rival, route="?eventId=" + other_id)["rankings"] == scores
                assert raid(b)["unclaimedEventIds"] == [eid] and raid(late)["eligible"]
                with ThreadPoolExecutor(2) as pool:
                    claimed = list(pool.map(claim, [b, b]))
                prize = claimed[0]["prizes"][0]
                assert claimed[0] == claimed[1] and prize["chestLevel"] == 2 and prize["eventId"] == eid
                assert claim(a)["prizes"][0]["chestLevel"] == 2
                assert raid(late, "POST", "/claim", {"eventId": eid}, 409)["code"] == "not_enrolled"
            with running(port, db, binary):
                assert len(raid(a)["prizes"]) == 1 and raid(b)["prizes"] == [prize]
                assert raid(b, route="?eventId=" + eid)["chestClaimed"] and raid(b)["unclaimedEventIds"] == []
                assert claim(b)["prizes"] == [prize]
                api(late, "POST", "/guilds/" + guild + "/leave")
                api(late, "POST", "/guilds", {"name": "Другая", "description": ""}, 201)
                assert raid(late, route="?eventId=" + eid, status=404)["code"] == "event_not_found"
    print("PASS Hydra: guild enrollment, real Arena chest, frozen roster, independent boss levels, retries, "
          "shared souls, late arrivals, durable awards and three restarts.")


if __name__ == "__main__":
    main()
