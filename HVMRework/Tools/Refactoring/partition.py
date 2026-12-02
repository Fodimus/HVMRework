"""Cuts groups of methods out of a class into new partial files, so PartialSplit can turn each group into a component.

usage: partition.py <core file> <ClassName> <NewFile.cs>=<Method,Method,...> ...
Every method with a listed name (all overloads) moves with the comment lines directly above it. The core class and
the new parts are declared partial with the core's modifiers; the new files copy the core file's using directives.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import cssplit  # noqa: E402


def end_of_member(t, i):
    """Index just after the member starting at i: its body block, or the ';' of an expression body."""
    depth = 0
    expression_body = False
    j = i
    while j < len(t):
        c = t[j]
        if c == '"':
            s = j
            while t[s - 1] in "$@":
                s -= 1
            j = cssplit.skip_string(t, s)
            continue
        elif c == "'":
            j = cssplit.skip_char(t, j)
            continue
        elif c == "/" and t[j + 1] == "/":
            j = t.index("\n", j)
            continue
        elif c == "=" and t[j + 1] == ">" and depth == 0:
            expression_body = True
        elif c in "({[":
            depth += 1
        elif c in ")}]":
            depth -= 1
            if depth == 0 and c == "}" and not expression_body:
                return j + 1
        elif c == ";" and depth == 0:
            return j + 1
        j += 1
    raise ValueError("unterminated member")


def main():
    core = Path(sys.argv[1])
    cls = sys.argv[2]
    groups = [a.split("=", 1) for a in sys.argv[3:]]
    text = core.read_text(encoding="utf-8-sig")
    header = re.search(r"^(\s*)((?:\[[^\]]*\]\s*)*)((?:public|internal|sealed|static|abstract|\s)+)class " + cls + r"\b", text, re.M)
    modifiers = " ".join(header.group(3).split())
    usings = "".join(re.findall(r"^using [^\n]+;\r?\n", text, re.M))
    namespace = re.search(r"^namespace ([\w.]+)", text, re.M).group(1)
    for file_name, names in groups:
        wanted = set(names.split(","))
        pieces = []
        while True:
            found = None
            for m in re.finditer(r"(?m)^        (?:\[[^\]\n]*\]\s*)*(?:(?:internal|public|private|protected|static|async|override|virtual|new)\s+)*"
                                 r"[\w<>\[\],.?][\w<>\[\],.? ]*?\s+(\w+)\s*(?:<[^>]*>)?\s*\(", text):
                if m.group(1) in wanted:
                    found = m
                    break
            if not found:
                break
            start = found.start()
            # comment lines directly above
            while True:
                prev = text.rfind("\n", 0, start - 1)
                line = text[prev + 1:start]
                if line.strip().startswith("//"):
                    start = prev + 1
                else:
                    break
            end = end_of_member(text, found.end() - 1)
            while end < len(text) and text[end] in " \t":
                end += 1
            if end < len(text) and text[end] == "\r":
                end += 1
            if end < len(text) and text[end] == "\n":
                end += 1
            pieces.append(text[start:end])
            text = text[:start] + text[end:]
        if not pieces:
            sys.exit(f"{file_name}: none of {names} found")
        body = "".join(pieces).rstrip() + "\n"
        part = f"{usings}\nnamespace {namespace}\n{{\n    {modifiers} partial class {cls}\n    {{\n{body}    }}\n}}\n"
        (core.parent / file_name).write_text(part, encoding="utf-8")
        print(f"{file_name}: {len(pieces)} members")
    if " partial " not in f" {modifiers} ":
        text = text.replace(header.group(0), header.group(0).replace("class " + cls, "partial class " + cls), 1)
    core.write_text(text, encoding="utf-8")


main()
