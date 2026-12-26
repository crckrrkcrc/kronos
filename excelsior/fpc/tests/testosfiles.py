"""Run the native filesystem against disposable images and verify the saved inode."""
from pathlib import Path
from tempfile import TemporaryDirectory
import sys
import subprocess

root = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(root.parents[1]/'tools'))
import mkxd

with TemporaryDirectory(dir=root/'build/osfiles') as tmp:
    seed = Path(tmp)/'seed.dsk'
    saved = Path(tmp)/'saved.dsk'
    mkxd.Volume.blank(4,'probe',0).save(seed)
    subprocess.run([sys.executable, mkxd.__file__, 'import', seed, root/'tests/guest'], check=True)
    wide = Path(tmp)/'wide.dsk'
    # At 64 MiB the last inode allocation word lies in a second map block.
    mkxd.Volume.blank(64,'wide',0).save(wide)
    original = seed.read_bytes()
    if '--audit' in sys.argv:
        subprocess.run([root/'build/osfiles/testosfiles',root.parent/'xd/xd1.dsk',seed,saved,wide,'--audit'],
                       stdin=subprocess.DEVNULL,check=True,timeout=30)
        assert seed.read_bytes() == original
        sys.exit(0)
    subprocess.run([root/'build/osfiles/testosfiles',root.parent/'xd/xd1.dsk',seed,saved,wide],
                   input=(root/'tests/files.ref').read_bytes(),check=True,timeout=30)
    assert seed.read_bytes() == original
    assert Path(str(saved)+'.cache').read_bytes() == Path(str(saved)+'.cache.rollback').read_bytes()
    assert Path(str(saved)+'.raw').read_bytes() == original[:510]+b'Kronos'+original[516:]
    v = mkxd.Volume.load(saved)
    children = {name:i for name,i,_ in v.read_dir(v.inode(0))}
    assert v.read_file(v.inode(children['probe'])) == bytes(4094)+b'Kronos'
    initial = mkxd.Volume.load(seed)
    free = [i for i in range(initial.b_no) if initial._get_bit(initial.bset_off,i)]
    inodes = [i for i in range(initial.i_no) if initial._get_bit(initial.iset_off,i)]
    assert children['probe'] == min(inodes, key=lambda i: (-(i//32), i%32))
    # The temporary file held free[0] until the cross-block write finished.
    assert list(v.inode(children['probe']).ref[:2]) == free[1:3]
    assert initial.blocks_free() - v.blocks_free() == 2
    assert initial.inodes_free() - v.inodes_free() == 1
    assert 'deleted' not in children
    for ext, label in [('.formatted', 'TEST'), ('.rawfs', 'RAW')]:
        formatted = mkxd.Volume.load(Path(str(saved)+ext))
        assert formatted.label == label and formatted.i_no == 1024
        assert formatted.inodes_free() == 1021
        assert formatted.data[:mkxd.BLOCK] == original[:mkxd.BLOCK]
        assert formatted.data[19*mkxd.BLOCK:] == original[19*mkxd.BLOCK:]
        assert [(name,i) for name,i,_ in formatted.read_dir(formatted.inode(0))] == [
            ('..',0), ('SYSTEM.BOOT',1), ('BAD.BLOCKS',2)]
    large = mkxd.Volume.load(Path(str(saved)+'.wide'))
    assert large.i_no == 16128 and large.inoL == 3
    number = next(i for name,i,_ in large.read_dir(large.inode(0)) if name=='widefile')
    assert large.iset_off + number//8 >= 2*mkxd.BLOCK
    assert not large._get_bit(large.iset_off,number)
    assert large.read_file(large.inode(number)) == b'X'
    print('Saved XD and second inode bitmap block verified with mkxd')
