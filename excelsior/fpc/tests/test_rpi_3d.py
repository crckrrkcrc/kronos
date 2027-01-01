"""Native ARM regression scenarios for the 3D tools, PWB, P4.1 and PM demos."""
from hashlib import sha256
import shutil
import struct
import sys
import tempfile
import time
from pathlib import Path
from unittest.mock import patch

import test_rpi1_gui
import test_rpi_more

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1]/'tools'))
import mkxd


def boot(code):
    image = bytearray(8192)
    struct.pack_into('<I', image, 4, 16)
    struct.pack_into('<6I', image, 64, 32, 64, 0, 0, 128, 256)
    struct.pack_into('<I', image, 128, 256)
    image[1024:1024+len(code)] = code
    struct.pack_into('<I', image, 4096, 41)
    return bytes(image)


def fixtures():
    pkg = ROOT.parent/'src/users/leo/pwb'
    data = {p.stem.upper()+'.pkg': p.read_bytes() for p in pkg.glob('*.pkg')}
    data.update({n+'.con': (pkg/(n+'.con')).read_bytes() for n in ('mem', 't')})
    data['pyramid.3db'] = (ROOT/'tools/pyramid.3db').read_bytes().replace(b'\r\n', b'\n').replace(b'\n', b'\x1e')
    data['INT.DISK'] = boot(bytes.fromhex('11 bb 0f 10 40 01 88 91 81'))
    data['block.img'] = boot(bytes.fromhex('94 b1 01 11 2c 01 04 92 b1 11 2c 01 e4 01 11 2c 01 04 93 b1 95 b1 81'))
    return data


def prepare(card, source):
    with card.open('r+b') as image:
        first, count = struct.unpack_from('<II', image.read(512), 470)
        image.seek(first*512)
        v = mkxd.Volume(image.read(count*512))
        directory = v.alloc_inode()
        entries = [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN)]
        entries.extend((name, v.store_file(b, 0, 0), mkxd.D_FILE) for name, b in source.items())
        v.write_dir(directory, entries, 0, 0)
        v.write_dir(0, v.read_dir(v.inode(0))+[('pwbtest', directory, mkxd.D_DIR)], 0, 0)
        image.seek(first*512)
        image.write(v.data)
    return directory


def files(card, folder):
    with card.open('rb') as image:
        first, count = struct.unpack_from('<II', image.read(512), 470)
        image.seek(first*512)
        v = mkxd.Volume(image.read(count*512))
    return {name: v.read_file(v.inode(i)) for name, i, k in v.read_dir(v.inode(folder)) if k & mkxd.D_FILE}


def command(profile, card, emulator):
    return [str(emulator.resolve()), '-M', 'raspi1ap', '-kernel', str(profile.resolve()/'kernel.qimg'),
            '-display', 'none', '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none',
            '-monitor', 'none', '-drive', 'if=sd,format=raw,file='+str(card).replace(',', ',,'), '-qmp', 'stdio']


def cli(cmd, commands):
    with patch.object(test_rpi_more, 'COMMANDS', ('cd /pwbtest', *commands)):
        test_rpi1_gui.run(cmd, 'more', False)


def graphics(key, move, click, start, wait_for, row, boot):
    def back():
        key('esc')
        wait_for(lambda frame: any(row(frame, n, 5).tobytes() == row(boot, 1, 5).tobytes()
                                   for n in range(1, 14)), 'return to shell', 20)
        time.sleep(1)

    black = (0, 0, 0)
    blue = (0, 0, 85)
    white = (255, 255, 255)
    for slot in (259, 458):
        start(f'gc11.{slot}.pas /pwbtest/pyramid', lambda frame:
              frame.getpixel((160, 120)) == white and frame.getpixel((164, 124)) == black, 22)
        for k in ('right', 'f', 'n', 's', 'u'):
            key(k)
        time.sleep(1)
        back()
    start('pwb.271.pas /pwbtest/t.pwb', lambda frame:
          frame.getpixel((164, 124)) == blue and frame.getpixel((164, 140)) == black)
    for k in ('t', 'right', 't', 'w'):
        key(k)
    time.sleep(1)
    back()
    start('dpm.830.pas', lambda frame: frame.getpixel((320, 240)) == blue)
    key('m')
    wait_for(lambda frame: frame.getpixel((320, 240)) != blue, 'popup menu')
    key('esc')
    back()
    before = start('dwnd.831.pas', lambda frame:
                   frame.getpixel((164, 124)) != white and frame.getpixel((160, 124)) == white)
    key('n')
    wait_for(lambda frame: frame.crop((220, 160, 600, 420)).tobytes() !=
             before.crop((220, 160, 600, 420)).tobytes(), 'create window')
    back()


def main(profile, emulator):
    with tempfile.TemporaryDirectory() as work:
        card = Path(work)/'sd.img'
        shutil.copyfile(profile/'sd.img', card)
        initial = fixtures()
        folder = prepare(card, initial)
        cmd = command(profile, card, emulator)
        cli(cmd, ['chn.793.pas t -cy > trace', 'chn.793.pas mem -cy > memtrace',
                  'd31g.828.pas pyramid +v > stats', 'int.841.pas > bootlog',
                  'int.841.pas block.img > readonly'])
        first = files(card, folder)
        assert b'A\nKronos P4.1 stopped after 6 instructions' in first['bootlog']
        assert first['INT.DISK'] == initial['INT.DISK']
        assert first['block.img'] == initial['block.img']
        assert b'Kronos P4.1 stopped' in first['readonly']
        # Hashes of the complete hosted compiler outputs.
        for name, digest in (
                ('t.pwb', 'dce0dc542cdae14ded0484ef4644aecbdfb4e89bb9b069d4e4c98f49f5994d6c'),
                ('mem.pwb', '5b179aee2f01ed08584b84a937ec05970cb3cc7f5193201d955d72952dbde7e9'),
                ('pyramid.objg1', '182062f44051f739d9a3977f41bb575667270ef7bf1c7d7cf1cd20999fdc3942')):
            assert sha256(first[name]).hexdigest() == digest, name
        cli(cmd, ['d31g.829.pas pyramid +v > second', 'int.841.pas block.img -w > written'])
        second = files(card, folder)
        assert second['stats'] == first['stats']
        assert second['pyramid.objg1'] == first['pyramid.objg1']
        updated = bytearray(initial['block.img'])
        struct.pack_into('<I', updated, 4096, 42)
        assert second['block.img'] == updated
        with patch('test_rpi_graphics.check_graphics', graphics):
            test_rpi1_gui.run(cmd, 'graphics', False)
        result = files(card, folder)
        # Centred pointer and one right arrow at 25 units per pixel.
        track = struct.pack('<4HI', 32768+5700-8, 32768+3925-8,
                            32768+6325+8, 32768+3925+8, (8 << 20) | (1 << 12) | 2)
        assert track in result['t.pwb'] and len(result['t.pwb']) == len(first['t.pwb']) + 12
        assert result['mem.pwb'] == first['mem.pwb']
        picture = result['pyramid.pic']
        assert len(picture) > 360*12 and len(picture) % 4 == 0
        assert struct.unpack_from('<II', picture) == (0xffffffff, 0x40000000)
    print('RPi 1 3D conversion, viewer, PWB routing, PM controls and P4.1 disk I/O OK')


if __name__ == '__main__':
    main(Path(sys.argv[1]), Path(sys.argv[2]))
