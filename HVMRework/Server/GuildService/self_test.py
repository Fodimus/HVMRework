"""Exercise the actual HTTP service on an isolated loopback port and data file."""

import concurrent.futures
import contextlib
import json
import os
from pathlib import Path
import socket
import subprocess
import tempfile
import time
import urllib.error
import urllib.parse
import urllib.request
import uuid

HERE = Path(__file__).resolve().parent


def request(port, method, path, payload=None, token=None, status=200, *, timeout=4):
    headers = {}
    body = None
    if payload is not None:
        headers["Content-Type"] = "application/json"
        body = json.dumps(payload, ensure_ascii=False).encode()
    if token:
        headers["Authorization"] = "Bearer " + token
    req = urllib.request.Request(f"http://127.0.0.1:{port}/api{path}", data=body, headers=headers, method=method)
    try:
        response = urllib.request.urlopen(req, timeout=timeout)
    except urllib.error.HTTPError as error:
        response = error
    with response:
        result = json.load(response)
        if response.status != status:
            raise AssertionError(f"{method} {path}: expected {status}, got {response.status}")
        return result


@contextlib.contextmanager
def running(port, database, dll=None, log=None):
    env = dict(os.environ, GUILD_SERVICE_PORT=str(port), GUILD_SERVICE_DATA=str(database))
    flags = subprocess.CREATE_NO_WINDOW if os.name == "nt" else 0
    dll = dll or HERE / "bin" / "Release" / "net10.0" / "GuildService.dll"
    entry = [str(dll)] if Path(dll).suffix.lower() == ".exe" else ["dotnet", str(dll)]
    process = subprocess.Popen(entry, cwd=HERE, env=env, creationflags=flags,
                               stdout=log if log is not None else subprocess.DEVNULL,
                               stderr=log if log is not None else subprocess.DEVNULL)
    try:
        for attempt in range(100):
            if process.poll() is not None:
                raise RuntimeError(f"The service exited with status {process.returncode}")
            try:
                request(port, "GET", "/me", status=401)
                break
            except urllib.error.URLError:
                time.sleep(0.1)
        else:
            raise TimeoutError("The local server did not accept requests")
        yield
    finally:
        process.terminate()
        try:
            process.wait(timeout=5)
        except subprocess.TimeoutExpired:
            process.kill()
            process.wait(timeout=5)


def main():
    subprocess.run(["dotnet", "build", "GuildService.csproj", "-c", "Release", "--nologo", "-v:q"], cwd=HERE, check=True)
    with socket.socket() as probe:
        probe.bind(("127.0.0.1", 0))
        port = probe.getsockname()[1]
    with tempfile.TemporaryDirectory(prefix="battle-arena-guilds-") as directory:
        database = Path(directory) / "state.json"
        with running(port, database):
            a = request(port, "POST", "/guests", {"displayName": "Анна"}, status=201)
            b = request(port, "POST", "/guests", {"displayName": "Борис"}, status=201)
            aid, bid = a["profile"]["id"], b["profile"]["id"]
            assert aid != bid and a["token"] != b["token"]
            assert request(port, "GET", "/me", token=a["token"])["guildId"] is None
            assert request(port, "GET", "/me", token="*" * 43, status=401)["code"] == "unauthorized"
            guild_input = {"name": "Север", "description": "Тестовый отряд", "badgeBackground": 18, "badgeEmblem": 2}
            request(port, "POST", "/guilds", {**guild_input,"badgeBackground": 38}, a["token"], 400)
            guild = request(port, "POST", "/guilds", guild_input, a["token"], 201)
            gid = guild["id"]
            detail = "/guilds/" + gid
            assert guild["leaderId"] == aid and guild["memberCount"] == 1
            assert (guild["badgeBackground"], guild["badgeEmblem"]) == (18, 2)
            chat = detail + "/chat"
            request(port, "GET", chat, token=b["token"], status=403)
            message = {"requestId": str(uuid.uuid4()), "text": "Привет, альянс!"}
            request(port, "POST", chat, message, b["token"], 403)
            with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
                posts = [pool.submit(request, port, "POST", chat, message, a["token"]) for _ in range(2)]
                first_message, repeat_message = [p.result() for p in posts]
            assert first_message == repeat_message and first_message["senderId"] == aid
            request(port, "POST", chat, {**message, "text": "Другая реплика"}, a["token"], 409)
            request(port, "POST", chat, {**message, "text": " "}, a["token"], 400)
            assert request(port, "GET", "/me", token=b["token"])["guildId"] is None
            conflict = request(port, "POST", "/guilds", {"name": "север"}, b["token"], 409)
            assert conflict["code"] == "name_taken"
            matches = request(port, "GET", "/guilds?q=" + urllib.parse.quote("ЕВЕ"), token=b["token"])
            assert [g["id"] for g in matches["guilds"]] == [gid]
            with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
                joins = [pool.submit(request, port, "POST", detail + "/join", None, b["token"]) for _ in range(2)]
                assert all(f.result()["memberCount"] == 2 for f in joins)
            members = request(port, "GET", detail, token=a["token"])["members"]
            assert [(m["id"], m["displayName"], m["isLeader"]) for m in members] == [(aid, "Анна", True), (bid, "Борис", False)]
            assert request(port, "GET", chat, token=b["token"])["messages"] == [first_message]
        snapshot = database.read_text(encoding="utf-8")
        assert a["token"] not in snapshot and b["token"] not in snapshot
        with running(port, database):
            for guest in (a, b):
                assert request(port, "GET", "/me", token=guest["token"])["guildId"] == gid
                assert request(port, "GET", detail, token=guest["token"])["members"] == members
                assert request(port, "GET", detail, token=guest["token"])["badgeEmblem"] == 2
                assert request(port, "GET", chat, token=guest["token"])["messages"] == [first_message]
            assert request(port, "POST", detail + "/leave", token=a["token"])["guildId"] is None
            request(port, "GET", chat, token=a["token"], status=403)
            transferred = request(port, "GET", detail, token=b["token"])
            assert transferred["leaderId"] == bid and transferred["memberCount"] == 1
        # Existing version-one files predate selectable badges and stored chat.
        legacy = Path(directory) / "legacy.json"
        old_state = json.loads(database.read_text(encoding="utf-8"))
        for old_guild in old_state["Guilds"]:
            for field in ("Chat", "BadgeBackground", "BadgeEmblem"):
                old_guild.pop(field, None)
        legacy.write_text(json.dumps(old_state), encoding="utf-8")
        with running(port, legacy):
            previous = request(port, "GET", detail, token=b["token"])
            assert (previous["badgeBackground"], previous["badgeEmblem"]) == (17, 1)
            assert request(port, "GET", chat, token=b["token"])["messages"] == []
        with running(port, database):
            assert request(port, "GET", "/me", token=a["token"])["guildId"] is None
            assert request(port, "GET", detail, token=b["token"])["leaderId"] == bid
            assert request(port, "POST", detail + "/leave", token=b["token"])["guildId"] is None
            assert request(port, "POST", detail + "/leave", token=b["token"])["guildId"] is None
            assert request(port, "GET", detail, token=b["token"], status=404)["code"] == "guild_not_found"
            assert request(port, "GET", "/guilds", token=a["token"])["guilds"] == []
    print("PASS: badges, member chat, concurrent message and join retries, two restarts, leader handover and last member leaving.")


if __name__ == "__main__":
    main()
