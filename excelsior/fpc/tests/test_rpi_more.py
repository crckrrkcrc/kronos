"""CLI regression cases on the private /more directory of the -TestWrite image."""
import hashlib
import struct
from pathlib import Path

from testpedtools import gate_model

COMMANDS = (
    'cd /more',
    'abc_test.818.pas -s aback > listing',
    'abc_test.819.pas -si ab* > total',
    'tm.753.pas inv.mdl -v > inversions',
    'tm.763.pas and.mdl -v > gates',
    'tl.748.pas mbus.mdl -c > choice',
    'tm.753.pas mbus -p > cleared',
    'prom.447.pas seed > monitor',
    'abc_test.818.pas > editlog',
    'abc_test.819.pas -s testword > edited',
    'abc_test.819.pas -m extra > merged',
    'abc_test.818.pas -si * > mergedcount',
    'ex.pas gram',
    'ex.pas boundary',
    'ex.pas macroline',
    'ex.pas spaces',
)


def prepare(volume):
    import mkxd

    root = volume.read_dir(volume.inode(0))
    assert all(name != 'more' for name, _, _ in root)
    # dicFile stores word offsets, seven words per node and zero-terminated strings.
    words = struct.pack('<7I', 0, 0, 7, 2, 9, 2, 0) + b'aback\0\0\0reverse\0'
    board = Path(__file__).resolve().parents[2] / 'src/users/eugene'
    inputs = {
        'spaces': b' '*255 + b'\nm\n',
        'macroline': b'z\n',
        'boundary': b'z'*255 + b'\nm\n',
        'extra.abc': b''.join(struct.pack('<7I', 0, (i+1)*11 if i<497 else 0,
                                         i*11+7, 2, i*11+9, 2, 0)
                              + f'a{i:04}'.encode() + b'\0\0\0abcdef\0\0' for i in range(498)),
        'gram': b'z\nm\na\nm\nA\n',
        'vvv.abc': words,
        'seed': bytes(range(64)),
        'inv.mdl': gate_model('NOT'),
        'and.mdl': gate_model('AND'),
        'mbus.mdl': (board/'ped/mbus.mdl').read_bytes(),
        'ped.tools': (board/'cds/ped.tools').read_bytes(),
    }
    directory = volume.alloc_inode()
    items = [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN)]
    items.extend((name, volume.store_file(data, 0, 0), mkxd.D_FILE) for name, data in inputs.items())
    volume.write_dir(directory, items, 0, 0)
    volume.write_dir(0, root + [('more', directory, mkxd.D_DIR)], 0, 0)
    return inputs


def program_chip(key):
    # Select a 2716, test erasure, program a byte lane, compare and read it
    # back. The monitor consumes the first character without a Return.
    for name in ('shift-b', 'e', 'ret', 'p', 'ret', 'c', 'ret', 'r', 'ret',
                 'w', 'ret', 'c', 'o', 'p', 'y', 'ret', 'b', 'ret'):
        key(name)


def add_word(key):
    for name in ('testword', 'translation', '/q'):
        for char in name:
            key('slash' if char == '/' else char)
        key('ret')


def check(volume, inputs):
    import mkxd

    directory = next(i for name, i, _ in volume.read_dir(volume.inode(0)) if name == 'more')
    files = {name: volume.read_file(volume.inode(ino))
             for name, ino, kind in volume.read_dir(volume.inode(directory)) if kind & mkxd.D_FILE}
    for name, original in inputs.items():
        if name not in ('vvv.abc', 'gram', 'boundary', 'macroline', 'spaces'):
            assert files[name] == original, name
    assert files['spaces'] == b' a\nm\n'
    assert files['macroline'] == b'aza\n'
    assert files['boundary'] == b'z'*255 + b'\nam\n'
    assert len(files['vvv.abc']) == 24576
    assert b'498 words' in files['merged']
    assert files['mergedcount'] == b' 500 words\n'
    assert files['cleared'].startswith(b'   X1  1 - 0\n')
    assert files['cleared'].endswith(b'time 0 ms 0 ps\n')
    assert files['gram'] == b'za\nbm\nac\n\n\nm\nA\n'
    assert files['listing'] == b'aback      = reverse\n   1 words\n'
    assert files['edited'] == b'testword   = translation\n   1 words\n'
    assert files['total'] == b'   1 words\n'
    assert files['inversions'] == b'   U1  1 - 1\n   U1  2 - 0\ntime 0 ms 1 ps\n'
    assert files['gates'] == b'   U1  1 - 1\n   U1  2 - 0\n   U1  3 - 0\ntime 0 ms 1 ps\n'
    # Compare the complete cleared board with the hosted CDS output.
    assert hashlib.sha256(files['mbus']).hexdigest() == (
        '7ffe0a071f2d33e6471e54d1a57cbc5edd7bd9fb51e496c0ee39d80e4abfc391')
    assert 'выбором инструмента?'.encode() in files['choice']
    transcript = files['monitor']
    assert b'Erased' in transcript and b'Programmed 8 bytes' in transcript, transcript
    assert b'errors.' not in transcript, transcript
    assert files['copy'] == inputs['seed']
