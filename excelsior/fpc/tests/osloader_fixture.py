"""Compile the original loadref graph with MX on a disposable XD volume."""
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

root = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(root.parents[1]/'tools'))
import mkxd

out = root/'build/osloader'
modules = 'LoadCount.d LoadCount LoadA.d LoadA LoadB.d LoadB loadref'
with TemporaryDirectory(dir=out) as tmp:
    seed = Path(tmp)/'seed.dsk'
    image = Path(tmp)/'linked.dsk'
    mkxd.Volume.blank(4, 'loader', 0).save(seed)
    subprocess.run([sys.executable, mkxd.__file__, 'import', seed, root/'tests/guest'], check=True)
    script = ('mount -rw /mnt xd2\ncd /mnt\n'
              f'mx.cod {modules} SYM=". /sym"\n./loadref.cod\n')
    result = subprocess.run([sys.argv[1], root.parent/'xd/xd1.dsk', '--device',
                             f'xd2={seed}', '--save-device', image],
                            input=script.encode(), stdout=subprocess.PIPE, timeout=30, check=True)
    rows = b''.join(line[5:]+b'\n' for line in result.stdout.splitlines() if line.startswith(b'LOAD '))
    if rows != (root/'tests/loader.ref').read_bytes():
        raise RuntimeError(result.stdout[-600:])
    disk = mkxd.Volume.load(image)
    entries = {name: node for name,node,_ in disk.read_dir(disk.inode(0))}
    for name in modules.split():
        if name.endswith('.d'):
            continue
        path = name+'.cod'
        (out/path).write_bytes(disk.read_file(disk.inode(entries[path])))

# Give the Pascal resolver the same system libraries as the compiler.
disk = mkxd.Volume.load(root.parent/'xd/xd1.dsk')
for directory,node,_ in disk.read_dir(disk.inode(0)):
    if directory in ('bin', 'sys'):
        for name,entry,_ in disk.read_dir(disk.inode(node)):
            if name.endswith('.cod') and Path(name).name==name:
                (out/name).write_bytes(disk.read_file(disk.inode(entry)))
