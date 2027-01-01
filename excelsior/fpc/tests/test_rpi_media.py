"""FAT, CP/M and RT-11 transfers on files inside a disposable SD card."""
from pathlib import Path
import shutil
import struct
import sys
import tempfile
from unittest.mock import patch

import test_rpi1_gui
import test_rpi_more

sys.path.insert(0,str(Path(__file__).resolve().parents[3] / 'tools'))
import mkxd


def fixtures():
    fat = bytearray(360*1024)
    fat[:11] = b'\xeb\x3c\x90MSDOS5.0'
    struct.pack_into('<HBHBHHBHHHI', fat, 11, 512, 2, 1, 2, 112, 720, 253, 2, 9, 2, 0)
    fat[510:518] = b'\x55\xaa\xfd\xff\xff\x04\xf0\xff'
    fat[518:520] = b'\xff\x0f'
    fat[1536:1544] = fat[512:520]
    fat[2560:2572] = b'HELLO   TXT '
    struct.pack_into('<HI', fat, 2586, 2, 1030)
    fat[6144:7168] = b'A'*1024
    fat[8192:8198] = b'Planet'
    cp = bytearray([0xe5])*(800*512)
    cp[:32] = bytes(32)
    cp[1:12] = b'HELLO   TXT'
    cp[15] = 10
    cp[16] = 2
    cp[4096:5120] = b'A'*1024
    cp[7168:8192] = b'B'*1024
    conflict = cp.copy()
    conflict[32:64] = cp[:32]
    conflict[33:44] = b'STORY      '
    return {'clash': bytes(conflict), 'fat': bytes(fat), 'input': b'B'*1030,
            'cp': bytes(cp), 'rt': bytes(800*512), 'story': b'X'*511+b'\x1eline two\x1e'+b'Z'*37,
            'record': bytes(range(256))*2}


COMMANDS = (
    'cd /media',
    'cpm.250.pas image=cp > extracted',
    'msdos.137.pas image=fat hello.txt copy > log',
    'msdos.137.pas image=fat -w hello.txt input > written',
    'msdos.137.pas image=fat -m docs > directory',
    'msdos.137.pas image=fat -c docs/new.txt input > add',
    'msdos.137.pas image=fat docs/new.txt back > read',
    'msdos.137.pas image=fat -d docs/new.txt > del',
    'msdos.137.pas image=fat -d docs > removed',
    'rtflx.253.pas image=rt ini/q',
    'rtflx.253.pas image=rt dir/f > initial',
    'rtflx.253.pas image=rt cpt/a/q story test.txt',
    'rtflx.253.pas image=rt cpf/a test.txt result',
    'rtflx.253.pas image=rt cpt/q record block.bin',
    'rtflx.253.pas image=rt dir/f > both',
    'rtflx.253.pas image=rt cpf block.bin check',
    'rtflx.253.pas image=rt del test.txt',
    'rtflx.253.pas image=rt dir/f > final',
    'cpm.250.pas image=clash > rejected',
)


def verify(results, original):
    assert results['HELLO.TXT'] == b'A'*1024+b'B'*256
    assert results['cp'] == original['cp']
    assert results['story'] == original['story']
    assert results['clash'] == original['clash']
    assert results['copy'] == b'A'*1024+b'Planet'
    assert results['back'] == original['input']
    assert results['fat'][6144:7168] == b'B'*1024
    assert results['fat'][8192:8198] == b'B'*6
    assert results['fat'][512:2560] == original['fat'][512:2560]
    assert struct.unpack_from('<5H',results['rt'],3072) == (2,0,1,0,10)
    assert b'790 Free blocks' in results['initial']
    data = original['story'].replace(b'\x1e',b'\r\n')+b'\x1a'
    assert results['rt'][5120:5120+len(data)] == data
    assert results['result'] == original['story']
    assert results['check'] == original['record']
    assert b'2 Files' in results['both'] and b'3 Blocks' in results['both']
    assert b'1 Files' in results['final'] and b'789 Free blocks' in results['final']


def exercise(kernel, card, emulator):
    files = fixtures()
    with card.open('r+b') as out:
        first,count = struct.unpack_from('<II',out.read(512),470)
        out.seek(first*512)
        volume = mkxd.Volume(out.read(count*512))
        directory = volume.alloc_inode()
        entries = [('..',0,mkxd.D_DIR | mkxd.D_HIDDEN)]
        entries.extend((name,volume.store_file(data,0,0),mkxd.D_FILE) for name,data in files.items())
        volume.write_dir(directory,entries,0,0)
        volume.write_dir(0,volume.read_dir(volume.inode(0))+[('media',directory,mkxd.D_DIR)],0,0)
        out.seek(first*512)
        out.write(volume.data)
    cmd = [str(emulator), '-M', 'raspi1ap', '-kernel', str(kernel), '-display', 'none',
           '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none', '-monitor', 'none',
           '-drive', 'if=sd,format=raw,file='+str(card), '-qmp', 'stdio']
    with patch.object(test_rpi_more,'COMMANDS',COMMANDS):
        test_rpi1_gui.run(cmd,'more',False)
    with card.open('rb') as src:
        src.seek(first*512)
        volume = mkxd.Volume(src.read(count*512))
    results = {name:volume.read_file(volume.inode(ino))
               for name,ino,kind in volume.read_dir(volume.inode(directory)) if kind & mkxd.D_FILE}
    verify(results,files)
    print('RPi exchange media OK')


if __name__ == '__main__':
    kernel, source, emulator = (Path(arg).resolve() for arg in sys.argv[1:])
    with tempfile.TemporaryDirectory() as tmp:
        card = Path(tmp)/'sd.img'
        shutil.copyfile(source,card)
        exercise(kernel,card,emulator)
