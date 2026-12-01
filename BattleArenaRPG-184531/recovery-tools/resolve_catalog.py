"""Resolve public logical asset names against local MD5 indexes; no network access."""
import argparse
from collections import Counter, defaultdict
import csv
from hashlib import md5
import json
from pathlib import Path, PurePosixPath
import re


TOKEN = re.compile(rb"(?<![A-Za-z0-9_])[A-Za-z0-9_]{2,110}(?![A-Za-z0-9_])")
RESOURCE = re.compile(rb"(?<![\w./-])((?:gamedata|images|ui|sound|scripts|fonts|shaders)/[A-Za-z0-9_./-]+\.(?:jpg|jpeg|webp|png|nxa|nxi|bgp|ogg|wav|xml|layout|lua|json|frag|vert))")
EMBEDDED_PATH = re.compile(rb"[A-Za-z0-9_-]+(?:/[A-Za-z0-9_.-]+)+\.(?:jpg|webp|png|nxi|nxa|bgp|ogg|xml|layout)")
LITERAL = re.compile(rb'"([A-Za-z0-9_./%-]+)"')
EXT = re.compile(rb'"(\.(?:jpg|png|nxa|nxi|bgp|ogg|wav|xml|layout|lua|json))"')
GROUP = re.compile(r"^((?:Hero|Boss|Pet|Titan|Mons)[A-Za-z0-9]+?)(_.*)$")
UNIT = re.compile(r"^(?:Hero|Boss|Pet|Titan|Mons)[A-Za-z0-9]+$")
XOR_TABLE = bytes(n ^ 0xCA for n in range(256))
TEXT = {".lua", ".json", ".xml", ".layout"}


class Names:
    def __init__(self, files):
        self.files = files
        self.targets = {bytes.fromhex(k) for k in files}
        self.found = {}
        self.source = {}

    def check(self, path, source):
        digest = md5(path.encode("utf-8")).digest()
        if digest not in self.targets:
            return
        key = digest.hex()
        if key in self.found and self.found[key] != path:
            raise ValueError(f"MD5 collision for {key}")
        if key not in self.found:
            self.found[key] = path
            self.source[key] = source

    def direct(self, digest, path):
        if md5(path.encode()).hexdigest() != digest:
            raise ValueError(f"Published path does not match its hash: {path}")
        self.check(path, "published-name")


