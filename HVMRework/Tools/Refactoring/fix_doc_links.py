"""Repoints Markdown links to scripts and tables that moved during the refactoring.

A link into Assets/BattleArena whose target no longer exists is replaced by the one file with the same name
(the move kept file names). Ambiguous or vanished targets are reported, not touched. --apply writes the changes.
"""
import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
apply = "--apply" in sys.argv
listing = subprocess.run(["git", "-c", "core.quotepath=off", "ls-files", "-z", "*.md"], cwd=ROOT, capture_output=True).stdout.decode("utf-8")
docs = [ROOT / p for p in listing.split("\0") if p and "Docs/Цели/" not in p]
docs.append(ROOT.parent / "README.md")
by_name = {}
for p in (ROOT / "Assets/BattleArena").rglob("*"):
    if p.is_file() and not p.name.endswith(".meta"):
        by_name.setdefault(p.name, []).append(p)
link = re.compile(r"\]\((<?)([^)>]*?Assets/BattleArena/[^)>#]+)(#[^)>]*)?(>?)\)")
fixed = unresolved = 0
for doc in docs:
    text = doc.read_text(encoding="utf-8")

    def repoint(m):
        global fixed, unresolved
        target = (doc.parent / m.group(2)).resolve()
        if target.exists():
            return m.group(0)
        moved = Path(str(target).replace(os.sep + "Resources" + os.sep, os.sep + "Content" + os.sep))
        candidates = [moved] if moved.exists() else by_name.get(target.name, [])
        if len(candidates) > 1:
            # Same-named files in two layers (the rules split): the longest matching path suffix, then Application.
            def score(c):
                a, b = list(reversed(c.parts)), list(reversed(target.parts))
                common = next((i for i, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)))
                return (common, "Application" in c.parts)
            ranked = sorted(candidates, key=score, reverse=True)
            if score(ranked[0]) != score(ranked[1]):
                candidates = ranked[:1]
        if len(candidates) != 1:
            unresolved += 1
            print(f"unresolved: {doc.relative_to(ROOT.parent)}: {m.group(2)} ({len(candidates)} candidates)")
            return m.group(0)
        fixed += 1
        relative = os.path.relpath(candidates[0], doc.parent).replace("\\", "/")
        return f"]({m.group(1)}{relative}{m.group(3) or ''}{m.group(4)})"

    updated = link.sub(repoint, text)
    if apply and updated != text:
        doc.write_text(updated, encoding="utf-8")
print("fixed", fixed, "unresolved", unresolved)
