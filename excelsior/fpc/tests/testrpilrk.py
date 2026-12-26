"""Verify LR(1) closures, conflicts and input limits in the native Ultibo port."""
from pathlib import Path
import re
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[1]


def check(binary):
    def run(grammar,*args,error=None):
        p=subprocess.run([binary,ROOT.parent/'xd/xd1.dsk',*args],capture_output=True,
                         input=grammar.encode(),timeout=20)
        assert p.returncode==int(error is not None),(p.stderr[:220],p.stdout[-96:])
        if error is not None:
            assert error.encode() in p.stderr,p.stderr[:220]
        else:
            assert not p.stderr,p.stderr[:220]
        return p.stdout.decode()

    source="a b\n*\nS X\n$\nS X b\nX a\n$\n"
    out=run(source+'S\n')
    for incomplete in (' \t ', 'a\n*\nS\n$\n  \t '):
        run(incomplete,error='unexpected end of grammar')
    assert 'read: rules 3, chars 5' in out,out
    assert 'NOT LR(1)' not in out
    assert re.findall(r'situation set +(\d+) +\( *(\d+)\)',out)==[('0','2'),('1','1'),('2','1'),('3','1')],out
    assert '[ X ::= . a; b ]' in out and '[ S ::= X b .; char_null ]' in out,out
    assert run(source.replace('\n','\x1e'),'S')==out
    ada=(ROOT.parent/'src/users/eugene/ada/ada.bnf').read_text(encoding='latin-1')
    small=run(ada,'numeric_literal')
    assert 'read: rules 467, chars 283' in small and '[ numeric_literal ::= . int_number; char_null ]' in small,small
    conflict=run("a\n*\nS A B\n$\nS A\nS B\nA a\nB a\n$\nS\n")
    assert '----- NOT LR(1) -----' in conflict and '[ B ::= a .; char_null ]' in conflict,conflict
    # A has already been processed when C adds a second lookahead to it.
    recursive=run("x y z\n*\nS A B C D\n$\nS C y\nS A x\nA B\nB z\nC A\nD D\n$\nS\n")
    assert '[ B ::= . z; x y ]' in recursive,recursive
    run(source,error='unexpected end of grammar')
    run(source+'Z\n',error='unknown start symbol')
    run('a\n*\nS\n$\na a\n$\nS\n',error='rule for terminal char')
    run('a\n*\nS\n$\nS '+'a '*13+'\n$\nS\n',error='invalid rule length')
    run('a\n*\nS\n$\nS '+'a '*12+'\n$\nS\n')
    run('a\n*\nS\n$\n'+'S a\n'*500+'$\nS\n',error='too many rules')
    run('x'*256+'\n',error='grammar line too long')
    print('LRK situation sets, propagation, conflicts and invalid grammars OK')


if __name__=='__main__':
    check(Path(sys.argv[1]).resolve())