def load(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def delta_index(root, raw=None):
    if raw is not None:
        builtin = load(root / "extracted/main/data/files.json")
        return {k: (digest, size) for k, digest, size, *_ in raw if builtin.get(k) != digest}
    files = {}
    for name in ("remote-catalog.json", "manifest.json"):
        for row in load(root / "additional-content" / name):
            pair = row["md5"], row["bytes"]
            if files.setdefault(row["id"], pair) != pair:
                raise ValueError(f"Conflicting index record for {row['id']}")
    return files


def gather(root, names, live_paths):
    identifiers = set()
    prefixes = defaultdict(set)
    paths = set()
    scoped = []

    def raw_text(data):
        identifiers.update(word.decode() for word in TOKEN.findall(data))
        paths.update(p.decode() for p in RESOURCE.findall(data))
        paths.update(p.decode() for p in EMBEDDED_PATH.findall(data))

    for digest, path in live_paths:
        if md5(path.encode()).hexdigest() == digest:
            names.direct(digest, path)
        paths.add(path)
    for row in load(root / "additional-content/manifest.json"):
        path = row.get("assetPath")
        if path:
            names.direct(row["id"], path)
            paths.add(path)
    data_root = root / "extracted/main/data"
    for p in data_root.rglob("*"):
        if p.is_file():
            paths.add(p.relative_to(data_root).as_posix())
            if p.suffix in TEXT:
                data = p.read_bytes()
                if data.startswith(b"\x1bnxs"):
                    data = data.translate(XOR_TABLE)
                raw_text(data)

    for folder in (root / "game-tables/embedded", root / "decompiled/main/data",
                   root / "decompiled/disassembly", root / "decompiled-updates"):
        for p in folder.rglob("*"):
            if p.suffix not in (".json", ".lua", ".disasm"):
                continue
            data = p.read_bytes()
            if p.suffix == ".json":
                raw_text(data)
                continue
            paths.update(v.decode() for v in RESOURCE.findall(data))
            words = set()
            refs = set()
            for literal in LITERAL.finditer(data):
                value = literal[1].decode()
                if "/" not in value:
                    if value and not value.startswith("."):
                        words.add(value)
                    continue
                if value.startswith(("images/", "ui/", "gamedata/", "sound/")):
                    if not PurePosixPath(value).suffix or value.endswith(("/", "_")):
                        refs.add(value)
                        ext = EXT.search(data, literal.end(), literal.end()+480)
                        if ext:
                            prefixes[value].add(ext[1].decode())
                    if value.endswith((".jpg", ".nxa", ".nxi", ".png", ".bgp", ".ogg", ".wav")):
                        paths.add(value)
            if refs:
                scoped.append((refs, words))
    for p in paths:
        names.check(p, "client-path")
        identifiers.add(PurePosixPath(p).stem)
    return identifiers, paths, prefixes, scoped


def numbered_patterns(names):
    # The hero detail panel calls get_skill_icon("resonance_" .. hero_def.id .. "_icon").
    for hero_id in range(1, 10001):
        names.check(f"gamedata/art/skill_icon/resonance_{hero_id}_icon.jpg", "hero-resonance-template")
    singles = set()
    doubles = set()
    for path in set(names.found.values()):
        if not path.startswith("gamedata/art/"):
            continue
        prefix, _, file = path.rpartition("/")
        if prefix.endswith(("/avatar", "/item_icon", "/skill_icon")):
            continue
        runs = list(re.finditer(r"\d+", file))
        for part in runs:
            digits = part[0]
            width = len(digits) if digits.startswith("0") else 0
            singles.add((prefix + "/" + file[:part.start()], file[part.end():], width))
        if len(runs) == 2:
            a, b = runs
            doubles.add((prefix + "/" + file[:a.start()], file[a.end():b.start()], file[b.end():]))
    for prefix, suffix, width in singles:
        for n in range(4001):
            names.check(prefix + str(n).zfill(width) + suffix, "numbered-family")
    for prefix, middle, suffix in doubles:
        for first in range(1, 151):
            for second in range(1, 61):
                names.check(f"{prefix}{first}{middle}{second}{suffix}", "numbered-family")


def resolve(root, files, dest, live_paths=()):
    names = Names(files)
    identifiers, paths, prefixes, scoped = gather(root, names, live_paths)
    # File families used by the UI, animation loader and downloadable archive.
    by_dir = defaultdict(set)
    for path in paths:
        p = PurePosixPath(path)
        if p.suffix in (".nxi", ".nxa", ".jpg", ".png", ".bgp", ".ogg", ".wav"):
            by_dir[p.parent.as_posix() + "/"].add(p.suffix)
    families = {
        "gamedata/art/avatar/": {".jpg"}, "gamedata/art/skill_icon/": {".jpg"},
        "gamedata/art/item_icon/": {".jpg"}, "gamedata/art/back_heroes/": {".jpg"},
        "gamedata/art/back_heroes/hero_bg_": {".jpg"},
        "gamedata/anim/": {".nxa"}, "gamedata/sounds/": {".wav", ".ogg"},
        "sound/": {".wav", ".ogg"}, "gamedata/art/backgrounds/": {".jpg"},
        "gamedata/art/effect/": {".nxi"},
    }
    for prefix, exts in prefixes.items():
        if prefix.startswith(("gamedata/art/", "gamedata/anim/", "gamedata/sounds/")):
            recognized = exts & {".jpg", ".nxi", ".png", ".nxa", ".ogg", ".wav", ".bgp"}
            if recognized:
                families.setdefault(prefix, set()).update(recognized)

    def candidates(words, patterns, source):
        for prefix, exts in patterns.items():
            for ext in exts:
                for word in words:
                    names.check(prefix + word + ext, source)

    for refs, words in scoped:
        for prefix in refs:
            exts = by_dir.get(prefix, set()) | prefixes.get(prefix, set())
            candidates(words, {prefix: exts}, "script-template")
    words = {v for v in identifiers if v and re.fullmatch(r"[A-Za-z0-9_-]+", v)}
    candidates(words, families, "asset-family")
    units = {v for v in words if UNIT.fullmatch(v)}
    variants = set()
    for word in words:
        m = GROUP.match(word)
        if m:
            units.add(m[1])
            variants.add(m[2])
    # The live game uses skin names in both portrait and animation filenames.
    # Only a path MD5 in the supplied catalog counts as a resolution.
    variants.add("_ult")
    for variant in tuple(variants):
        match = re.fullmatch(r"_(epic|heroic|rare)_(\d+)", variant)
        if match:
            variants.update(f"_{match[1]}_{i}" for i in range(1, 61))
    for unit in units:
        for suffix in variants:
            name = unit + suffix
            names.check("gamedata/art/avatar/" + name + ".jpg", "published-skin-pattern")
            names.check("gamedata/anim/" + name + ".nxa", "published-skin-pattern")
    numbers = map(str, range(1, 300001))
    for n in numbers:
        names.check("gamedata/art/skill_icon/" + n + ".jpg", "numeric-icon")
        names.check("gamedata/art/item_icon/" + n + ".jpg", "numeric-icon")
    for n in range(1, 5001):
        for prefix, exts in families.items():
            for ext in exts:
                names.check(prefix + str(n) + ext, "numbered-family")
    # Alternate resolutions and packaging extensions explicitly used by the client.
    for path in paths | set(names.found.values()):
        p = PurePosixPath(path)
        if p.suffix not in (".nxi", ".jpg", ".png", ".nxa", ".ogg", ".wav"):
            continue
        stem = str(p.with_suffix(""))
        if p.suffix in (".ogg", ".wav"):
            for ext in (".ogg", ".wav"):
                names.check(stem + ext, "sound-format")
        else:
            for s in (stem, stem.removesuffix("_x2"), stem + "_x2"):
                for ext in (p.suffix, ".nxi", ".jpg", ".png"):
                    names.check(s + ext, "resolution-variant")
    numbered_patterns(names)
    dest.parent.mkdir(parents=True, exist_ok=True)
    with dest.open("w", encoding="utf-8-sig", newline="") as stream:
        writer = csv.writer(stream)
        writer.writerow(["path_hash", "content_md5", "bytes", "logical_path", "evidence"])
        for k, (digest, size) in sorted(files.items()):
            writer.writerow([k, digest, size, names.found.get(k, ""), names.source.get(k, "")])
    print(f"{len(names.found)} verified names out of {len(files)} distinct asset IDs")
    print(Counter(names.source.values()))
    return names


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("catalog", type=Path, nargs="?", help="Optional captured catalog containing rows")
    parser.add_argument("index", type=Path)
    parser.add_argument("--live-paths", type=Path, help="Captured [path MD5, name] pairs")
    args = parser.parse_args()
    rows = load(args.catalog)["rows"] if args.catalog else None
    resolve(args.root, delta_index(args.root, rows), args.index, load(args.live_paths) if args.live_paths else ())
