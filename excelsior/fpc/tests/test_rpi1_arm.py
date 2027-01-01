"""Replace, isolate, reject and preempt applications on one Pi 1 kernel."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import shutil
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

from test_rpi1_bare import ROOT_PROMPT, check_memory, command, receive, serial

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parent.parent/'tools'))
sys.path.insert(0, str(ROOT/'tools'))
from mkxd import D_DIR, D_FILE, D_HIDDEN, Volume
from rpi_arm import ABI, AOT, CLI, HEADER, SHELL, SHELL_COMMANDS, checksum, package

REQUIRED_COMMANDS = ('ln', 'rm.mx', 'find', 'diff', 'ascii', 'txc', 'unpkr',
                     'mkfs', 'mknode', 'chmode', 'mou', 'dt', 'tmspo', 'patch', 'sethost', 'confignet',
                     *SHELL_COMMANDS)


def issue(vm, line, expected):
    vm.stdin.write(line+b'\r')
    output = receive(vm, ROOT_PROMPT)
    if not output.startswith(line+b'\n') or expected not in output[len(line)+1:-len(ROOT_PROMPT)]:
        raise AssertionError(f'Unexpected answer to {line!r}: {output[-512:]!r}')
    return output.splitlines()[1:-1]


def add_fixtures(volume):
    def child(parent, name):
        return next(i for n, i, _ in volume.read_dir(volume.inode(parent)) if n == name)

    directory = child(child(0, 'bin'), 'arm')
    program = child(directory, 'unsafe.cod')
    # Clear all write restrictions on this copy. Even su must refuse to
    # execute native code that every other user can overwrite.
    volume._wr(volume._inode_off(program)+52, 0)
    # A data fixture and an unrelated program inside the destination. The
    # latter must also survive a partial update by the privileged installer.
    entries = volume.read_dir(volume.inode(directory))
    data = volume.store_file(b'ABC', 0, 0)
    volume._wr(volume._inode_off(data)+52, 0x222)
    volume.write_dir(directory, entries + [('noend.cod', data, D_FILE)], 0, 0)
    volume._wr(volume._inode_off(directory)+52, 0x222)


def bin_entries(volume):
    directory = next(i for name, i, _ in volume.read_dir(volume.inode(0)) if name == 'bin')
    return {name: i for name, i, kind in volume.read_dir(volume.inode(directory)) if kind & D_FILE}


def add_home(volume):
    profile = volume.store_file(b'PROFILEVAR=ok\x1e', 0, 0)
    directory = volume.alloc_inode()
    root = volume.read_dir(volume.inode(0))
    assert not any(name == 'rpi-home' for name, _, _ in root)
    volume.write_dir(0, root + [('rpi-home', directory, D_DIR)], 0, 0)
    # Keep each XD1 component short while exceeding the ShortString byte limit.
    entries = [('profile.@', profile, D_FILE)]
    path = '/rpi-home'
    for i in range(9):
        name = f'каталог{i}-' + 'x'*16
        child = volume.alloc_inode()
        volume.write_dir(directory, entries + [(name, child, D_DIR)], 0, 0)
        entries = [('..', directory, D_DIR | D_HIDDEN)]
        directory = child
        path += '/' + name
    # A regular hidden file exercises -a even when the filesystem skips '..'.
    hidden = volume.store_file(b'test', 0, 0)
    volume.write_dir(directory, entries + [('hidden', hidden, D_FILE | D_HIDDEN)], 0, 0)
    return path.encode()


def sealed(data):
    result = bytearray(data)
    struct.pack_into('<I', result, len(result)-4, 0)
    struct.pack_into('<I', result, len(result)-4, checksum(result))
    return result


def probe(folder, name, body, kind=CLI):
    # Keep these probes independent of the Pascal entry and of any compiler
    # prologue. All addresses are immediate, PC-relative or passed in r0.
    with TemporaryDirectory() as work:
        obj = Path(work)/'probe.o'
        binary = Path(work)/'probe.bin'
        subprocess.run(['arm-none-eabi-as', '-march=armv6', '-o', obj, '-'],
                       input='.text\n.arm\n' + body + '\nbx lr\n.ltorg\n', text=True, check=True)
        subprocess.run(['arm-none-eabi-objcopy', '-j', '.text', '-O', 'binary', obj, binary], check=True)
        code = binary.read_bytes()
    (folder/(name+'.cod')).write_bytes(package(name, kind, code, len(code), 0, []))


def install_tests(folder):
    pwd = (folder/'pwd.cod').read_bytes()
    aot = bytearray(pwd)
    struct.pack_into('<I', aot, len(aot)-HEADER.size+8, AOT)
    (folder/'hi.cod').write_bytes(sealed(aot))
    (folder/'unsafe.cod').write_bytes(pwd)
    damaged = bytearray(pwd)
    damaged[-1] ^= 1
    (folder/'broken.cod').write_bytes(damaged)
    for name, field, value in (('badabi',1,ABI+1), ('oldabi',1,ABI-1), ('badentry',5,1),
                               ('badsize',3,0xfffffffc)):
        invalid = bytearray(pwd)
        struct.pack_into('<I', invalid, len(invalid)-HEADER.size+field*4, value)
        (folder/(name+'.cod')).write_bytes(sealed(invalid))
    empty = bytearray(pwd)
    struct.pack_into('<I', empty, 7*4, 0)  # defCode.f_glo_size
    (folder/'noglobals.cod').write_bytes(sealed(empty))
    # WriteNumber and Write are services 4 and 3. Report the low five bits
    # of CPSR and the section holding TArmApi. Only an IRQ can preempt spin.
    report = """
        svc #4
        mov r1, #10
        push {r1, lr}
        mov r1, sp
        mov r2, #1
        svc #3
        pop {r1, lr}
    """
    probe(folder, 'usrmode', 'mrs r1, cpsr\nand r1, r1, #31\n'+report)
    probe(folder, 'spin', 'mov r1, r0, lsr #20\n'+report+'b .')
    # ClockMs (SVC 17) reads scheduler time. A tick inside a system call
    # must reach the scheduler even if the next IRQ also lands in the kernel.
    # Measure the largest unsigned delta between consecutive samples.
    probe(folder, 'timeprobe', """
        svc #17
        mov r4, r0
        ldr r5, =100000
        mov r6, #0
    1:  svc #17
        sub r7, r0, r4
        cmp r7, r6
        movhi r6, r7
        mov r4, r0
        subs r5, r5, #1
        bne 1b
        mov r1, r6
    """+report)
    probe(folder, 'peer', """
        ldr r1, [r0, #8]
        ldr r1, [r1]
        mov r2, #0
        mov r3, #10
    1:  ldrb r4, [r1], #1
        cmp r4, #0
        beq 2f
        sub r4, r4, #48
        mla r2, r3, r2, r4
        b 1b
    2:  mov r2, r2, lsl #20
        ldr r1, [r2]
    """)
    for name, instructions in (
        ('kernelread', 'mov r1, #0x10000\nldr r2, [r1]'),
        ('timerread', 'ldr r1, =0x20003004\nldr r2, [r1]'),
        ('textwrite', 'str r0, [pc, #-8]'),
        ('stackexec', 'ldr r1, =0xe12fff1e\npush {r1, lr}\nbx sp'),
        ('badsp', 'mov sp, #0\nsvc #8'),
        ('badsvc', 'svc #128'),
        ('noshell', 'mov r0, #4\nsvc #25'),
        ('fakeexit', 'svc #0'),
        ('unmapped', 'mov r1, #0x10000\nmov r2, #1\nsvc #3'),
        ('overrun', 'sub r1, sp, #4\nmov r2, #5\nsvc #3'),
        ('nostop', 'mov r1, #65\nstrb r1, [sp, #-1]\nsub r1, sp, #1\nmvn r2, #0\nsvc #3'),
        ('outptr', 'mov r2, pc\nmov r3, sp\nsvc #2'),
        ('noentry', 'mov r1, #0\nmov r3, r0\nsvc #7'),
        ('badpath', 'mov r1, #0\nmov r2, #0x10000\nsvc #11'),
        ('badread', 'sub r1, sp, #4\nmov r2, #5\nsvc #13'),
        ('badusage', 'mov r1, sp\nmov r2, pc\nmov r3, sp\nsvc #15'),
        ('badcopy', 'mov r1, #0\nmov r2, #0\nmov r3, #0x10000\nsvc #19'),
        # cmRunTemplate must reject a well-formed request without a live entry.
        ('badtemplate', '''sub sp, sp, #64
mov r3, sp
add r1, sp, #60
str r1, [sp]
mov r2, #0
str r2, [sp, #60]
mov r1, #34
svc #19
add sp, sp, #64'''),
        ('badsubst', 'sub sp, sp, #64\nmov r3, sp\nstr sp, [sp]\nmov r1, #3\nmov r2, #0\nsvc #19\nadd sp, sp, #64'),
        ('badorder', '''sub sp, sp, #64
mov r3, sp
mov r1, #65
str r1, [sp, #60]
add r1, sp, #60
str r1, [sp]
mov r1, #30
mov r2, #2
svc #19
mov r3, sp
str sp, [sp, #44]
mov r2, #1
str r2, [sp, #48]
str r2, [sp, #52]
mov r1, #22
mov r2, #0
svc #19
add sp, sp, #64'''),
        ('badmove', 'mov r1, #0\nmov r2, #0\nsub r3, sp, #4\nsvc #21'),
        # Metadata, calendar and XD requests must fit in the writable section.
        ('badadmin', 'mov r1, #0\nmov r2, #0\nsub r3, sp, #4\nsvc #22'),
        ('badclock', 'mov r1, #3\nmov r2, #0\nsub r3, sp, #4\nsvc #23'),
        ('badpatch', 'mov r1, #1\nmov r2, #0\nsub r3, sp, #4\nsvc #24'),
    ):
        probe(folder, name, instructions)


def check_user(vm):
    assert issue(vm, b'usrmode', b'16\n') == [b'16']
    for name in (b'kernelread', b'timerread', b'textwrite', b'stackexec',
                 b'badsp', b'badsvc', b'noshell', b'fakeexit'):
        issue(vm, name, b'user fault')
        assert issue(vm, b'pwd', b'/\n') == [b'/']
    for name in (b'unmapped', b'overrun', b'nostop', b'outptr', b'noentry', b'badpath', b'badread',
                 b'badusage', b'badcopy', b'badorder', b'badsubst', b'badmove', b'badtemplate',
                 b'badadmin', b'badclock', b'badpatch'):
        issue(vm, name, b'invalid user buffer')
    # Use the actual section number reported by the running task. A fixed
    # address could hit an unused page and miss leaked permissions on IRQ.
    lines = issue(vm, b'spin & spin & delay 1 ; ps', b'spin running')
    sections = [line for line in lines if line.isdigit()]
    if len(sections) != 2 or sections[0] == sections[1] or not all(0 < int(s) < 128 for s in sections):
        raise AssertionError(f'Expected two distinct active user sections in {lines!r}')
    tasks = [fields[0] for fields in (line.split() for line in lines)
             if fields[1:] == [b'spin', b'running'] and fields[0].isdigit()]
    if len(tasks) != 2 or tasks[0] == tasks[1]:
        raise AssertionError(f'Expected two running spin tasks in {lines!r}')
    issue(vm, b'peer '+sections[0], b'user fault')
    for task in tasks:
        issue(vm, b'kill '+task+b' ; his '+task, b'spin stopped')
    assert issue(vm, b'pwd', b'/\n') == [b'/']

    # At 50 Hz allow one tick of scheduling overhead on deterministic QEMU.
    samples = issue(vm, b'timeprobe', b'')
    if len(samples) != 1 or not samples[0].isdigit() or not 0 < int(samples[0]) <= 40:
        raise AssertionError(f'Expected a clock step of 1..40 ms during frequent SVCs, got {samples!r}')


def check_listing(vm, deep_path):
    home = b'/rpi-home/'
    child = deep_path[len(home):].split(b'/', 1)[0]+b'/'
    # The first snapshot entry is a file, the second is a directory.
    # Filtering must preserve the original index for the second ReadDir.
    assert issue(vm, b'ls -D /rpi-home', child) == [home, child]
    assert issue(vm, b'ls -F /rpi-home', b'profile.@') == [home, b'profile.@']
    assert issue(vm, b'ls -lF /rpi-home', b'profile.@') == [
        home, b'--rwxrwxrwx\t0\t0\t14\tprofile.@']
    assert issue(vm, b'ls -r /rpi-home', child) == [home, b'profile.@', child]
    assert issue(vm, b'ls -DF /rpi-home', b'cannot be combined') == [
        b'exshell: ls: -D and -F cannot be combined']
    assert issue(vm, b'ls -F '+deep_path, deep_path) == [deep_path+b'/']
    assert issue(vm, b'ls -a '+deep_path, b'hidden') == [deep_path+b'/', b'hidden']


def check_session(vm, deep_path):
    version = issue(vm, b'version', b'Excelsior iV  v1.310')
    assert len(version) == 2 and version[0] == b'Excelsior iV  v1.310  (c) 1990 KRONOS'
    assert re.fullmatch(rb'commit ([0-9a-f]{12,64}|unknown) built \d{4}-\d\d-\d\d \d\d:\d\d:\d\d UTC', version[1])
    assert issue(vm, b'version', b'commit ') == version
    assert issue(vm, b'dt -#', b'dt v1.6.0') == [b'  dt v1.6.0 (c) KRONOS', version[1]]
    issue(vm, b'ps -l', b'shell running user=su group=root +')
    shell = (rb'1 shell running user=su group=root \+ stack=524288 code=0 files=0 '
             rb'tty=terminal parent=0 elapsed=\d+ms info=su')
    repeated = issue(vm, b'ps -l 1 1', b'shell running')
    assert len(repeated) == 2 and all(re.fullmatch(shell, row) for row in repeated), repeated
    partial = issue(vm, b'ps -l 1 0', b'unknown task: 0')
    assert len(partial) == 2 and re.fullmatch(shell, partial[0]), partial
    assert partial[1] == b'exshell: unknown task: 0', partial
    issue(vm, b'ps -wrong', b'unknown ps option: -wrong')
    assert issue(vm, b'his', b'unknown ps option: -wrong') == [b'unknown ps option: -wrong']
    issue(vm, b'stop', b'usage: stop TASK ...')
    issue(vm, b'kill 0', b'invalid task: 0')
    issue(vm, b'delay -1', b'usage: delay [SECONDS]')
    issue(vm, b'mount -rw', b'usage: mount DIR DEVICE [-ro|-rw]')
    issue(vm, b'unmount', b'usage: unmount DIR')
    issue(vm, b'load -h', b'usage:')
    issue(vm, b'load echo FATHER=9999', b'load: HALT 143')
    issue(vm, b'version >out', b'unsupported shell redirection')
    assert issue(vm, b'set V=hello ; delay 0 ; echo $V', b'hello') == [b'hello']
    issue(vm, b'.PRIV=local', b'')
    assert issue(vm, b'set PRI*', b'.PRIV') == [b'.PRIV              "local"']
    issue(vm, b'env PRIV', b'unknown variable: PRIV')
    assert issue(vm, b'unset .PRIV ; set PRIV', b'') == []
    issue(vm, b'set USER=bad', b'reserved variable: USER')
    issue(vm, b'unset USER', b'reserved variable: USER')
    issue(vm, b'set =v', b'usage: set NAME=VALUE')
    issue(vm, b'unset', b'usage: set NAME=VALUE or unset NAME')
    issue(vm, b'set > /out', b'unsupported shell redirection')
    issue(vm, b'su invalid', b'su: unexpected argument')
    issue(vm, b'us invalid', b'us: unexpected argument')
    issue(vm, b'exit 1', b'exit: unexpected argument')
    issue(vm, b'cd a b', b'usage: cd [DIR]')
    issue(vm, b'/bin/arm/cd.cod extra', b'cd: unexpected argument')
    assert issue(vm, b'cd', b'#current directory: /') == [b'#current directory: /']
    assert issue(vm, b'cd '+deep_path+b' ; pwd ; cd ; cd /', deep_path) == [
        deep_path, b'#current directory: '+deep_path]
    assert issue(vm, b'cd /bin ; pwd ; cd /', b'/bin') == [b'/bin']
    assert issue(vm, b'CD=/bin ; pwd ; CD=/', b'/bin') == [b'/bin']
    # home runs profile.@, which starts another ARM session tool in this task.
    vm.stdin.write(b'home /rpi-home\r')
    assert receive(vm, b'su /rpi-home ! ') == b'home /rpi-home\nsu /rpi-home ! '
    assert issue(vm, b'pwd ; cd /', b'/rpi-home') == [b'/rpi-home']
    issue(vm, b'home', b'#home is "/rpi-home"')
    assert issue(vm, b'env PROFILEVAR', b'ok') == [b'ok']
    issue(vm, b'set HOME=/', b'')
    assert b'child' in issue(vm, b'echo child & ps ; wait $SON', b'child\n')
    assert issue(vm, b'ps', b'shell running') == [b'1 shell running']


def check_shell_boot(kernel, source, installer, folder):
    # This folder still has whoami.cod. The installer accepts a partial update.
    shell = folder/'shell.cod'
    shell.unlink()
    for label, expected in (('missing', b'missing program: /bin/arm/shell.cod'),
                            ('cli', b'/bin/arm/shell.cod: invalid .cod type or ABI')):
        if label == 'cli':
            shutil.copyfile(folder/'whoami.cod', shell)
        disk = folder.parent/('shell-'+label+'.dsk')
        subprocess.run([installer, source, disk, folder], check=True)
        with serial(command(kernel, disk)) as vm:
            output = receive(vm, expected+b'\r\n', 90, expect_failure=True)
            assert ROOT_PROMPT not in output, output[-512:]


def install_optional_tests(folder, compiler, rtl):
    from rpi_arm import compile_program, pack
    for name, unit, call in (('nofile', 'BIO', 'FileOp(0,0,nil)'),
                             ('nogui', 'Terminal', 'Gui(0,0,0,nil)')):
        source = folder.parent/(name+'.pas')
        source.write_text(f'program {name}; uses {unit}; begin {unit}.{call} end.')
        objects = compile_program(source, folder.parent, compiler, rtl)
        elf = source.with_suffix('.elf')
        subprocess.run(['arm-none-eabi-ld', '--emit-relocs', '--gc-sections', '--fatal-warnings',
                        '-T', ROOT/'platform/bare/app.ld', '-e', 'ArmMain', '-o', elf, *objects], check=True)
        (folder/(name+'.cod')).write_bytes(pack(elf, CLI, b''))


def verify(kernel, source, installer, apps, compiler=None, rtl=None):
    fingerprint = sha256(kernel.read_bytes()).digest()
    original = sha256(source.read_bytes()).digest()
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)/'apps'
        folder.mkdir()
        for name in ('shell','pwd','whoami','ls','env','echo','cat','rm','mkdir','cp','mv','du','help','cd',
                     'ls.mx','time','cp.mx','mv.mx',*REQUIRED_COMMANDS):
            shutil.copyfile(apps/(name+'.cod'), folder/(name+'.cod'))
        install_tests(folder)
        if compiler:
            install_optional_tests(folder, compiler, rtl)
        disk = Path(tmp)/'installed.dsk'
        subprocess.run([installer, source, disk, folder], check=True)
        volume = Volume.load(disk)
        # XD1 already has /bin/echo.cod for Kronos. ARM packages must not
        # replace any original directory entry or its contents.
        before = Volume.load(source)
        originals = bin_entries(before)
        assert originals == bin_entries(volume)
        for number in originals.values():
            assert before.read_file(before.inode(number)) == volume.read_file(volume.inode(number))
        del before
        add_fixtures(volume)
        deep_path = add_home(volume)
        volume.save(disk)
        conflict = Path(tmp)/'conflict'
        conflict.mkdir()
        shutil.copyfile(folder/'pwd.cod', conflict/'noend.cod')
        refused = Path(tmp)/'refused.dsk'
        result = subprocess.run([installer, disk, refused, conflict], capture_output=True)
        assert result.returncode and b'Cannot replace /bin/arm/noend.cod' in result.stderr, result
        assert not refused.exists()
        with serial(command(kernel, disk)) as vm:
            receive(vm, ROOT_PROMPT, 90)
            issue(vm, b'hi', b'No history')
            issue(vm, b'exuserlib', b'unknown command: exuserlib')
            issue(vm, b'/bin/arm/exuserlib.cod', b'not a command: /bin/arm/exuserlib.cod')
            # Exercise all four alignments of the last argument's end.
            for length in range(1, 5):
                name = b'x'*length
                issue(vm, b'cat '+name, b'cat: '+name+b' -')
            for line, expected in (
                (b'pwd', b'/\n'), (b'/bin/arm/pwd.cod', b'/\n'), (b'whoami', b'su\n'), (b'env USER', b'su\n'),
                (b'echo hello arm', b'hello arm\n'), (b'ls /bin/arm', b'pwd.cod\n'),
                (b'ls -t /sys/os/osF*', b'127,077 bytes in 4 files on /sys/os/'), (b'help', b'pwd   cd [DIR]'),
                (b'time pwd', b' secs'), (b'ls.mx /sys/os/osF*', b'osFileSystem.m'),
                (b'cat /bin/arm/noend.cod /missing', b'ABC'),
                (b'cat -h', b'concatenate files'), (b'cat /missing', b'cat: /missing -'),
                (b'mkdir', b'make directories'), (b'du /', b'at "/"  total:'),
                (b'rm', b'usage: rm PATH'), (b'cp file', b'usage: cp SOURCE DEST'),
                (b'mv', b'usage: mv SOURCE DEST'),
                (b'cp.mx -h', b'cp.mx [-qvicmrdoxUbABylWC]'),
                (b'mv.mx', b'files move utility program'),
                (b'mv.mx -ox src dst', b"invalid flag's combination -o -x"),
                (b'mv.mx after=BAD src dst', b'illegal time specification'),
                (b'ln -h', b'files link utility program'),
                (b'rm.mx -h', b'remove files tree utility program'),
                (b'find /bin/arm/noend.cod', b'/bin/arm/noend.cod\n'),
                (b'find /bin/arm/noend.cod -qv cmd="echo [%s] %s"', b'[/bin/arm/noend.cod] /bin/arm/noend.cod'),
                (b'find /bin/arm/noend.cod -qv cmd="echo %s >out"', b'expected a fixed command without redirection'),
                (b'diff /bin/arm/noend.cod ofs=1', b'00001: 42 43'),
                (b'ascii -t', b'000c:   ^@ ^A ^B'),
                (b'txc -h', b'text converter utility'),
                (b'unpkr /bin/arm/noend.cod', b'unpkr pkr_file destination_file'),
                (b'mkfs -h', b'make file system utility'),
                (b'mknode -h', b'make device node utility'),
                (b'chmode -h', b'change file protection utility'),
                (b'mou -h', b'device mount utility'),
                (b'tmspo -h', b'time spooler utility'),
                (b'patch -h', b'patch [options]'),
                (b'patch -mem', b'patch: only XD files are supported'),
                (b'patch /missing-file', b'lookup("/missing-file"):  (defErrors 143)'),
                (b'confignet', b'HALT 144'),
                (b'sethost h=-1', b'HALT 132'),
                (b'sethost h=0', b''),
                (b'confignet', b'HALT 143'),
                (b'sethost h=2', b'HALT 141'),
                (b'pwd x', b'pwd: unexpected argument'), (b'env BADKEY', b'unknown variable: BADKEY'),
                (b'ls -DF', b'ls: -D and -F cannot be combined'), (b'broken', b'invalid .cod checksum'),
                (b'badabi', b'invalid .cod type or ABI'), (b'oldabi', b'invalid .cod type or ABI'),
                (b'noglobals', b'invalid .cod module layout'), (b'badentry', b'invalid .cod section or entry'),
                (b'badsize', b'invalid .cod section or entry'), (b'unsafe', b'/bin/arm/unsafe.cod (defErrors 137)'),
            ):
                lines = issue(vm, line, expected)
                if line == b'sethost h=0':
                    assert not lines, lines
            if compiler:
                issue(vm, b'nofile', b'file service unavailable')
                issue(vm, b'nogui', b'GUI service unavailable')
                assert issue(vm, b'pwd', b'/\n') == [b'/']
            check_listing(vm, deep_path)
            check_session(vm, deep_path)
            for name in (b'echo', b'echo.cod'):
                issue(vm, b'load '+name, b'echo.cod')
                issue(vm, b'{+echo} version', b'Excelsior iV')
                issue(vm, b'{+echo} echo test', b'test')
                assert issue(vm, b'echo standalone', b'standalone') == [b'standalone']
            check_user(vm)

            def heap_busy():
                return check_memory(issue(vm, b'mem', b'busy '))

            before = heap_busy()
            issue(vm, b'pwd & delay 1', b'/\n')
            growth = heap_busy() - before
            issue(vm, b'wait', b'')
            if growth > 1024*1024:
                raise AssertionError(f'Completed pwd retained {growth} bytes before wait')
            for _ in range(2):
                lines = issue(vm, b'spin & delay 0 ; ps ; kill $SON ; his $SON', b'spin running')
                if not any(b'spin stopped' in line and b'res=-1' in line for line in lines):
                    raise AssertionError(f'ARM loop did not stop: {lines!r}')
                assert issue(vm, b'pwd', b'/\n') == [b'/']
        # Replace selected programs on a previously bootable copy.
        update = Path(tmp)/'update'
        update.mkdir()
        shutil.copyfile(folder/'whoami.cod', update/'pwd.cod')
        shutil.copyfile(folder/'hi.cod', update/'env.cod')
        # A session package cannot enter through the ordinary CLI, and a
        # CLI program cannot run using the shell task's service interface.
        shutil.copyfile(folder/'version.cod', update/'whoami.cod')
        shutil.copyfile(folder/'pwd.cod', update/'mem.cod')
        # Keep a valid checksum and length so that only the metadata rule fails.
        invalid = bytearray((folder/'ps.cod').read_bytes())
        invalid[-HEADER.size:-HEADER.size] = bytes(4)
        struct.pack_into('<I', invalid, len(invalid)-8, 4)
        struct.pack_into('<I', invalid, 11*4, len(invalid)//4)  # defCode.f_size
        (update/'ps.cod').write_bytes(sealed(invalid))
        # delay's service is private to delay, even inside another shell package.
        shutil.copyfile(folder/'delay.cod', update/'version.cod')
        # A package installed for unset cannot write the task's environment.
        shutil.copyfile(folder/'set.cod', update/'unset.cod')
        probe(update, 'his', 'svc #3', SHELL)
        changed = Path(tmp)/'changed.dsk'
        subprocess.run([installer, disk, changed, update], check=True)
        with serial(command(kernel, changed)) as vm:
            receive(vm, ROOT_PROMPT, 90)
            assert issue(vm, b'pwd', b'su\n') == [b'su']
            issue(vm, b'env USER', b'invalid .cod type or ABI')
            issue(vm, b'whoami', b'invalid .cod type or ABI')
            issue(vm, b'mem', b'invalid .cod type or ABI')
            issue(vm, b'ps', b'invalid .cod metadata size')
            issue(vm, b'version 0', b'user fault: unknown shell service')
            issue(vm, b'unset CROSS=bad', b'user fault: unknown shell service')
            assert issue(vm, b'set CROSS', b'') == []
            issue(vm, b'his', b'user fault: unknown shell service')
            assert issue(vm, b'echo retained', b'retained\n') == [b'retained']
        (folder/'pwd.cod').unlink()
        (folder/'cat.cod').unlink()
        (folder/'cp.mx.cod').unlink()
        (folder/'mv.mx.cod').unlink()
        for name in REQUIRED_COMMANDS:
            (folder/(name+'.cod')).unlink()
        missing = Path(tmp)/'missing.dsk'
        subprocess.run([installer, source, missing, folder], check=True)
        with serial(command(kernel, missing)) as vm:
            receive(vm, ROOT_PROMPT, 90)
            issue(vm, b'pwd', b'missing program: /bin/arm/pwd.cod')
            issue(vm, b'cat -h', b'missing program: /bin/arm/cat.cod')
            issue(vm, b'cp.mx -h', b'missing program: /bin/arm/cp.mx.cod')
            issue(vm, b'mv.mx', b'missing program: /bin/arm/mv.mx.cod')
            for name in REQUIRED_COMMANDS:
                command_name = name.encode('ascii')
                line = b'cd /' if name == 'chdir' else command_name+b' -h'
                issue(vm, line, b'missing program: /bin/arm/'+command_name+b'.cod')
            issue(vm, b'CD=/', b'missing program: /bin/arm/chdir.cod')
            issue(vm, b'V=test', b'missing program: /bin/arm/set.cod')
            issue(vm, b'cd', b'#current directory: /')
            assert issue(vm, b'whoami', b'su\n') == [b'su']
        check_shell_boot(kernel, source, installer, folder)
    assert sha256(kernel.read_bytes()).digest() == fingerprint
    assert sha256(source.read_bytes()).digest() == original


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ('kernel','source','installer','apps'):
        parser.add_argument(argument, type=Path)
    parser.add_argument('--compiler')
    parser.add_argument('--rtl', type=Path)
    args = parser.parse_args()
    if bool(args.compiler) != bool(args.rtl):
        parser.error('--compiler and --rtl must be supplied together')
    verify(args.kernel, args.source, args.installer, args.apps, args.compiler, args.rtl)
    print('Pi 1 ARM disk replacement, USR mode, memory isolation, SVC and preemption OK')
