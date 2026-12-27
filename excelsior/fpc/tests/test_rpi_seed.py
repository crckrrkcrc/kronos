"""Check the XD1 resource installer against the files used by the guest."""
from pathlib import Path
import hashlib
import shutil
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tools'))
from rpi_resources import mkxd, resources


def entries(volume, number=0):
    return {name: inode for name, inode, _ in volume.read_dir(volume.inode(number))}


def check(installer, disk):
    original = disk.read_bytes()
    with tempfile.TemporaryDirectory() as work:
        source = Path(work) / 'source.dsk'
        source.write_bytes(original)
        helper = Path(work) / 'installer'
        shutil.copy(installer, helper)
        digest = hashlib.sha256(helper.read_bytes()).digest()
        result = subprocess.run([sys.executable, Path(__file__).with_name('test_rpi1.py'),
                                 'kernel.qimg', source, '--prepare-sd', helper,
                                 '--seed-resources', helper], stderr=subprocess.PIPE)
        assert result.returncode == 2 and b'--prepare-sd must differ' in result.stderr
        assert hashlib.sha256(helper.read_bytes()).digest() == digest
        subprocess.run([sys.executable, Path(__file__).resolve().with_name('test_rpi1.py'),
                        'kernel.qimg', source, '--prepare-sd', 'sd.img',
                        '--seed-resources', './installer'], cwd=work, check=True)
        seeded = Path(work) / 'seeded.dsk'
        subprocess.run([installer, source, seeded], check=True)
        assert source.read_bytes() == original
        volume = mkxd.Volume.load(seeded)
        root = entries(volume)
        assert root == {**entries(mkxd.Volume(original)), 'graph': root['graph']}
        graph = entries(volume, root['graph'])
        for name, data in resources().items():
            folder, _, filename = name.rpartition('/')
            files = entries(volume, graph[folder]) if folder else graph
            actual = volume.read_file(volume.inode(files[filename]))
            if filename == 'bcSpec.fnt':
                assert actual and actual != data, 'Missing font correction'
            else:
                assert actual == data, name

        # A partial installation must retain edited files and supply missing ones.
        user = mkxd.Volume.blank(4, 'user', 0)
        folder = user.alloc_inode()
        custom = user.store_file(b'edited model', 0, 0)
        ped = user.alloc_inode()
        edited = user.store_file(b'edited symbols', 0, 0)
        user.write_dir(ped, [('..', folder, mkxd.D_DIR), ('ped_c.bmf', edited, mkxd.D_FILE)], 0, 0)
        user.write_dir(folder, [('..', 0, mkxd.D_DIR), ('mbus.mdl', custom, mkxd.D_FILE),
                                ('ped', ped, mkxd.D_DIR)], 0, 0)
        user._extend_root([('graph', folder, mkxd.D_DIR)])
        user.save(source)
        before = source.read_bytes()
        custom_disk = Path(work) / 'custom.dsk'
        subprocess.run([installer, source, custom_disk], check=True)
        assert source.read_bytes() == before
        changed = mkxd.Volume.load(custom_disk)
        files = entries(changed, folder)
        assert changed.read_file(changed.inode(files['mbus.mdl'])) == b'edited model'
        assert 'FONT10.fnt' in files
        assert changed.read_file(changed.inode(entries(changed, ped)['ped_c.bmf'])) == b'edited symbols'
        assert 'PM.fnt' in entries(changed, files['fonts'])
        repeated = Path(work) / 'repeated.dsk'
        subprocess.run([installer, custom_disk, repeated], check=True)
        assert repeated.read_bytes() == custom_disk.read_bytes()

        mkxd.Volume.blank(1, 'small', 0).save(source)
        old = source.read_bytes()
        failed = Path(work) / 'failed.dsk'
        result = subprocess.run([installer, source, failed], stderr=subprocess.PIPE)
        assert result.returncode != 0 and not failed.exists() and source.read_bytes() == old
    print('RPi 1 resources: fonts, models, existing files, repeat and low space OK')


if __name__ == '__main__':
    check(Path(sys.argv[1]), Path(sys.argv[2]))
