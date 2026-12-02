"""Run Verification scenarios in a Development Player and compare them with the recorded baseline.

Each scenario starts the Player on a private desktop with its own profile:
    -arena-player-check <mode> -arena-verification-profile <guid> -arena-service-port <port>
A scenario passes when the Player exits 0 and its log holds the line "ARENA_CHECK_OK <mode> ".

The manifest (Tools/verification_modes.txt) lists the scenarios that run on their own. Scenarios that
need a prepared guild, a second account or several Player runs stay in the Tools/verify_*.py suites,
which this script runs after the manifest. The result is written to <out>/verification.json.

Typical use from the repository root:
    python HVMRework/Tools/run_verification.py --player Builds/BattleArena-Dev-x64/BattleArena.exe
To rebuild the manifest from every mode found in the Verification sources (baseline capture):
    python HVMRework/Tools/run_verification.py --player ... --discover --write-manifest
"""
import argparse
import concurrent.futures
import json
import re
import socket
import subprocess
import sys
import tempfile
import time
import uuid
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "Tools"))
sys.path.insert(0, str(ROOT / "Server/GuildService"))
from self_test import running  # noqa: E402
from verify_campaign_hire import run_isolated  # noqa: E402

MANIFEST = ROOT / "Tools/verification_modes.txt"
SERVICE = ROOT.parent / "Builds/LocalGuildService/GuildService.exe"
# Suite script -> option naming its output folder (None: a data check that takes no Player).
SUITES = {"verify_arena_chest_dock.py": "--out", "verify_arena_match_search.py": "--output",
          "verify_campaign_guild_ui.py": "--out", "verify_campaign_hire.py": "--out",
          "verify_guild_events.py": "--out", "verify_hydra_ranking.py": "--out",
          "verify_island_battles.py": None}


def discover_modes():
    """Every exact scenario name the Verification sources compare checkMode with."""
    source = "\n".join(p.read_text(encoding="utf-8", errors="replace")
                       for p in (ROOT / "Assets/BattleArena/DevTools/Verification").glob("*.cs"))
    modes = set(re.findall(r'checkMode\s*(?:==|!=)\s*"([a-z0-9-]+)"', source))
    for group in re.findall(r'checkMode\s+is\s+((?:"[a-z0-9-]+"\s*(?:or\s*)?)+)', source):
        modes.update(re.findall(r'"([a-z0-9-]+)"', group))
    return sorted(modes)


def read_manifest(path):
    lines = path.read_text(encoding="utf-8").splitlines()
    return [line.strip() for line in lines if line.strip() and not line.lstrip().startswith("#")]


def run_mode(player, mode, port, out, timeout_ms):
    profile = Path(tempfile.gettempdir()) / "DefaultCompany/HVMRework/BattleArenaVerification" / uuid.uuid4().hex
    profile.mkdir(parents=True)
    log = out / (mode + ".log")
    args = ["-screen-fullscreen", "0", "-screen-width", "1280", "-screen-height", "720", "-force-d3d11",
            "-arena-service-port", str(port), "-arena-player-check", mode,
            "-arena-verification-profile", profile.name, "-logFile", str(log)]
    started = time.monotonic()
    stats = {}
    try:
        status = run_isolated(player, args, "Verify_" + profile.name, timeout_ms, stats)
    except TimeoutError:
        status = "timeout"
    lines = log.read_text(encoding="utf-8", errors="replace").splitlines() if log.exists() else []
    passed = status == 0 and any(line.startswith("ARENA_CHECK_OK " + mode + " ") for line in lines)
    reason = None if passed else next((line for line in lines if "ARENA_CHECK_FAIL" in line), "no completion receipt")
    return {"mode": mode, "passed": passed, "exit": status, "reason": reason,
            "seconds": round(time.monotonic() - started, 1), "peakWorkingSetMB": stats.get("peakWorkingSetMB"),
            "log": str(log)}


def run_suites(player, service, out):
    results = []
    for suite, out_option in SUITES.items():
        script = ROOT / "Tools" / suite
        if not script.exists():
            continue
        target = out / script.stem
        target.mkdir(exist_ok=True)
        started = time.monotonic()
        command = [sys.executable, str(script)]  # project scripts import their neighbours
        if out_option:
            command += ["--player", str(player), "--service", str(service), out_option, str(target)]
        process = subprocess.run(command,
                                 capture_output=True, text=True, encoding="utf-8", errors="replace")
        (target / "suite.log").write_text(process.stdout + process.stderr, encoding="utf-8")
        results.append({"suite": suite, "passed": process.returncode == 0, "exit": process.returncode,
                        "seconds": round(time.monotonic() - started, 1)})
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--player", type=Path, required=True)
    parser.add_argument("--service", type=Path, default=SERVICE,
                        help="published GuildService.exe (dotnet publish -c Release -o Builds/LocalGuildService)")
    parser.add_argument("--out", type=Path, default=ROOT.parent / "Builds/Reports/verification")
    parser.add_argument("--jobs", type=int, default=3)
    parser.add_argument("--timeout", type=int, default=270, help="seconds per scenario")
    parser.add_argument("--only", nargs="*", help="run only these modes")
    parser.add_argument("--discover", action="store_true", help="run every mode found in the sources")
    parser.add_argument("--write-manifest", action="store_true", help="store the passing modes as the manifest")
    parser.add_argument("--skip-suites", action="store_true")
    parser.add_argument("--suites-only", action="store_true", help="run only the verify_*.py suites")
    args = parser.parse_args()

    player = args.player.resolve(strict=True)
    service = args.service.resolve(strict=True)
    out = args.out.resolve()
    out.mkdir(parents=True, exist_ok=True)
    modes = [] if args.suites_only else args.only or (discover_modes() if args.discover else read_manifest(MANIFEST))
    with socket.socket() as probe:
        probe.bind(("127.0.0.1", 0))
        port = probe.getsockname()[1]

    with tempfile.TemporaryDirectory(prefix="arena-verification-service-") as state, \
            (out / "guild-service.log").open("w", encoding="utf-8") as service_log, \
            running(port, Path(state) / "guild.json", service, service_log):
        with concurrent.futures.ThreadPoolExecutor(max_workers=max(1, args.jobs)) as pool:
            jobs = [pool.submit(run_mode, player, mode, port, out, args.timeout * 1000) for mode in modes]
            results = []
            for job in concurrent.futures.as_completed(jobs):
                result = job.result()
                results.append(result)
                print(("OK   " if result["passed"] else "FAIL ") + result["mode"], flush=True)
    results.sort(key=lambda r: r["mode"])
    suites = [] if args.skip_suites or args.only else run_suites(player, service, out)

    if args.write_manifest:
        header = ["# Verification scenarios that pass on their own in a Development Player.",
                  "# Generated by run_verification.py --discover --write-manifest; one mode per line."]
        MANIFEST.write_text("\n".join(header + [r["mode"] for r in results if r["passed"]]) + "\n", encoding="utf-8")

    summary = {"player": str(player), "modes": len(results), "passed": sum(r["passed"] for r in results),
               "failed": [r["mode"] for r in results if not r["passed"]],
               "suites": suites, "results": results}
    (out / "verification.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
    failed_suites = [s["suite"] for s in suites if not s["passed"]]
    print(f"modes {summary['passed']}/{summary['modes']}, failed suites: {failed_suites or 'none'}")
    if args.discover and args.write_manifest:
        return 0
    return 0 if not summary["failed"] and not failed_suites else 1


if __name__ == "__main__":
    sys.exit(main())
