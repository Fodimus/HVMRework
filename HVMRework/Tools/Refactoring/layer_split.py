"""Split game files into layers by top-level declarations and find a set that compiles.

Tiers:
  domain       engine-free rules and the profile model    -> Assets/BattleArena/Domain/Gameplay/<rel>
  application  use cases (CampaignProgress, JourneyStore)  -> Assets/BattleArena/Application/Gameplay/<rel>
  stay         presentation, network clients, checks       -> stays in the original file (Assembly-CSharp)

Dry run (default): writes ./out/domain, ./out/application and compiles them offline, moving failing
declarations down (domain -> application -> stay). Partial groups move together. Writes plan.json.
--apply: applies plan.json to the real tree.
"""
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from cssplit import split_all  # noqa: E402

GAME = Path("D:/Ripoff/HVMRework/HVMRework/Assets/BattleArena")
HERE = Path(__file__).resolve().parent
OUT = HERE / "out"
UNITY = "C:/Program Files/Unity/Hub/Editor/6000.3.24f1/Editor/Data/Managed/UnityEngine/UnityEngine.CoreModule.dll"
UNITASK = "D:/Ripoff/HVMRework/HVMRework/Library/ScriptAssemblies/UniTask.dll"
SKIP = ("Verification/", "Editor/", "Tests/", "Domain/", "Infrastructure/", "Composition/", "Application/",
        "Testing/", "Presentation.Core/", "Presentation/")
STAY_NAMES = {"CampaignGame", "CampaignView"}
APP_NAMES = {"CampaignProgress", "JourneyStore", "ProfileStores"}
STAY_MARKERS = re.compile(r'BattleArena\.Infrastructure|MonoBehaviour|HttpClient|UnityWebRequest|UnityJson|Newtonsoft|\bJObject\b|\bJToken\b|'
                          r'GameAssets|Texture2D|JsonUtility|GameObject|Coroutine|IEnumerator |(?<![A-Za-z])Time\.|MaskableGraphic|VertexHelper')
GROUPS = {"PlayerJourney", "HeroProgress", "CampaignProgress"}


def rewrite_domain(text):
    text = re.sub(r'^using UnityEngine;\r?\n', '', text, flags=re.M)
    text = re.sub(r'\bMathf\.', 'DomainMath.', text)
    text = re.sub(r'\[SerializeField\]\s*private ', 'public ', text)
    text = re.sub(r'\[SerializeField\]\s*', '', text)
    return text


def collect():
    decls = []  # dict(rel, index, name, text, tier)
    files = {}
    for path in sorted(GAME.rglob("*.cs")):
        rel = path.relative_to(GAME).as_posix()
        if any(part in rel for part in SKIP):
            continue
        if "Check" in path.name or "Verification" in path.name:
            continue
        text = path.read_text(encoding="utf-8-sig")
        header, blocks, trailer = split_all(text)
        files[rel] = (header, trailer)
        index = 0
        for namespace, chunks in blocks:
            for name, head, body in chunks:
                if name in STAY_NAMES or STAY_MARKERS.search(body):
                    tier = "stay"
                elif name in APP_NAMES:
                    tier = "application"
                else:
                    tier = "domain"
                decls.append({"rel": rel, "index": index, "ns": namespace, "name": name, "text": body, "tier": tier})
                index += 1
    return decls, files


def render_items(header, items, tier):
    """items: declarations of one file in order; one namespace block per run of the same namespace."""
    if tier == "domain":
        header = re.sub(r'^using (UnityEngine|BattleArena\.(Ports|Infrastructure|Presentation))[^\n]*\r?\n', '', header, flags=re.M)
    if tier == "application":
        header = re.sub(r'^using (BattleArena\.(Infrastructure|Presentation))[^\n]*\r?\n', '', header, flags=re.M)
    out = header
    runs = []
    for d in items:
        if runs and runs[-1][0] == d["ns"]:
            runs[-1][1].append(d)
        else:
            runs.append((d["ns"], [d]))
    for i, (namespace, run) in enumerate(runs):
        body = "".join(rewrite_domain(d["text"]) if tier == "domain" else d["text"] for d in run).rstrip() + "\n"
        if not body.startswith("\n"):
            body = "\n" + body
        out += ("" if i == 0 else "\n") + f"namespace {namespace}\n{{{body}}}\n"
    return out


