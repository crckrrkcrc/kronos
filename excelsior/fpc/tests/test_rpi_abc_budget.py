"""Run with a private RPi GUI image. Pass kernel.qimg, sd.img and the QEMU executable."""
import shutil
import struct
import sys
import tempfile
from pathlib import Path
from unittest.mock import patch

import test_rpi1_gui
import test_rpi_more


def dictionary(prefix, value_size):
    # Every reference to the shared translation allocates another string.
    count = 10000
    result = bytearray()
    for i in range(count):
        right = (i+1)*9 if i+1<count else 0
        result.extend(struct.pack('<7I8s', 0, right, i*9+7, 2, count*9,
                                  value_size//4+1, 0, prefix + b'%04d' % i))
    return bytes(result) + b'x'*value_size + bytes(4-value_size%4)


def exercise(kernel, card, emulator, version, size):
    sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
    import mkxd

    original = dictionary(b'z', size)
    app = f'abc_test.{version}.pas'
    if size == 0:
        original = b''
        inputs = [('vvv.abc', original)]
        for name, key in [('one.abc', b'b'), ('two.abc', b'a')]:
            inputs.append((name, struct.pack('<7I4s4s', 0, 0, 7, 1, 8, 1, 0, key, b'x')))
        commands = ('cd /budget', app+' -m one two > merged', app+' -si * > result')
    else:
        inputs = [('vvv.abc', original), ('extra.abc', dictionary(b'a', size))]
        if size == 6:
            commands = ('cd /budget', app+' -m extra > merged', app+' -si * > result')
        else:
            commands = ('cd /budget', app+' -m extra > overbudget')
    with card.open('r+b') as image:
        first, count = struct.unpack_from('<II', image.read(512), 470)
        image.seek(first*512)
        volume = mkxd.Volume(image.read(count*512))
        root = volume.read_dir(volume.inode(0))
        directory = volume.alloc_inode()
        items = [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN)]
        for name, data in inputs:
            items.append((name, volume.store_file(data, 0, 0), mkxd.D_FILE))
        volume.write_dir(directory, items, 0, 0)
        volume.write_dir(0, root + [('budget', directory, mkxd.D_DIR)], 0, 0)
        image.seek(first*512)
        image.write(volume.data)
    command = [str(emulator), '-M', 'raspi1ap', '-kernel', str(kernel), '-display', 'none',
               '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none', '-monitor', 'none',
               '-drive', 'if=sd,format=raw,file='+str(card), '-qmp', 'stdio']
    with patch.object(test_rpi_more, 'COMMANDS', commands):
        test_rpi1_gui.run(command, 'more', False)
    with card.open('rb') as image:
        image.seek(first*512)
        volume = mkxd.Volume(image.read(count*512))
    files = {name: volume.read_file(volume.inode(ino))
             for name, ino, kind in volume.read_dir(volume.inode(directory)) if kind & mkxd.D_FILE}
    if size == 0:
        assert files['result'].strip() == b'2 words'
    elif size == 6:
        assert len(files['vvv.abc']) == 880640
        assert files['result'].strip() == b'20000 words'
    else:
        assert files['vvv.abc'] == original
        assert b'words' not in files.get('overbudget', b'')


if __name__ == '__main__':
    kernel, source, emulator = (Path(arg).resolve() for arg in sys.argv[1:])
    for version in (818, 819):
        for size in (0, 6, 200):
            with tempfile.TemporaryDirectory() as tmp:
                card = Path(tmp) / 'sd.img'
                shutil.copyfile(source, card)
                exercise(kernel, card, emulator, version, size)
