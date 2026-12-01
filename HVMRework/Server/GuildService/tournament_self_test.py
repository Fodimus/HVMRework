"""Two simultaneous cups, four independent guest clients, five rounds and service restarts."""

from contextlib import ExitStack
from hashlib import sha256
import json
from pathlib import Path
import socket
import subprocess
import tempfile

from arena_self_test import Client, bonded_squad, companion_squad, exchange, move, omit_legacy_versions, squad, trained_companion, with_raven, with_bypass_hero, with_early_homing
from self_test import HERE, request, running


QUEUE = "/tournament/queue"
SQUAD = "/tournament/squad"


def roster(unit, team_level=37, hero_level=20):
    data = squad(unit)
    data["teamLevel"] = team_level
    data["heroes"][0]["level"] = hero_level
    return data


def match(view):
    return "/tournament/matches/" + view["matchId"]


def play(a, b, view, winner, forfeit=False):
    path = match(view)
    if forfeit:
        loser = b if winner == 0 else a
        first = loser.call("POST", path + "/forfeit")
        assert first["reason"] == "forfeit" and first["winnerSeat"] == winner
        assert loser.call("POST", path + "/forfeit") == first
        return None
    else:
        state = exchange(a, b, path, 1)
        checksum = sha256(json.dumps([state["seed"], state["events"]], sort_keys=True).encode()).hexdigest()
        report = {"turn": 1, "winnerSeat": winner, "stateHash": checksum}
        assert a.call("POST", path + "/result", report)["status"] == "confirming"
        assert b.call("GET", QUEUE)["status"] == "matched"
        closed = b.call("POST", path + "/result", report)
        assert closed["status"] == "finished" and a.call("POST", path + "/result", report) == closed
        assert a.call("POST", path + "/result", dict(report, winnerSeat=1 if winner != 1 else 0), 409)["code"] == "result_changed"
        return checksum


