"""Check a freshly generated bare GUI SD and native update on a private card."""

import hashlib
from pathlib import Path
import struct
import subprocess
import sys
import tempfile

from test_rpi1 import FAT_LBA, FAT_SECTORS, PARTITION_TABLE, SD_SIZE, SECTOR, XD_LBA

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parents[1]/'tools'))
import mkxd


def digest(path):
    with path.open('rb') as image:
        return hashlib.file_digest(image, 'sha256').digest()


def read_template(gui):
    with (gui/'sd.img').open('rb') as image:
        assert image.seek(0, 2) == SD_SIZE
        image.seek(0)
        mbr = image.read(SECTOR)
        assert mbr[510:] == b'\x55\xaa'
        assert struct.unpack_from('<B3xII', mbr, PARTITION_TABLE+4) == (6, FAT_LBA, FAT_SECTORS)
        assert struct.unpack_from('<B3xII', mbr, PARTITION_TABLE+20) == (0xda, XD_LBA, 63*2048)
        image.seek(FAT_LBA*SECTOR)
        boot = image.read(SECTOR)
        assert boot[510:] == mbr[510:] and boot[54:62] == b'FAT16   '
        assert struct.unpack_from('<HBHBHHBHHHII', boot, 11) == (
            SECTOR, 4, 4, 2, 512, 0, 0xf8, 128, 32, 8, FAT_LBA, FAT_SECTORS)
        image.seek((FAT_LBA+4)*SECTOR)
        for _ in range(2):
            assert image.read(128*SECTOR) == b'\xf8\xff\xff\xff' + bytes(128*SECTOR-4)
        assert image.read(512*32) == bytes(512*32)
        image.seek(XD_LBA*SECTOR)
        data = image.read()
        assert data == (gui/'xd1-arm.dsk').read_bytes()
        return mkxd.Volume(data)


def lookup(volume, *parts):
    node = volume.inode(0)
    for part in parts:
        number = next(index for name,index,_ in volume.read_dir(node) if name==part)
        node = volume.inode(number)
    return node


def check_update(gui, folder):
    update = ['powershell.exe', '-NoProfile', '-File', ROOT/'tools/run-rpi1.ps1',
              '-Bare', '-Profile', gui.name, '-CardFolder', folder,
              '-UpdateApps', '-UpdateOnly', '-Python', sys.executable]
    volume = read_template(gui)
    name, data = 'native-test', b'preserve this document\0'
    entries = volume.read_dir(volume.inode(0))
    assert name not in {n for n,_,_ in entries}
    entries.append((name, volume.store_file(data,0,0), mkxd.D_FILE))
    volume.write_dir(0, entries, 0, 0)
    arm_id = next(i for n,i,_ in volume.read_dir(lookup(volume, 'bin')) if n=='arm')
    arm = volume.inode(arm_id)
    packages = volume.read_dir(arm)
    assert 'exuserlib.cod' not in {n for n,_,_ in packages}
    # Keep retired files on old user cards. Native updates own only the
    # packages they install and must not overwrite arbitrary directory entries.
    legacy = b'old library marker'
    packages.append(('exuserlib.cod', volume.store_file(legacy, 0, 0), mkxd.D_FILE))
    volume.write_dir(arm_id, packages, arm.ctime, arm.wtime)
    # mkxd.write_dir creates a fresh inode. Restore the Pascal installer's
    # access mask so the simulated old directory is safe to update.
    struct.pack_into('<i', volume.data, volume._inode_off(arm_id)+13*4, arm.pro)
    pwd = lookup(volume, 'bin', 'arm', 'pwd.cod')
    original = (gui/'bin-arm/pwd.cod').read_bytes()
    assert volume.read_file(pwd) == original and len(original)>128
    start = volume.file_blocks(pwd)[0]*mkxd.BLOCK
    card = folder/'sd-partitions.img'
    with card.open('xb') as image, (gui/'sd.img').open('rb') as template:
        partitions = bytearray(template.read(XD_LBA*SECTOR))
        partitions[-1] = 0x5a
        image.write(partitions)
        # An unrelated file in /bin/arm must stop the real installer.
        volume.data[start] ^= 1
        image.write(volume.data)
    before = digest(card)
    failed = subprocess.run(update, capture_output=True)
    assert failed.returncode and b'Cannot replace /bin/arm/pwd.cod' in failed.stderr, failed
    assert digest(card)==before and list(folder.iterdir())==[card]

    # Keep the header, but simulate an older version of the installed command.
    with card.open('r+b') as image:
        image.seek(XD_LBA*SECTOR + start)
        image.write(original[:127] + bytes([original[127] ^ 1]))
    before = digest(card)
    subprocess.run(update, check=True)
    backup, = folder.glob('sd-partitions.img.*.bak')
    assert digest(backup)==before
    with card.open('rb') as image:
        assert image.read(len(partitions)) == partitions
        result = mkxd.Volume(image.read())
    assert result.read_file(lookup(result, 'bin', 'arm', 'pwd.cod')) == original
    assert result.read_file(lookup(result, name)) == data
    assert result.read_file(lookup(result, 'bin', 'arm', 'exuserlib.cod')) == legacy
    print('MBR, FAT16 copies, XD1, native update, backup and installer rollback OK')


if __name__ == '__main__':
    with tempfile.TemporaryDirectory() as work:
        check_update(Path(sys.argv[1]), Path(work))