"CLI conversions on the private XD1 volume used by -TestWrite."
import hashlib
from pathlib import Path
import struct


# BIN changes command lookup, so run link last.
COMMANDS = (
    'cd /pascal',
    'set SYM=.',
    'sk86.578.pas Example > symbols',
    'l86.217.pas modx > list86',
    'lvme.218.pas modv > listv',
    'vs.751.pas dip18.mdl > pins',
    'cremdl.pas -q strip p=4 s=2 > created',
    'vs.751.pas strip.mdl > stripout',
    'shift.662.pas dip18',
    'sig.601.pas mbus -l > signals',
    'set BIN=.',
    'link.318.pas mainx -q out=abcdefghijklmnop > longname',
    'link.304.pas mainx -q out=app stk=3 > order',
)


def object86(version, imported=None):
    "One procedure and an optional global reference in two segments."
    # The second module's globals must follow twelve bytes of paragraph padding.
    code = bytes(20 if version == 0x103 else 16)
    data = b'ALPHABET01234567' if version == 0x103 else bytes(16)
    info = struct.pack('<16I', version, 5, 5 if imported else 7, 0, 16, len(code), 0,
                       int(bool(imported)), 0, 0, 0, 1, 0, 0, 0, 0)
    body = data + code + struct.pack('<I', 2)
    if imported:
        body += struct.pack('<II', 5, 4) + imported + b'\0'
    return info + body


def module(name, imported=None):
    "MX defCode with a two-word string pool and two code words."
    info = struct.pack('<16I', 0x102, 5, 5 if imported else 7, 2, 2, 16, 0,
                       3 + int(bool(imported)), 1 + int(bool(imported)), 1, 0, 0, 0, 0, 0, 0)
    body = struct.pack('<8sII', name, 0, 0)
    if imported:
        body += struct.pack('<I8s', 5, imported)
    return info + body


def prepare(volume):
    import mkxd

    # Private working directory keeps the upper-case output of shift away
    # from /graph, even on a card where examples has already installed it.
    root = volume.read_dir(volume.inode(0))
    assert all(name != 'pascal' for name, _, _ in root)
    project = Path(__file__).resolve().parents[2] / 'src/users/eugene'
    # coSym.d version 5, inSym.access_import with procedure number 7.
    symbol = (struct.pack('<5I', 0x4d5953ff, 5, 20, 0, 0) + b'\x50Example\0MX\0\x80\x00\x8c'
              + struct.pack('<3i', 0, 42, 7) + b'\xfd')
    inputs = {
        'Example.sym': symbol,
        'abcdefghijklmno.cod': b'preserve this file',
        'modx.obj': object86(0x103, b'liby'), 'liby.obj': object86(0x103),
        'modv.obj': object86(0x303, b'libv'), 'libv.obj': object86(0x303),
        'mainx.cod': module(b'mainx', b'liby'), 'liby.cod': module(b'liby'),
        'dip18.mdl': (project/'ped-exciv/dip18.mdl').read_bytes(),
        'mbus.mdl': (project/'ped/mbus.mdl').read_bytes(),
    }
    directory = volume.alloc_inode()
    items = [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN)]
    items.extend((name, volume.store_file(data, 0, 0), mkxd.D_FILE) for name, data in inputs.items())
    volume.write_dir(directory, items, 0, 0)
    volume.write_dir(0, root + [('pascal', directory, mkxd.D_DIR)], 0, 0)
    return inputs


def check(volume, inputs):
    import mkxd

    directory = next(i for name, i, _ in volume.read_dir(volume.inode(0)) if name == 'pascal')
    files = {name: volume.read_file(volume.inode(ino))
             for name, ino, kind in volume.read_dir(volume.inode(directory)) if kind & mkxd.D_FILE}
    for name, original in inputs.items():
        assert files[name] == original, name
    assert b'DEFINITION MODULE Example; [ no  7, ofs   42]' in files['symbols'], files['symbols']
    listing = b''.join(name.ljust(20) + b':    16 code,    16 global;\n' for name in (b'modx', b'liby'))
    assert files['list86'] == listing.replace(b'16 code', b'20 code') + (
        b'-----------------------------\ncode                :    464 b\n'
        b'global data         :      0 b\nrelocate table      :      5 \n')
    assert files['listv'] == listing.replace(b'modx', b'modv').replace(b'liby', b'libv')
    assert files['order'] == (b'   --- Init oder:\nliby            mainx\n'
                              b'   --- External modules:\n')
    image = bytearray(files['app.cod'])
    defined, compiled = struct.unpack_from('<II', image, 4)
    assert defined == compiled
    struct.pack_into('<II', image, 4, 0, 0)
    assert struct.unpack_from('<4I', image, 80) == (41, 51, 52, 53)
    assert struct.unpack_from('<3I', image, 212) == (2, 33, 24)
    assert files['modx.exe'][96:112] == b'ALPHABET01234567'
    assert files['longname'] == b'Output name too long.\n'
    assert 'abcdefghijklmnop.cod' not in files
    strip = b'  1 strip            2 strip            3 strip            4 strip          '
    assert files['created'] == b'strip\n'
    assert files['stripout'] == b'Chip type strip\n' + strip + b'\n\n' + strip
    assert files['pins'].startswith(b'Chip type DIP18\n')
    assert files['pins'].split()[3:] == [word for n in range(1, 19) for word in (str(n).encode(), b'DIP18')]
    assert files['signals'].startswith(b'Signal : ..board..\nSignal : GND\n')
    assert len(files['signals'].splitlines()) == 139
    # The reference images include all header, relocation, code and padding
    # bytes from the AOT versions. Only the two live clock words above vary.
    for name, data, expected in (
        ('modx.exe', files['modx.exe'], '2c4c0cb15c538044b62ef33c6ca6f1ceafaf26bb136184e99ad7b17d7197b926'),
        ('modv.vme', files['modv.vme'], '4fa9b5e84fa37d1f652ed0d6ba66d85ef3afb9073e4c1a4b14f6373dcca92fed'),
        ('app.cod', image, '322bbdd4aa5adeed289bc95aff25aadb94f36aefcbf0039e58dc548853f946c0'),
        ('DIP18.mdl', files['DIP18.mdl'], 'ea281af06680b6e1c14ceb20c2265254729cbc94d1d665668b89e2c09e1dc533'),
        ('signals', files['signals'], '197bf1c7ab8fe588a21dddd5e5951add36cfa703bfcdd2e42fa7d45b5706a8c8'),
    ):
        actual = hashlib.sha256(data).hexdigest()
        assert actual == expected, (name, len(data), actual)