def render(header, namespace, bodies, tier):
    if tier == "domain":
        header = re.sub(r'^using (UnityEngine|BattleArena\.(Ports|Infrastructure|Presentation))[^\n]*\r?\n', '', header, flags=re.M)
    if tier == "application":
        header = re.sub(r'^using (BattleArena\.(Infrastructure|Presentation))[^\n]*\r?\n', '', header, flags=re.M)
    body = "".join(bodies).rstrip() + "\n"
    if not body.startswith("\n"):
        body = "\n" + body
    return f"{header}namespace {namespace}\n{{{body}}}\n"


def write_tier(decls, files, tier, root):
    if root.exists():
        shutil.rmtree(root)
    by_file = {}
    for d in decls:
        if d["tier"] == tier:
            by_file.setdefault(d["rel"], []).append(d)
    for rel, items in by_file.items():
        header, _ = files[rel]
        target = root / rel
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(render_items(header, sorted(items, key=lambda d: d["index"]), tier), encoding="utf-8")
    return by_file


def csproj(name, includes, references):
    items = "\n".join(f'    <Compile Include="{i}" />' for i in includes)
    refs = "\n".join(f'    <Reference Include="{Path(r).stem}"><HintPath>{r}</HintPath></Reference>' for r in references)
    (HERE / f"{name}.csproj").write_text(f"""<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <TargetFramework>netstandard2.1</TargetFramework>
    <LangVersion>9.0</LangVersion>
    <Nullable>disable</Nullable>
    <NoWarn>$(NoWarn);0649;0169;0414;0067;0162;0219</NoWarn>
    <EnableDefaultCompileItems>false</EnableDefaultCompileItems>
    <GenerateAssemblyInfo>false</GenerateAssemblyInfo>
    <AssemblyName>{name}</AssemblyName>
  </PropertyGroup>
  <ItemGroup>
{items}
  </ItemGroup>
  <ItemGroup>
{refs}
  </ItemGroup>
</Project>
""", encoding="utf-8")


def build(name):
    result = subprocess.run(["dotnet", "build", str(HERE / f"{name}.csproj"), "-nologo", "-v", "q", "-clp:NoSummary"],
                            capture_output=True, text=True, encoding="utf-8", errors="replace", cwd=HERE)
    errors = {}
    for line in result.stdout.splitlines():
        m = re.match(r'\s*(.+?\.cs)\((\d+),\d+\): error (CS\d+): (.*?)(\s*\[.*)?$', line)
        if m:
            errors.setdefault(Path(m.group(1)).resolve(), []).append((int(m.group(2)), m.group(3), m.group(4)))
    return result.returncode, errors


def decl_at(decls, tier, root, path, line):
    """The declaration of the tier that contains this line of the generated file."""
    rel = path.relative_to(root.resolve()).as_posix()
    items = sorted((d for d in decls if d["tier"] == tier and d["rel"] == rel), key=lambda d: d["index"])
    text = path.read_text(encoding="utf-8")
    lines = text.split("\n")
    offset = sum(len(l) + 1 for l in lines[:line - 1])
    cursor = 0
    for d in items:
        chunk = rewrite_domain(d["text"]) if tier == "domain" else d["text"]
        start = text.find(chunk.strip(), cursor)
        if start < 0:
            continue
        end = start + len(chunk.strip())
        if text.count("\n", 0, start) + 1 <= line <= text.count("\n", 0, end) + 1:
            return d
        cursor = end
    return None


RANK = {"stay": 0, "application": 1, "domain": 2}
PINNED = {"PlayerJourney", "HeroProgress", "CampaignProgress", "JourneyStore"}


def partial_names(decls):
    names = {}
    for d in decls:
        head = d["text"][:d["text"].find("{")] if "{" in d["text"] else d["text"]
        if d["name"] and re.search(r'\bpartial\b', head):
            names.setdefault(d["name"], set()).add(d["rel"])
    return {n for n, rels in names.items() if len(rels) > 1} | PINNED


