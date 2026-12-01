"""Exercise guest dungeon records, top 50 and persistence on an isolated loopback service."""

from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import socket
import subprocess
import tempfile

from self_test import HERE, request, running


def main():
    with tempfile.TemporaryDirectory(prefix="ba-dungeon-leaders-") as temp:
        data = Path(temp) / "state.json"
        output = Path(temp) / "service"
        subprocess.run(["dotnet", "build", "GuildService.csproj", "-c", "Release", "-o", str(output),
                        "--nologo", "-v:q"], cwd=HERE, check=True)
        dll = output / "GuildService.dll"
        with socket.socket() as probe:
            probe.bind(("127.0.0.1", 0))
            port = probe.getsockname()[1]

        def register(name):
            return request(port, "POST", "/guests", {"displayName": name}, status=201)

        def board(guest):
            return request(port, "GET", "/dungeon/leaders", token=guest["token"])

        def record(guest, floor, level=28, status=200):
            return request(port, "PUT", "/dungeon/record", {"reachedFloor": floor, "teamLevel": level}, guest["token"], status)

        with running(port, data, dll):
            first, second = register("Ольга"), register("Максим")
        # A real v1 guild database predates both optional dungeon fields.
        legacy = json.loads(data.read_bytes())
        for guest in legacy["Guests"]:
            guest.pop("DungeonFloor")
            guest.pop("DungeonTeamLevel")
        data.write_text(json.dumps(legacy, ensure_ascii=False), encoding="utf-8")

        with running(port, data, dll):
            assert board(first) == board(second) == {"rows": [], "self": None}
            request(port, "GET", "/dungeon/leaders", status=401)
            request(port, "PUT", "/dungeon/record", {"reachedFloor": 2, "teamLevel": 11}, status=401)
            for floor, level in ((1, 11), (0, 11), (3002, 28), (2, 10), (2, 352)):
                assert record(first, floor, level, 400)["code"] == "invalid_dungeon_record"
            assert board(first) == {"rows": [], "self": None}
            assert record(first, 2, 11)["reachedFloor"] == 2
            assert board(second)["self"] is None and len(board(second)["rows"]) == 1
            record(second, 2, 12)
            ids = sorted(g["profile"]["id"] for g in (first, second))
            assert [r["playerId"] for r in board(second)["rows"]] == ids
            guild = request(port, "POST", "/guilds", {"name": "Искатели", "description": ""}, first["token"], 201)
            membership = "/guilds/" + guild["id"]
            request(port, "POST", membership+"/join", token=second["token"])
            assert all(r["guildName"] == "Искатели" for r in board(first)["rows"])
            record(first, 10, 29)
            high = record(first, 11, 20)
            assert high == {"rank": 1, "playerId": first["profile"]["id"], "name": "Ольга", "guildName": "Искатели",
                            "teamLevel": 29, "reachedFloor": 11}
            assert record(first, 11, 29) == record(first, 3, 320) == high
            assert record(first, 11, 30)["teamLevel"] == 30
            with ThreadPoolExecutor(max_workers=4) as pool:
                attempts = [pool.submit(record, second, n, 28) for n in (3, 4, 6, 5, 6, 4)]
                for attempt in attempts:
                    attempt.result()
            assert board(second)["self"]["reachedFloor"] == 6
            request(port, "POST", membership+"/leave", token=second["token"])
            assert board(second)["self"]["guildName"] == ""

            # More than fifty guests have actually published; the second player's row is outside the page.
            for i in range(50):
                record(register("Участник "+str(i)), 9)
            top = board(second)
            assert len(top["rows"]) == 50 and [r["rank"] for r in top["rows"]] == list(range(1, 51))
            assert len({r["playerId"] for r in top["rows"]}) == 50
            assert [r["playerId"] for r in top["rows"][1:]] == sorted(r["playerId"] for r in top["rows"][1:])
            assert top["self"]["rank"] == 52 and top["self"]["playerId"] not in {r["playerId"] for r in top["rows"]}
            leader = board(first)["self"]
        raw = data.read_text(encoding="utf-8")
        assert first["token"] not in raw and second["token"] not in raw
        with running(port, data, dll):
            assert board(second) == top and board(first)["self"] == leader
            assert record(first, 11, 30) == leader and board(second) == top
        print("Dungeon leaderboard passed: guest auth, legacy save, ties, concurrent records, guild changes, 50 rows, rank 52 and restart.")


if __name__ == "__main__":
    main()
