"""Run in an x86 Visual Studio Developer shell with a JDK (17+) on PATH.

   python run_lua_recovery.py

   Downloads the pinned unluac JAR and official Lua source into a temporary
   build folder. Never evaluates a game script. Use --updates for named CDN scripts.
"""
import argparse
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import tarfile
import tempfile
from urllib.request import urlopen

from normalize_nxs import NxsChunk


TOOLS = Path(__file__).resolve().parent
UNLUAC = "https://downloads.sourceforge.net/project/unluac/Unstable/unluac_2025_12_23.jar"
LUA = "https://www.lua.org/ftp/lua-5.2.4.tar.gz"


def fetch(url, dest, sha256):
    with urlopen(url, timeout=120) as stream, dest.open("wb") as output:
        shutil.copyfileobj(stream, output)
    if hashlib.sha256(dest.read_bytes()).hexdigest() != sha256:
        raise ValueError(f"Unexpected download digest for {url}")


def prepare_inputs(sources):
    for tree, out in sources:
        for file in tree.rglob("*.lua"):
            data = file.read_bytes()
            if data.startswith(b"\x1b"):
                target = (out / file.relative_to(tree)).with_suffix(".luac")
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(NxsChunk(data).normalize())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=TOOLS.parent)
    parser.add_argument("--updates", action="store_true", help="Process the separate named CDN scripts")
    args = parser.parse_args()
    root = args.root.resolve()
    original = root / ("additional-content/named-scripts" if args.updates else "extracted")
    output = root / ("decompiled-updates" if args.updates else "decompiled")
    if not original.is_dir():
        parser.error(f"Missing input directory: {original}")
    if os.environ.get("VSCMD_ARG_TGT_ARCH") != "x86":
        parser.error("Use the x86 Visual Studio Developer shell to compile a 32-bit Lua verifier.")
    for tool in ["java", "javac", "cl"]:
        if not shutil.which(tool):
            parser.error(f"{tool} must be on PATH")
    with tempfile.TemporaryDirectory(prefix="battle-arena-lua-") as name:
        tmp = Path(name)
        jar, archive = tmp / "unluac.jar", tmp / "lua.tar.gz"
        fetch(UNLUAC, jar, "98be0fa84ac73ca66dce2842a2e4512226f4c611b6500dc96415571fc5538fcc")
        fetch(LUA, archive, "b9e2e4aad6789b3b63a056d442f7b39f0ecfca3ae0f1fc0ae4e9614401b69f4b")
        with tarfile.open(archive) as tar:
            tar.extractall(tmp, filter="data")
        lua_src = tmp / "lua-5.2.4" / "src"
        c_files = sorted(p for p in lua_src.glob("*.c") if p.name not in {"lua.c", "luac.c"})
        verifier = tmp / "verify_lua52.exe"
        subprocess.run(["cl", "/nologo", "/O2", "/D_CRT_SECURE_NO_WARNINGS",
                        f"/I{lua_src}", f"/Fe{verifier}", TOOLS / "verify_lua52.c", *c_files],
                       cwd=tmp, check=True)
        subprocess.run(["javac", "-classpath", jar, "-d", tmp, TOOLS / "BatchDecompile.java"], check=True)
        normalized = tmp / "normalized"
        normalized.mkdir()
        sources = [(original, normalized)]
        if not args.updates:
            sources.append((root / "port-assets/loader", normalized / "port-assets/loader"))
        prepare_inputs(sources)
        subprocess.run(["java", "-Xmx1800m", "-Xss8m", "-classpath", os.pathsep.join(map(str, [jar, tmp])),
                        "BatchDecompile", normalized, original, output, verifier],
                       check=True)


if __name__ == "__main__":
    main()
