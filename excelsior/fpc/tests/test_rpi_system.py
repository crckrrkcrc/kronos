"""Run XD image checks and module configuration on a private SD copy."""
import shutil
import struct
import sys
import tempfile
from pathlib import Path
from unittest.mock import patch

import test_rpi1_gui
import test_rpi_more


def exercise(kernel, card, emulator):
    sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
    import mkxd

    source = mkxd.Volume.blank(1, 'TEST', 0)
    source._extend_root([('note', source.store_file(b'hello', 0, 0), mkxd.D_FILE),
                         ('large', source.store_file(b'A'*42000, 0, 0), mkxd.D_FILE)])
    original = bytes(source.data)
    source._clear_bit(source.bset_off, 177)
    corrupt = bytes(source.data)
    names = ('fschk.pas', 'fsdb.pas', 'fsdb.294.pas')
    files = {f'sample{i}': corrupt for i in range(len(names))}
    files['lowLevel.cnf'] = b'[2]lowLevel sample &\x1e'
    # X has one pair after the one-word code section, requesting two
    # words of storage at global slot 2.
    files['X.cod'] = (struct.pack('<16i', 258, 0, 0, 1, 1, 0, 0, 4, 1, 0, 1, 0, 0, 0, 0, 0)
                      + b'X\0\0\0' + struct.pack('<3i', 0, 2, 2))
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
        volume.write_dir(0, root + [('images', directory, mkxd.D_DIR)], 0, 0)
        image.seek(first*512)
        image.write(volume.data)
    command = [str(emulator), '-M', 'raspi1ap', '-kernel', str(kernel), '-display', 'none',
               '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none', '-monitor', 'none',
               '-drive', 'if=sd,format=raw,file='+str(card), '-qmp', 'stdio']
    commands = ['cd /images', 'set BIN=/bin', 'config.pas -m lowLevel cpu=2',
                'config.292.pas -l lowLevel > kernel', 'config.pas -c lowLevel cpu=2',
                'config.pas -l lowLevel > configured', 'config.292.pas -r lowLevel',
                'config.pas -l lowLevel > stripped', 'dsu.pas -v sample0 > verify', 'dsu.293.pas -v sample0 > legacy']
    for i, program in enumerate(names):
        commands.extend((f'{program} sample{i} > log{i}', f'{program} +W sample{i} > fixed{i}'))
    commands.append('fsdb.294.pas -v sample0 > tested')
    commands.extend(('set BIN=.', 'config.pas -m X cpu=2', 'config.292.pas -l X > listing'))
    with patch.object(test_rpi_more, 'COMMANDS', commands):
        test_rpi1_gui.run(command, 'more', False)
    with card.open('rb') as image:
        image.seek(first*512)
        volume = mkxd.Volume(image.read(count*512))
    results = {name: volume.read_file(volume.inode(ino))
               for name, ino, kind in volume.read_dir(volume.inode(directory)) if kind & mkxd.D_FILE}
    module = results['X.boot']
    entry, free = struct.unpack_from('<II', module, 0x84*4)
    globals_at, = struct.unpack_from('<I', module, entry*4)
    start, = struct.unpack_from('<I', module, (globals_at+2)*4)
    # The utility trailer comes after the process record on this target.
    kernel_end, = struct.unpack_from('<I', module, 0x90*4)
    assert start == kernel_end+512 and free == start+2
    assert b'000 "X"' in results['listing']
    boot = results['lowLevel.boot']
    assert struct.unpack_from('<II', boot) == (144, 144)
    assert b'defCodes\0' in boot and b'lowLevel\0' in boot
    assert b'000 "defCodes"' in results['kernel'] and b'000 "lowLevel"' in results['kernel']
    assert b'lowLevel sample&' in results['configured']
    assert results['kernel'] == results['stripped']
    assert b'verifying completed' in results['verify'] and results['verify'] == results['legacy']
    for i in range(len(names)):
        assert b'177' in results[f'log{i}']
        assert results[f'sample{i}'] == original
    assert b'0/0     bad/busy' in results['tested']
    print('XD verification and bitmap correction OK')


if __name__ == '__main__':
    kernel, source, emulator = (Path(arg).resolve() for arg in sys.argv[1:])
    with tempfile.TemporaryDirectory() as tmp:
        card = Path(tmp) / 'sd.img'
        shutil.copyfile(source, card)
        exercise(kernel, card, emulator)
