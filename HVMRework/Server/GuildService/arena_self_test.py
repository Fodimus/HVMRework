"""Run the local HTTP protocol with two independent client processes and real server restarts."""

from contextlib import ExitStack
from hashlib import sha256
import json
import multiprocessing
from pathlib import Path
import socket
import subprocess
import tempfile
import time

from self_test import HERE, request, running


def client_process(port, name, pipe):
    """The guest token stays in this process for the entire test, including server restarts."""
    try:
        guest = request(port, "POST", "/guests", {"displayName": name}, status=201)
        pipe.send((True, guest["profile"]))
        while True:
            call = pipe.recv()
            if call is None:
                return
            method, path, body, expected = call
            if method == "REPLAY":
                # Canonical transcript checksum for the protocol fixture. Unity supplies its battle-state hash.
                match = request(port, "GET", path, token=guest["token"])
                data = json.dumps([match["seed"], match["players"], match["events"]], sort_keys=True).encode()
                body = {"turn": match["completedTurn"], "winnerSeat": 0, "stateHash": sha256(data).hexdigest()}
                method, path = "POST", path + "/result"
            value = request(port, method, path, body, guest["token"], expected)
            pipe.send((True, value))
    except BaseException as error:
        pipe.send((False, repr(error)))
    finally:
        pipe.close()


class Client:
    def __init__(self, port, name):
        context = multiprocessing.get_context("spawn")
        self.pipe, child = context.Pipe()
        self.process = context.Process(target=client_process, args=(port, name, child), daemon=True)
        self.process.start()
        child.close()
        self.profile = self.receive()

    def send(self, method, path, body=None, expected=200):
        self.pipe.send((method, path, body, expected))

    def receive(self):
        assert self.pipe.poll(15), "client timed out"
        succeeded, value = self.pipe.recv()
        assert succeeded, value
        return value

    def call(self, *args):
        self.send(*args)
        return self.receive()

    def close(self):
        if self.process.is_alive():
            self.pipe.send(None)
        self.process.join(timeout=3)
        if self.process.is_alive():
            self.process.kill()
            self.process.join()
        self.pipe.close()


QUEUE = "/arena/queue"
SQUAD = "/arena/squad"


def squad(unit):
    return {"heroes": [{"unitId": unit, "level": 2, "stars": 1, "rank": 1,
                        "equipment": [102] if unit == 1 else [], "skills": [{"skillId": unit * 10, "level": 1}]}]}


def bonded_squad():
    result = dict(squad(2), rulesVersion=10)
    result["heroes"][0].update(bondPetId=5113, bondPetLevel=130, bondPetRank=12, bondLevel=3)
    return result


def companion_squad():
    return dict(bonded_squad(), rulesVersion=11, companion={
        "unitId":5110, "rank":2, "level":50, "stars":3, "equippedMask":5, "primaryLevel":11, "supportLevel":7})


def trained_companion(unit, version=12):
    # The default fixture already binds Pixie to a level-130 owner. A selected
    # level-110 Pixie must use a roster without that different copy of the same pet.
    roster = squad(2) if unit == 5113 else companion_squad()
    return dict(roster, rulesVersion=version, companion={
        "unitId": unit, "rank": 7, "level": 110, "stars": 6, "equippedMask": 5,
        "primaryLevel": 11, "supportLevel": 7, "thirdLevel": 23, "auraLevel": 41})


def with_raven(squad_, wounds_level):
    raven = {"unitId":4, "rank":12, "level":130, "stars":7, "equipment":[],
             "skills":[{"skillId":40,"level":41},{"skillId":45,"level":wounds_level}]}
    return dict(squad_, heroes=[*squad_["heroes"], raven])


def with_bypass_hero(squad_, unit, level):
    hero = {"unitId":unit, "rank":12, "level":130, "stars":7, "equipment":[],
            "skills":[{"skillId":unit*10,"level":61},{"skillId":unit*10+5,"level":level}]}
    return dict(squad_, heroes=[*squad_["heroes"], hero])


