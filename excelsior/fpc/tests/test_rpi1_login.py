"""Boot the EX_RPI_LOGIN RAM profile on a disposable disk with test accounts."""

import argparse
from pathlib import Path
import shutil
import subprocess
from tempfile import TemporaryDirectory

from test_rpi1_arm import Volume, probe, SHELL
from test_rpi1_bare import command, receive, serial
from mkxd import D_FILE

NAME = b'username: '
PASSWORD = b'password: '


def accounts(disk):
    volume = Volume.load(disk)
    etc = next(i for name, i, _ in volume.read_dir(volume.inode(0)) if name == 'etc')
    entries = volume.read_dir(volume.inode(etc))
    table = (b'G 000 root\nG 002 users\n'
             b'U 000 root 0 "testSU" shell\n'
             b'U 001 one 2 "aBc7" [8]shell\n'
             b'U 002 two 2 "" shell\n'
             b'U 003 other 2 "" unknown\n')
    account = volume.store_file(table.replace(b'\n', b'\x1e'), 0, 0)
    volume._wr(volume._inode_off(account)+52, 0x770)
    # Check privilege changes without printing the account table on the UART.
    private = volume.store_file(b'root only\n', 0, 0)
    volume._wr(volume._inode_off(private)+52, 0x770)
    entries.append(('login-test', private, D_FILE))
    volume.write_dir(etc, [(name, account if name == 'PASS.WD' else i, kind)
                           for name, i, kind in entries], 0, 0)
    volume.save(disk)


def sessions(vm):
    def send(line, prompt):
        vm.stdin.write(line+b'\r')
        output = receive(vm, prompt)
        assert b'aBc7' not in output and b'wrong' not in output and b'testSU' not in output, output
        return output

    receive(vm, NAME, 90)
    send(b'one', PASSWORD)
    send(b'wrong', PASSWORD)
    send(b'wrong', PASSWORD)
    send(b'wrong', NAME)
    send(b'missing', PASSWORD)
    send(b'\x1b', NAME)
    send(b'one', PASSWORD)
    first = b'one / ! '
    second = b'two / ! '
    send(b'aBc7', first)
    assert b'\none\n' in send(b'whoami', first)
    send(b'SAVED=test', first)
    assert b'\ntest\n' in send(b'env SAVED', first)
    send(b'bye', NAME)
    assert b'unsupported login shell' in send(b'other', NAME)
    send(b'two', second)
    assert b'\ntwo\n' in send(b'whoami', second)
    assert b'unknown variable' in send(b'env SAVED', second)
    assert b'137' in send(b'cat /etc/PASS.WD', second)
    send(b'su', PASSWORD)
    assert b'illegal password' in send(b'wrong', second)
    assert b'137' in send(b'cat /etc/login-test', second)
    send(b'su', PASSWORD)
    send(b'testSU', second)
    assert b'\nroot only\n' in send(b'cat /etc/login-test', second)
    send(b'us', second)
    assert b'137' in send(b'cat /etc/login-test', second)
    assert b'unknown command: login' in send(b'login', second)
    send(b'exit', NAME)


def verify(kernel, source, installer, apps):
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)/'apps'
        folder.mkdir()
        for name in ('shell', 'whoami', 'env', 'cat', 'set', 'bye', 'su', 'us', 'exit'):
            shutil.copyfile(apps/(name+'.cod'), folder/(name+'.cod'))
        login = folder/'login.cod'
        for variant, error in (
                ('missing', b'missing program: /bin/arm/login.cod'),
                ('cli', b'/bin/arm/login.cod: invalid .cod type or ABI'),
                ('start', b'login required'),
                ('dispatch', b'user fault: unknown login service'),
                ('valid', None)):
            if variant == 'cli':
                shutil.copyfile(folder/'whoami.cod', login)
            elif variant in ('start', 'dispatch'):
                # SysShell 25, shLoginStart 12, shDispatch 8.
                op = 12 if variant == 'start' else 8
                probe(folder, 'login', f'mov r0, #{op}\nsvc #25', SHELL)
            elif variant == 'valid':
                shutil.copyfile(apps/'login.cod', login)
            disk = Path(tmp)/(variant+'.dsk')
            subprocess.run([installer, source, disk, folder], check=True)
            accounts(disk)
            with serial(command(kernel, disk)) as vm:
                if error is None:
                    sessions(vm)
                else:
                    output = receive(vm, error+b'\r\n', 90, expect_failure=True)
                    assert NAME not in output and b'su / ! ' not in output, output[-512:]


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    for argument in ('kernel', 'source', 'installer', 'apps'):
        parser.add_argument(argument, type=Path)
    args = parser.parse_args()
    verify(args.kernel, args.source, args.installer, args.apps)
    print('Pi 1 login package, authentication and separate shell sessions OK')
