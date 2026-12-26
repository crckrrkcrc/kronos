"""Run the guest probe on disposable disks using the native terminal of Kronos3vm."""
import os
from pathlib import Path
import pty
import re
import select
import shutil
import subprocess
import sys
import tempfile
import time

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / 'build'
MKXD = ROOT.parents[1] / 'tools/mkxd.py'


def compare_compiler(work, shell):
    # Build the same source from the untouched input volume, using XD1's mx.
    sys.path.insert(0, str(MKXD.parent))
    import mkxd

    def listing(image):
        disk = mkxd.Volume.load(work / image)
        node = next(n for name, n, _ in disk.read_dir(disk.inode(0)) if name == 'ls.cod')
        return disk.read_file(disk.inode(node))

    subprocess.run([shell, 'xd1.dsk', '--device', 'xd2=seed.dsk', '--save-device', 'compiled.dsk'],
                   cwd=work, check=True, timeout=30,
                   input=b'mount -rw /mnt xd2\ncd /mnt\nmx.cod ls SYM=/sym\n')
    actual, expected = listing('compiled.dsk'), listing('xd2.dsk')
    # Header words 1 and 2 contain the interface and implementation timestamps.
    if len(actual) < 64 or actual[:4]+actual[12:] != expected[:4]+expected[12:]:
        raise RuntimeError('mx.cod produced different ls.cod outside timestamps')
    print(f'mx.cod: {len(actual)} bytes of ls.cod match VM except timestamps')


