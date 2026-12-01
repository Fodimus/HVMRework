"""Run campaign mercenary checks in Windows Players with isolated profiles and a private localhost guild."""
import argparse
import ctypes
from ctypes import wintypes
from pathlib import Path
import shutil
import socket
import subprocess
import sys
import tempfile
import uuid

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "Server/GuildService"))
from self_test import request, running


class StartupInfo(ctypes.Structure):
    _fields_ = [
        ("cb", wintypes.DWORD), ("reserved", wintypes.LPWSTR), ("desktop", wintypes.LPWSTR),
        ("title", wintypes.LPWSTR), ("x", wintypes.DWORD), ("y", wintypes.DWORD),
        ("width", wintypes.DWORD), ("height", wintypes.DWORD), ("columns", wintypes.DWORD),
        ("rows", wintypes.DWORD), ("fill", wintypes.DWORD), ("flags", wintypes.DWORD),
        ("show", wintypes.WORD), ("reserved_size", wintypes.WORD), ("reserved_data", wintypes.LPVOID),
        ("input", wintypes.HANDLE), ("output", wintypes.HANDLE), ("error", wintypes.HANDLE)]


class ProcessInfo(ctypes.Structure):
    _fields_ = [("process", wintypes.HANDLE), ("thread", wintypes.HANDLE),
                ("pid", wintypes.DWORD), ("tid", wintypes.DWORD)]


class ProcessMemoryCounters(ctypes.Structure):
    _fields_ = [("cb", wintypes.DWORD), ("page_faults", wintypes.DWORD), ("peak_working_set", ctypes.c_size_t),
                ("working_set", ctypes.c_size_t), ("quota_peak_paged", ctypes.c_size_t),
                ("quota_paged", ctypes.c_size_t), ("quota_peak_nonpaged", ctypes.c_size_t),
                ("quota_nonpaged", ctypes.c_size_t), ("pagefile", ctypes.c_size_t), ("peak_pagefile", ctypes.c_size_t)]


def run_isolated(player, args, desktop, timeout_ms=270_000, stats=None):
    """Keep Unity rendering at full resolution on a private desktop while leaving the active desktop untouched.
    When stats is a dict, it receives the Player's peak working set in megabytes."""
    import _winapi
    user = ctypes.WinDLL("user32", use_last_error=True)
    system = ctypes.WinDLL("kernel32", use_last_error=True)
    user.CreateDesktopW.argtypes = [wintypes.LPCWSTR, wintypes.LPCWSTR, wintypes.LPVOID, wintypes.DWORD,
                                    wintypes.DWORD, wintypes.LPVOID]
    user.CreateDesktopW.restype = wintypes.HANDLE
    user.CloseDesktop.argtypes = [wintypes.HANDLE]
    system.CreateProcessW.argtypes = [wintypes.LPCWSTR, wintypes.LPWSTR, wintypes.LPVOID, wintypes.LPVOID,
                                      wintypes.BOOL, wintypes.DWORD, wintypes.LPVOID, wintypes.LPCWSTR,
                                      ctypes.POINTER(StartupInfo), ctypes.POINTER(ProcessInfo)]
    handle = user.CreateDesktopW(desktop, None, None, 0, 0x01ff, None)
    if not handle:
        raise ctypes.WinError(ctypes.get_last_error())
    try:
        startup = StartupInfo()
        startup.cb = ctypes.sizeof(startup)
        startup.desktop = desktop
        info = ProcessInfo()
        command = ctypes.create_unicode_buffer(subprocess.list2cmdline([str(player), *args]))
        if not system.CreateProcessW(str(player), command, None, None, False, 0, None, str(player.parent),
                                     ctypes.byref(startup), ctypes.byref(info)):
            raise ctypes.WinError(ctypes.get_last_error())
        _winapi.CloseHandle(info.thread)
        try:
            if _winapi.WaitForSingleObject(info.process, timeout_ms) == _winapi.WAIT_TIMEOUT:
                _winapi.TerminateProcess(info.process, 2)
                raise TimeoutError(f"Unity Player {info.pid} did not finish")
            if stats is not None:
                counters = ProcessMemoryCounters()
                counters.cb = ctypes.sizeof(counters)
                psapi = ctypes.WinDLL("psapi")
                psapi.GetProcessMemoryInfo.argtypes = [wintypes.HANDLE, ctypes.POINTER(ProcessMemoryCounters), wintypes.DWORD]
                if psapi.GetProcessMemoryInfo(info.process, ctypes.byref(counters), counters.cb):
                    stats["peakWorkingSetMB"] = round(counters.peak_working_set / 2**20, 1)
            return _winapi.GetExitCodeProcess(info.process)
        finally:
            _winapi.CloseHandle(info.process)
    finally:
        user.CloseDesktop(handle)