def with_early_homing(squad_, unit):
    skill_ids = (100,103) if unit == 10 else (450,452)
    hero = {"unitId":unit, "rank":7, "level":80, "stars":3, "equipment":[],
            "skills":[{"skillId":skill_id,"level":41} for skill_id in skill_ids]}
    return dict(squad_, heroes=[*squad_["heroes"], hero])


def omit_legacy_versions(path):
    """Write the old on-disk shape for version-zero player records while the server is stopped."""
    count = 0
    def old_player(row):
        nonlocal count
        if "GuestId" in row and "Heroes" in row and row.get("RulesVersion") == 0:
            del row["RulesVersion"]
            count += 1
        return row
    snapshot = json.loads(path.read_text(encoding="utf-8"), object_hook=old_player)
    assert count > 0
    path.write_text(json.dumps(snapshot, ensure_ascii=False), encoding="utf-8")


def next_match(a, b):
    assert a.call("POST", QUEUE)["status"] == "queued"
    match_id = b.call("POST", QUEUE)["matchId"]
    assert match_id and a.call("GET", QUEUE)["matchId"] == match_id
    return "/arena/matches/" + match_id


def move(turn, unit=0):
    return {"turn": turn, "action": "ultimate" if unit else "advance", "unitId": unit}


def exchange(a, b, path, turn):
    a.send("POST", path + "/commands", move(turn))
    b.send("POST", path + "/commands", move(turn))
    a.receive()
    b.receive()
    return a.call("GET", path)


