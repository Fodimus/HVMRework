"""Index bone hierarchies and clip records from the published client's skeleton.bin files."""

import argparse
import csv
import hashlib
import json
import math
import struct
import tempfile
import zlib
from collections import Counter
from pathlib import Path, PurePosixPath

from export_art import entries


HEADER = struct.Struct("<HHff8H")
CLIP = struct.Struct("<HHfHH")
U16 = struct.Struct("<H")
ARCHIVE_MAGIC = b"NxP\x08\x00\x01\x01\x00"
FIELDS = (
    "source", "archive_member", "logical_asset", "rig", "clip", "binary_seconds",
    "table_seconds", "table_event_count", "timeline_records",
)


def read_name(data, start, size, name_offset):
    if not 0 < name_offset < size or start + size > len(data):
        return None
    end = data.find(b"\0", start + name_offset, start + size)
    # A string, including its terminator, is padded to the next four-byte boundary.
    if end < 0 or (end - start + 4) // 4 * 4 != size:
        return None
    try:
        value = data[start + name_offset:end].decode("utf-8")
    except UnicodeDecodeError:
        return None
    return value if value and value.isprintable() else None


def parse_skeleton(data):
    header = HEADER.unpack_from(data)
    if header[0] != HEADER.size or header[1] not in {0, 305, 308}:
        raise ValueError("unrecognized skeleton header")
    bone_count, clip_count = header[4], header[-2]
    cursor = HEADER.size
    bones = []
    for index in range(bone_count):
        size, parent, name_offset, flags = struct.unpack_from("<4H", data, cursor)
        name = read_name(data, cursor, size, name_offset)
        if name is None or (parent != 65535 and parent >= index):
            raise ValueError(f"invalid bone {index} at {cursor}")
        bones.append([name, None if parent == 65535 else parent])
        cursor += size

    # Find clip headers by their name offset. Keep a chain only when its clip
    # count matches the file header and its final timeline ends exactly at EOF.
    candidates = {}
    offset = data.find(b"\x0c\x00", cursor + 2)
    while offset != -1:
        start = offset - 2
        offset = data.find(b"\x0c\x00", offset + 1)
        if start % 4 or start + CLIP.size > len(data):
            continue
        size, name_offset, duration, flags, tracks = CLIP.unpack_from(data, start)
        if size < 16 or size % 4 or not math.isfinite(duration) or duration < 0:
            continue
        name = read_name(data, start, size, name_offset)
        if name is None:
            continue
        end = start + size
        for _ in range(tracks):
            if end + 8 > len(data):
                break
            track_size = U16.unpack_from(data, end)[0]
            if track_size < 8 or track_size % 4 or end + track_size > len(data):
                break
            end += track_size
        else:
            candidates[start] = (end, name, duration, tracks)

    counts = {len(data): 0}
    for start in reversed(candidates):
        end = candidates[start][0]
        if end in counts:
            counts[start] = counts[end] + 1
    starts = [start for start, count in counts.items() if count == clip_count]
    if len(starts) != 1:
        raise ValueError(f"could not identify one complete chain of {clip_count} clips")
    cursor = starts[0]
    clips = []
    for _ in range(clip_count):
        cursor, name, duration, tracks = candidates[cursor]
        clips.append((name, duration, tracks))
    return header[1], bones, clips


def source_files(root, names_csv, tables, stats, errors):
    bundled = root / "port-assets" / "main"
    for path in sorted(bundled.rglob("skeleton.bin")):
        asset = path.relative_to(bundled).parent.as_posix() + ".nxa"
        yield path.relative_to(root).as_posix(), "", asset, path.read_bytes()

    extra = root / "additional-content"
    known_names = {}
    if names_csv.is_file():
        with names_csv.open(encoding="utf-8-sig", newline="") as fp:
            for row in csv.DictReader(fp):
                if row["logical_path"]:
                    known_names[row["path_hash"]] = row["logical_path"]
    for name in tables:
        path = f"gamedata/anim/{name}.nxa"
        known_names[hashlib.md5(path.encode()).hexdigest()] = path

    seen = set()
    for manifest in ("manifest.json", "remote-catalog.json"):
        for record in json.loads((extra / manifest).read_bytes()):
            key = record["id"]
            if key in seen:
                continue
            seen.add(key)
            source = extra / record["object"]
            if not source.exists():
                stats["missing_objects"] += 1
                continue
            stats["static_objects_checked"] += 1
            rel = source.relative_to(root).as_posix()
            try:
                with source.open("rb") as fp:
                    if fp.read(8) != ARCHIVE_MAGIC:
                        continue
                    data = ARCHIVE_MAGIC + fp.read()
                stats["nxp_archives"] += 1
                for member, item in entries(data):
                    if member.name == "skeleton.bin":
                        yield rel, member.as_posix(), record.get("assetPath") or known_names.get(key, ""), item
            except (ValueError, struct.error, zlib.error) as error:
                errors.append({"source": rel, "error": str(error)})


def run(root, names_csv, output):
    table_path = root / "game-tables/updates/animations.json"
    if not table_path.is_file():
        table_path = root / "game-tables/embedded/animations.json"
    table = json.loads(table_path.read_bytes())
    tables = {row["name"]: row["anim"] for row in table}
    stats = Counter()
    versions = Counter()
    errors = []
    output.mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory(dir=output) as tmp:
        work = Path(tmp)
        with (work / "clips.csv").open("w", encoding="utf-8-sig", newline="") as csvfile, \
             (work / "skeletons.jsonl").open("w", encoding="utf-8") as jsonfile:
            writer = csv.writer(csvfile)
            writer.writerow(FIELDS)
            for source, member, asset, data in source_files(root, names_csv, tables, stats, errors):
                try:
                    version, bones, clips = parse_skeleton(data)
                except (ValueError, struct.error) as error:
                    errors.append({"source": source, "member": member, "error": str(error)})
                    continue
                rig = PurePosixPath(asset).stem if asset else ""
                game_clips = tables.get(rig, {}) if asset.startswith("gamedata/anim/") else {}
                stats["skeletons"] += 1
                stats["bones"] += len(bones)
                stats["clips"] += len(clips)
                versions[version] += 1
                jsonfile.write(json.dumps({
                    "source": source, "archive_member": member, "logical_asset": asset,
                    "header_tag": version, "bones": bones, "clip_count": len(clips),
                }, ensure_ascii=False, separators=(",", ":")) + "\n")
                for clip, duration, tracks in clips:
                    game = game_clips.get(clip)
                    if game is not None:
                        stats["clips_with_game_table_match"] += 1
                    writer.writerow((source, member, asset, rig, clip, format(duration, ".9g"),
                                     game["duration"] if game is not None else "",
                                     len(game.get("events", [])) if game is not None else "", tracks))
        summary = dict(stats)
        summary["game_animation_table"] = table_path.relative_to(root).as_posix()
        summary["header_tags"] = dict(versions)
        summary["errors"] = errors
        (work / "summary.json").write_text(json.dumps(summary, indent=2, ensure_ascii=False) + "\n",
                                           encoding="utf-8")
        for file in work.iterdir():
            file.replace(output / file.name)
    print(json.dumps(summary, ensure_ascii=False))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path, help="BattleArenaRPG-184531 directory")
    parser.add_argument("--names", type=Path, help="verified catalog path mapping")
    args = parser.parse_args()
    run(args.root, args.names or args.root / "additional-content/logical-paths.csv",
        args.root / "animation-info")
