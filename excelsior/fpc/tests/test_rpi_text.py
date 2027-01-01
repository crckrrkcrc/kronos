"""CLI regression cases for the ARM text and archive programs on a scratch XD."""
from pathlib import Path
import shutil
import struct
import sys
import tempfile
from unittest.mock import patch

import test_rpi1_gui
import test_rpi_pascal

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
import mkxd


COMMANDS = (
    'cd /text',
    'grep.pas -qr sample dest p=abc r=xyz > matches',
    'ptp.pas -qht +t note width=50 lines=10 > printed',
    'kar.pas -q binary plain > /log0',
    'pkr.pas -q compressed binary > /log1',
    'mkdir karout',
    'cd karout',
    'kar.pas -qdt ../plain.kar > /log2',
    'cd ..',
    'mkdir pkrout',
    'cd pkrout',
    'pkr.pas -q ../compressed > /log3',
    'cd ..',
    'pkr.pas -q other a.pkr > /log4',
    'mv a.pkr keep',
    'mv other.pkr a.pkr',
    'pkr.pas -q ./a.pkr > /log5',
)


def prepare(volume):
    import mkxd

    inputs = {
        'a.pkr': b'original',
        'sample': b'abc\x1eABC\x1e000\x1e',
        'note': b'first line\x1esecond line\x1e',
        'binary': bytes(range(256)) * 40 + b'hello',
    }
    directory = volume.alloc_inode()
    items = [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN)]
    items.extend((name, volume.store_file(data, 123, 123), mkxd.D_FILE)
                 for name, data in inputs.items())
    volume.write_dir(directory, items, 0, 0)
    root = volume.read_dir(volume.inode(0))
    volume.write_dir(0, root + [('text', directory, mkxd.D_DIR)], 0, 0)
    return inputs


def verify(volume, inputs):
    def contents(inode):
        return {name: volume.inode(index) for name, index, _ in volume.read_dir(inode)}

    entries = contents(contents(volume.inode(0))['text'])
    for name, data in inputs.items():
        if name != 'a.pkr':
            assert volume.read_file(entries[name]) == data, name
    assert volume.read_file(entries['keep']) == inputs['a.pkr']
    assert len(volume.read_file(entries['a.pkr'])) > len(inputs['a.pkr'])
    assert volume.read_file(entries['dest']) == b'xyz\x1eABC\x1e000\x1e'
    assert volume.read_file(entries['matches']) == b'sample'.ljust(32) + b'\nline    0: xyz\n'
    assert volume.read_file(entries['printed']) == (
        b'Printing "note"\n' + b' ' * 13 + b'first line\r\n'
        + b' ' * 13 + b'second line' + b'\r\n' * 12
    )
    for folder in ('karout', 'pkrout'):
        assert volume.read_file(contents(entries[folder])['binary']) == inputs['binary'], folder


def main(kernel, image, emulator):
    with tempfile.TemporaryDirectory() as tmp:
        card = Path(tmp)/'sd.img'
        shutil.copyfile(image, card)
        with card.open('r+b') as out:
            start, sectors = struct.unpack_from('<II', out.read(512), 470)
            out.seek(start*512)
            volume = mkxd.Volume(out.read(sectors*512))
            files = prepare(volume)
            out.seek(start*512)
            out.write(volume.data)
        cmd = [str(emulator), '-M', 'raspi1ap', '-kernel', str(kernel), '-display', 'none',
               '-device', 'usb-kbd', '-device', 'usb-mouse', '-serial', 'none', '-monitor', 'none',
               '-drive', 'if=sd,format=raw,file='+str(card), '-qmp', 'stdio']
        with patch.object(test_rpi_pascal, 'COMMANDS', COMMANDS):
            test_rpi1_gui.run(cmd, 'pascal', False)
        with card.open('rb') as src:
            src.seek(start*512)
            verify(mkxd.Volume(src.read(sectors*512)), files)
    print('RPi grep, ptp, kar and pkr round trips OK')


if __name__ == '__main__':
    main(*(Path(p).resolve() for p in sys.argv[1:]))
