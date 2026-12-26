"""Run the RPi archive commands on disposable XD files with the hosted loader."""
from pathlib import Path
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from hosted_ped import mkxd
from rpi_extra import EXTRA


def check(binary):
    registrations = (ROOT / 'platform/exrpiextra.pas').read_text()
    assert len(set(EXTRA.values())) == len(EXTRA)
    for path, name in EXTRA.items():
        assert (ROOT.parent / path).is_file()
        assert registrations.count("RegisterModule('" + name + "'") == 1, name
    with TemporaryDirectory() as work:
        source, result = Path(work)/'input', Path(work)/'output'
        raw = bytes(range(256))*128
        boot = bytes(reversed(range(256)))*2
        code = bytearray(80)
        struct.pack_into('<II', code, 12, 1, 3)
        struct.pack_into('<I', code, 36, 1)
        code[72:] = bytes([0x10,0x88,0x88,0x88,0x11,1,2,0xcb])
        obj = b'\xffDEMO\x00\xf1START\x00\x81\x24\x84\x10\x17\x88\xca\xfd'
        files = {'rt11':boot, 'rom':raw, 'too':raw+b'!', 'sample.cod':bytes(code),
                 'left.cod':bytes(64)+b'!', 'demo.o':obj,
                 'width.o':bytes.fromhex('24 8d bc 11 22 c1 33 c4 e3 fb 44 fc 55 88 ca fd'), 'broken.o':obj[:-3],
                 'bad.cod':bytes([255])*64, 'bad.o':b'\x24\x81\x12\xfd'}
        disk = mkxd.Volume.blank(4,'extra',0)
        disk._extend_root([(name,disk.store_file(data,0,0),mkxd.D_FILE)
                           for name,data in files.items()])
        disk.save(source)

        def run(name, arg, save='', failure=False):
            proc = subprocess.run([binary,source,name,save,arg],capture_output=True,timeout=30)
            if (proc.returncode != 0) != failure:
                raise AssertionError((name,arg,proc.returncode,proc.stdout[-200:],proc.stderr[:660]))
            return proc.stdout

        run('roms.pas','rom',result)
        saved = mkxd.Volume.load(result)
        entries = {name:i for name,i,t in saved.read_dir(saved.inode(0))}
        for bank in (0,1):
            for lane in range(8):
                out = saved.read_file(saved.inode(entries[f'{bank}{lane}.FIL']))
                assert len(out) == 12288 and out[:512] == boot
                assert not any(out[512:8192]) and not any(out[8193::2])
                assert out[8192::2] == raw[bank*16384+lane:(bank+1)*16384:8]
        run('roms.pas','too',failure=True)
        for command in ('vmstat.pas','vmstat2.pas'):
            output = run(command,'sample.*').split()
            assert output == [b'LIB',b'1',b'LID',b'1',b'ADD',b'2',b'NOP',b'1'], output
            run(command,'bad.cod',failure=True)
        output = run('vobj.pas','demo').split()
        for item in (b'FILE',b'PROG',b'DCODE',b'LIB',b'ADD',b'RTN'):
            assert item in output, output
        listing = run('vobj.pas','width').split()
        assert listing[-2:] == [b'ADD', b'RTN'], listing
        run('vobj.pas','broken',failure=True)
        run('vobj.pas','bad',failure=True)
    print('RPi utilities: ROM lanes, both instruction reports, object records and corrupt input OK')


if __name__ == '__main__':
    check(Path(sys.argv[1]).resolve())
