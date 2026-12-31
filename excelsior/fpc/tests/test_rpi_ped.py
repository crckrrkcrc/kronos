"""Board conversion and raster checks on a private writable image."""
import hashlib
from pathlib import Path
import struct


COMMANDS = (
    'cd /pedtest',
    'chain.767.pas tt.pcb -vt > original',
    'chain.660.pas mbus -vt > current',
    'cnv.833.pas mbus > conversion',
    'newcond.834.pas old > update',
    'new.661.pas dip18 > refresh',
    'bmp.774.pas mbus > raster',
    'bmp.774.pas mbus -p > print',
    'bmp.774.pas mbus -d > drawing',
    'bmp.774.pas mbus -p > assembly',
)


def old_model():
    # v21. Root, one net and a conductor with a hole.
    words = [21,3,9,24,39,1,1,0,0]
    words += [4,1,5,0,7]+[0]*6+list(struct.unpack('<4i',b'old'.ljust(16,b'\0')))
    words += [256,0,8,-1,2,-1]+[0]*5+list(struct.unpack('<4i',b'net'.ljust(16,b'\0')))
    words += [517,3,10,20,5,0,0,0,30,40,7]
    return struct.pack(f'<{len(words)}i',*words)


def prepare(volume):
    import mkxd

    source = Path(__file__).resolve().parents[2] / 'src'
    user = source / 'users/eugene'
    inputs = {
        'mbus.mdl': (user/'ped/mbus.mdl').read_bytes(),
        'dip18.mdl': (user/'ped-exciv/dip18.mdl').read_bytes(),
        'tt.pcb': (user/'ped.1/tt.pcb').read_bytes(),
        'old.mdl': old_model(),
        'FONT.fnt': (source/'fnt/font.fnt').read_bytes(),
    }
    directory = volume.alloc_inode()
    items = [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN)]
    items.extend((name, volume.store_file(data, 0, 0), mkxd.D_FILE) for name, data in inputs.items())
    volume.write_dir(directory, items, 0, 0)
    root = volume.read_dir(volume.inode(0))
    assert all(name != 'pedtest' for name, _, _ in root)
    volume.write_dir(0, root + [('pedtest', directory, mkxd.D_DIR)], 0, 0)
    return inputs


def check(volume, inputs):
    import mkxd

    directory = next(i for name, i, _ in volume.read_dir(volume.inode(0)) if name == 'pedtest')
    files = {name: volume.read_file(volume.inode(ino))
             for name, ino, kind in volume.read_dir(volume.inode(directory)) if kind & mkxd.D_FILE}
    assert files['mbus.mdl'] == inputs['mbus.mdl']
    assert files['tt.pcb'] == inputs['tt.pcb']
    assert b'int7' in files['mbus.pcb'] and b'init' in files['mbus.pcb']
    assert files['update'] == b''
    assert files['refresh'] == b''
    assert files['old.mdl'][:4] == struct.pack('<i', 22)
    assert files['dip18.mdl'][:4] == struct.pack('<i', 22)
    assert files['print'] == files['assembly'] == b'mbus.pbm\n'
    assert b'Wsz 87840' in files['raster']
    # Reference bytes from the archived CLI with the same project files.
    for name, digest in (
        ('original', '7bbdaa40d469cd8a1bc0d8b2306b3407c62a3030c673c76102abb3ac5a92d55b'),
        ('current', '465b9632e8170b01a5fc714db8898ce2af24b2449c839d13ba9d881caa2c94bd'),
        ('conversion', 'c4c87990f79a83f61369e6e82e03fe61ab82ccdcba27ddfb16565756051fb89b'),
        ('old.mdl', '01690a70260a6167d56a30faed42f08854944b462e1457e8ae2d3b83cf766e5c'),
        ('mbus.bmp', '07cfadbcf1d796f1ab3114729a2307b71a96e23a3da80487066ea1caf7f4198a'),
        ('mbus.pbm', '4047263e69f987df32ec23e80fbe7f03aa6d38064ce9fee4f018c1cce5482901'),
    ):
        actual = hashlib.sha256(files[name]).hexdigest()
        assert actual == digest, (name, len(files[name]), actual)
