"""Exercise real Unity Player controls with disposable profiles and a private loopback service."""

import argparse
import json
import os
from pathlib import Path
import shutil
import socket
import subprocess
import sys
import tempfile
import uuid
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "Server/GuildService"))
from self_test import running


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--player", type=Path, default=ROOT.parent / "Builds/InterfaceReleaseProof/BattleArena.exe",
                        help="Windows Development Build containing CampaignPlayerCheck")
    parser.add_argument("--service", type=Path, default=ROOT.parent / "Builds/LocalGuildService/GuildService.exe")
    parser.add_argument("--only", choices=["guild", "chapters", "shop"])
    parser.add_argument("--out", type=Path)
    args = parser.parse_args()
    player = args.player.resolve(strict=True)
    output = args.out or Path(tempfile.mkdtemp(prefix="battle-arena-interface-"))
    output.mkdir(exist_ok=True, parents=True)
    print("Player logs and frames:", output, flush=True)

    def run(mode, profile, extra=()):
        log = (output / (mode + ".log")).resolve()
        command = [str(player), "-screen-fullscreen", "0", "-screen-width", "1280", "-screen-height", "720",
                   "-force-d3d11", "-arena-player-check", mode, "-arena-verification-profile", profile,
                   "-logFile", str(log), *extra]
        info = None
        if os.name == "nt":
            info = subprocess.STARTUPINFO()
            info.dwFlags = subprocess.STARTF_USESHOWWINDOW
            info.wShowWindow = subprocess.SW_HIDE
        result = subprocess.run(command, cwd=player.parent, timeout=140, startupinfo=info)
        lines = log.read_text(encoding="utf-8", errors="replace").splitlines()
        marker = "ARENA_CHECK_OK " + mode + " "
        confirmed = next((line for line in lines if line.startswith(marker)), "")
        if result.returncode or not confirmed:
            reason = next((line for line in lines if "ARENA_CHECK_FAIL" in line), "No completion receipt")
            raise RuntimeError(f"{mode}: {reason}. See {log}")
        save_dir=Path(confirmed[len(marker):])
        for frame in save_dir.glob("*.png"):
            shutil.copy2(frame, output / frame.name)
        print(mode, "OK", flush=True)
        return save_dir

    if args.only != "chapters":
        with socket.socket() as probe:
            probe.bind(("127.0.0.1", 0))
            port = probe.getsockname()[1]
        with tempfile.TemporaryDirectory(prefix="battle-arena-ui-service-") as directory:
            state=Path(directory) / "state.json"
            clock=Path(directory)/"clock"
            clock.write_text("1700000000")
            with patch.dict(os.environ,{"GUILD_TEST_CLOCK_FILE":str(clock)}), running(port, state, args.service.resolve(strict=True)):
                def check_shop():
                    trader, shop_guild = uuid.uuid4().hex, uuid.uuid4().hex
                    shop_options = ["-arena-guild-fixture", shop_guild, "-arena-service-port", str(port)]
                    for mode in ("44", "empty", "pending", "buy", "restore"):
                        run("guild-shop-" + mode, trader, shop_options)
                if args.only == "shop":
                    check_shop()
                    return
                founder, peer, alliance = [uuid.uuid4().hex for _ in range(3)]
                options = ["-arena-service-port", str(port), "-arena-guild-fixture", alliance]
                founder_save=run("guild-create", founder, options)
                run("guild-join", peer, options)
                # Recreate the point after the server committed while the client still had its
                # reservation. The restarted retail flow must recover that receipt without a second charge.
                if founder_save.name!=founder or founder_save.parent.name!="BattleArenaVerification":
                    raise AssertionError("Unexpected verification profile directory")
                receipt,=json.loads(state.read_bytes())["Recruitment"]
                save_file=founder_save/"campaign-v1.json"
                save=json.loads(save_file.read_bytes())
                assert save["gems"]==130
                assert save["teamLevel"]==10
                # An existing low-level guild member retains their credentials, wallet and social data.
                locked={**save,"teamLevel":9,
                        "completedStages":list(dict.fromkeys([*save.get("completedStages",[]),1,2]))}
                save_file.write_text(json.dumps(locked,ensure_ascii=False),encoding="utf8")
                before=state.read_bytes()
                run("guild-locked", founder, options)
                assert state.read_bytes()==before and (founder_save/"guild-guest.key").is_file()
                save["guildRecruitmentOrder"]={"requestId":receipt["RequestId"],"guestId":receipt["PublisherId"],
                    "guildId":receipt["GuildId"],"tags":receipt["Tags"],"price":100}
                save_file.write_text(json.dumps(save, ensure_ascii=False),encoding="utf8")
                clock.write_text("1700001800")
                run("guild-restore", founder, options)
                recovered=json.loads(save_file.read_bytes())
                assert recovered["gems"]==130 and not (recovered.get("guildRecruitmentOrder") or {}).get("requestId")
                assert len(json.loads(state.read_bytes())["Recruitment"])==1
                posts=json.loads(state.read_bytes())["Mercenaries"]
                assert len(posts)==2 and len([p for p in posts if p["EndedAt"] is None])==1
                run("guild-leave", peer, options)
                def alliance_state():
                    database=json.loads(state.read_bytes())
                    guild,=database["Guilds"]
                    return guild
                assert len(alliance_state()["Members"])==1
                run("guild-request-mode", founder, options)
                run("guild-apply", peer, options)
                assert len(alliance_state()["Members"])==1 and len(alliance_state()["Applications"])==1
                run("guild-review", founder, options)
                assert len(alliance_state()["Members"])==2 and not alliance_state()["Applications"]
                run("guild-admitted", peer, options)
                if args.only is None:
                    check_shop()
    if args.only != "guild":
        for chapter in (2, 24):
            profile = uuid.uuid4().hex
            for step in ("open", "cold"):
                run(f"chapter-notice-{chapter}-{step}", profile)


if __name__ == "__main__":
    main()