def main():
    subprocess.run(["dotnet", "build", "GuildService.csproj", "-c", "Release", "--nologo", "-v:q"],
                   cwd=HERE, check=True)
    with socket.socket() as probe:
        probe.bind(("127.0.0.1", 0))
        port = probe.getsockname()[1]
    with tempfile.TemporaryDirectory(prefix="arena-two-clients-") as directory, ExitStack() as clients:
        db = Path(directory) / "guests.json"
        with running(port, db):
            a, b = Client(port, "Игрок A"), Client(port, "Игрок Б")
            clients.callback(a.close)
            clients.callback(b.close)
            assert a.process.pid != b.process.pid and a.profile["id"] != b.profile["id"]
            outsider = request(port, "POST", "/guests", {"displayName": "Зритель"}, status=201)["token"]
            assert request(port, "GET", QUEUE, status=401)["code"] == "unauthorized"
            assert a.call("POST", QUEUE, None, 409)["code"] == "squad_required"
            assert a.call("PUT", SQUAD, {"heroes": []}, 400)["code"] == "squad_invalid"
            assert a.call("GET", SQUAD) == {"heroes": [], "rulesVersion": 0}
            for invalid in (-1, 28):
                assert a.call("PUT", SQUAD, dict(squad(1), rulesVersion=invalid), 400)["code"] == "rules_version_invalid"
            gear = {"unitId":39,"level":110,"stars":7,"rank":7,"equipment":[315],"skills":[],"enchantments":[5,0,0,0,0,0]}
            enchanted = {"heroes":[gear],"rulesVersion":18}
            assert a.call("PUT", SQUAD, enchanted) == enchanted
            assert a.call("PUT", SQUAD, dict(enchanted,rulesVersion=17), 400)["code"] == "enchantment_invalid"
            for pet in (5113,5115,5116,5123,5125,5128,5133,5145,5158,5166):
                defensive = trained_companion(pet, 20)
                assert a.call("PUT", SQUAD, defensive) == defensive
                assert a.call("PUT", SQUAD, dict(defensive, rulesVersion=19), 400)["code"] == "companion_invalid"
                locked = dict(defensive["companion"], rank=6, auraLevel=0)
                echoed = a.call("PUT", SQUAD, dict(defensive, companion=locked))["companion"]
                assert {"auraLevel": 0, **echoed} == locked
                for bad in (dict(locked,auraLevel=41), dict(defensive["companion"],auraLevel=40)):
                    assert a.call("PUT", SQUAD, dict(defensive,companion=bad), 400)["code"] == "companion_invalid"
            for pet in (5109,5111,5121,5124,5126,5132,5135,5143,5157,5161,5163,
                        5112,5119,5134,5136,5138,5142,5146,5148,5156):
                trained = trained_companion(pet, 19)
                assert a.call("PUT", SQUAD, trained) == trained
                assert a.call("PUT", SQUAD, dict(trained, rulesVersion=18), 400)["code"] == "companion_invalid"
                for invalid_aura in (0, 40, 111):
                    assert a.call("PUT", SQUAD, dict(trained, companion=dict(trained["companion"], auraLevel=invalid_aura)),
                                  400)["code"] == "companion_invalid"
            for changes in ({"enchantments":[6,0,0,0,0,0]},{"enchantments":[-1,0,0,0,0,0]},
                            {"enchantments":[1]},{"enchantments":[0,1,0,0,0,0]},{"equipment":[316]},
                            {"rank":1},{"level":2}):
                assert a.call("PUT",SQUAD,dict(enchanted,heroes=[dict(gear,**changes)]),400)["code"] == "enchantment_invalid"
            for empty in ([],[0]*6):
                original = dict(gear,enchantments=empty)
                echoed = a.call("PUT",SQUAD,dict(enchanted,heroes=[original]))
                assert "enchantments" not in echoed["heroes"][0]
            bonded = bonded_squad()
            valid_hero = bonded["heroes"][0]
            for values in ({"bondPetId": 0}, {"bondPetId": 999999}, {"unitId": 1},
                           {"bondPetLevel": 129}, {"bondPetRank": 11}, {"bondPetRank": 24},
                           {"bondPetLevel": 352}, {"bondPetRank": 13, "bondPetLevel": 250},
                           {"bondLevel": 0}, {"bondLevel": 131}):
                invalid = dict(bonded, heroes=[dict(valid_hero, **values)])
                assert a.call("PUT", SQUAD, invalid, 400)["code"] == "bond_invalid"
            shared = dict(bonded, heroes=[valid_hero, dict(valid_hero, unitId=45)])
            assert a.call("PUT", SQUAD, shared, 400)["code"] == "bond_invalid"
            assert a.call("PUT", SQUAD, dict(bonded, rulesVersion=9), 400)["code"] == "bond_invalid"
            forged = dict(bonded, heroes=[dict(valid_hero, bondAmount=999999, bondStat="HP")])
            assert a.call("PUT", SQUAD, forged) == bonded
            with_pet = companion_squad()
            active = with_pet["companion"]
            for changes in ({"unitId":5113}, {"rank":24}, {"rank":2,"level":9}, {"stars":1}, {"stars":16},
                            {"equippedMask":64}, {"equippedMask":-1}, {"primaryLevel":0}, {"primaryLevel":51},
                            {"supportLevel":0}, {"supportLevel":51}, {"rank":1,"supportLevel":1}):
                assert a.call("PUT", SQUAD, dict(with_pet, companion=dict(active, **changes)), 400)["code"] == "companion_invalid"
            assert a.call("PUT", SQUAD, dict(with_pet, rulesVersion=10), 400)["code"] == "companion_invalid"
            assert a.call("PUT", SQUAD, dict(with_pet, companion=dict(active, ingenuity=99999, baseDamage=99999))) == with_pet
            empty = dict.fromkeys(active, 0)
            assert a.call("PUT", SQUAD, dict(with_pet, companion=empty)) == dict(bonded, rulesVersion=11)
            for incomplete in ({}, {"unitId": 0}, {k: v for k, v in active.items() if k != "equippedMask"}):
                assert a.call("PUT", SQUAD, dict(with_pet, companion=incomplete), 400)["code"] == "invalid_request"
            for unit in (5104, 5105, 5110):
                trained = trained_companion(unit)
                assert a.call("PUT", SQUAD, trained) == trained
                assert a.call("PUT", SQUAD, dict(trained, rulesVersion=11), 400)["code"] == "companion_invalid"
                for changes in ({"thirdLevel": 20}, {"thirdLevel": 111}, {"auraLevel": 40}, {"auraLevel": 111},
                                {"rank": 3}, {"rank": 6}):
                    invalid_pet = dict(trained["companion"], **changes)
                    assert a.call("PUT", SQUAD, dict(trained, companion=invalid_pet), 400)["code"] == "companion_invalid"
            unsupported = dict(trained["companion"], unitId=5106)
            assert a.call("PUT", SQUAD, dict(trained, companion=unsupported), 400)["code"] == "companion_invalid"
            evolved = squad(1)
            evolved["heroes"][0]["stars"] = 15
            assert a.call("PUT", SQUAD, evolved) == dict(evolved, rulesVersion=0)
            evolved["heroes"][0]["stars"] = 16
            assert a.call("PUT", SQUAD, evolved, 400)["code"] == "hero_invalid"
            assert a.call("PUT", SQUAD, squad(1)) == dict(squad(1), rulesVersion=0)
            new_b = dict(squad(2), rulesVersion=1)
            assert b.call("PUT", SQUAD, new_b) == new_b
            assert a.call("POST", QUEUE)["status"] == "queued"
            assert a.call("DELETE", QUEUE)["status"] == "idle"
            assert a.call("POST", QUEUE)["status"] == a.call("POST", QUEUE)["status"] == "queued"
        omit_legacy_versions(Path(str(db) + ".arena.json"))
        with running(port, db):
            assert a.call("GET", QUEUE)["status"] == "queued"
            assert a.call("GET", SQUAD)["rulesVersion"] == 0 and b.call("GET", SQUAD) == new_b
            match_id = b.call("POST", QUEUE)["matchId"]
            path = "/arena/matches/" + match_id
            assert a.call("POST", QUEUE)["matchId"] == b.call("DELETE", QUEUE)["matchId"] == match_id
            first = a.call("GET", path)
            assert first == b.call("GET", path) and first["mode"] == "unrated"
            assert first["finishedAtUnixSeconds"] == 0
            assert [p["guestId"] for p in first["players"]] == [a.profile["id"], b.profile["id"]]
            assert [p["heroes"] for p in first["players"]] == [squad(1)["heroes"], squad(2)["heroes"]]
            assert [p["rulesVersion"] for p in first["players"]] == [0, 1]
            assert request(port, "GET", path, token=outsider, status=404)["code"] == "match_not_found"
            assert request(port, "POST", path + "/forfeit", token=outsider, status=404)["code"] == "match_not_found"
            new_a = dict(squad(45), rulesVersion=1)
            assert a.call("PUT", SQUAD, new_a) == new_a
            assert a.call("GET", path)["players"] == first["players"]
            assert a.call("POST", path + "/commands", move(1, 2), 400)["code"] == "command_invalid"
            assert a.call("POST", path + "/commands", move(2), 409)["code"] == "unexpected_turn"
            # Deliberately submit seat 1 first. Pending action contents are withheld until both submit.
            half = b.call("POST", path + "/commands", move(1))
            assert half["submitted"] == [False, True] and half["events"] == []
            assert b.call("POST", path + "/commands", move(1)) == half
            assert b.call("POST", path + "/commands", move(1, 2), 409)["code"] == "command_changed"
        omit_legacy_versions(Path(str(db) + ".arena.json"))
        with running(port, db):
            assert a.call("GET", path)["submitted"] == [False, True]
            assert a.call("GET", path)["players"] == first["players"]
            completed = a.call("POST", path + "/commands", move(1, 1))
            assert completed["completedTurn"] == 1 and completed["submitted"] == [False, False]
            assert [(e["seq"], e["seat"], e["action"], e["unitId"]) for e in completed["events"]] == [
                (1, 0, "ultimate", 1), (2, 1, "advance", 0)]
            assert a.call("POST", path + "/commands", move(1, 1))["events"] == completed["events"]
            assert b.call("GET", path + "?after=1")["events"] == completed["events"][1:]
            assert a.call("GET", path + "?after=3", None, 400)["code"] == "cursor_invalid"
            assert exchange(a, b, path, 2)["completedTurn"] == 2
            pending = a.call("REPLAY", path)
            assert pending["status"] == "confirming" and pending["winnerSeat"] == -1
            assert pending["finishedAtUnixSeconds"] == 0
            assert pending["reported"] == [True, False]
        with running(port, db):
            assert b.call("GET", path)["status"] == "confirming"
            before = int(time.time())
            result = b.call("REPLAY", path)
            assert (result["status"], result["reason"], result["winnerSeat"]) == ("finished", "consensus", 0)
            assert before <= result["finishedAtUnixSeconds"] <= int(time.time())
            assert b.call("REPLAY", path) == result
            assert a.call("GET", QUEUE)["matchId"] == match_id
            path2 = next_match(a, b)
            assert path2 != path and a.call("GET", path2)["players"][0]["heroes"] == squad(45)["heroes"]
            assert [p["rulesVersion"] for p in a.call("GET", path2)["players"]] == [1, 1]
            exchange(a, b, path2, 1)
            a.call("REPLAY", path2)
            conflict = b.call("POST", path2 + "/result", {"turn": 1, "winnerSeat": 1, "stateHash": "1" * 64})
            assert (conflict["status"], conflict["winnerSeat"], conflict["reason"]) == ("disputed", -1, "result_mismatch")
            assert conflict["finishedAtUnixSeconds"] == 0
            new_a = dict(new_a, rulesVersion=2)
            assert a.call("PUT", SQUAD, new_a) == new_a
            path3 = next_match(a, b)
            assert [p["rulesVersion"] for p in a.call("GET", path3)["players"]] == [2, 1]
            exchange(a, b, path3, 1)
            b.call("POST", path3 + "/commands", move(2))
            assert a.call("REPLAY", path3)["reason"] == "simulation_continues"
            new_b = dict(new_b, rulesVersion=2)
            assert b.call("PUT", SQUAD, new_b) == new_b
            path4 = next_match(a, b)
            assert [p["rulesVersion"] for p in a.call("GET", path4)["players"]] == [2, 2]
            before = int(time.time())
            outcome = b.call("POST", path4 + "/forfeit")
            assert (outcome["winnerSeat"], outcome["reason"]) == (0, "forfeit")
            assert before <= outcome["finishedAtUnixSeconds"] <= int(time.time())
            assert b.call("POST", path4 + "/forfeit") == outcome
            old_path = next_match(a, b)
            b.call("POST", old_path + "/forfeit")
            version_matches = []
            aura_pets = {19:(5134,5132), 20:(5113,5115), 21:(5113,5115), 22:(5103,5120), 23:(5160,5152), 24:(5160,5152), 25:(5160,5152),26:(5160,5152),27:(5160,5152)}
            aura_introduced = {19:19, 20:20, 21:20, 22:22, 23:23, 24:23, 25:23,26:23,27:23}
            for version, partner_version in [(v, p) for v in range(3, 28) for p in range(v + 1)]:
                pet_a = aura_pets.get(version,(5105,5104))[0]
                pet_b = aura_pets.get(partner_version,(5105,5104))[1]
                new_a = (trained_companion(pet_a, version) if version >= 12 else companion_squad() if version == 11
                         else bonded_squad() if version == 10 else dict(new_a, rulesVersion=version))
                if version == 21:
                    new_a = with_raven(new_a,61)
                if version==26:
                    new_a=with_bypass_hero(new_a,649,61)
                if version==27:
                    new_a=with_early_homing(new_a,10)
                assert a.call("PUT", SQUAD, new_a) == new_a
                partner = (trained_companion(pet_b, partner_version) if partner_version >= 12 else companion_squad() if partner_version == 11
                           else bonded_squad() if partner_version == 10 else dict(new_b, rulesVersion=partner_version))
                if version == 21 and partner_version >= 20:
                    partner = with_raven(partner,62)
                if version==26 and partner_version>=25:
                    partner=with_bypass_hero(partner,653,62)
                if version==27 and partner_version>=26:
                    partner=with_early_homing(partner,45)
                assert b.call("PUT", SQUAD, partner) == partner
                mixed_path = next_match(a, b)
                versions = [version, partner_version]
                assert [p["rulesVersion"] for p in a.call("GET", mixed_path)["players"]] == versions
                exchange(a, b, mixed_path, 1)
                a.call("REPLAY", mixed_path)
                receipt = b.call("REPLAY", mixed_path)
                assert (receipt["status"], receipt["reason"]) == ("finished", "consensus")
                version_matches.append((mixed_path, versions, receipt))
        # Recreate a historical completed row written before timestamps existed.
        snapshot_file = Path(str(db) + ".arena.json")
        snapshot = json.loads(snapshot_file.read_text(encoding="utf-8"))
        old_match = next(m for m in snapshot["Matches"] if old_path.endswith(m["Id"]))
        del old_match["FinishedAtUnixSeconds"]
        snapshot_file.write_text(json.dumps(snapshot), encoding="utf-8")
        with running(port, db):
            time.sleep(max(0, outcome["finishedAtUnixSeconds"] + 1.05 - time.time()))
            assert a.call("REPLAY", path) == result
            assert b.call("POST", path4 + "/forfeit") == outcome
            assert a.call("GET", path2)["finishedAtUnixSeconds"] == 0
            assert a.call("GET", path3)["finishedAtUnixSeconds"] == 0
            assert a.call("GET", old_path)["finishedAtUnixSeconds"] == 0
            assert b.call("POST", old_path + "/forfeit")["finishedAtUnixSeconds"] == 0
            assert a.call("GET", path)["winnerSeat"] == 0
            assert a.call("GET", path2)["status"] == "disputed"
            assert b.call("GET", path4)["reason"] == "forfeit"
            assert a.call("GET", SQUAD) == new_a
            assert [p["rulesVersion"] for p in a.call("GET", path)["players"]] == [0, 1]
            assert [p["rulesVersion"] for p in b.call("GET", path2)["players"]] == [1, 1]
            for mixed_path, versions, receipt in version_matches:
                replay = b.call("GET", mixed_path)
                assert [p["rulesVersion"] for p in replay["players"]] == versions
                for seat, player in enumerate(replay["players"]):
                    if versions[0]==27 and (seat==0 or versions[1]>=26):
                        expected=with_early_homing({"heroes":[]},10 if seat==0 else 45)["heroes"][0]
                        assert expected in player["heroes"]
                    if versions[0]==26 and (seat==0 or versions[1]>=25):
                        unit=649 if seat==0 else 653
                        hero=next(h for h in player["heroes"] if h["unitId"]==unit)
                        assert hero["rank"]==12 and hero["skills"][-1]=={"skillId":unit*10+5,"level":61+seat}
                    if versions[0] == 21 and (seat == 0 or min(versions) >= 20):
                        raven = next(h for h in player["heroes"] if h["unitId"] == 4)
                        assert raven["rank"] == 12 and raven["skills"][-1] == {"skillId":45,"level":61+seat}
                    if player["rulesVersion"] >= 12:
                        player_version = player["rulesVersion"]
                        if min(versions) == 11 or min(versions) < aura_introduced.get(player_version,0):
                            assert "companion" not in player
                        else:
                            ids = aura_pets.get(player_version,(5105,5104))
                            assert player["companion"] == trained_companion(ids[seat])["companion"]
                    if player["rulesVersion"] == 11:
                        assert player["companion"] == companion_squad()["companion"]
                    if player["rulesVersion"] == 10:
                        assert player["heroes"] == bonded_squad()["heroes"]
                assert a.call("REPLAY", mixed_path) == receipt
            assert a.call("GET", "/me") == a.profile and b.call("GET", "/me") == b.profile
    print("PASS: independent client processes, queue restore, frozen squads, canonical input order, retries, "
          "consensus, disagreement, forfeit, history and four service restarts.")


if __name__ == "__main__":
    main()
