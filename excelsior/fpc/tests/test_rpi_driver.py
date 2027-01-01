"""Exercise the file-backed and command-line programs on a scratch SD."""
from pathlib import Path
import shutil
import struct
import sys
import tempfile
from unittest.mock import patch

import test_rpi1_gui
import test_rpi_pascal

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
import mkxd


def frame(body, source=1, target=200):
    return (struct.pack('<BBH', source, target, len(body)) + body).ljust(512, b'\0')


def prepare(volume):
    files = {
        'disk': bytes(range(256))*4,
        'ping': frame(b'hello\0\xff'),
        'rd': frame(struct.pack('<6i', 1, 44, 17, 0, 0, 600)) + bytes(512),
        'wr': frame(struct.pack('<6i', 2, 45, 511, 0, 3, 3)+b'XYZ'),
        'lang': b'143 first catalog\x1e',
    }
    directory = volume.alloc_inode()
    items = [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN)]
    items.extend((name, volume.store_file(data, 0, 0), mkxd.D_FILE)
                 for name, data in files.items())
    volume.write_dir(directory, items, 0, 0)
    root = volume.read_dir(volume.inode(0))
    volume.write_dir(0, root + [('drivers', directory, mkxd.D_DIR)], 0, 0)
    return files


COMMANDS = (
    'cd /drivers',
    'ipecho.140.pas frame=ping out=pong',
    'pc.144.pas frame=rd disk=disk out=answer',
    'pcn.145.pas c=1 frame=rd disk=disk out=reply',
    'pcn.145.pas c=1 frame=wr disk=disk out=ack',
    'lexicon.82.pas lang lang',
    'ld.81.pas vd temp -c s=8',
    'hi.pas 9999 > history',
    'turbohi.pas > empty',
    'pc.144.pas frame=rd disk=disk out=./disk > refused',
)


def verify(volume, files):
    def entries(n):
        return {key: i for key, i, _ in volume.read_dir(volume.inode(n))}

    table = entries(entries(0)['drivers'])

    def read(name):
        return volume.read_file(volume.inode(table[name]))

    original = files['disk']
    assert read('pong') == frame(b'hello\0\xff', 200, 1)
    for name, addr in [('answer', 4), ('reply', 1)]:
        expected = b''.join(frame(struct.pack('<4i', 44, pos, n, 600)
                                  + original[17+pos:17+pos+n], 200, addr)
                             for pos, n in [(0, 492), (492, 108)])
        assert read(name) == expected, name
    assert read('ack') == frame(struct.pack('<4i', 45, 0, 0, 0), 200, 1)
    assert read('disk') == original[:511]+b'XYZ'+original[514:]
    assert read('temp') == bytes(4116)+struct.pack('<II', 8, 0x455843)
    assert read('history') == b'no such task 9999\n'
    assert read('empty') == b'No history\n'


def main(kernel, image, emulator):
    with tempfile.TemporaryDirectory() as tmp:
        card = Path(tmp)/'sd.img'
        shutil.copyfile(image, card)
        with card.open('r+b') as out:
            start, sectors = struct.unpack_from('<II', out.read(512), 470)
            out.seek(start*512)
            volume = mkxd.Volume(out.read(sectors*512))
            files = prepare(volume)
            out.seek(start*512)
            out.write(volume.data)
        cmd = [str(emulator), '-M', 'raspi1ap', '-kernel', str(kernel), '-display', 'none',
               '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none', '-monitor', 'none',
               '-drive', 'if=sd,format=raw,file='+str(card), '-qmp', 'stdio']
        with patch.object(test_rpi_pascal, 'COMMANDS', COMMANDS):
            test_rpi1_gui.run(cmd, 'pascal', False)
        with card.open('rb') as src:
            src.seek(start*512)
            verify(mkxd.Volume(src.read(sectors*512)), files)
    print('RPi ARC replies, two disk services and task history OK')


if __name__ == '__main__':
    main(*(Path(p).resolve() for p in sys.argv[1:]))
