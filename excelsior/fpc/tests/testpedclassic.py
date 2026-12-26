"""Run each archived PED through its menus and verify the new model independently."""
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import subprocess
import sys
import struct

from testped import inspect, mkxd


def pcb_body(data):
    """Canonicalize the pointer IDs that pedModel writes for types and nets."""
    words = list(struct.unpack(f'<{len(data)//4}i', data))
    types, nets = {}, {}
    assert words[0]==334 and words[8]==145
    i = 10
    for index in range(words[9]):
        assert words[i]==words[i+10]*5+10
        types[words[i+5]] = words[i+5] = index
        pins = words[i+10]
        i += 11
        for _ in range(pins):
            i += 4+words[i+3]*3
    assert words[i]==789
    count = words[i+1]
    i += 2
    for index in range(count):
        nets[words[i+5]] = words[i+5] = index
        i += 9+words[i+8]*3
    assert words[i]==666
    count = words[i+1]
    i += 2
    for _ in range(count):
        assert words[i]==words[i+9]*3+9
        words[i+5] = types[words[i+5]]
        pins = words[i+9]
        i += 10
        for _ in range(pins):
            words[i] = nets[words[i]]
            i += 1
    assert i==len(words)
    return words[5:]


def check(directory):
    source = directory/'ped.dsk'
    original = source.read_bytes()
    expected = inspect(source)
    checked = set()
    with TemporaryDirectory() as tmp:
        for version in (726, 727, 728):
            app = f'ped.{version}.pas'
            result = Path(tmp)/app
            command = [directory/'exgraph', source, app, '--smoke', result]
            env = dict(os.environ, SDL_VIDEODRIVER='dummy')
            subprocess.run(command, env=env, check=True, timeout=25)
            assert inspect(result) == expected
            assert inspect(result, 'mbus2.mdl') == expected
            assert source.read_bytes() == original
            saved = result.read_bytes()
            again = subprocess.run(command, env=env, capture_output=True, timeout=10)
            assert again.returncode and b'output already exists' in again.stderr
            assert result.read_bytes() == saved
            blank = Path(tmp)/(app+'.new')
            subprocess.run([command[0], source, app, '--smoke-new', blank],
                           env=env, check=True, timeout=25)
            disk = mkxd.Volume.load(blank)
            inode = next(i for n,i,_ in disk.read_dir(disk.inode(0)) if n=='demo2.mdl')
            data = disk.read_file(disk.inode(inode))
            version_id, count, root = struct.unpack_from('<3i',data)
            assert (version_id,count)==(22,1) and data[4*root]==4
            assert struct.unpack_from('<2i',data,4*(root+5))==(4800,9600)
            assert data[4*(root+11):].startswith(b'demo2\0')
            checked.add(app)

        # The terminal editions use v to enter SDL and e to leave it.
        # Write a named copy, reopen it, then overwrite it with the e command.
        for version in (731, 734, 738, 742, 746):
            app = f'ped.{version}.pas'
            board = 'mbus.mdl' if version in (731,734) else 'tt.pcb'
            name = 'copy.pcb' if version==738 else 'copy'
            image = source
            for step in range(2):
                result = Path(tmp)/(app+str(step))
                cmd = [directory/'exgraph', image, app, '--smoke', result, board if step==0 else name]
                keys = b'v\nw copy\ny\nc\ny\n' if step==0 else b'v\ne\n'
                subprocess.run(cmd, input=keys, env=env, check=True, timeout=15)
                if board=='mbus.mdl':
                    assert inspect(result,name)==expected
                else:
                    disk = mkxd.Volume.load(result)
                    files = {n:disk.read_file(disk.inode(i)) for n,i,_ in disk.read_dir(disk.inode(0))}
                    assert files[name][:4]==struct.pack('<i',334)
                    assert files[name][4:9]==b'copy\0'
                    assert pcb_body(files[name])==pcb_body(files[board])
                image = result
            checked.add(app)
        assert source.read_bytes()==original
    return checked


if __name__ == '__main__':
    check(Path(sys.argv[1]).resolve())