def run(work, shell, area_only=False, fs_only=False, audit_only=False, edges=False, loader=False, services=False, execute=False, console=False, text=False, graphics=False):
    for name in ('xd0.dsk', 'xd1.dsk'):
        shutil.copyfile(ROOT.parent / 'xd' / name, work / name)
    inputs = work / 'inputs'
    shutil.copytree(ROOT / 'tests/guest', inputs,
                    ignore=None if (area_only or fs_only) else shutil.ignore_patterns('arearef.m','kernelref.m','fsref.m','blockref.m'))
    if graphics:
        shutil.copyfile(ROOT / "tests/pmedge.m", inputs / "pmedge.m")
        shutil.copyfile(ROOT / "tests/drawedge.m", inputs / "drawedge.m")
        shutil.copyfile(ROOT / "tests/windowedge.m", inputs / "windowedge.m")
        for font in ("bcpm", "bcdesk1", "bcdesk2", "bcspec"):
            shutil.copyfile(ROOT.parent / f"src/users/bCad/{font}.fnt", inputs / f"{font}.fnt")
        shutil.copyfile(ROOT.parent / "src/sys/graph/pm.fnt", inputs / "pm.fnt")
        shutil.copyfile(ROOT / "tests/graphedge.m", inputs / "graphedge.m")
    if text:
        shutil.copyfile(ROOT / "tests/textedge.m", inputs / "textedge.m")
    if console:
        shutil.copyfile(ROOT / "tests/ioedge.m", inputs / "ioedge.m")
    if execute:
        shutil.copyfile(ROOT / "tests/execedge.m", inputs / "execedge.m")
    if services:
        shutil.copyfile(ROOT / "tests/serviceedge.m", inputs / "serviceedge.m")
    if loader:
        shutil.copyfile(ROOT / "tests/loadedge.m", inputs / "loadedge.m")
    if edges:
        shutil.copyfile(ROOT / 'tests/fsedge.m', inputs / 'fsedge.m')
    if audit_only:
        shutil.copyfile(ROOT / 'tests/auditref.m', inputs / 'auditref.m')
    if fs_only:
        probe = inputs / 'fsref.m'
        probe.write_text(probe.read_text().replace('CONST formatTest=FALSE;', 'CONST formatTest=TRUE;'))
    for module in ('ls.m', 'shell.m', 'login.m'):
        shutil.copyfile(ROOT.parent / 'src/sys/util/major' / module, inputs / module)
    (inputs / 'marker').write_bytes(b'EXCELSIOR-XD-ROUNDTRIP')
    (inputs / 'large').write_bytes(bytes(range(256)) * 161)
    for args in (['create', 'seed.dsk', '--size-mb', '4'],
                 ['import', 'seed.dsk', inputs]):
        subprocess.run(['python3', MKXD, *args], cwd=work, check=True)

    subprocess.run([shell, 'seed.dsk', '--save-as', 'xd2.dsk'], cwd=work,
                   input=b"""mkdir tmpdir
mkdir moved
echo discarded >tmpdir/copy
cat <marker >tmpdir/copy
cat marker >>tmpdir/copy
cp large tmpdir
cat large >>tmpdir/large
mv tmpdir/copy tmpdir/probe
mv tmpdir moved
rm marker
rm large
""", check=True)
    usage = subprocess.check_output([shell, 'xd1.dsk', '--device', 'xd2=xd2.dsk'], cwd=work,
                                    input=b'mount /usr1 xd2\ndu /usr1\n', timeout=30)
    usage = usage.splitlines()[-1]
    master, slave = pty.openpty()
    with (BUILD / 'vm.log').open('wb') as log:
        disks = ['xd0.dsk', 'xd1.dsk', 'xd2.dsk']
        if fs_only or edges or services:
            shutil.copyfile(work / 'seed.dsk', work / 'xd3.dsk')
            disks.append('xd3.dsk')
        vm = subprocess.Popen([BUILD / 'vm/kronos_vm', *disks],
                              stdin=slave, stdout=slave, stderr=log, cwd=work)
        os.close(slave)

        def expect(prompt):
            data = bytearray()
            end = time.monotonic() + 15
            while not re.search(prompt, data, re.S):
                if time.monotonic() > end or vm.poll() is not None:
                    raise RuntimeError(f'waiting for {prompt!r}: {data[-500:]}')
                if select.select([master], [], [], 0.25)[0]:
                    chunk = os.read(master, 4096)
                    log.write(chunk)
                    data.extend(chunk)
            return data

        try:
            expect(b'username:')
            if area_only or fs_only or audit_only or edges or loader or services or execute or console or text or graphics:
                if graphics:
                    probes = ('mx pmedge', 'pmedge', 'mx drawedge', 'drawedge', 'mx windowedge', 'windowedge', 'mx graphedge', 'graphedge')
                elif text:
                    probes = ('mx textedge', 'textedge')
                elif console:
                    probes = ('mx ioedge', 'ioedge')
                elif execute:
                    probes = ('mx execedge', 'execedge')
                elif services:
                    probes = ('mx serviceedge', 'serviceedge')
                elif loader:
                    probes = ('mx loadedge', 'loadedge')
                elif edges:
                    probes = ('mx fsedge', 'fsedge')
                elif audit_only:
                    probes = ('mx auditref', 'auditref')
                elif fs_only:
                    probes = ('mx blockref', 'blockref', 'mx fsref', 'fsref')
                else:
                    probes = ('mx kernelref', 'kernelref', 'mx arearef', 'arearef')
                for cmd in ('sys', 'cd /usr1', *probes):
                    for ch in (cmd + '\n').encode():
                        time.sleep(0.06)
                        os.write(master, bytes([ch]))
                    data = expect(re.escape(cmd.encode()) + rb'.*? ! ')
                    if cmd == 'blockref':
                        samples = re.findall(rb'BREF (\d+ \d+ \d+ -?\d+)', data)
                        if len(samples) != 12 or b'BREF done' not in data:
                            raise RuntimeError('Incomplete block trace, inspect build/vm.log')
                        hole = re.findall(rb'HOLE (\d+ \d+)', data)
                        if len(hole)!=1:
                            raise RuntimeError('Missing sparse read result')
                        samples.extend(hole)
                        (BUILD / 'blocks.vm').write_bytes(b'\n'.join(samples) + b'\n')
                    if cmd == 'drawedge':
                        samples = re.findall(rb'DREF (\w+ -?\d+)', data)
                        if len(samples) != 114 or b'DREF done' not in data:
                            raise RuntimeError('Drawing probe failed, inspect build/vm.log')
                        (BUILD / 'drawedge.vm').write_bytes(b'\n'.join(samples) + b'\ndone\n')
                    if cmd == 'pmedge' and b'Desktop OK' not in data:
                        raise RuntimeError('Desktop assertions failed, inspect build/vm.log')
                    if cmd == 'windowedge' and b'Windows OK' not in data:
                        raise RuntimeError('Window assertions failed, inspect build/vm.log')
                    if cmd == 'graphedge':
                        samples = re.findall(rb'GREF (\w+ -?\d+)', data)
                        if len(samples) != 126 or b'GREF done' not in data:
                            raise RuntimeError('Incomplete graphics trace, inspect build/vm.log')
                        return b'\n'.join(samples) + b'\ndone\n'
                    if cmd == 'textedge':
                        samples = re.findall(rb'TXREF (\w+ -?\d+)', data)
                        if len(samples) != 50 or b'TXREF done' not in data:
                            raise RuntimeError('Incomplete text trace, inspect build/vm.log')
                        return b'\n'.join(samples) + b'\ndone\n'
                    if cmd == 'ioedge':
                        samples = re.findall(rb'IOREF (\w+ -?\d+)', data)
                        if len(samples) != 30 or b'IOREF done' not in data:
                            raise RuntimeError('Incomplete console trace, inspect build/vm.log')
                        return b'\n'.join(samples) + b'\ndone\n'
                    if cmd == 'execedge':
                        samples = re.findall(rb'XREF (\w+ -?\d+)', data)
                        if len(samples) != 32 or b'XREF done' not in data:
                            raise RuntimeError('Incomplete Execute trace, inspect build/vm.log')
                        return b'\n'.join(samples) + b'\ndone\n'
                    if cmd == 'serviceedge':
                        samples = re.findall(rb'SVC (\w+ -?\d+)', data)
                        if len(samples) != 20 or b'SVC done' not in data:
                            raise RuntimeError('Incomplete services trace, inspect build/vm.log')
                        return b'\n'.join(samples) + b'\n'
                    if cmd == 'loadedge':
                        samples = re.findall(rb'LREF (\w+ -?\d+)', data)
                        if len(samples) != 32 or b'LREF done' not in data:
                            raise RuntimeError('Incomplete osLoader trace, inspect build/vm.log')
                        return b'\n'.join(samples) + b'\n'
                    if cmd == 'fsedge':
                        samples = re.findall(rb'EDGE (\w+ -?\d+)', data)
                        if len(samples) != 29 or b'EDGE done' not in data:
                            raise RuntimeError('Incomplete osFiles trace, inspect build/vm.log')
                        return b'\n'.join(samples) + b'\n'
                    if cmd == 'auditref':
                        samples = re.findall(rb'AUD (\w+ -?\d+)', data)
                        if len(samples) != 6 or b'AUD done' not in data:
                            raise RuntimeError('Incomplete audit trace, inspect build/vm.log')
                        return b'\n'.join(samples) + b'\n'
                    if cmd == 'kernelref':
                        samples = re.findall(rb'KREF (-?\d+)', data)
                        if len(samples) != 12 or b'KREF done' not in data:
                            raise RuntimeError('Incomplete kernel trace, inspect build/vm.log')
                        (BUILD / 'kernel.vm').write_bytes(b'\n'.join(samples) + b'\n')
                if fs_only:
                    formatted = re.findall(rb'NEWFS (TEST \d+ \d+)', data)
                    if len(formatted)!=1:
                        raise RuntimeError('Missing make_fs trace, inspect build/vm.log')
                    (BUILD / 'newfs.vm').write_bytes(formatted[0]+b'\n')
                    handles = re.findall(rb'HREF (-?\d+)', data)
                    if len(handles)!=6 or b'FREF done' not in data:
                        raise RuntimeError('Incomplete handle trace, inspect build/vm.log')
                    (BUILD / 'handles.vm').write_bytes(b'\n'.join(handles)+b'\n')
                    mounts = re.findall(rb'MREF (-?\d+)', data)
                    if len(mounts)!=9 or b'FREF done' not in data:
                        raise RuntimeError('Incomplete mount trace, inspect build/vm.log')
                    (BUILD / 'mounts.vm').write_bytes(b'\n'.join(mounts)+b'\n')
                    slots = re.findall(rb'DREF (\d+ \d+ \d+ \d+ \d+)', data)
                    links = re.findall(rb'LREF (\d+ \d+)', data)
                    if len(slots)!=3 or len(links)!=1:
                        raise RuntimeError('Incomplete directory trace, inspect build/vm.log')
                    (BUILD / 'dirs.vm').write_bytes(b'\n'.join(slots+links)+b'\n')
                    rows = re.findall(rb'FREF (-?\d+)', data)
                    if len(rows) != 33 or b'FREF done' not in data:
                        raise RuntimeError('Incomplete filesystem trace, inspect build/vm.log')
                    return b'\n'.join(rows) + b'\n'
                if b'AREA done' not in data:
                    raise RuntimeError('Guest did not finish area deletion, inspect build/vm.log')
                rows = re.findall(rb'AREA (\d+ \d+ \d+ -?\d+)', data)
                if len(rows) != 13:
                    raise RuntimeError('Incomplete area trace, inspect build/vm.log')
                return b'\n'.join(rows) + b'\n'
            directories = []
            session = bytearray()
            library = bytearray()
            lib_commands = ('SHX=one ; SHXY=two ; echo $SHX-$SHXY-$$', 'set SHX*', 'version')
            programs = bytearray()
            listings = bytearray()
            installed = bytearray()
            rebuilt = bytearray()
            ls_commands = ['./ls ' + line for line in (ROOT / 'tests/ls-mx.cmd').read_text().splitlines()]
            original = [cmd.replace('./ls ', '/bin/ls ') for cmd in ls_commands]
            # Force the freshly compiled module even if ls is already loaded.
            forced = [cmd.replace('./ls ', '{=ls /usr1/ls.cod} ls ') for cmd in ls_commands]
            for cmd in ('sys', 'fschk /dev/xd2', 'du /usr1', 'cat /usr1/moved/tmpdir/probe', 'ls -1 /', 'ls -1 /sys/os/',
                        'cd /sys/os', 'cd', 'cd ../pure', 'cd', 'cd /', 'cd',
                        'cd /usr1', 'cat -h', r'echo abc\ndef', 'mkdir one two', 'ls -1 /usr1/',
                        'mx login', 'mx shell', './shell -#', 'home /usr1', 'home', *lib_commands,
                        *original, 'mx ls', *ls_commands, *forced, 'mx argsref', 'argsref alpha -ab +x n=42 beta',
                        'mx bioref', 'bioref', 'mx userref', 'userref', 'mx fileref', 'fileref',
                        'mx LoadCount.d LoadCount LoadA.d LoadA LoadB.d LoadB loadref',
                        'loadref', 'mx schedref', 'schedref',
                        'mx ArrProbe.d ArrProbe arrref', 'arrref',
                        'mx FmtProbe.d FmtProbe fmtref', 'fmtref', 'mx sysref', 'sysref', 'mx rprobe', 'rprobe', 'mx asciiref', 'asciiref'):
                for ch in (cmd + '\n').encode():
                    time.sleep(0.06)
                    os.write(master, bytes([ch]))
                # The guest line editor scrolls long commands at column 80.
                prefix = cmd.encode()[:55]
                data = expect(re.escape(prefix) + rb'.*? ! ')
                if cmd in lib_commands:
                    out = data.partition(cmd.encode())[2].replace(b'\r', b'')
                    out = out.partition(b'\n')[2].partition(b'\x1b[50H')[0]
                    if cmd == lib_commands[0]:
                        out = out.removeprefix(b' ')  # guest ARGS separator
                    library.extend(out.rstrip(b'\n') + b'\n')
                if cmd == 'du /usr1':
                    if not usage.startswith(b'at "/usr1"') or usage not in data:
                        raise RuntimeError(f'du mismatch: {usage!r} and {data[-400:]!r}')
                    print('du: mounted XD matches VM')
                if cmd == 'fschk /dev/xd2':
                    report = data.partition(b'Checking index nodes')[2].partition(b'\x1b[50H')[0]
                    (BUILD / 'fschk.vm').write_bytes(report)
                    stages = re.findall(rb'[A-Za-z][^\r\n\x1b]*', report.replace(b'\x1b[K', b''))
                    if stages != [b'Checking file tree', b'Correct block map',
                                  b'Correct double usage of blocks', b'Correct inode map',
                                  b'Collect anonim files and subtrees', b'Correct links']:
                        raise RuntimeError(f'fschk reported inconsistencies: {report[-900:]}')
                if cmd in ('cat -h', r'echo abc\ndef'):
                    # Strip PTY CRs, command line, prompt and the shell's ARGS separator.
                    output = data.partition(prefix)[2].replace(b'\r', b'')
                    output = output.partition(b'\n')[2].partition(b'\x1b[50H')[0]
                    if cmd.startswith('echo '):
                        output = output.removeprefix(b' ')
                    programs.extend(output.rstrip(b'\n') + b'\n')
                if cmd == 'cat /usr1/moved/tmpdir/probe':
                    if b'EXCELSIOR-XD-ROUNDTRIP' * 2 not in data:
                        raise RuntimeError(f'Guest failed to read saved file: {data[-300:]}')
                    print('XD saved copy: guest fschk and cat OK')
                if cmd == 'cd':
                    row = re.search(rb'#current directory: [^\r\n]+', data)
                    if not row:
                        raise RuntimeError(f'cd probe failed: {data[-300:]}')
                    directories.append(row.group())
                if cmd in ('mx login', 'mx shell'):
                    if (b'"' + cmd.split()[1].encode() + b'.cod"') not in data:
                        raise RuntimeError(f'Cannot build {cmd}: {data[-500:]}')
                if cmd in ('./shell -#', 'home'):
                    line = data.partition(cmd.encode())[2].replace(b'\r', b'').partition(b'\n')[2]
                    session.extend(line.partition(b'\n')[0].removeprefix(b'\x0f') + b'\n')
                if cmd == 'mx ls' and b'"ls.cod"' not in data:
                    raise RuntimeError(f'Cannot build guest ls: {data[-500:]}')
                if cmd in ls_commands or cmd in original or cmd in forced:
                    output = data.partition(prefix)[2].replace(b'\r', b'')
                    body, marker, _ = output.partition(b'\x0f')[2].partition(b'\x1b[50H')
                    if not marker or not body.endswith(b'\n\n'):
                        raise RuntimeError(f'Bad guest ls output: {data[-500:]}')
                    target = installed if cmd in original else rebuilt if cmd in forced else listings
                    target.extend(body[:-1])
                    if cmd == forced[-1]:
                        (BUILD / 'ls-rebuilt.vm').write_bytes(rebuilt)
                    if cmd == original[-1]:
                        (BUILD / 'ls-cod.vm').write_bytes(installed)
                if cmd.startswith('ls -1 '):
                    path = cmd.split()[-1].encode()
                    listing = data.replace(b'\r', b'').partition(b'\x0f' + path + b'\n')[2]
                    rows, separator, _ = listing.partition(b'\n\n')
                    if not rows or not separator:
                        raise RuntimeError(f'Listing probe failed: {data[-400:]}')
                    if path == b'/usr1/':
                        for row in sorted(rows.splitlines()):
                            if row in (b'one/', b'two/'):
                                programs.extend(row + b'\n')
                        (BUILD / 'programs.vm').write_bytes(programs)
                        continue
                    with (BUILD / 'ls.vm').open('wb' if path == b'/' else 'ab') as out:
                        out.write(path + b'\n' + rows + b'\n')
                if cmd.startswith('argsref '):
                    rows = re.findall(rb'ARGS ([^\r\n]+)', data)
                    if len(rows) != 5:
                        raise RuntimeError(f'Argument probe failed: {data[-600:]}')
                    (BUILD / 'args.vm').write_bytes(b'\n'.join(rows) + b'\n')
                if cmd == 'bioref':
                    rows = re.findall(rb'BIO (-?\d+ -?\d+ -?\d+ -?\d+)', data)
                    if len(rows) != 11:
                        raise RuntimeError(f'BIO probe failed: {data[-600:]}')
                    (BUILD / 'bio.vm').write_bytes(b'\n'.join(rows) + b'\n')
                if cmd == 'userref':
                    rows = re.findall(rb'USER ([0-9 ]+)', data)
                    if len(rows) != 5:
                        raise RuntimeError(f'User probe failed: {data[-400:]}')
                    (BUILD / 'users.vm').write_bytes(b'\n'.join(rows) + b'\n')
                if cmd == 'fileref':
                    rows = re.findall(rb'FILE (-?\d+) (-?\d+) (\d+)', data)
                    if len(rows) != 7:
                        raise RuntimeError(f'File probe failed: {data[-400:]}')
                    (BUILD / 'files.vm').write_bytes(
                        b''.join(b' '.join(row) + b'\n' for row in rows))
                if cmd == 'loadref':
                    events = re.findall(rb'LOAD ([ABM] \d+)', data)
                    if len(events) != 3:
                        raise RuntimeError('Module probe failed, inspect build/vm.log')
                    (BUILD / 'loader.vm').write_bytes(b'\n'.join(events) + b'\n')
                if cmd == 'schedref':
                    events = re.findall(rb'RUN (-?\d+)', data)
                    if len(events) != 14:
                        raise RuntimeError(f'Got {len(events)} scheduler events, inspect build/vm.log')
                    (BUILD / 'scheduler.vm').write_bytes(b'\n'.join(events) + b'\n')
                if cmd == 'fmtref':
                    formats = re.findall(rb'FMT ([0-9A-F]*)!', data)
                    if len(formats) != 21:
                        raise RuntimeError(f'Got {len(formats)} format rows, inspect build/vm.log')
                    (BUILD / 'formats.vm').write_bytes(b'\n'.join(formats) + b'\n')
                if cmd == 'sysref':
                    samples = re.findall(rb'SYS (-?\d+ -?\d+ -?\d+)', data)
                    if len(samples) != 6:
                        raise RuntimeError(f'System probe failed: {data[-600:]}')
                    (BUILD / 'system.vm').write_bytes(b'\n'.join(samples)+b'\n')
                if cmd == 'rprobe':
                    samples = re.findall(rb'(?m)^(-?\d+ \d+)\r', data.replace(b'\x0f', b''))
                    if len(samples) != 11:
                        raise RuntimeError(f'Random probe failed: {data[-600:]}')
                    (BUILD / 'random.vm').write_bytes(b'\n'.join(samples)+b'\n')
                if cmd == 'arrref':
                    arrays = re.findall(rb'ARR (-?\d+) (-?\d+) (-?\d+)', data)
                    if len(arrays) != 8:
                        raise RuntimeError('Array probe failed, inspect build/vm.log')
                    (BUILD / 'arrays.vm').write_bytes(
                        b''.join(b' '.join(row) + b'\n' for row in arrays))
            (BUILD / 'shell-lib.vm').write_bytes(library)
            (BUILD / 'session.vm').write_bytes(session)
            (BUILD / 'ls-mx.vm').write_bytes(listings)
            (BUILD / 'shell.vm').write_bytes(b'\n'.join(directories) + b'\n')
            rows = re.findall(rb'REF (\d+) (\d+) (\d+) (\d+)', data)
            if [int(r[0]) for r in rows] != list(range(256)):
                raise RuntimeError(f'got {len(rows)} rows, inspect build/vm.log')
            for cmd in ('cd /', 'unmount /usr1'):
                for ch in (cmd + '\n').encode():
                    time.sleep(0.06)
                    os.write(master, bytes([ch]))
                data = expect(re.escape(cmd.encode()) + rb'.*? ! ')
            return b''.join(b' '.join(row) + b'\n' for row in rows)
        finally:
            vm.kill()
            vm.wait()
            os.close(master)


