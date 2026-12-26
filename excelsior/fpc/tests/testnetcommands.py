"""Check host configuration and device errors in one loader session."""
import subprocess
import sys


def session(commands, *errors):
    result = subprocess.run([sys.argv[1], '../xd/xd1.dsk'], input=commands.encode(),
                            capture_output=True, timeout=20)
    assert result.returncode == int(bool(errors)), result
    assert result.stderr.splitlines() == [f'exshell: HALT {code}'.encode() for code in errors], result


session('sethost\n', 1)
session('confignet\nsethost h=2\nconfignet\nsethost h=3\n', 144, 143, 141)
session('sethost h=-1\nsethost h=0\nsethost h=-1\nsethost h=2\n', 132, 132, 141)
session('sethost h=2\n')
print('sethost and confignet: address validation, session isolation and absent arc0 OK')
