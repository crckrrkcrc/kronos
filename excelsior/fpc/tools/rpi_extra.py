"""Archive entry points implemented outside the static code generator."""
from pathlib import Path
import re


EXTRA = {
    'src/fw/2.2/roms.m': 'roms.pas',
    'src/users/eugene/vmcpu/stat.m': 'vmstat.pas',
    'src/users/eugene/vmcpu.2/stat.m': 'vmstat2.pas',
    'src/users/misc/f77.2/vObj.m': 'vobj.pas',
}


def build(output):
    """Reuse visCode's six-character mnemonics and operand widths."""
    root = Path(__file__).resolve().parents[2] / "src"
    source = (root / "sys/cool/visCode.m").read_text(encoding="utf-8")
    rows = re.findall(r'app\("([^"]*)"\);', source)
    if len(rows) != 32 or any(len(row) != 48 for row in rows):
        raise ValueError("Unexpected visCode mnemonic table")
    names = [row[i:i+6].strip() for row in rows for i in range(0, 48, 6)]
    operands = dict(re.findall(r"CHAR\(mcd\.(\w+)\),\s*(\d)c", source))
    if len(operands) < 30:
        raise ValueError("Missing visCode operand widths")
    with (output / "rpimcode.inc").open("w") as stream:
        stream.write("  Mnemonic: array[Byte] of string[6] = (\n")
        for i in range(0, 256, 8):
            stream.write("    " + ",".join(repr(name) for name in names[i:i+8]))
            stream.write(",\n" if i < 248 else ");\n")
        stream.write("  OperandSize: array[Byte] of Byte = (\n")
        for i in range(0, 256, 16):
            stream.write("    " + ",".join(operands.get(name.lower(), "0") for name in names[i:i+16]))
            stream.write(",\n" if i < 240 else ");\n")
