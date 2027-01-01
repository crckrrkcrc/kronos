"""Exercise the plotter font editors, 3D joystick and bCad on a private card."""

import shutil
import struct
import sys
import tempfile
import time
from pathlib import Path
from unittest.mock import patch

from test_rpi1_arm import Volume
from test_rpi1_gui import run


def drawings(card):
    with card.open('rb') as stream:
        first, blocks = struct.unpack_from('<II', stream.read(512), 470)
        stream.seek(first * 512)
        volume = Volume(stream.read(blocks * 512))

    def children(ino):
        return {name: num for name, num, _ in volume.read_dir(volume.inode(ino))}

    root = children(0)
    docs = children(root['drawings'])
    fonts = children(children(root['graph'])['fonts'])
    model = volume.read_file(volume.inode(docs['t.bdf']))
    line = struct.pack('<4I16sI6f3I', 2, 102, 0, 1, b'Default', 1, 60, 50, 0, 95, 65, 0, 0, 0, 2)
    assert model == line + bytes(28)
    original, copied, edited = (volume.read_file(volume.inode(fonts[n + '.plf']))
                                 for n in ('main', 'copy', 'edited'))
    assert original == copied
    pos = 8
    for _ in range(64):
        pos += 4 * (2 + struct.unpack_from('<i', original, pos)[0])
    last, = struct.unpack_from('<i', original, pos)
    end = pos + 4*(2 + last)
    assert edited == (original[:pos] + struct.pack('<i', last+1) + original[pos+4:end]
                      + bytes((0, 0, 1, 1)) + original[end:])


def fonts(key, move, click, start, wait_for, row, boot):
    def desktop(frame):
        return frame.getpixel((160, 120)) == (0, 0, 85)

    def back():
        key('f12')
        wait_for(lambda frame: not desktop(frame), 'return to terminal', 20)
        time.sleep(1)

    start('pf.195.pas main', desktop)
    for name in ('ret', 'ret', 'right', 'up', 'spc', 'e', 'w', 'end', 'ret', *'edited', 'ret'):
        key(name)
    back()
    start('pfe.196.pas main', desktop)
    for name in ('w', 'end', 'ret', *'copy', 'ret'):
        key(name)
    back()
    start('t.197.pas', desktop)
    key('up')
    key('right')
    wait_for(lambda frame: frame.getpixel((336, 300)) == (85, 85, 85),
             'joystick marker at (1, 1)', 10)
    back()


def main(build, emulator):
    with tempfile.TemporaryDirectory() as work:
        card = Path(work)/'sd.img'
        shutil.copyfile(build/'sd.img', card)
        command = [str(emulator.resolve()), '-M', 'raspi1ap', '-kernel', str(build.resolve()/'kernel.qimg'),
                   '-display', 'none', '-device', 'usb-kbd', '-device', 'usb-mouse',
                   '-serial', 'none', '-monitor', 'none', '-drive',
                   'if=sd,format=raw,file='+str(card).replace(',', ',,'), '-qmp', 'stdio']
        line = run(command, 'bare-cad', False)
        run(command, 'bare-cad', line)
        with patch('test_rpi_graphics.check_graphics', fonts):
            run(command, 'graphics', False)
        drawings(card)
    print('RPi 1 bCAD model and plotter font round trip, glyph edit and 3D input OK')


if __name__ == '__main__':
    main(Path(sys.argv[1]), Path(sys.argv[2]))
