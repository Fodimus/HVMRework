"""Restore standard 32-bit little-endian Lua 5.2 chunks from this client's NXS files."""

import argparse
import os
import struct
import tempfile
from pathlib import Path


NXS_HEADER = bytes.fromhex("1b6e7873 52 01 01 04 04 04 08 00 196e780af00a")
LUA_HEADER = bytes.fromhex("1b4c7561 52 00 01 04 04 04 08 00 19930d0a1a0a")
STRING_TABLE = bytes(value ^ 0xCA for value in range(256))
UINT = struct.Struct("<I")

# Indexed by the NXS opcode. Values follow the enum in Lua 5.2.4 lopcodes.h.
# Derived from the br_table on (instruction & 63) in the shipped WASM VM.
# Each dispatch target was checked against the operation in luaV_execute.
OPCODES = (
    0, 1, 4, 5, 9, 10, 13, 17, 21, 22,  # MOVE through CONCAT in NXS order
    24, 27, 28, 29, 30, 31, 35, 37, 38, 39,
    11, 20, 7, 2, 34, 18, 14, 32, 12, 25,
    3, 26, 16, 8, 33, 6, 19, 36, 15, 23,
)


class NxsChunk:
    def __init__(self, data):
        if not data.startswith(NXS_HEADER):
            raise ValueError("unsupported NXS header")
        self.data = bytearray(data)
        self.offset = len(NXS_HEADER)

    def take(self, count):
        start = self.offset
        if count > len(self.data) - start:
            raise ValueError(f"truncated chunk at byte {start}")
        self.offset += count
        return start

    def uint(self):
        return UINT.unpack_from(self.data, self.take(4))[0]

    def string(self):
        length = self.uint()
        start = self.take(length)
        if length:
            if self.data[self.offset - 1] != 0xCA:
                raise ValueError(f"missing encoded string terminator at byte {self.offset - 1}")
            self.data[start:self.offset] = self.data[start:self.offset].translate(STRING_TABLE)

    def function(self):
        # Two line numbers, parameter count, vararg flag, maximum stack size.
        self.take(11)
        instructions = self.uint()
        code = self.take(4 * instructions)
        for offset in range(code, self.offset, 4):
            low_byte = self.data[offset]
            opcode = low_byte & 63
            if opcode >= len(OPCODES):
                raise ValueError(f"unknown opcode {opcode} at byte {offset}")
            self.data[offset] = (low_byte & 0xC0) | OPCODES[opcode]

        for _ in range(self.uint()):
            tag = self.data[self.take(1)]
            if tag == 3:
                start = self.take(8)
                # The runtime's loader XORs bytes 3 and 5 of each IEEE double.
                self.data[start + 3] ^= 0x55
                self.data[start + 5] ^= 0x99
            elif tag == 4:
                self.string()
            elif tag == 1:
                start = self.take(1)
                if self.data[start] not in (0, 1):
                    raise ValueError(f"invalid boolean at byte {start}")
            elif tag != 0:
                raise ValueError(f"unknown constant type {tag} at byte {self.offset - 1}")

        for _ in range(self.uint()):
            self.function()
        for _ in range(self.uint()):
            start = self.take(2)
            # NXS writes index first. Lua 5.2 expects instack before index.
            index, instack = self.data[start:start + 2]
            if instack not in (0, 1):
                raise ValueError(f"invalid upvalue capture mode at byte {start + 1}")
            self.data[start:start + 2] = (instack, index)
        self.string()  # name of source file
        self.take(4 * self.uint())  # source line for each instruction
        for _ in range(self.uint()):
            self.string()  # local variable name
            self.take(8)  # start and end instruction offsets
        for _ in range(self.uint()):
            self.string()  # upvalue name

    def normalize(self):
        self.function()
        if self.offset != len(self.data):
            raise ValueError(f"unexpected trailing data at byte {self.offset}")
        self.data[:len(NXS_HEADER)] = LUA_HEADER
        return self.data


def write_chunk(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as temp:
        temp_path = Path(temp.name)
        try:
            temp.write(data)
            temp.close()
            os.replace(temp_path, path)
        finally:
            temp_path.unlink(missing_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path, help="directory of extracted Lua files")
    parser.add_argument("output", type=Path, help="separate directory for standard .luac chunks")
    args = parser.parse_args()
    src, dest = args.input.resolve(), args.output.resolve()
    if not src.is_dir() or src == dest or src in dest.parents or dest in src.parents:
        parser.error("choose an existing input directory and a separate output tree")
    converted = 0
    plain = 0
    for path in sorted(src.rglob("*.lua")):
        data = path.read_bytes()
        if not data.startswith(b"\x1b"):
            plain += 1
            continue
        try:
            normalized = NxsChunk(data).normalize()
        except ValueError as error:
            raise SystemExit(f"{path}: {error}") from error
        output = (dest / path.relative_to(src)).with_suffix(".luac")
        write_chunk(output, normalized)
        converted += 1
    print(f"Converted {converted} NXS files; skipped {plain} non-bytecode .lua files.")


if __name__ == "__main__":
    main()
