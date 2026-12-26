"""Exercise translated archival programs on isolated XD volumes."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT.parents[1]/'tools'))
import mkxd


def run(binary, disk, commands, *options, error=None):
    result = subprocess.run([binary,disk,*options], input=commands.encode(),
                            capture_output=True,timeout=20)
    assert result.returncode == int(error is not None), result
    if error:
        assert error in result.stderr, result
    else:
        assert not result.stderr, result
    return result.stdout


def check(binary):
    disk = ROOT.parent/'xd/xd1.dsk'
    original = (ROOT.parent/'src/users/eugene/myio/crc.m').read_text()
    expected = original.split('END crc.')[1].strip().splitlines()
    assert len(expected)==17
    table = run(binary,disk,'crc.pas\n')
    assert table.decode().splitlines()==expected, table
    equations = run(binary,disk,'xxx.pas\n').replace(b' ',b'').splitlines()
    assert equations == [
        b'P1=(-2x^2+2x)P1+(x^2)P11',
        b'P11=(-3x^4+10x^3-11x^2+4x)P1+(2x^4-6x^3+4x^2)P11+'
        b'(x^4-2x^3+x^2)P101+(-x^4+2x^3)P111',
        b'231allocations',
    ], equations
    assert b'parity <rom name>' in run(binary,disk,'parity.pas\n')
    run(binary,disk,'parity.pas rom b=64\n',error=b'0..63')
    run(binary,disk,'parity.pas notfound b=2\n',error=b'notfound')
    with TemporaryDirectory() as tmp:
        source, saved = Path(tmp)/'original', Path(tmp)/'result'
        volume = mkxd.Volume.blank(4,'test',0)
        data = bytes(8)+bytes([1])+bytes(7)+bytes([3])+bytes(7)+b'abc'
        volume._extend_root([('rom',volume.store_file(data,0,0),mkxd.D_FILE)])
        volume.save(source)
        run(binary,source,'parity.pas rom b=63\n','--save-as',saved)
        out = mkxd.Volume.load(saved)
        node = next(i for name,i,_ in out.read_dir(out.inode(0)) if name=='rom')
        output = out.read_file(out.inode(node))
        expected = bytearray(data)
        expected[7]=expected[23]=128
        assert output==expected, output
    print('Legacy CRC table, polynomial equations, parity, partial record and device errors OK')


if __name__=='__main__':
    check(Path(sys.argv[1]).resolve())
