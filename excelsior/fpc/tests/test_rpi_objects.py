"""Exercise MX linker, packer and object readers on a private bare GUI card."""
import shutil
import struct
import sys
import tempfile
from pathlib import Path
from unittest.mock import patch

import test_rpi1_gui
import test_rpi_more


def unpack_members(data):
    members = {}
    while data:
        assert len(data) >= 68
        n = struct.unpack_from('<I', data, 44)[0] * 4
        assert 68 <= n <= len(data)
        name = data[64:n].split(b'\0', 1)[0].decode('ascii')
        assert name and name not in members
        members[name] = data[:44] + bytes(4) + data[48:n]
        data = data[n:]
    return members


def exercise(kernel, card, emulator):
    sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
    import mkxd

    tiny = (struct.pack('<16i', 0, 0, 0, 0, 4, 8, 1, 1, 0, 0, 0, 2, 0, 0, 0, 0)
            + bytes.fromhex('21abcdef b8341250 5890c3f4 01000000 06000000 00000000 05000000'))
    files = {'tiny.obj': tiny, 'raw': bytes.fromhex('558becb834125dc3'),
             'ns': struct.pack('<16i', 0, 0, 0, 4, 4, *([0]*11))+b'ABCD'+bytes([0xa2])*4,
             'Foo.d': b'DEFINITION MODULE Foo; CONST N=3; Letter=42c; END Foo.\x1e',
             'Math.m': b'MODULE Math; VAR i,j: INTEGER; BEGIN i:=1; j:=i+10; i:=j*2-5 END Math.\x1e'}
    with card.open('r+b') as image:
        first, count = struct.unpack_from('<II', image.read(512), 470)
        image.seek(first*512)
        volume = mkxd.Volume(image.read(count*512))
        root = volume.read_dir(volume.inode(0))
        directory = volume.alloc_inode()
        items = [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN)]
        for name, data in files.items():
            items.append((name, volume.store_file(data, 0, 0), mkxd.D_FILE))
        volume.write_dir(directory, items, 0, 0)
        volume.write_dir(0, root + [('objects', directory, mkxd.D_DIR)], 0, 0)
        image.seek(first*512)
        image.write(volume.data)
    command = [str(emulator), '-M', 'raspi1ap', '-kernel', str(kernel), '-display', 'none',
               '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none', '-monitor', 'none',
               '-drive', 'if=sd,format=raw,file='+str(card), '-qmp', 'stdio']
    commands = ('cd /objects', 'link.pas -aq bundle hi BIN=/bin > modules',
                'pkc.pas -qv ascii BIN=/bin > log', 're.228.pas tiny -gmp > classic',
                're.302.pas tiny -gmp > newer', 're.228.pas raw -b > decoded',
                're.367.pas ns -g > listing', 'krest7.pas > checks',
                'turbo2x.181.pas Foo.d > def', 'turbo2x.181.pas Math.m > comp')
    with patch.object(test_rpi_more, 'COMMANDS', commands):
        test_rpi1_gui.run(command, 'more', False)
    with card.open('rb') as image:
        image.seek(first*512)
        volume = mkxd.Volume(image.read(count*512))
    results = {name: volume.read_file(volume.inode(ino))
               for name, ino, kind in volume.read_dir(volume.inode(directory)) if kind & mkxd.D_FILE}
    binary = next(i for n,i,k in volume.read_dir(volume.inode(0)) if n=='bin')
    originals = {name: ino for name, ino, kind in volume.read_dir(volume.inode(binary))}
    members = unpack_members(results['ascii.cod'])
    assert len(members) == 20
    assert members['ascii'] and 'Terminal' in members
    for name, data in members.items():
        assert data == volume.read_file(volume.inode(originals[name+'.cod']))
    bundle = results['bundle.cod']
    assert len(bundle) == 36820 and bundle[64:71] == b'bundle\0'
    assert struct.unpack_from('<I', bundle)[0] == 258
    assert struct.unpack_from('<4I',bundle,80) == (8913,9015,9063,9090)
    assert b'hi\nxRef\ncoolSym\nBIO\n' in results['modules']
    assert results['classic'] == results['newer']
    assert b'00000h: B8 34 12        mov ax,01234h' in results['classic']
    assert b'00001h: 8B EC           mov bp,sp' in results['decoded']
    assert results['listing'].count(b'nop') == 4 and b'44434241' in results['listing']
    assert b'TEST 904' in results['checks'] and results['checks'].endswith(b'KREST FINISHED\n')
    sym = results['Foo.sym']
    assert sym[:12] == struct.pack('<3I', 0x4d5953ff, 3, 20)
    assert sym[20:34] == b'PFoo\0Modula-X\0'
    # The coSym timestamp uses the MX packed integer format.
    start = 35 + {0: 1, 1: 1, 2: 2, 3: 4}.get(sym[34], 0)
    assert sym[start:] == b'\x00\x800N\0\x83\x830Letter\0\x84\xa2T\x80V\x81\x82\xfd'
    assert results['Math.cod'][64:] == bytes.fromhex(
        '4d617468 00000000 04000000 01b5520a 88b553b5 88058952 00caffff')
    print('MX relocation, packing, x86 and NS listings, ARM self-tests and Modula output OK')


if __name__ == '__main__':
    kernel, source, emulator = (Path(arg).resolve() for arg in sys.argv[1:])
    with tempfile.TemporaryDirectory() as tmp:
        card = Path(tmp) / 'sd.img'
        shutil.copyfile(source, card)
        exercise(kernel, card, emulator)
