"""Exercise ARM filesystem utilities on the SD test's private XD1."""


def check_admin(vm, receive, prompt):
    def check(line, *expected):
        vm.stdin.write(line+b'\r')
        output = receive(vm, prompt)
        if output.splitlines() != [line, *expected, prompt]:
            raise AssertionError(f'Unexpected answer to {line!r}: {output!r}')

    check(b'mkdir /admtest')
    check(b'echo hello >/admtest/file')
    check(b'chmode -q /admtest/* pro=--rw-r-----',
          b'|--rw-r-----|  su    root   /admtest/file')
    check(b'chmode -q /admtest/file owner=guest a+wz',
          b'|--rw-r-----|  guest guests  /admtest/file')
    check(b'chmode -q /admtest/file owner=su o+x',
          b'|--rwxr-----|  su    root   /admtest/file')
    # A malformed specification fails before the directory walk.
    check(b'chmode -q a///b o+w', b'"a///b"', b'    ^  (defErrors 132)', b'exshell: HALT 132')
    # A walker failure reports defErrors and then returns to the shell.
    check(b'chmode -q /admtest/absent/* o+w', b'"/admtest/absent/*"  (defErrors 143)')
    check(b'mknode /admtest/pointer mou0 pro=--rw-r-----')
    check(b'mknode /admtest/pointer mou0',
          b'mknode("/admtest/pointer","mou0"):  (defErrors 141)', b'exshell: HALT 141')
    check(b'rm.mx -qz /admtest/pointer', b'/admtest/pointer')
    check(b'rm /admtest/file')
    check(b'rm /admtest')
    check(b'mou /mnt xd2 fs=unknown',
          b'Can\'t mount "xd2" at "/mnt":  (defErrors 164)', b'exshell: HALT 164')
    check(b'mkfs /', b'can\'t open "/":  (defErrors 143)', b'exshell: HALT 143')
    check(b'mkfs / & wait', b'exshell: mkfs requires interactive confirmation')
