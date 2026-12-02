"""Split a C# file into its top-level type declarations (inside its namespace).

split(text) -> (header, namespace_name, chunks, trailer) where each chunk is (type_name, kind_line, text).
Chunk text includes the comments and attributes that precede the declaration. Handles strings, verbatim and
interpolated strings, char literals and comments so braces inside them are ignored.
"""
import re

DECL = re.compile(r'\b(?:class|struct|interface|enum|record)\s+([A-Za-z_][A-Za-z0-9_]*)')


def skip_string(text, i):
    """i points at the opening quote (possibly after $ and/or @). Returns index after the literal."""
    j = i
    interpolated = verbatim = False
    while text[j] in '$@':
        interpolated |= text[j] == '$'
        verbatim |= text[j] == '@'
        j += 1
    assert text[j] == '"', text[i:i + 20]
    j += 1
    depth = 0
    while j < len(text):
        c = text[j]
        if depth == 0:
            if verbatim and c == '"':
                if j + 1 < len(text) and text[j + 1] == '"':
                    j += 2
                    continue
                return j + 1
            if not verbatim and c == '\\':
                j += 2
                continue
            if not verbatim and c == '"':
                return j + 1
            if interpolated and c == '{':
                if j + 1 < len(text) and text[j + 1] == '{':
                    j += 2
                    continue
                depth = 1
                j += 1
                continue
            j += 1
        else:
            if c in '"' or (c in '$@' and j + 1 < len(text) and text[j + 1] in '"$@'):
                j = skip_string(text, j)
                continue
            if c == "'":
                j = skip_char(text, j)
                continue
            if c == '{':
                depth += 1
            elif c == '}':
                depth -= 1
            j += 1
    raise ValueError("unterminated string")


def skip_char(text, i):
    j = i + 1
    if text[j] == '\\':
        j += 2
        while text[j] != "'":
            j += 1
        return j + 1
    return j + 2


def scan(text):
    """Yield (index, char) for code characters only (outside comments, strings, chars)."""
    i = 0
    n = len(text)
    while i < n:
        c = text[i]
        if c == '/' and i + 1 < n and text[i + 1] == '/':
            i = text.find('\n', i)
            if i < 0:
                return
            continue
        if c == '/' and i + 1 < n and text[i + 1] == '*':
            i = text.index('*/', i + 2) + 2
            continue
        if c == '"' or (c in '$@' and i + 1 < n and text[i + 1] in '"$@'):
            i = skip_string(text, i)
            continue
        if c == "'":
            i = skip_char(text, i)
            continue
        yield i, c
        i += 1


def split(text):
    code = list(scan(text))
    # Namespace body: first '{' after 'namespace X'
    ns = re.search(r'^\s*namespace\s+([A-Za-z0-9_.]+)\s*\{', text, re.M)
    if not ns:
        raise ValueError("no block namespace")
    body_open = ns.end() - 1
    depth = 0
    chunks = []
    chunk_start = body_open + 1
    body_close = None
    decl_start = None
    for idx, c in code:
        if idx < body_open:
            continue
        if c == '{':
            depth += 1
            if depth == 2 and decl_start is None:
                decl_start = idx
        elif c == '}':
            depth -= 1
            if depth == 1 and decl_start is not None:
                end = idx + 1
                # include a trailing ';' or newline
                piece = text[chunk_start:end]
                m = DECL.search(text[chunk_start:decl_start])
                name = m.group(1) if m else None
                header_line = text[chunk_start:decl_start]
                chunks.append((name, header_line, piece))
                chunk_start = end
                decl_start = None
            elif depth == 0:
                body_close = idx
                break
    if body_close is None:
        raise ValueError("unbalanced namespace")
    leftover = text[chunk_start:body_close]
    if leftover.strip():
        # delegates or other single-line declarations without braces
        chunks.append((None, leftover, leftover))
    header = text[:ns.start()]
    trailer = text[body_close + 1:]
    return header, ns.group(1), chunks, trailer


def render(header, namespace, pieces):
    body = "".join(pieces).rstrip() + "\n"
    if not body.startswith("\n"):
        body = "\n" + body
    return f"{header}namespace {namespace}\n{{{body}}}\n"


def split_all(text):
    """Like split, but for files with several namespace blocks: (header, [(namespace, chunks)], trailer)."""
    blocks = []
    header = None
    rest = text
    consumed = 0
    while True:
        m = re.search(r'^\s*namespace\s+([A-Za-z0-9_.]+)\s*\{', rest, re.M)
        if not m:
            break
        h, ns, chunks, trailer = split(rest)
        if header is None:
            header = text[:consumed + len(h)]
        elif h.strip():
            raise ValueError("code between namespace blocks: " + h.strip()[:60])
        blocks.append((ns, chunks))
        consumed += len(rest) - len(trailer)
        rest = trailer
    if header is None:
        raise ValueError("no block namespace")
    return header, blocks, rest