def sync(decls):
    groups = partial_names(decls)
    for name in groups:
        members = [d for d in decls if d["name"] == name]
        low = min(members, key=lambda d: RANK[d["tier"]])["tier"]
        if name in PINNED and RANK[low] < RANK["application"]:
            culprits = [d["rel"] for d in members if d["tier"] == "stay"]
            raise SystemExit(f"pinned group {name} demoted to stay by {culprits}")
        for d in members:
            d["tier"] = low


def demote(decls, d, to):
    groups = partial_names(decls)
    targets = [x for x in decls if x is d or (d["name"] in groups and x["name"] == d["name"])]
    for x in targets:
        x["tier"] = to
    return targets


def solve(decls, files):
    domain_root, app_root = OUT / "domain", OUT / "application"
    domain_sources = [str(GAME / "Domain") + "/**/*.cs"]
    app_sources = [str(GAME / "Application") + "/**/*.cs"]
    for d in decls:
        if d["name"] in PINNED and d["tier"] == "domain":
            d["tier"] = "application"
    sync(decls)
    for round_ in range(2000):
        sync(decls)
        write_tier(decls, files, "domain", domain_root)
        csproj("DomainTier", domain_sources + [str(domain_root) + "/**/*.cs"], [])
        code, errors = build("DomainTier")
        staged = {p: e for p, e in errors.items() if domain_root.resolve() in p.parents}
        if code != 0:
            if not staged:
                print("domain errors outside staged:", list(errors.items())[:5])
                sys.exit(1)
            moved = set()
            for path, items in staged.items():
                for line, codeid, message in items:
                    d = decl_at(decls, "domain", domain_root, path, line)
                    if d and id(d) not in moved:
                        for x in demote(decls, d, "application"):
                            moved.add(id(x))
                        print(f"domain->application {d['rel']}:{d['name']} {codeid} {message[:90]}")
            continue
        write_tier(decls, files, "application", app_root)
        csproj("ApplicationTier", domain_sources + [str(domain_root) + "/**/*.cs"] + app_sources + [str(app_root) + "/**/*.cs"],
               [UNITY, UNITASK])
        code, errors = build("ApplicationTier")
        staged = {p: e for p, e in errors.items() if app_root.resolve() in p.parents}
        if code == 0:
            return True
        if not staged:
            print("application errors outside staged:", list(errors.items())[:5])
            sys.exit(1)
        moved = set()
        for path, items in staged.items():
            for line, codeid, message in items:
                d = decl_at(decls, "application", app_root, path, line)
                if d and id(d) not in moved:
                    for x in demote(decls, d, "stay"):
                        moved.add(id(x))
                    print(f"application->stay {d['rel']}:{d['name']} {codeid} {message[:90]}")
    return False


def main():
    decls, files = collect()
    if "--apply" not in sys.argv:
        ok = solve(decls, files)
        plan = [{"rel": d["rel"], "index": d["index"], "name": d["name"], "tier": d["tier"]} for d in decls]
        (HERE / "plan.json").write_text(json.dumps(plan, ensure_ascii=False, indent=1), encoding="utf-8")
        from collections import Counter
        print("solved" if ok else "NOT SOLVED", Counter(d["tier"] for d in decls))
        return
    plan = {(p["rel"], p["index"]): p["tier"] for p in json.loads((HERE / "plan.json").read_text(encoding="utf-8"))}
    for d in decls:
        d["tier"] = plan[(d["rel"], d["index"])]
    write_tier(decls, files, "domain", GAME / "Domain" / "Gameplay")
    write_tier(decls, files, "application", GAME / "Application" / "Gameplay")
    for rel, (header, trailer) in files.items():
        stay = [d for d in decls if d["rel"] == rel and d["tier"] == "stay"]
        moved = [d for d in decls if d["rel"] == rel and d["tier"] != "stay"]
        if not moved:
            continue
        path = GAME / rel
        if stay:
            path.write_text(render_items(header, sorted(stay, key=lambda d: d["index"]), "stay"), encoding="utf-8")
        else:
            path.unlink()
            meta = path.with_suffix(".cs.meta")
            if meta.exists():
                meta.unlink()
    print("applied")


if __name__ == "__main__":
    main()