def main():
    with socket.socket() as probe:
        probe.bind(("127.0.0.1", 0))
        port = probe.getsockname()[1]
    with tempfile.TemporaryDirectory(prefix="tournament-five-rounds-") as directory, ExitStack() as clients:
        db = Path(directory) / "profiles.json"
        binary = Path(directory) / "server" / "GuildService.dll"
        subprocess.run(["dotnet", "build", "GuildService.csproj", "-c", "Release", "--nologo", "-v:q",
                        "-o", str(binary.parent)], cwd=HERE, check=True)
        def service():
            return running(port, db, binary)
        with service():
            players = [Client(port, "Кубок " + s) for s in ("А", "Б", "В", "Г")]
            for p in players:
                clients.callback(p.close)
            a, b, c, d = players
            assert len({p.process.pid for p in players}) == 4
            assert request(port, "GET", QUEUE, status=401)["code"] == "unauthorized"
            assert a.call("POST", QUEUE, None, 409)["code"] == "squad_required"
            assert a.call("PUT", SQUAD, roster(1, 36), 400)["code"] == "team_level"
            assert a.call("PUT", SQUAD, roster(1, 37, 19), 400)["code"] == "hero_level"
            for invalid in (-1, 28):
                assert a.call("PUT", SQUAD, dict(roster(1), rulesVersion=invalid), 400)["code"] == "rules_version_invalid"
            for p, unit, version in zip(players, (1, 2, 4, 45), (0, 1, 2, 3)):
                published = roster(unit) if version == 0 else dict(roster(unit), rulesVersion=version)
                expected = dict(published, rulesVersion=version)
                assert p.call("PUT", SQUAD, published) == p.call("GET", SQUAD) == expected
                assert p.call("GET", "/arena/squad") == {"heroes": [], "rulesVersion": 0}
            assert a.call("POST", QUEUE)["status"] == "queued"
            assert a.call("DELETE", QUEUE)["status"] == "idle"
            assert a.call("POST", QUEUE) == a.call("POST", QUEUE)
            assert a.call("PUT", SQUAD, roster(4), 409)["code"] == "squad_locked"
            assert a.call("PUT", SQUAD, dict(roster(1), rulesVersion=1), 409)["code"] == "squad_locked"
        with service():
            assert a.call("GET", QUEUE)["status"] == "queued"
            one = b.call("POST", QUEUE)
            c.call("POST", QUEUE)
            two = d.call("POST", QUEUE)
            assert one["cupId"] != two["cupId"] and one["matchId"] != two["matchId"]
            assert one["phase"] == two["phase"] == one["ticketCost"] == 1
            assert c.call("GET", match(one), None, 404)["code"] == "match_not_found"
            assert b.call("GET", "/tournament/cups/" + two["cupId"], None, 404)["code"] == "cup_not_found"
            assert a.call("GET", "/arena/matches/" + one["matchId"], None, 404)["code"] == "match_not_found"
            assert a.call("POST", QUEUE + "?afterMatchId=" + one["matchId"], None, 409)["code"] == "phase_open"
            assert a.call("POST", match(one) + "/commands", move(181), 409)["code"] == "time_limit"
            assert a.call("PUT", SQUAD, roster(1)) == dict(roster(1), rulesVersion=0)
            assert a.call("PUT", SQUAD, roster(4), 409)["code"] == "squad_locked"
            assert b.call("PUT", SQUAD, roster(2), 409)["code"] == "squad_locked"
        omit_legacy_versions(Path(str(db) + ".tournament.json"))
        pairs = [(a, b, one, [0, 0, 1, -1, 0]), (c, d, two, [-1] * 5)]
        for phase in range(1, 6):
            with service():
                for left, right, first, outcomes in pairs:
                    view = left.call("GET", QUEUE)
                    assert view["cupId"] == first["cupId"] and view["phase"] == phase and view["status"] == "matched"
                    state = left.call("GET", match(view))
                    assert state["mode"] == "tournament" and [p["guestId"] for p in state["players"]] == [
                        left.profile["id"], right.profile["id"]]
                    assert [p["rulesVersion"] for p in state["players"]] == ([0, 1] if left == a else [2, 3])
                    outcome_hash = play(left, right, view, outcomes[phase - 1], forfeit=(left == a and phase == 3))
                    end = right.call("GET", QUEUE)
                    assert end["phase"] == phase and end["matchId"] == view["matchId"]
                    assert end["rounds"] == view["rounds"] + [
                        {"phase": phase, "matchId": view["matchId"], "stateHash": outcome_hash}]
                    assert sum(row["points"] for row in end["standings"]) == phase * 2
                    if phase < 5:
                        assert end["status"] == "between" and not any(row["coins"] for row in end["standings"])
                        if left == a:
                            assert left.call("PUT", SQUAD, dict(roster(1), rulesVersion=1), 409)["code"] == "squad_locked"
                        else:
                            assert left.call("PUT", SQUAD, dict(roster(4), rulesVersion=3), 409)["code"] == "squad_locked"
                        assert left.call("POST", QUEUE) == left.call("GET", QUEUE)
                        transition = QUEUE + "?afterMatchId=" + view["matchId"]
                        assert left.call("POST", transition)["ready"]
                        assert left.call("DELETE", transition)["ready"] is False
                        assert left.call("POST", transition) == left.call("POST", transition)
                        assert not right.call("GET", QUEUE)["ready"]
            if phase < 5:
                with service():
                    for left, right, first, _ in pairs:
                        retained = left.call("GET", QUEUE)
                        assert retained["ready"] and retained["status"] == "between"
                        transition = QUEUE + "?afterMatchId=" + retained["matchId"]
                        created = right.call("POST", transition)
                        assert created["phase"] == phase + 1 and created["matchId"] != retained["matchId"]
                        assert left.call("POST", transition) == created == right.call("POST", transition)
                        assert left.call("GET", "/tournament/cups/" + first["cupId"]) == created
        with service():
            for left, right, first, _ in pairs:
                final = left.call("GET", QUEUE)
                assert final["phase"] == 5 and final["status"] == "finished"
                assert [r["phase"] for r in final["rounds"]] == list(range(1, 6))
                assert len({r["matchId"] for r in final["rounds"]}) == 5
                for item in final["rounds"]:
                    earlier = left.call("GET", "/tournament/matches/" + item["matchId"])
                    assert earlier["status"] == "finished"
                    assert [p["rulesVersion"] for p in earlier["players"]] == ([0, 1] if left == a else [2, 3])
                assert final == left.call("POST", QUEUE) == right.call("POST", QUEUE + "?afterMatchId=" + final["matchId"])
                places = [(r["points"], r["place"], r["coins"]) for r in final["standings"]]
                assert places == ([(7, 1, 5), (3, 2, 3)] if left == a else [(5, 1, 5), (5, 1, 5)])
            upgraded = dict(roster(1), rulesVersion=4)
            assert a.call("PUT", SQUAD, upgraded) == a.call("GET", SQUAD) == upgraded
            new = QUEUE + "?afterCupId=" + one["cupId"]
            assert a.call("POST", new) == a.call("POST", new)
            assert a.call("DELETE", QUEUE)["cupId"] == one["cupId"]
            a.call("POST", new)
            retry = b.call("POST", new)
            assert retry["phase"] == 1 and retry["cupId"] != one["cupId"] and b.call("POST", new) == retry
            path = match(retry)
            assert [p["rulesVersion"] for p in a.call("GET", path)["players"]] == [4, 1]
            assert exchange(a, b, path, 1)["completedTurn"] == 1
            report = {"turn": 1, "winnerSeat": 0, "stateHash": "a" * 64}
            a.call("POST", path + "/result", report)
            assert b.call("POST", path + "/result", dict(report, stateHash="b" * 64))["status"] == "disputed"
            blocked = a.call("GET", QUEUE)
            assert blocked["status"] == "disputed" and blocked["rounds"] == [] and not any(r["coins"] for r in blocked["standings"])
            assert a.call("POST", QUEUE + "?afterMatchId=" + retry["matchId"]) == blocked
            assert b.call("GET", "/tournament/cups/" + one["cupId"])["status"] == "finished"
            for player, unit, version in ((c, 4, 8), (d, 45, 7)):
                published = dict(roster(unit), rulesVersion=version)
                assert player.call("PUT", SQUAD, published) == published
            next_cup = QUEUE + "?afterCupId=" + two["cupId"]
            c.call("POST", next_cup)
            mixed = d.call("POST", next_cup)
            assert [p["rulesVersion"] for p in c.call("GET", match(mixed))["players"]] == [8, 7]
            play(c, d, mixed, 0)
            latest = Client(port, "Кубок Д")
            previous = Client(port, "Кубок Е")
            for player, unit, version in ((latest, 2, 11), (previous, 22, 10)):
                clients.callback(player.close)
                published = dict(roster(unit), rulesVersion=version)
                if version == 11:
                    published["heroes"][0].update({k:v for k,v in bonded_squad()["heroes"][0].items() if k.startswith("bond")})
                    assert player.call("PUT", SQUAD, published, 400)["code"] == "bond_invalid"
                    published["teamLevel"] = 150
                    published["companion"] = companion_squad()["companion"]
                assert player.call("PUT", SQUAD, published) == published
            latest.call("POST", QUEUE)
            mixed_v9 = previous.call("POST", QUEUE)
            assert [p["rulesVersion"] for p in latest.call("GET", match(mixed_v9))["players"]] == [11, 10]
            assert latest.call("GET", match(mixed_v9))["players"][0]["companion"] == companion_squad()["companion"]
            play(latest, previous, mixed_v9, 1)
            pet_cups = []
            for i,(first_pet, first_version, peer_version) in enumerate(((5105,12,12),(5104,12,11),(5110,12,11),
                                                                          (5105,13,13),(5105,13,12),(5104,13,11),
                                                                          (5105,14,14),(5105,14,13),
                                                                          (5105,15,15),(5105,15,14),
                                                                          (5105,16,16),(5105,16,15),
                                                                          (5105,17,17),(5105,17,16),(5105,18,18),(5105,18,17),
                                                                          (5132,19,19),(5134,19,18),
                                                                          (5113,20,20),(5115,20,19),
                                                                          (5113,21,21),(5113,21,20),
                                                                          (5103,22,22),(5103,22,21),
                                                                          (5160,23,23),(5160,23,22),
                                                                          (5160,24,24),(5160,24,23),(5160,24,22),
                                                                          (5160,25,25),(5160,25,24),(5160,25,22),
                                                                          (5160,26,26),(5160,26,25),(5160,26,22),
                                                                          (5160,27,27),(5160,27,26),(5160,27,22))):
                first = Client(port, "Зверовод " + str(i))
                peer = Client(port, "Погонщик " + str(i))
                second_pet = 5152 if peer_version>=23 else 5120 if peer_version==22 else 5115 if peer_version >= 20 else 5104
                for player, published in ((first, trained_companion(first_pet, first_version)),
                                           (peer, trained_companion(second_pet, peer_version) if peer_version >= 12 else companion_squad())):
                    clients.callback(player.close)
                    if first_version == 21:
                        published = with_raven(published,61 if player == first else 62)
                    if first_version == 26:
                        published = with_bypass_hero(published,649 if player==first else 653,61 if player==first else 62)
                    if first_version == 27:
                        published = with_early_homing(published,10 if player==first else 45)
                    published["teamLevel"] = 150
                    published["heroes"][0]["level"] = 20
                    assert player.call("PUT", SQUAD, published) == published
                first.call("POST", QUEUE)
                cup = peer.call("POST", QUEUE)
                snapshot = first.call("GET", match(cup))["players"]
                assert [p["rulesVersion"] for p in snapshot] == [first_version, peer_version]
                own = trained_companion(first_pet)["companion"]
                introduced = {19:19,20:20,21:20,22:22,23:23,24:23,25:23,26:23,27:23}.get(first_version,0)
                expected = (None if peer_version < introduced else own if peer_version >= 12 else
                            {k:v for k,v in own.items() if k not in ("thirdLevel", "auraLevel")} if first_pet == 5110 else None)
                assert snapshot[0].get("companion") == expected
                if peer_version >= 20:
                    assert snapshot[1]["companion"] == trained_companion(second_pet,peer_version)["companion"]
                if first_version == 21:
                    assert [next(h for h in p["heroes"] if h["unitId"] == 4)["skills"][-1]["level"] for p in snapshot] == [61,62]
                if first_version == 26:
                    for seat, unit in enumerate((649,653)):
                        hero=next(h for h in snapshot[seat]["heroes"] if h["unitId"]==unit)
                        assert hero["rank"]==12 and hero["skills"][-1]=={"skillId":unit*10+5,"level":61+seat}
                assert first.call("GET", SQUAD)["companion"] == own
                if first_version == 27:
                    for seat, unit in enumerate((10,45)):
                        assert with_early_homing({"heroes":[]},unit)["heroes"][0] in snapshot[seat]["heroes"]
                changed = first.call("GET", SQUAD)
                changed["companion"]["thirdLevel"] += 1
                assert first.call("PUT", SQUAD, changed, 409)["code"] == "squad_locked"
                play(first, peer, cup, 0)
                pet_cups.append((first, peer, cup, snapshot))
        with service():
            old = b.call("GET", "/tournament/cups/" + one["cupId"])
            assert len(old["rounds"]) == 5 and a.call("GET", SQUAD) == upgraded
            for round_ in old["rounds"]:
                old_match = b.call("GET", "/tournament/matches/" + round_["matchId"])
                assert [p["rulesVersion"] for p in old_match["players"]] == [0, 1]
            assert [p["rulesVersion"] for p in b.call("GET", path)["players"]] == [4, 1]
            replay = d.call("GET", match(mixed))
            assert replay["status"] == "finished" and [p["rulesVersion"] for p in replay["players"]] == [8, 7]
            replay = previous.call("GET", match(mixed_v9))
            assert replay["status"] == "finished" and [p["rulesVersion"] for p in replay["players"]] == [11, 10]
            assert replay["players"][0]["companion"] == companion_squad()["companion"]
            assert replay["players"][0]["heroes"][0]["bondPetId"] == 5113
            assert replay["players"][0]["heroes"][0]["bondLevel"] == 3
            for first, peer, cup, snapshot in pet_cups:
                assert peer.call("GET", match(cup))["players"] == snapshot
                transition = QUEUE + "?afterMatchId=" + cup["matchId"]
                first.call("POST", transition)
                next_phase = peer.call("POST", transition)
                assert next_phase["phase"] == 2 and peer.call("GET", match(next_phase))["players"] == snapshot
    print("PASS: two isolated pairs, eligibility, queue cancellation and reconnect, five rounds, "
          "scores, tied prizes, duplicate requests, dispute and cup history.")


if __name__ == "__main__":
    main()
