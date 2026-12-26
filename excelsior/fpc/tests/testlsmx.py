"""Compare generated ls with the same module compiled by mx on Kronos."""
from datetime import datetime
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
BIN = Path(sys.argv[1]).resolve()
DISK = ROOT.parent / 'xd/xd1.dsk'
sys.path.insert(0, str(ROOT.parents[1] / 'tools'))
import mkxd


def listing(*args, image=DISK, error=None):
    result = subprocess.run([BIN / 'exls', image, '--mx', *args], capture_output=True, timeout=10)
    if error:
        assert result.returncode == 1 and error in result.stderr, result
    else:
        assert result.returncode == 0 and not result.stderr, result
    return result.stdout


def stamp(date):
    return int((datetime.fromisoformat(date) - datetime(1986, 1, 1)).total_seconds())


def scratch(image):
    v = mkxd.Volume.blank(4, 'listing', 0)
    when = stamp('2000-02-29T23:59:59')
    folder = v.alloc_inode()
    v.write_dir(folder, [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN),
                         ('Пример.m', v.store_file(b'123', 0, when), mkxd.D_FILE),
                         ('item.d', v.store_file(b'4', when, 0), mkxd.D_FILE),
                         ('hidden.m', v.store_file(b'5', 0, 0), mkxd.D_FILE | mkxd.D_HIDDEN)], 0, 0)
    v._extend_root([('Папка', folder, mkxd.D_DIR),
                    ('root.m', v.store_file(b'root', 0, 0), mkxd.D_FILE)])
    v.save(image)
    assert listing('-nf', '//*.m', image=image) == '/root.m\n/Папка/Пример.m\n'.encode()
    assert listing('-nf', '/*/??????.[md]', image=image) == '/Папка/Пример.m\n'.encode()
    assert listing('-nfv', '/Папка/*', image=image) == '/Папка/hidden.m\n'.encode()
    assert listing('-nf', '/Папка/i[a-z]*', image=image) == '/Папка/item.d\n'.encode()
    assert listing('-n1', '/Папка/missing', image=image) == b''
    assert b'Feb 29 100  23:59.59' in listing('-nly', '/Папка/*.m', image=image)
    assert b'Jan  1 86   0:00.00' in listing('-nlcy', '/Папка/*.m', image=image)
    filtered = listing('-nly', '/Папка/', 'after=29/02/2000,23:59.59',
                       'before=2000#29#02', image=image)
    assert 'Пример.m'.encode() in filtered and b'item.d' not in filtered, filtered
    assert b'7 bytes in 2 files on 2 directories' in listing('-nly', '//*.m', image=image)


commands = (ROOT / 'tests/ls-mx.cmd').read_text().splitlines()
expected = (ROOT / 'tests/ls-mx.ref').read_bytes()
assert b''.join(listing(*cmd.split()) for cmd in commands) == expected
assert listing('-1', '/', '/sys/os/') == (ROOT / 'tests/ls.ref').read_bytes()
assert listing('-n', '/sys/os/osF*') == (
    b'/sys/os/\n        osFiles.m        osFiles.d        osFileSystem.m   osFileSystem.d   \n')
assert b'usage:' in listing('-h')
assert b'illegal time' in listing('after=29/02/2001', error=b'HALT(132)')
assert b'degenerated' in listing('after=02/01/92', 'before=01/01/92', error=b'HALT(132)')
listing('/no-such-dir/*', error=b'no such entry')
listing('/sys/os/[', error=b'bad parameter')
with TemporaryDirectory(dir=BIN) as tmp:
    scratch(Path(tmp) / 'scratch')
print(f'Generated ls: {len(commands)} guest cases, recursion, patterns, KOI8-R, dates and errors OK')
