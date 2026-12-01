"""Export the embedded gameplay tables and their schema declarations as JSON."""

import argparse
import json
import re
import subprocess
from pathlib import Path


# Matching strings first leaves comment delimiters and commas within them intact.
JSON_TOKENS = re.compile(r'"(?:\\.|[^"\\])*"|//[^\r\n]*|/\*.*?\*/', re.DOTALL)
COMMA_TOKENS = re.compile(r'"(?:\\.|[^"\\])*"|,\s*(?=[}\]])', re.DOTALL)


def read_table(path):
    text = path.read_text(encoding="utf-8-sig")
    text = JSON_TOKENS.sub(lambda match: " " if match[0].startswith("/") else match[0], text)
    text = COMMA_TOKENS.sub(lambda match: "" if match[0].startswith(",") else match[0], text)
    return text, json.loads(text)


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False, allow_nan=False) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("extracted_data", type=Path, help="extracted/main/data")
    parser.add_argument("normalized_data", type=Path, help="normalized/main/data")
    parser.add_argument("lua", type=Path, help="32-bit little-endian PUC Lua 5.2 interpreter")
    parser.add_argument("output", type=Path)
    args = parser.parse_args()

    tables = args.extracted_data / "gamedata" / "tables"
    specs = args.normalized_data / "gamedata" / "specs"
    args.output.mkdir(exist_ok=True, parents=True)
    rows = args.output / "embedded"
    rows.mkdir(exist_ok=True)
    counts = {}
    for path in sorted(tables.glob("*.json")):
        text, value = read_table(path)
        (rows / path.name).write_text(text, encoding="utf-8")
        counts[path.name] = len(value)
    if not counts:
        raise SystemExit(f"No embedded tables found in {tables}")

    names = ["constants", *(p.stem for p in sorted(specs.glob("*_def.luac")))]
    if len(names) == 1:
        raise SystemExit(f"No normalized table schemas found in {specs}")
    helper = Path(__file__).with_name("read_table_schemas.lua")
    result = subprocess.run(
        [str(args.lua), str(helper), str(args.normalized_data)],
        input="\n".join(names) + "\n", capture_output=True, encoding="utf-8",
    )
    if result.returncode:
        raise SystemExit(result.stderr)
    records = [json.loads(line) for line in result.stdout.splitlines()]
    if [r["name"] for r in records] != names:
        raise ValueError("Incomplete schema export")
    schemas = {r["name"]: r["declarations"] for r in records}
    write_json(args.output / "schemas.json", schemas)
    write_json(args.output / "index.json", {
        "tables": counts,
        "source": "extracted/main/data/gamedata/tables",
        "schema_source": "extracted/main/data/gamedata/specs",
        "schema_count": len(schemas) - 1,
        "constants_declarations": len(schemas["constants"]),
    })
    print(f"Exported {len(counts)} tables, {len(schemas)-1} schemas and the constants dictionary.")


if __name__ == "__main__":
    main()
