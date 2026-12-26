"""Import declarations and MX comment options for the typed translator."""
from dataclasses import dataclass
import re


@dataclass(frozen=True)
class Import:
    line: int
    module: str
    local: str
    member: str = ''


def imports(parser):
    """Parse all declarations before resolving names, retaining source lines."""
    result = []
    names = set()
    while parser.word in ('FROM', 'IMPORT'):
        module = parser.ident() if parser.accept('FROM') else ''
        parser.take('IMPORT')
        if not module and parser.accept('FROM'):
            line = parser.line
            result.append(Import(line, parser.ident(), '', '*'))
            parser.take(';')
            continue
        while True:
            line = parser.line
            local = parser.ident()
            if parser.word in ('?', '!'):
                local += parser.take()
            if local in names:
                parser.fail('duplicate import ' + local)
            names.add(local)
            if module:
                result.append(Import(line, module, local, local))
            else:
                dep = parser.ident() if parser.accept(':') else local
                result.append(Import(line, dep, local))
            if not parser.accept(','):
                break
        parser.take(';')
    return result


class Options:
    """mxScan.Prags and mxPars defaults. FPC checks stay enabled."""
    defaults = frozenset('TRI')
    token = re.compile(r'[<>!]|\+\d+|[a-zA-Z][+-]')

    def __init__(self):
        self.enabled = set(self.defaults)
        self.stack = []
        self.history = []

    def comment(self, text, line):
        for mark in re.finditer(r'\$', text):
            pos = mark.end()
            while match := self.token.match(text, pos):
                op = match[0].upper()
                pos = match.end()
                at = line+text.count('\n', 0, match.start())
                if op == '<':
                    self.stack.append(self.enabled.copy())
                elif op == '>':
                    self.enabled = self.stack.pop() if self.stack else set(self.defaults)
                elif op == '!':
                    self.stack.clear()
                    self.enabled = set(self.defaults)
                elif op[0] not in 'AFINRTUWX':
                    raise ValueError(f'{at}: unsupported MX directive ${op}')
                elif op[1] == '+':
                    self.enabled.add(op[0])
                else:
                    self.enabled.discard(op[0])
                self.history.append((at, op))