def create_profile(token=None):
    guid = uuid.uuid4().hex
    folder = Path(tempfile.gettempdir()) / "DefaultCompany/HVMRework/BattleArenaVerification" / guid
    folder.mkdir(parents=True, exist_ok=False)
    if token:
        (folder / "guild-guest.key").write_text(token, encoding="utf-8")
    return folder


def create_allies(port):
    owner = request(port, "POST", "/guests", {"displayName": "Союзный герой"}, status=201)
    renter = request(port, "POST", "/guests", {"displayName": "Командир"}, status=201)
    guild = request(port, "POST", "/guilds", {"name": "Лагерь " + uuid.uuid4().hex[:6]}, owner["token"], 201)
    camp = "/guilds/" + guild["id"]
    request(port, "POST", camp + "/join", {}, renter["token"])
    hero = {"unitId": 4, "level": 12, "stars": 3, "rank": 1, "equipment": [101, 101, 0, 0, 0, 0], "skills": []}
    posted = request(port, "POST", camp + "/mercenaries",
                     {"requestId": uuid.uuid4().hex, "slot": 1, "hero": hero}, owner["token"])
    offers = request(port, "GET", camp + "/mercenaries/campaign?teamLevel=18", token=renter["token"])["offers"]
    if len(offers) != 1 or not offers[0]["available"] or offers[0]["postingId"] != posted["id"]:
        raise AssertionError("Renter cannot see the owner's live mercenary posting")
    return renter, owner


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--player", type=Path, default=ROOT.parent / "Builds/InterfaceReleaseProof/BattleArena.exe")
    parser.add_argument("--service", type=Path, default=ROOT.parent / "Builds/LocalGuildService/GuildService.exe")
    parser.add_argument("--only", choices=("all", "ui", "loan", "recover"), default="all")
    parser.add_argument("--out", type=Path)
    args = parser.parse_args()
    player, service = args.player.resolve(strict=True), args.service.resolve(strict=True)
    output = args.out.resolve() if args.out else Path(tempfile.mkdtemp(prefix="arena-campaign-hire-"))
    output.mkdir(exist_ok=True, parents=True)
    print(f"Results: {output}", flush=True)
    with socket.socket() as probe:
        probe.bind(("127.0.0.1", 0))
        port = probe.getsockname()[1]

    def check(mode, folder):
        log = output / (mode + ".log")
        cmd = ["-screen-fullscreen", "0", "-screen-width", "1280", "-screen-height", "720", "-force-d3d11",
               "-arena-service-port", str(port), "-arena-player-check", mode,
               "-arena-verification-profile", folder.name, "-logFile", str(log)]
        print(f"{mode}  {folder.name}", flush=True)
        status = run_isolated(player, cmd, "CampaignHire_" + folder.name)
        lines = log.read_text(encoding="utf-8", errors="replace").splitlines()
        if status or not any(line.startswith("ARENA_CHECK_OK " + mode + " ") for line in lines):
            reason = next((line for line in lines if "ARENA_CHECK_FAIL" in line), "No completion receipt")
            raise RuntimeError(f"{mode} ({status}): {reason}. See {log}")
        for file in folder.glob("*.png"):
            shutil.copy2(file, output / file.name)
        print(mode, "OK", flush=True)

    with tempfile.TemporaryDirectory(prefix="arena-campaign-hire-service-") as state:
        with (output / "guild-service.log").open("w",encoding="utf-8") as log, running(port, Path(state) / "guild.json", service, log):
            if args.only in ("all", "ui"):
                for kind in ("tutorial", "locked", "join"):
                    check("campaign-hire-" + kind, create_profile())
            if args.only in ("all", "ui", "loan"):
                renter, owner = create_allies(port)
                if args.only in ("all", "ui"):
                    check("campaign-hire-roster", create_profile(renter["token"]))
                if args.only in ("all", "loan"):
                    borrower = create_profile(renter["token"])
                    holder = create_profile(owner["token"])
                    for kind in ("buy", "resume"):
                        check("campaign-loan-" + kind, borrower)
                    for kind in ("owner", "owner-cold"):
                        check("campaign-loan-" + kind, holder)
            if args.only in ("all", "recover"):
                renter, owner = create_allies(port)
                borrower = create_profile(renter["token"])
                holder = create_profile(owner["token"])
                for kind in ("pending", "recover"):
                    check("campaign-loan-" + kind, borrower)
                for kind in ("owner-pending", "owner-recover"):
                    check("campaign-loan-" + kind, holder)


if __name__ == "__main__":
    main()
