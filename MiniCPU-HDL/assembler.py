"""Two-pass assembler for the seven instructions implemented by MiniCpu."""
import argparse
import re
from pathlib import Path


def register(text):
    if not re.fullmatch(r"x(?:[0-9]|[12][0-9]|3[01])", text):
        raise ValueError(f"invalid register {text!r}")
    return int(text[1:])


def immediate(value, bits):
    if not -(1 << (bits - 1)) <= value < (1 << (bits - 1)):
        raise ValueError(f"{value} exceeds signed {bits}-bit range")
    return value & ((1 << bits) - 1)


def encode(line, pc, labels):
    mnemonic, _, tail = line.partition(" ")
    operands = [s.strip() for s in tail.split(",")]
    if mnemonic in ("lw", "sw"):
        reg, address = operands
        match = re.fullmatch(r"([^()]+)\(\s*(x\d+)\s*\)", address)
        if not match:
            raise ValueError("expected offset(xN)")
        offset, base = match.groups()
        imm = immediate(int(offset.strip(), 0), 12)
        base_bits = register(base) << 15 | 2 << 12
        if mnemonic == "lw":
            return imm << 20 | base_bits | register(reg) << 7 | 3
        return (imm >> 5 << 25 | register(reg) << 20 | base_bits
                | (imm & 31) << 7 | 0x23)

    first, second, third = operands
    if mnemonic in ("beq", "bne"):
        offset = labels[third] - pc if third in labels else int(third, 0)
        if offset % 4:
            raise ValueError("branch target must be word-aligned")
        imm = immediate(offset, 13)
        return ((imm >> 12) << 31 | ((imm >> 5) & 63) << 25
                | register(second) << 20 | register(first) << 15
                | int(mnemonic == "bne") << 12 | ((imm >> 1) & 15) << 8
                | ((imm >> 11) & 1) << 7 | 0x63)

    fields = register(first) << 7 | register(second) << 15
    if mnemonic == "addi":
        return immediate(int(third, 0), 12) << 20 | fields | 0x13
    if mnemonic in ("add", "sub"):
        return int(mnemonic == "sub") << 30 | register(third) << 20 | fields | 0x33
    raise ValueError(f"unsupported instruction {mnemonic!r}")


def assemble(source):
    labels, lines = {}, []
    for number, raw in enumerate(source.splitlines(), 1):
        line = raw.partition("#")[0].strip()
        while match := re.match(r"^([A-Za-z_][\w]*):\s*", line):
            label = match[1]
            if label in labels:
                raise ValueError(f"line {number}: duplicate label {label}")
            labels[label] = 4 * len(lines)
            line = line[match.end():]
        if line:
            lines.append((number, " ".join(line.split())))
    if not 1 <= len(lines) <= 1023:
        raise ValueError("program must contain 1..1023 instructions")
    words = []
    for index, (number, line) in enumerate(lines):
        try:
            words.append(encode(line, index * 4, labels))
        except ValueError as error:
            raise ValueError(f"line {number}: {line}: {error}") from error
    return words


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    try:
        words = assemble(args.source.read_text(encoding="utf-8-sig"))
        args.output.write_text("".join(f"{w:08x}\n" for w in words), encoding="ascii")
    except (ValueError, OSError) as error:
        parser.exit(1, f"{error}\n")
