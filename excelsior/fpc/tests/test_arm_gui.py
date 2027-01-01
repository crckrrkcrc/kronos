"""Exercise the actual SysGui boundary on a temporary Pi 1 GUI card."""

from pathlib import Path
import shutil
import struct
import sys
import tempfile
from unittest.mock import patch

from test_rpi1_arm import D_FILE, Volume, probe
from test_rpi1_gui import run


def gui(op, x, y):
    return f'ldr r0, ={op}\nldr r1, ={x}\nldr r2, ={y}\nsvc #10\n'


# The initial SP is the first byte past the private 1 MiB data section.
# A short buffer must fail before the host reads even the first palette word.
game = gui(1, 800, 300)
screen = gui(1, 480, 360)
frame = gui(20, 800, 300)
close_panel = 'mov r3, #0\n' + gui(23, 0, 0)
bad = 'invalid graphics operation'
buffer = 'invalid user buffer'
cases = [
    (gui(1, 800, 360), bad),
    (game + gui(20, 480, 360), bad),
    (game + gui(5, 800, 280), bad),
    (gui(1, 800, 280) + gui(20, 800, 280), bad),
    (game + 'ldr r3, =240060\nsub r3, sp, r3\n' + frame, buffer),
    (screen + 'ldr r3, =172865\nsub r3, sp, r3\n' + gui(20, 480, 360), buffer),
    (game + 'ldr r3, =240064\nsub r3, sp, r3\nmov r4, #16\nstrb r4, [sp, #-1]\n' + frame, bad),
    (screen + gui(21, 100, 0), bad),
    (game + gui(21, 0, 0), bad),
    (game + gui(21, 65536, 0), bad),
    (game + gui(21, 1, 0) + gui(21, 65535, 0), None),
    # A user-supplied
    # module number, extra argument or path pointer must not select files.
    ('mov r3, #0\n' + gui(22, 700, 0), bad),
    ('mov r3, #0\n' + gui(22, 1, 1), bad),
    ('mov r3, #1\n' + gui(22, 1, 0), bad),
    (game + close_panel + screen + close_panel, None),
    (game + close_panel + close_panel, bad),
    (screen + 'mov r3, #0\n' + gui(24, 479, 359) + close_panel, None),
    (screen + 'mov r3, #0\n' + gui(24, 480, 0), bad),
    (screen + 'mov r3, #0\n' + gui(24, 0, 360), bad),
    (screen + 'mov r3, #0\n' + gui(24, -1, 0), bad),
    (screen + 'mov r3, #1\n' + gui(24, 0, 0), bad),
    (game + 'mov r3, #0\n' + gui(23, 1, 0), bad),
    (game + 'mov r3, #0\n' + gui(23, 0, 1), bad),
    (game + 'mov r3, #1\n' + gui(23, 0, 0), bad),
]


def install(card, directory):
    with card.open('r+b') as image:
        start, size = struct.unpack_from('<II', image.read(512), 470)
        image.seek(start*512)
        volume = Volume(image.read(size*512))
        arm = 0
        for component in ('bin', 'arm'):
            arm = next(i for name, i, _ in volume.read_dir(volume.inode(arm)) if name == component)
        entries = volume.read_dir(volume.inode(arm))
        for i, (body, _) in enumerate(cases):
            name = 'gui' + chr(97+i)
            probe(directory, name, body)
            number = volume.store_file((directory/(name+'.cod')).read_bytes(), 0, 0)
            volume._wr(volume._inode_off(number)+52, 0x222)
            entries.append((name+'.cod', number, D_FILE))
        volume.write_dir(arm, entries, 0, 0)
        volume._wr(volume._inode_off(arm)+52, 0x222)
        image.seek(start*512)
        image.write(volume.data)


def check_probes(key, move, click, start, wait_for, row, boot):
    prompt = row(boot, 1).tobytes()
    line = 1
    expected = {}
    for message in (bad, buffer):
        frame = start('echo ' + message, lambda f: row(f, line+2).tobytes() == prompt, 30)
        expected[message] = row(frame, line+1, len(message)).tobytes()
        line += 2
    for i, (body, message) in enumerate(cases):
        # CheckForeground prints the F12 hint before opening a panel.
        # The console scrolls once its final 16-pixel row is reached.
        line = min(line + (3 if message else 2) + int(screen + close_panel in body), (boot.height - 8)//16 - 1)
        name = 'gui' + chr(97+i)
        # On the last line the old prompt remains visible while 'gui...'
        # is still being processed. Include the first letter past the caret.
        frame = start(name, lambda f: row(f, line, 8).tobytes() == row(boot, 1, 8).tobytes(), 30)
        if message:
            offset = len('exshell: ')*8
            actual = row(frame, line-1, 60).crop((offset, 0, offset+len(message)*8, 16))
            assert actual.tobytes() == expected[message], name
    print('RPi 1 GUI: panel sizes, palette, user buffers, tone bounds, resources and panel lifetime OK')


def main(build, qemu):
    with tempfile.TemporaryDirectory() as work:
        card = Path(work)/'sd.img'
        shutil.copyfile(build/'sd.img', card)
        install(card, Path(work))
        command = [str(qemu.resolve()), '-M', 'raspi1ap', '-kernel', str(build.resolve()/'kernel.qimg'),
                   '-display', 'none', '-device', 'usb-kbd', '-device', 'usb-mouse',
                   '-serial', 'none', '-monitor', 'none', '-drive',
                   'if=sd,format=raw,file='+str(card).replace(',', ',,'), '-qmp', 'stdio']
        with patch('test_rpi_graphics.check_graphics', check_probes):
            run(command, 'graphics', False)


if __name__ == '__main__':
    main(Path(sys.argv[1]), Path(sys.argv[2]))
