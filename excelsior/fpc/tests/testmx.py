"""Rebuild MX twice on a disposable XD and run the second compiler."""
from pathlib import Path
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
BIN = Path(sys.argv[1]).resolve()
XD = ROOT.parent / 'xd/xd1.dsk'
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd

MODULES = 'coolDefs coolSym coolSystem coolIO mxObj mxCmd mxGen mxScan mxSym mxPars'.split()
SOURCES = [name+'.d' for name in MODULES] + MODULES + ['mx']


def build(compiler):
    # Pin the previous generation. A partially rebuilt set of interfaces
    # has new timestamps and cannot be linked with the running compiler.
    command = 'mx.pas' if compiler=='/bin' and '--static' in sys.argv else compiler+'/mx.cod'
    return ''.join(f'{{BIN="{compiler} /bin /sys"}} {command} {name} '
                   'mxTEXT="/sys/cool /sys/util/mx" SYM=". /sym"\n' for name in SOURCES)


def contents(disk, directory, name):
    entries = disk.read_dir(disk.inode(directory))
    return next(node for entry, node, _ in entries if entry == name)


def normalized(disk, directory, name):
    node = contents(disk, directory, name+'.cod')
    data = bytearray(disk.read_file(disk.inode(node)))
    # Ignore only the two header dates and the date before each import name.
    words = struct.unpack_from('<16I', data)
    data[4:12] = bytes(8)
    pos = 4*(16 + words[3] + words[4] + 2*words[10])
    for _ in range(words[8]-1):
        data[pos:pos+4] = bytes(4)
        pos = (data.index(0, pos+4)+4) & ~3
    return data


with TemporaryDirectory(dir=BIN) as tmp:
    source, result = Path(tmp)/'seed', Path(tmp)/'result'
    mkxd.Volume.blank(8, 'bootstrap', 0).save(source)
    script = ('mount -rw /mnt xd2\ncd /mnt\n' + build('/bin') +
              'mkdir second\ncd second\n' + build('/mnt') +
              '{BIN="/mnt/second /bin /sys"} /mnt/second/mx.cod ls mxTEXT=/sys/util/major SYM=/sym\n'
              '/mnt/second/ls.cod -n1 /sys/os/osF*\n')
    p = subprocess.run([BIN/'exshell', XD, '--device', f'xd2={source}', '--save-device', result],
                       input=script.encode(), capture_output=True, timeout=90)
    assert p.returncode == 0 and not p.stderr and b'errors:' not in p.stdout, (p.stderr, p.stdout[-600:])
    assert p.stdout.endswith(b'/sys/os/\nosFiles.m\nosFiles.d\nosFileSystem.m\nosFileSystem.d\n')
    disk = mkxd.Volume.load(result)
    second = contents(disk, 0, 'second')
    for module in MODULES + ['mx']:
        assert normalized(disk, 0, module) == normalized(disk, second, module), module
    print('MX: two generations, 11 matching code files except dates, rebuilt ls runs OK')
