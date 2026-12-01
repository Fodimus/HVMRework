"""Exercise ranked enrollment, promotion, daily payout, durable receipts and legacy pairing over HTTP."""

from contextlib import ExitStack
import os
from pathlib import Path
import socket
import subprocess
import tempfile
from unittest.mock import patch

from arena_self_test import Client, QUEUE, SQUAD, exchange, squad
from self_test import HERE, request, running

RANKED = "/arena/ranked-queue"
UNRATED = "/arena/unrated-queue"
HISTORY = "/arena/history"


def pair(a, b, partner_queue=RANKED):
    assert a.call("POST", RANKED)["status"] == "queued"
    result = b.call("POST", partner_queue)
    assert result["status"] == "matched"
    return "/arena/matches/" + result["matchId"]


def result(a, b, seat=0):
    path = pair(a, b)
    exchange(a, b, path, 1)
    report = {"turn": 1, "winnerSeat": seat, "stateHash": "a" * 64}
    assert a.call("POST", path + "/result", report)["receipts"] is None
    answer = b.call("POST", path + "/result", report)
    assert a.call("GET", path + "?after=2") == b.call("POST", path + "/result", report) == answer
    return answer["receipts"]


def main():
    subprocess.run(["dotnet", "build", "GuildService.csproj", "-c", "Release", "--nologo", "-v:q"], cwd=HERE, check=True)
    with socket.socket() as listener:
        listener.bind(("127.0.0.1", 0))
        port = listener.getsockname()[1]
    with tempfile.TemporaryDirectory(prefix="ba-ranked-") as directory, ExitStack() as clients:
        db = Path(directory) / "guests.json"
        clock = Path(directory) / "clock.txt"
        midnight = 20000 * 86400
        clock.write_text(str(midnight - 1), "ascii")
        clients.enter_context(patch.dict(os.environ, {"ARENA_TEST_CLOCK_FILE": str(clock)}))
        log = clients.enter_context(open(os.environ["ARENA_TEST_LOG"], "w", encoding="utf-8")) if os.environ.get("ARENA_TEST_LOG") else None
        with running(port, db, log=log):
            a, b = Client(port, "Рейтинг А"), Client(port, "Рейтинг Б")
            clients.callback(a.close)
            clients.callback(b.close)
            request(port, "GET", HISTORY, status=401)
            assert a.call("GET", HISTORY) == {"receipts": [], "self": None, "leaders": [], "paidWinsToday": 0,
                                              "paidWinLimit": 0, "nextLeagueRating": 0}
            for index, client in enumerate((a, b), 1):
                client.call("PUT", SQUAD, dict(squad(index), rulesVersion=7))
            a.call("POST", RANKED)
            a.call("DELETE", QUEUE)
            opening = a.call("GET", HISTORY)["receipts"]
            assert len(opening) == 1 and opening[0]["openingCoins"] == 500 and opening[0]["matchId"] is None
            mixed = pair(a, b, QUEUE)
            assert a.call("GET", mixed)["mode"] == "unrated"
            assert b.call("POST", mixed + "/forfeit")["receipts"] is None
            assert b.call("GET", HISTORY)["self"] is None and a.call("GET", HISTORY)["receipts"] == opening
            # The visible unrated search has its own FIFO, even when a rated guest is waiting.
            c = Client(port, "Свободный отряд")
            clients.callback(c.close)
            c.call("PUT", SQUAD, squad(1))
            assert a.call("POST", RANKED)["status"] == "queued"
            unrated_queue = {"status":"queued", "matchId":None, "mode":"unrated"}
            assert b.call("POST", UNRATED) == b.call("GET", QUEUE) == unrated_queue
            assert b.call("DELETE", QUEUE) == {"status":"matched", "matchId":mixed.rsplit("/",1)[-1]}
            assert b.call("POST", UNRATED) == unrated_queue
            match_id = c.call("POST", UNRATED)["matchId"]
            path = "/arena/matches/" + match_id
            assert a.call("GET", QUEUE)["status"] == "queued"
            exchange(b, c, path, 1)
            agreed = {"turn":1, "winnerSeat":0, "stateHash":"b"*64}
            b.call("POST", path+"/result", agreed)
            casual = c.call("POST", path+"/result", agreed)
            assert casual["mode"] == "unrated" and casual["reason"] == "consensus"
            assert casual["receipts"] is None and not casual["prizeChestAwarded"]
            assert all(not guest.call("GET", HISTORY)["receipts"] for guest in (b,c))
            assert a.call("DELETE", QUEUE)["status"] == "idle"
            winner, loser = result(a, b)
            assert (winner["ratingAfter"], winner["arenaCoins"], winner["teamExp"], winner["paidWinNumber"]) == (20, 1, 4, 1)
            assert (loser["ratingAfter"], loser["arenaCoins"], loser["teamExp"]) == (0, 0, 0)
            assert a.call("GET", HISTORY)["leaders"] == b.call("GET", HISTORY)["leaders"]
            assert a.call("GET", HISTORY)["nextLeagueRating"] == 400
            opened_two = 0
            for paid in range(2, 42):
                win = result(a, b)[0]
                assert win["paidWinNumber"] == (paid if paid <= 40 else 0)
                if win["leagueAfter"] != win["leagueBefore"]:
                    assert win["ratingBefore"] < 400 <= win["ratingAfter"] and win["openingCoins"] == 500
                    opened_two += 1
                if win["leagueBefore"] == 2 and paid <= 40:
                    assert win["arenaCoins"] == 2 and win["teamExp"] == 5
            assert opened_two == 1 and win["arenaCoins"] == win["teamExp"] == 0
            unchanged = a.call("GET", HISTORY)["self"]["rating"]
            for r in result(a, b, -1):
                assert r["ratingBefore"] == r["ratingAfter"] and r["arenaCoins"] == 0
            left = pair(a, b)
            for r in a.call("POST", left + "/forfeit")["receipts"]:
                assert r["ratingAfter"] == r["ratingBefore"] and r["paidWinNumber"] == 0
            disputed = pair(a, b)
            exchange(a, b, disputed, 1)
            a.call("REPLAY", disputed)
            assert b.call("POST", disputed + "/result", {"turn": 1, "winnerSeat": 1, "stateHash": "e" * 64})["status"] == "disputed"
            history = a.call("GET", HISTORY)
            assert history["self"]["rating"] == unchanged and history["self"]["place"] == 1
            assert history["paidWinsToday"] == history["paidWinLimit"] == 40 and history["nextLeagueRating"] == 800
            assert all(r["guestId"] == a.profile["id"] for r in history["receipts"])
            assert c.call("POST", UNRATED) == unrated_queue
        with running(port, db, log=log):
            assert c.call("GET", QUEUE) == unrated_queue
            assert c.call("DELETE", QUEUE) == {"status":"matched", "matchId":match_id}
            assert c.call("GET", path)["mode"] == "unrated" and not c.call("GET", HISTORY)["receipts"]
            assert a.call("GET", HISTORY) == history
            assert b.call("GET", left)["receipts"] == a.call("GET", left)["receipts"]
        clock.write_text(str(midnight), "ascii")
        with running(port, db, log=log):
            next_day = a.call("GET", HISTORY)
            assert next_day["paidWinsToday"] == 0 and next_day["receipts"] == history["receipts"]
            reset = result(a, b)[0]
            assert (reset["paidWinNumber"], reset["arenaCoins"], reset["teamExp"]) == (1, 2, 5)
            assert a.call("GET", HISTORY)["paidWinsToday"] == 1
            # Demotion uses the exit threshold. A second promotion cannot pay the opening grant again.
            for _ in range(64):
                lost = result(a, b, 1)[0]
                if lost["leagueAfter"] == 1:
                    assert lost["ratingBefore"] >= 250 > lost["ratingAfter"]
                    break
            else:
                raise AssertionError("no demotion")
            for _ in range(64):
                gained = result(a, b)[0]
                if gained["leagueAfter"] == 2:
                    assert gained["ratingAfter"] >= 400 and gained["openingCoins"] == 0
                    break
            else:
                raise AssertionError("no return to second league")
    print("ranked-arena-ok: isolated unrated queue, cancellation, rewards, UTC limit, league transitions, archive and restart")


if __name__ == "__main__":
    main()
