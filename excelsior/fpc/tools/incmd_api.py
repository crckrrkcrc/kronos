"""Extract i86 condition codes and opcode constants from the four inCmd interfaces."""
from pathlib import Path
import sys
from m2pas import Parser, SYS

DIRS = ('m86', 'm86a', 'm86o', 'mx86')


def interface(path):
    d = Parser(path, {})
    d.header('DEFINITION')
    while d.word != 'TYPE':
        d.take()
    for token in ('TYPE', 'condition', '=', '('):
        d.take(token)
    names = [d.ident()]
    while d.accept(','):
        names.append(d.ident())
    for token in (')', ';', 'CONST'):
        d.take(token)
    lines = ['type TCondition = (' + ','.join(names) + ');', 'const']
    while d.word != 'END':
        name = d.ident()
        d.take('=')
        literal = d.take()
        d.take(';')
        radix = {'b': 8, 'h': 16}.get(literal[-1], 10)
        value = int(literal if radix == 10 else literal[:-1], radix)
        lines.append(f'  &{name} = ${value:02X};')
    return '\n'.join(lines) + '\n'


if __name__ == '__main__':
    bodies = {interface(SYS.parent / 'users/eugene' / d / 'inCmd.d') for d in DIRS}
    if len(bodies) != 1:
        sys.exit('inCmd interfaces disagree')
    Path(sys.argv[1]).write_text(bodies.pop())