if __name__ == '__main__':
    with tempfile.TemporaryDirectory(dir=BUILD) as tmp:
        shell = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else BUILD / 'files/exshell'
        if '--graphics' in sys.argv[2:]:
            (BUILD / 'graphedge.vm').write_bytes(run(Path(tmp), shell, graphics=True))
            sys.exit(0)
        if '--text' in sys.argv[2:]:
            (BUILD / 'textedge.vm').write_bytes(run(Path(tmp), shell, text=True))
            sys.exit(0)
        if '--console' in sys.argv[2:]:
            (BUILD / 'ioedge.vm').write_bytes(run(Path(tmp), shell, console=True))
            sys.exit(0)
        if '--execute' in sys.argv[2:]:
            (BUILD / 'execedge.vm').write_bytes(run(Path(tmp), shell, execute=True))
            sys.exit(0)
        if '--services' in sys.argv[2:]:
            (BUILD / 'serviceedge.vm').write_bytes(run(Path(tmp), shell, services=True))
            sys.exit(0)
        if '--loadedge' in sys.argv[2:]:
            (BUILD / 'loadedge.vm').write_bytes(run(Path(tmp), shell, loader=True))
            sys.exit(0)
        if '--fsedge' in sys.argv[2:]:
            (BUILD / 'fsedge.vm').write_bytes(run(Path(tmp), shell, edges=True))
            sys.exit(0)
        if '--audit' in sys.argv[2:]:
            (BUILD / 'audit.vm').write_bytes(run(Path(tmp), shell, audit_only=True))
            sys.exit(0)
        if '--fs' in sys.argv[2:]:
            (BUILD / 'fs.vm').write_bytes(run(Path(tmp), shell, fs_only=True))
            sys.exit(0)
        if '--area' in sys.argv[2:]:
            (BUILD / 'area.vm').write_bytes(run(Path(tmp), shell, area_only=True))
            sys.exit(0)
        result = run(Path(tmp), shell)
        compare_compiler(Path(tmp), shell)
        run_shell = [shell, ROOT.parent / 'xd/xd1.dsk', '--device', f'xd2={tmp}/xd2.dsk']
        probe = b'mount /usr1 xd2\ncd /usr1\n./argsref.cod alpha -ab +x n=42 beta\n'
        output = subprocess.check_output(run_shell, input=probe, timeout=30)
        args = re.findall(rb'^ARGS (.*)$', output, re.M)
        if b'\n'.join(args) + b'\n' != (BUILD / 'args.vm').read_bytes():
            raise RuntimeError(f'argsref.cod mismatch: {output!r}')
        print('argsref.cod: guest comparison OK')
        probe = b'mount /usr1 xd2\ncd /usr1\n./loadref.cod\n'
        output = subprocess.check_output(run_shell, input=probe, timeout=30)
        events = re.findall(rb'^LOAD (.*)$', output, re.M)
        if b'\n'.join(events) + b'\n' != (BUILD / 'loader.vm').read_bytes():
            raise RuntimeError(f'loadref.cod mismatch: {output!r}')
        print('loadref.cod: initialization order and shared globals OK')
        commands = (ROOT / 'tests/ls-mx.cmd').read_text().splitlines()
        for path, ref in [('/bin/ls.cod', 'ls-cod.vm'), ('/mnt/ls.cod', 'ls-rebuilt.vm')]:
            script = 'mount /mnt xd2\n' + ''.join(f'{path} {args}\n' for args in commands)
            output = subprocess.check_output(run_shell, input=script.encode(), timeout=30)
            actual = output.partition(b'\n')[2]
            (BUILD / (ref+'.fpc')).write_bytes(actual)
            if actual != (BUILD / ref).read_bytes():
                raise RuntimeError(f'bytecode mismatch for {path}, inspect {ref}.fpc')
            print(f'{path}: {len(commands)} guest comparisons OK')
    (BUILD / 'ascii.vm').write_bytes(result)
