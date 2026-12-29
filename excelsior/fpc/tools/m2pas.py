"""Translate a checked subset of Kronos mx modules to ObjFPC, without editing sources."""
import argparse
import mxheader
from dataclasses import dataclass
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
SYS = ROOT.parent / 'src/sys'


class TranslationError(Exception):
    pass


TOKEN = re.compile(r"\s+|--[^\n]*|\(\*|\*\)|\w+|:=|>>|<<|<=|>=|\.\.|'[^'\n]*'|\"[^\"\n]*\"|.")
TYPES = dict(INTEGER='TExInteger', CHAR='TExChar', BITSET='TExBits',
             WORD='TExWord', BOOLEAN='Boolean')
STRING_PROCS = {'len', 'app', 'copy', 'delete', 'insert', 'sub_str', 'sub_arr',
                'replace', 'skip', 'search', 'scan'}
PREC = {'OR': 0, '&': 1, '=': 1, '#': 1, '<': 1, '>': 1, '<=': 1, '>=': 1, 'IN': 1,
        '+': 2, '-': 2, '*': 3, 'DIV': 3, 'MOD': 3, '>>': 3}
BIT_NAMES = {'control', 'special', 'digit', 'dig16', 'cyril', 'latin', 'small', 'capital'}


NATIVE_STRINGS = {'print', 'append', 'image', 'iscan', 'rscan', 'move'}


def lex(path, strings=False, session=False, options=None):
    text = path.read_text(encoding='utf8').replace('\x1e', '\n')
    if session and path.name == 'login.m':
        text = text.replace('(*$U+$X+ Leo 15-Jan-90 (c) KRONOS *)', '', 1)
    if strings and path.suffix == '.m':
        # Preserve original line numbers. The formatting section uses raw descriptors.
        start = re.search(r'(?m)^PROCEDURE len\b', text)
        if not start:
            raise TranslationError(f'{path}:1: missing Strings.len')
        text = 'IMPLEMENTATION MODULE Strings;' + '\n'*text.count('\n', 0, start.start()) + text[start.start():]
        end = re.search(r'(?m)^PROCEDURE iscan\b', text)
        if not end:
            raise TranslationError(f'{path}:1: missing Strings.iscan boundary')
        text = text[:end.start()] + 'END Strings.'
    depth, line = 0, 1
    pos = 0
    while pos < len(text):
        if depth:
            mark = re.search(r'\(\*|\*\)', text[pos:])
            if not mark:
                raise TranslationError(f'{path}:{line}: unterminated comment')
            end = pos + mark.end()
            if options is not None:
                try:
                    options.comment(text[pos:end], line)
                except ValueError as exc:
                    raise TranslationError(f'{path}:{exc}') from exc
            line += text.count('\n', pos, end)
            depth += 1 if mark[0] == '(*' else -1
            pos = end
            continue
        match = TOKEN.match(text, pos)
        word = match[0]
        if word == '(*':
            if options is None and text.startswith('(*$', pos):
                raise TranslationError(f'{path}:{line}: unsupported directive')
            depth = 1
        elif not word.isspace() and not word.startswith('--'):
            yield word, line
        line += word.count('\n')
        pos = match.end()
    yield '<eof>', line


@dataclass(frozen=True)
class Symbol:
    name: str
    typ: str
    args: tuple = None
    sequence: bool = False
    resizable: bool = False


class Parser:
    def __init__(self, path, symbols, strings=False, *, typed=False):
        self.path = path
        self.typed = typed
        self.options = mxheader.Options() if typed else None
        self.tokens = iter(lex(path, strings, options=self.options))
        self.system_names = set()
        self.import_nodes = []
        self.dynamic = {}
        self.scope = symbols
        self.aliases = {}
        self.word, self.line = next(self.tokens)

    def fail(self, msg):
        raise TranslationError(f'{self.path}:{self.line}: {msg}, got {self.word!r}')

    def take(self, expected=None):
        word = self.word
        if word == '<eof>' or (expected and word != expected):
            self.fail('expected ' + (expected or 'token'))
        self.word, self.line = next(self.tokens)
        return word

    def accept(self, word):
        if self.word == word:
            self.take()
            return True
        return False

    def ident(self):
        if not self.word.isidentifier():
            self.fail('expected identifier')
        return self.take()

    def declare(self, key, sym):
        if key in self.scope or any(s.name.lower() == sym.name.lower() for s in self.scope.values()):
            self.fail('duplicate or conflicting name ' + key)
        self.scope[key] = sym

    def header(self, kind=None, *, resolve=True):
        if kind:
            self.take(kind)
        self.take('MODULE')
        name = self.ident()
        if self.accept('['):
            self.take('1')
            self.take(']')
        self.take(';')
        if self.typed:
            self.import_nodes = mxheader.imports(self)
            if not resolve:
                self.module = name
                return name
            for item in self.import_nodes:
                if not item.member:
                    self.aliases[item.local] = item.module
                    continue
                key = item.module + '.' + item.member
                if item.module == 'SYSTEM' and item.member in ('WORD', 'ADDRESS', 'ADR'):
                    self.system_names.add(item.member)
                elif key in getattr(self, 'api', {}):
                    self.declare(item.local, self.api[key])
                else:
                    raise TranslationError(f'{self.path}:{item.line}: unsupported import {key}')
        else:
            while self.accept('IMPORT'):
                while True:
                    alias = self.ident()
                    if alias in self.aliases:
                        self.fail('duplicate import '+alias)
                    self.aliases[alias] = self.ident() if self.accept(':') else alias
                    if not self.accept(','):
                        break
                self.take(';')
        if self.accept('WITH'):
            self.take('STORAGE')
            self.take(':')
            if self.aliases.get(self.ident()) != 'Heap':
                self.fail('unsupported allocator')
            self.take(';')
        self.module = name
        return name

    def typ(self):
        if self.accept('ARRAY'):
            self.take('OF')
            return 'array of ' + self.typ()
        if self.accept('DYNARR'):
            self.take('OF')
            element = self.typ()
            if element not in TYPES.values():
                self.fail('unsupported dynamic element')
            return 'array of ' + element
        name = self.ident()
        if self.accept('.'):
            if self.aliases.get(name) != 'SYSTEM':
                self.fail('unsupported module qualifier ' + name)
            name = self.ident()
            if self.typed and name == 'ADDRESS':
                return 'TExAddress'
        if name == 'ADDRESS' and name in self.system_names:
            return 'TExAddress'
        if name in self.scope and self.scope[name].typ == 'dynamic':
            return self.scope[name].name
        if self.module == 'Strings' and name == 'REAL':
            return 'Single'
        if name in TYPES:
            return TYPES[name]
        if name in self.scope and self.scope[name].typ == 'callback':
            return self.scope[name].name
        self.fail('unknown type ' + name)

    def params(self):
        params = []
        if self.accept('('):
            while self.word != ')':
                mode = ''
                if self.accept('VAR'):
                    mode = 'var '
                elif self.accept('VAL'):
                    mode = 'const '
                elif self.accept('SEQ'):
                    if self.word == 'VAR':
                        self.fail('mutable SEQ is unsupported')
                    mode = 'seq'
                names = [self.ident()]
                while self.accept(','):
                    names.append(self.ident())
                self.take(':')
                typ = self.typ()
                if mode == 'seq':
                    if len(names) != 1 or self.word != ')' or typ not in TYPES.values():
                        self.fail('expected final scalar SEQ')
                    typ = 'array of ' + typ
                params.extend((name, mode, typ) for name in names)
                if not self.accept(';'):
                    break
            self.take(')')
        result = self.typ() if self.accept(':') else ''
        self.take(';')
        return params, result

    def callback(self):
        key = self.ident()
        self.take('=')
        self.take('PROCEDURE')
        self.take('(')
        args = []
        while self.word != ')':
            args.append(self.typ())
            if not self.accept(','):
                break
        self.take(')')
        ret = self.typ() if self.accept(':') else ''
        self.take(';')
        name = 'TEx_' + key
        self.declare(key, Symbol(name, 'callback', (tuple(args), ret)))
        params = '; '.join(f'p{i}: {t}' for i, t in enumerate(args))
        return 'type ' + name + ' = ' + signature('', params, ret)

    def constants(self):
        lines = ['const']
        while self.word not in ('CONST', 'PROCEDURE', 'END', 'TYPE', 'VAR', 'BEGIN'):
            key = self.ident()
            name = ('Bit' + key.capitalize() if key in BIT_NAMES else
                    'Ex' + key if key in ('BREAK', 'EOF') else key)
            if self.module in ('defCodes', 'defErrors'):
                name = 'K_' + key
            self.take('=')
            if self.accept('ARRAY'):
                self.take('OF')
                self.take('CHAR')
                self.take('{')
                values = []
                while self.word != '}':
                    value, typ = self.expr()
                    if typ != 'TExChar':
                        self.fail('expected character literal')
                    values.append(value)
                    if not self.accept(','):
                        break
                self.take('}')
                typ = 'array of TExChar'
                rows = [', '.join(values[i:i+8]) for i in range(0, len(values), 8)]
                lines.append(f'  {name}: array[0..{len(values)-1}] of TExChar = (')
                lines.append('    ' + ',\n    '.join(rows) + ');')
            else:
                value, typ = self.expr()
                lines.append(f'  {name} = {value};')
            self.take(';')
            self.declare(key, Symbol(name, typ))
        return lines

    def format_call(self):
        """Lower the three descriptor-based Strings entry points to native calls."""
        self.take('.')
        method = self.ident()
        if method not in ('print', 'append', 'image'):
            self.fail('unsupported Strings call ' + method)
        self.take('(')
        args = [self.convert(self.expr(), 'array of TExChar')]
        self.take(',')
        if method == 'image':
            args.append(self.convert(self.expr(), 'TExInteger'))
            self.take(',')
        args.append(self.convert(self.expr(), 'array of TExChar'))
        values = []
        while self.accept(','):
            value, typ = self.expr()
            if typ == 'array of TExChar' or self.dynamic.get(typ) == 'TExChar':
                value = f'ExFormats.ByteStringOf({value})'
            elif typ in ('TExWord', 'TExBits'):
                value = f'LongInt({value})'
            elif typ not in ('TExInteger', 'Boolean', 'TExChar', 'Single'):
                self.fail('unsupported format argument ' + typ)
            values.append(value)
        self.take(')')
        args.append('[' + ', '.join(values) + ']')
        return f"ExStrings.{method}({', '.join(args)})", ''

    def atom(self):
        if self.typed and self.word in ('-', '+'):
            op = self.take()
            value, kind = self.atom()
            if kind != 'TExInteger':
                self.fail('expected signed integer')
            return f'({op}{value})', kind
        if self.word.startswith('"'):
            try:
                data = self.word[1:-1].encode('koi8-r')
            except UnicodeEncodeError:
                self.fail('literal outside KOI8-R')
            self.take()
            return ''.join(f'#{b}' for b in data) + '#0', 'array of TExChar'

        if self.accept('('):
            value = self.expr()
            self.take(')')
            return value
        if self.accept('{'):
            index = self.take()
            if not index.isdecimal() or int(index) > 31:
                self.fail('expected bit 0..31')
            self.take('}')
            return f'(Cardinal(1) shl {index})', 'TExBits'
        if re.fullmatch(r"'[ -~]'", self.word):
            return '#' + str(ord(self.take()[1])), 'TExChar'
        if re.fullmatch(r'[0-7]+c', self.word):
            n = int(self.take()[:-1], 8)
            if n > 255:
                self.fail('CHAR outside 0..255')
            return '#' + str(n), 'TExChar'
        if re.fullmatch(r'[0-9][0-9A-F]*h', self.word):
            return '$' + self.take()[:-1], 'TExInteger'
        if self.word.isdecimal():
            return str(int(self.take())), 'TExInteger'
        key = self.ident()
        if self.module == 'Statistics' and key in self.aliases and self.accept('.'):
            return self.reference(self.aliases[key]+'.'+self.ident())
        if self.aliases.get(key) == 'Strings' and self.word == '.':
            return self.format_call()
        if self.typed and key == 'ADR' and key in self.system_names:
            self.fail('unsupported address operation SYSTEM.ADR')
        if key == 'HIGH':
            self.take('(')
            value, typ = self.expr()
            if not typ.startswith('array of ') and typ not in self.dynamic:
                self.fail('expected array for HIGH')
            self.take(')')
            return f'TExInteger(High({value}))', 'TExInteger'
        builtins = {'CHAR': ('Chr', 'TExChar'), 'BITSET': ('TExBits', 'TExBits'),
                    'ORD': ('Ord', 'TExInteger'), 'INC': ('Inc', ''), 'DEC': ('Dec', '')}
        if key in builtins:
            self.take('(')
            value, typ = self.expr()
            if key in ('INC', 'DEC') and self.accept(','):
                value += ', ' + self.convert(self.expr(), 'TExInteger')
            self.take(')')
            name, ret = builtins[key]
            if key == 'BITSET' and typ == 'TExChar':
                value = f'Ord({value})'
            return f'{name}({value})', ret
        return self.reference(key)

    def reference(self, key):
        sym = self.scope.get(key)
        if not sym:
            self.fail('unknown symbol ' + key)
        name, typ = sym.name, sym.typ
        if self.accept('('):
            if sym.args is None:
                self.fail('not callable: ' + key)
            types, typ = sym.args
            args = []
            fixed = types[:-1] if sym.sequence else types
            for i, expected in enumerate(fixed):
                if i:
                    self.take(',')
                args.append(self.convert(self.expr(), expected))
            if sym.sequence:
                values = []
                if self.word != ')' and fixed:
                    self.take(',')
                while self.word != ')':
                    seq = self.scope.get(self.word)
                    item = self.expr()
                    if seq and seq.sequence and seq.args is None and item[1] == types[-1]:
                        if values or self.word != ')':
                            self.fail('cannot mix forwarded sequence and scalars')
                        args.append(item[0])
                        break
                    values.append(self.convert(item, types[-1][9:]))
                    if not self.accept(','):
                        break
                if len(args) == len(fixed):
                    args.append('[' + ', '.join(values) + ']')
            self.take(')')
            name += '(' + ', '.join(args) + ')'
        elif self.accept('['):
            if typ in self.dynamic:
                typ = 'array of ' + self.dynamic[typ]
            if not typ.startswith('array of '):
                self.fail('expected array')
            name += '[' + self.expr()[0] + ']'
            self.take(']')
            typ = typ[9:]
        return name, typ

    def convert(self, expr, target):
        value, typ = expr
        if typ in self.dynamic and target == 'array of ' + self.dynamic[typ]:
            return value
        if typ == target:
            return value
        if {typ, target} == {'TExWord', 'TExInteger'}:
            return f'{target}({value})'
        self.fail(f'cannot convert {typ} to {target}')

    def expr(self, minimum=0):
        left, typ = self.atom()
        while PREC.get(self.word, -1) >= minimum:
            op = self.take()
            right, other = self.expr(PREC[op] + 1)
            if op == '>>' and typ == 'TExBits' and other == 'TExInteger':
                left = f'({left} shr {right})'
                continue
            if op == 'IN':
                if other != 'TExBits' or typ != 'TExInteger':
                    self.fail('expected integer IN BITSET')
                left = f'(({right} and (Cardinal(1) shl {left})) <> 0)'
                typ = 'Boolean'
                continue
            if typ != other:
                self.fail(f'incompatible operands for {op}')
            if op in ('&', 'OR'):
                if typ != 'Boolean':
                    self.fail('expected Boolean operands')
                op = 'and' if op == '&' else 'or'
            elif PREC[op] == 1:
                if typ == 'RawByteString' and op in ('<', '>', '<=', '>='):
                    # The guest listing compares KOI8 names in descending byte order.
                    left, right = right, left
                typ = 'Boolean'
                op = '<>' if op == '#' else op
            elif typ == 'TExBits':
                if op not in ('+', '-', '*'):
                    self.fail('unsupported BITSET operation')
                op = {'+': 'or', '-': 'and not', '*': 'and'}[op]
            elif typ != 'TExInteger':
                self.fail('expected INTEGER operands')
            left = f'({left} {op} {right})'
        return left, typ

    def extra_statement(self, ret, pad):
        return None

    def statements(self, ret, pad):
        lines = []
        stops = ('END', 'ELSE', 'ELSIF', 'UNTIL', '|')
        while self.word not in stops:
            op = self.word
            extra = self.extra_statement(ret, pad)
            if extra is not None:
                lines.extend(extra)
            elif self.accept('CASE'):
                value, kind = self.expr()
                if kind not in ('TExInteger', 'TExWord', 'TExChar'):
                    self.fail('expected ordinal CASE expression')
                self.take('OF')
                lines.append(pad + f'case {value} of')
                self.accept('|')
                while True:
                    labels = []
                    while True:
                        low = self.convert(self.atom(), kind)
                        if self.accept('..'):
                            low += '..' + self.convert(self.atom(), kind)
                        labels.append(low)
                        if not self.accept(','):
                            break
                    self.take(':')
                    lines.append(pad + '  ' + ', '.join(labels) + ': begin')
                    lines.extend(self.statements(ret, pad + '    '))
                    lines.append(pad + '  end;')
                    if not self.accept('|'):
                        break
                if self.accept('ELSE'):
                    lines.extend([pad + 'else begin', *self.statements(ret, pad + '  '), pad + 'end;'])
                else:
                    lines.append(pad + "else raise ERangeError.Create('mx CASE');")
                self.take('END')
                lines.append(pad + 'end;')
            elif self.accept('FOR'):
                counter = self.convert(self.atom(), 'TExInteger')
                self.take(':=')
                first = self.convert(self.expr(), 'TExInteger')
                self.take('TO')
                last = self.convert(self.expr(), 'TExInteger')
                self.take('DO')
                lines += [pad + f'for {counter} := {first} to {last} do begin',
                          pad + '  ExKronos.ExCheckpoint;']
                lines.extend(self.statements(ret, pad + '  '))
                self.take('END')
                lines.append(pad + 'end;')
            elif op in ('IF', 'WHILE', 'LOOP', 'REPEAT'):
                self.take()
                if op in ('IF', 'WHILE'):
                    cond = self.convert(self.expr(), 'Boolean')
                    self.take('THEN' if op == 'IF' else 'DO')
                    head = f'if {cond} then' if op == 'IF' else f'while {cond} do'
                else:
                    head = 'while True do' if op == 'LOOP' else 'repeat'
                lines.append(pad + head + (' begin' if op != 'REPEAT' else ''))
                if op != 'IF':
                    lines.append(pad + '  ExKronos.ExCheckpoint;')
                lines.extend(self.statements(ret, pad + '  '))
                if op == 'IF':
                    while self.accept('ELSIF'):
                        cond = self.convert(self.expr(), 'Boolean')
                        self.take('THEN')
                        lines.append(pad + f'end else if {cond} then begin')
                        lines.extend(self.statements(ret, pad + '  '))
                    if self.accept('ELSE'):
                        lines.append(pad + 'end else begin')
                        lines.extend(self.statements(ret, pad + '  '))
                if op == 'REPEAT':
                    self.take('UNTIL')
                    lines.append(pad + 'until ' + self.convert(self.expr(), 'Boolean') + ';')
                else:
                    self.take('END')
                    lines.append(pad + 'end;')
            elif self.accept('RETURN'):
                if ret:
                    lines.append(pad + 'Exit(' + self.convert(self.expr(), ret) + ');')
                else:
                    lines.append(pad + 'Exit;')
            elif self.accept('ASSERT'):
                self.take('(')
                condition = self.convert(self.expr(), 'Boolean')
                code = ''
                if self.accept(','):
                    code = ' '+self.take()
                    if not re.fullmatch(r' (?:[0-9]+|[0-9][0-9A-F]*h)', code):
                        self.fail('expected assertion number')
                self.take(')')
                lines.append(pad + f"if not {condition} then raise ERangeError.Create('mx ASSERT{code}');")
            elif op in ('NEW', 'RESIZE', 'DISPOSE'):
                self.take()
                self.take('(')
                sym = self.scope.get(self.ident())
                if not sym or not sym.resizable:
                    self.fail('expected dynamic array')
                if op == 'DISPOSE':
                    lines.append(pad + sym.name + ' := nil;')
                else:
                    size = '0'
                    if op == 'RESIZE' or self.word != ')':
                        self.take(',')
                        size = self.convert(self.expr(), 'TExInteger')
                    lines.append(pad + f'SetLength({sym.name}, {size});')
                self.take(')')
            elif self.accept('EXIT'):
                lines.append(pad + 'Break;')
            else:
                value, typ = self.atom()
                if self.accept(':='):
                    if typ in self.dynamic or typ.startswith('array of '):
                        self.fail('whole-array assignment requires explicit copy semantics')
                    value += ' := ' + self.convert(self.expr(), typ)
                elif typ:
                    self.fail('expected assignment')
                lines.append(pad + value + ';')
            if not self.accept(';') and self.word not in stops:
                self.fail('expected statement separator')
        return lines

    def type_section(self):
        self.fail('unsupported local TYPE')

    def declarations(self, pad):
        local, nested = [], []
        while self.word in ('VAR', 'PROCEDURE', 'CONST', 'TYPE'):
            if self.accept('TYPE'):
                self.type_section()
                continue
            if self.accept('CONST'):
                local.extend(pad + line for line in self.constants())
                continue
            if self.accept('VAR'):
                local.append(pad + 'var')
                while self.word not in ('BEGIN', 'PROCEDURE', 'VAR', 'CONST', 'TYPE'):
                    keys = [self.ident()]
                    while self.accept(','):
                        keys.append(self.ident())
                    self.take(':')
                    dynamic = self.word == 'DYNARR'
                    typ = self.typ()
                    self.take(';')
                    for var in keys:
                        self.declare(var, Symbol('v_' + var, typ,
                                                 resizable=dynamic or typ in self.dynamic))
                    local.append(pad + '  ' + ', '.join('v_' + k for k in keys) + ': ' + typ + ';')
            else:
                nested.extend(self.procedure(pad + '  ')[2])
        return local, nested

    def procedure(self, pad='', exported=None, guarded=False):
        self.take('PROCEDURE')
        key = self.ident()
        params, ret = self.params()
        shape = (tuple(('' if mode == 'const ' else mode, typ)
                       for _, mode, typ in params), ret)
        if exported is not None:
            if exported.get(key) != shape:
                self.fail('interface mismatch for ' + key)
            name = key
        else:
            name = 'local_' + key
        self.declare(key, Symbol(name, ret, (tuple(t for _, _, t in params), ret),
                                 bool(params and params[-1][1] == 'seq')))
        outer = self.scope
        self.scope = outer.copy()
        decls = []
        for arg, mode, typ in params:
            callback = next((s.args for s in outer.values()
                             if s.typ == 'callback' and s.name == typ), None)
            self.declare(arg, Symbol('p_' + arg, typ, callback, mode == 'seq'))
            if mode == 'seq':
                mode = 'const '
            decls.append(f'{mode}p_{arg}: {typ}')
        if self.module == 'Statistics' and exported is not None:
            decls.insert(0, 'const Snapshot: TSystemSnapshot')
        header = signature(name, '; '.join(decls), ret)
        local, nested = self.declarations(pad)
        if self.word == 'CODE':
            self.fail('machine code requires a runtime implementation')
        if self.word != 'END' or ret:
            self.take('BEGIN')
        body = [pad + header, *local, *nested, pad + 'begin']
        if guarded:
            # The native API defines zero length and rejects ranges outside the array.
            count = 'p_' + params[1][0]
            check = f'({count} < 0)'
            if params[0][2].startswith('array of '):
                check += f' or ({count} > Length(p_{params[0][0]}))'
            body += [f"  if {check} then raise ERangeError.Create('Invalid sort length');",
                     f'  if {count} = 0 then Exit;']
        body.extend(self.statements(ret, pad + '  '))
        self.take('END')
        self.take(key)
        self.take(';')
        self.scope = outer
        return key, header, body + [pad + 'end;', '']


def signature(name, params, result):
    if result:
        return f'function {name}({params}): {result};'
    return f'procedure {name}({params});'


class Definitions(Parser):
    """Native declarations for modules whose implementation is empty."""

    def simple_array(self, module, name):
        # Inline a fixed scalar array type without importing any executable
        # code. Reject unresolved dependencies and recursive types.
        path = self.path.with_name(module+'.d')
        if not path.is_file():
            self.fail('missing definition '+module)
        dep = Definitions(path, {}, typed=self.typed)
        if dep.header('DEFINITION') != module or dep.aliases or dep.import_nodes:
            self.fail('expected independent definition '+module)
        dep.take('TYPE')
        if dep.ident() != name:
            self.fail('expected leading type '+name)
        dep.take('=')
        if dep.word != 'ARRAY':
            self.fail('expected fixed array')
        value = dep.data_type()
        dep.take(';')
        if not re.fullmatch(r'array\[[0-9., ]+\] of (Single|TExInteger|TExChar|TExWord)', value):
            self.fail('unsupported imported array')
        return value

    def constant(self):
        if self.accept('{'):
            lo = self.take()
            hi = self.take() if self.accept('..') else lo
            self.take('}')
            if not lo.isdecimal() or not hi.isdecimal() or not 0 <= int(lo) <= int(hi) < 32:
                self.fail('invalid bit range')
            value = (2 << int(hi)) - (1 << int(lo))
            return f'${value:08X}', 'bits'
        token = self.take()
        if re.fullmatch(r'[0-7]+c', token):
            return '#' + str(int(token[:-1], 8)), 'char'
        if re.fullmatch(r'[0-9][0-9A-Fa-f]*h', token):
            return '$' + token[:-1], 'integer'
        if token.isdecimal():
            return token, 'integer'
        if token in self.scope and self.scope[token].typ == 'type' and self.accept('{'):
            items = []
            while True:
                key = self.ident()
                if key not in self.scope or self.scope[key].typ != 'enum':
                    self.fail('expected enumerated value')
                items.append(self.scope[key].name)
                if not self.accept(','):
                    break
            self.take('}')
            return '['+', '.join(items)+']', 'set'
        if (token in self.scope and self.scope[token].typ == 'type') or (token == 'ADDRESS' and token in self.system_names):
            target = self.scope[token].name if token in self.scope else 'TExAddress'
            self.take('(')
            left, a = self.constant()
            self.take('*')
            right, b = self.constant()
            self.take(')')
            if a != 'integer' or b != 'integer':
                self.fail('expected integer operands')
            return f'{target}({left} * {right})', 'integer'
        if token in self.scope and self.scope[token].typ in ('bits', 'integer', 'char'):
            sym = self.scope[token]
            return sym.name, sym.typ
        self.fail('unsupported constant ' + token)

    def fields(self):
        lines = []
        used, declared = set(), set()
        while self.word not in ('END', '|', 'CASE'):
            names = [self.ident()]
            while self.accept(','):
                names.append(self.ident())
            self.take(':')
            output = []
            for name in names:
                field = 'f_'+name
                if self.typed:
                    if name in declared:
                        self.fail('duplicate field '+name)
                    declared.add(name)
                    while field.casefold() in used:
                        field += '_case'
                    used.add(field.casefold())
                output.append(field)
            lines.append(', '.join(output) + ': ' + self.data_type())
            if not self.accept(';'):
                break
        return ';\n    '.join(lines)

    def data_type(self):
        if self.accept('SET'):
            self.take('OF')
            return 'set of '+self.data_type()
        if self.accept('{'):
            low, a = self.constant()
            self.take('..')
            high, b = self.constant()
            self.take('}')
            if a != 'integer' or b != 'integer':
                self.fail('expected integer subrange')
            return low+'..'+high
        if self.accept('('):
            items = []
            while True:
                member = self.ident()
                name = 'K_'+member
                if any(sym.name.lower() == name.lower() for sym in self.scope.values()):
                    name += '_case'
                self.declare(member, Symbol(name, 'enum'))
                items.append(name)
                if not self.accept(','):
                    break
            self.take(')')
            return '('+', '.join(items)+')'
        if self.accept('RECORD'):
            body = self.fields()
            if self.accept('CASE'):
                self.take(':')
                self.take('INTEGER')
                self.take('OF')
                body += ';\n    case TExInteger of'
                while self.accept('|'):
                    tag = self.take()
                    if not tag.isdecimal():
                        self.fail('expected numeric variant')
                    self.take(':')
                    body += f'\n    {tag}: ({self.fields()});'
                self.take('END')
                self.accept(';')
            self.take('END')
            return 'record\n    ' + body + '\n  end'
        if self.accept('POINTER'):
            self.take('TO')
            if self.word == 'ARRAY':
                # Pascal pointers require a named target type.
                target = self.data_type()
                name = 'TTarget_' + self.key
                self.lines.append(f'  {name} = {target};')
                return '^'+name
            return '^T_' + self.ident()
        if self.accept('ARRAY'):
            bounds = []
            if self.accept('CHAR'):
                bounds.append('0..255')
            else:
                while True:
                    self.take('[')
                    low = self.take()
                    self.take('..')
                    high = self.take()
                    if not low.isdecimal() or not high.isdecimal():
                        self.fail('expected array bounds')
                    bounds.append(low+'..'+high)
                    self.take(']')
                    if not self.accept(','):
                        break
            self.take('OF')
            return 'array[' + ', '.join(bounds) + '] of ' + self.data_type()
        if self.accept('DYNARR'):
            self.take('OF')
            return 'array of '+self.data_type()
        if self.accept('PROC'):
            return 'procedure()'
        if self.accept('PROCEDURE'):
            args = []
            if not self.accept('('):
                return 'procedure()'
            while self.word != ')':
                mode = 'var ' if self.accept('VAR') else ''
                if self.accept('SEQ'):
                    mode, prefix = 'const ', 'array of '
                elif self.accept('ARRAY'):
                    self.take('OF')
                    prefix = 'array of '
                    mode = mode or 'const '
                else:
                    prefix = ''
                args.append(f'{mode}p{len(args)}: {prefix}{self.data_type()}')
                if not self.accept(','):
                    break
            self.take(')')
            if self.accept(':'):
                return 'function('+'; '.join(args)+'): '+self.data_type()
            return 'procedure('+'; '.join(args)+')'
        key = self.ident()
        if self.aliases.get(key) == 'SYSTEM':
            self.take('.')
            key = self.ident()
            if key == 'ADDRESS':
                return 'TExAddress'
        elif key in self.aliases:
            self.take('.')
            return self.simple_array(self.aliases[key], self.ident())
        if key == 'ADDRESS' and key in self.system_names:
            return 'TExAddress'
        if key == 'REAL':
            return 'Single'
        if key == 'STRING':
            self.buffer = True
            return 'TExStringBuffer'
        if key in TYPES:
            return TYPES[key]
        if key in self.scope and self.scope[key].typ == 'type':
            return self.scope[key].name
        self.fail('unsupported type '+key)

    def emit(self):
        module = self.header('DEFINITION')
        self.lines = [f'unit Ex{module};', '{$mode objfpc}{$H+}', 'interface', 'uses ExKronos;']
        if self.accept('FROM'):
            self.take('SYSTEM')
            self.take('IMPORT')
            self.take('ADDRESS')
            self.take(';')
            self.system_names.add('ADDRESS')
        self.buffer = False
        pending = {}
        while self.word != 'END':
            section = self.take()
            if section not in ('CONST', 'TYPE'):
                self.fail('unsupported section '+section)
            self.lines.append(section.lower())
            while self.word not in ('CONST', 'TYPE', 'END'):
                self.key = self.ident()
                # MX permits an opaque name before a recursive record. Pascal
                # needs the pointer definition in that earlier position.
                if self.typed and section == 'TYPE' and self.accept(';'):
                    self.declare(self.key, Symbol('T_'+self.key, 'type'))
                    pending[self.key] = len(self.lines)
                    self.lines.append('')
                    continue
                self.take('=')
                if self.key in pending:
                    if section != 'TYPE' or self.word != 'POINTER':
                        self.fail('expected forward pointer definition')
                    value = self.data_type()
                    self.take(';')
                    self.lines[pending.pop(self.key)] = f'  T_{self.key} = {value};'
                    continue
                if section == 'TYPE':
                    name, kind = 'T_'+self.key, 'type'
                    value = self.data_type()
                else:
                    name = 'K_'+self.key
                    value, kind = self.constant()
                    while self.accept('+'):
                        right, other = self.constant()
                        if kind != 'bits' or other != kind:
                            self.fail('expected bitset union')
                        value += ' or '+right
                self.take(';')
                if any(sym.name.lower() == name.lower() for sym in self.scope.values()):
                    name += '_case'
                self.declare(self.key, Symbol(name, kind))
                self.lines.append(f'  {name} = {value};')
            if pending:
                self.fail('unresolved forward type '+next(iter(pending)))
        self.take('END')
        self.take(module)
        self.take('.')
        impl = Parser(self.path.with_suffix('.m'), {}, typed=self.typed)
        if impl.header('IMPLEMENTATION') != module or module != self.path.stem:
            impl.fail('module name mismatch')
        if any(dep != 'SYSTEM' for dep in impl.aliases.values()):
            impl.fail('implementation requires initialization of imports')
        if self.typed:
            impl.accept('BEGIN')
        impl.take('END')
        impl.take(module)
        impl.take('.')
        if self.buffer:
            self.lines.insert(4, 'type TExStringBuffer = array of TExChar;')
        return '\n'.join(self.lines+['implementation', 'end.', ''])


DEFINITIONS = [SYS / 'def' / ('def'+name) for name in
               'BMG CPD Code Font Keyboard Plotter Printer Request Screen Tasks Terminal'.split()]
DEFINITIONS += [SYS / 'cool' / name for name in ('coolDefs', 'coolSym')]


def collation(impl, exports, public, private):
    """Adapt the CODE comparators and generate both tables from Sorts.ini."""
    signature = ((('', 'array of TExChar'),)*2, 'TExInteger')
    names = {'str_comp': 'str_comp', 'abc_comp': 'abc_comp', 'ABC_comp': 'abc_comp_folded'}
    for key, name in names.items():
        if exports.get(key) != signature:
            impl.fail('unexpected comparator '+key)
        public.append(f'function {name}(const A,B: array of TExChar): TExInteger;')
    impl.take('TYPE')
    impl.take('TABLE')
    while impl.word != 'CONST':
        impl.take()
    impl.take('CONST')
    order = list(range(256))
    folded = order.copy()
    for key, offset in [('rus', 0o340), ('RUS', 0o300)]:
        impl.take(key)
        impl.take('=')
        literal = impl.take()
        impl.take(';')
        if not re.fullmatch("'[а-яА-Я]{32}'", literal):
            impl.fail('unexpected collation alphabet')
        for i, byte in enumerate(literal[1:-1].encode('koi8-r')):
            order[byte] = offset+i
            folded[byte] = 0o300+i
    for i in range(97, 123):
        folded[i] = i-32
    for name, table in [('LetterOrder', order), ('FoldedOrder', folded)]:
        private.append(f'const {name}: array[0..255] of Byte = (')
        private.append(',\n'.join('  '+','.join(map(str,table[i:i+16])) for i in range(0,256,16))+');')
    private.append((ROOT/'runtime/exsortstrings.inc').read_text())


def callback_module(d, impl):
    """Turn exported procedure variables into a caller-owned callback table."""
    d.take('VAR')
    callbacks = {}
    while d.word != 'END':
        key = d.ident()
        d.take(':')
        typ = d.data_type()
        if not typ.startswith(('function(', 'procedure(')) or key in callbacks:
            d.fail('expected unique procedure variable')
        callbacks[key] = typ
        d.take(';')
    d.take('END')
    d.take(d.module)
    d.take('.')
    if impl.module != d.module:
        impl.fail('module name mismatch')
    impl.take('TYPE')
    impl.take('WORD')
    impl.take('=')
    if impl.aliases.get(impl.ident()) != 'SYSTEM':
        impl.fail('expected SYSTEM')
    impl.take('.')
    impl.take('WORD')
    impl.take(';')
    impl.declare('TRUE', Symbol('True', 'Boolean'))
    impl.declare('FALSE', Symbol('False', 'Boolean'))
    bodies = []
    while impl.word == 'PROCEDURE':
        bodies.extend(impl.procedure()[2])
    impl.take('BEGIN')
    init = []
    for _ in range(len(callbacks)):
        key = impl.ident()
        if key not in callbacks:
            impl.fail('unknown procedure variable '+key)
        impl.take(':=')
        if impl.accept('WORD'):
            # Do not cast a zero-argument routine to an incompatible signature.
            impl.take('(')
            impl.take('empty')
            impl.take(')')
            target = 'unset_'+key
            typ = callbacks[key]
            header = typ.replace('(', ' '+target+'(', 1)
            bodies.extend([header+';', 'begin'])
            if typ.startswith('function'):
                bodies.append('  Result := Default('+typ.split('): ')[1]+');')
            bodies.extend(['  local_empty();', 'end;', ''])
        else:
            target = impl.reference(impl.ident())[0]
        init.append(f'  Hooks.f_{key} := @{target};')
        impl.take(';')
    impl.take('END')
    impl.take(d.module)
    impl.take('.')
    if len(set(x.split(' :=')[0] for x in init)) != len(callbacks):
        impl.fail('duplicate callback initialization')
    header = 'procedure Init(out Hooks: TCallbacks);'
    return '\n'.join([f'unit Ex{d.module};', '{$mode objfpc}', 'interface', 'uses ExKronos;',
                      'type TCallbacks = record',
                      *[f'  f_{key}: {typ};' for key, typ in callbacks.items()],
                      'end;', header, 'implementation', 'uses SysUtils;', *bodies,
                      header, 'begin', *init, 'end;', 'end.', ''])


def translate(base, sorts=False, strings=False, *, typed=False):
    sorts = sorts or base.resolve() == SYS/'api/Sorts'
    strings = strings or base.resolve() == SYS/'pure/Strings'
    symbols = {}
    implementation = Parser(base.with_suffix('.m'), symbols, strings, typed=typed)
    implementation.header('IMPLEMENTATION')
    empty = implementation.word == 'END'
    if typed and not implementation.import_nodes and implementation.word == 'BEGIN':
        from itertools import chain
        lookahead = next(implementation.tokens)
        implementation.tokens = chain([lookahead], implementation.tokens)
        empty = lookahead[0] == 'END'
    if empty and base.resolve() not in (SYS/'def/defCodes', SYS/'def/defErrors'):
        return Definitions(base.with_suffix('.d'), {}, typed=typed).emit()
    d = Definitions(base.with_suffix('.d'), symbols, strings, typed=typed)
    module = d.header('DEFINITION')
    if module == 'myEditor':
        return callback_module(d, implementation)
    public, exports = [], {}
    while d.word != 'END':
        if d.accept('CONST'):
            public.extend(d.constants())
        elif d.accept('TYPE'):
            while d.word != 'PROCEDURE':
                public.append(d.callback())
        else:
            d.take('PROCEDURE')
            name = d.ident()
            params, ret = d.params()
            if strings and name in NATIVE_STRINGS:
                # Use the .d parameter order; mixed format arguments retain native types.
                decl = []
                for arg, mode, typ in params:
                    if mode == 'seq':
                        mode, typ = 'const ', 'array of const'
                    elif not mode and typ.startswith('array of '):
                        mode = 'const '
                    decl.append(f'{mode}p_{arg}: {typ}')
                public.append(signature(name, '; '.join(decl), ret))
            exports[name] = (tuple((mode, typ) for _, mode, typ in params), ret)
    d.take('END')
    d.take(module)
    d.take('.')
    impl = implementation
    if base.stem != module:
        d.fail('expected module ' + base.stem)
    if impl.module != module:
        impl.fail('expected module ' + module)
    private = []
    if module == 'Statistics':
        # A snapshot is passed explicitly, so the caller chooses the task.
        for field in ('version', 'timer', 'tick', 'memtop', 'core', 'total', 'free'):
            impl.declare('osKernel.'+field, Symbol('Snapshot.'+field, 'TExInteger'))
        impl.declare('osFiles.statistic', Symbol('Snapshot.Statistic', '', (('TExInteger',)*4, '')))
    while impl.accept('TYPE'):
        while impl.word not in ('PROCEDURE', 'TYPE', 'CONST', 'VAR', 'END'):
            key = impl.ident()
            impl.take('=')
            if impl.word != 'DYNARR':
                impl.fail('unsupported type declaration')
            array = impl.typ()
            impl.take(';')
            name = 'TDyn_' + key
            impl.declare(key, Symbol(name, 'dynamic'))
            impl.dynamic[name] = array[9:]
            private.append(f'type {name} = {array};')
    while impl.accept('CONST'):
        private.extend(impl.constants())
    slots = 0
    while impl.accept('VAR'):
        while impl.word not in ('PROCEDURE', 'BEGIN', 'END', 'VAR'):
            keys = [impl.ident()]
            while impl.accept(','):
                keys.append(impl.ident())
            impl.take(':')
            typ = impl.typ()
            fields = {'TExInteger': 'IntValue', 'TExWord': 'WordValue'}
            if typ not in fields:
                impl.fail('unsupported module global ' + typ)
            impl.take(';')
            for key in keys:
                ref = f"ExLoader.GlobalSlot('{module}', {slots})^.{fields[typ]}"
                impl.declare(key, Symbol(ref, typ))
                slots += 1
    expected = {'quick', 'quickw', 'heap', 'heapw'} if sorts else set(exports)
    if strings:
        if set(exports) != STRING_PROCS | NATIVE_STRINGS:
            d.fail('unexpected Strings interface')
        expected = STRING_PROCS
    done = set()
    while impl.word == 'PROCEDURE':
        key, header, body = impl.procedure(exported=exports, guarded=sorts)
        done.add(key)
        public.append(header)
        private.extend(body)
        if sorts and done == expected:
            break
    # The initialization body belongs to each task, never to a Pascal unit's
    # process-wide initialization section.
    task_bound = bool(slots) or (not sorts and impl.word == 'BEGIN')
    if task_bound:
        public.append('procedure RegisterNative(Loader: TExLoader);')
        init = 'nil'
        if impl.accept('BEGIN'):
            init = '@InitNative'
            private.extend(['procedure InitNative(Task: TExTask);', 'begin'])
            private.extend(impl.statements('', '  '))
            private.extend(['end;', ''])
        imports = ', '.join(f"'{n}'" for n in dict.fromkeys(impl.aliases.values())
                            if n != 'SYSTEM')
        private.extend(['procedure RegisterNative(Loader: TExLoader);', 'begin',
                        f"  Loader.RegisterModule('{module}', [{imports}], {slots}, {init});",
                        'end;'])
    if not sorts and impl.word != 'END':
        impl.fail('unsupported module declaration or initialization')
    if expected != done:
        impl.fail('missing procedures ' + ', '.join(sorted(expected - done)))
    if sorts:
        collation(impl, exports, public, private)
    else:
        impl.take('END')
        impl.take(module)
        impl.take('.')
    units = ['SysUtils']
    if 'Strings' in impl.aliases.values():
        units.extend(['ExStrings', 'ExFormats'])
    if strings:
        units.append('ExFormats')
        for part in ('exstrings.inc', 'exstringscan.inc'):
            private.append((ROOT / 'runtime' / part).read_text(encoding='utf8'))
    return '\n'.join(['// Generated by tools/m2pas.py. Do not edit.',
                      'unit Ex' + module + ';', '{$mode objfpc}{$B-}', 'interface',
                      'uses ExKronos, ExMetrics;' if module == 'Statistics' else
                      'uses ExKronos, ExLoader;' if task_bound else 'uses ExKronos;',
                      '', *public, '', 'implementation',
                      'uses ' + ', '.join(units) + ';',
                      '', *private, 'end.', ''])


class ProgramParser(Parser):
    """Map qualified mx imports to a small, typed task API."""
    chars = 'array of TExChar'
    integer = 'TExInteger'
    char = 'TExChar'
    file = 'TExBIO'
    api = {
        'tskArgs.words': Symbol('Task.Args.Words', 'array of string'),
        'tskArgs.flag': Symbol('Task.Args.Flag', 'Boolean', ((char, char), 'Boolean')),
        'tskEnv.get_str': Symbol('Mx.GetStr', '', ((chars, 'TMxString'), '')),
        'tskEnv.done': Symbol('Mx.EnvDone', 'Boolean'),
        'ASCII.CR': Symbol('#13', char),
        'ASCII.LF': Symbol('#10', char),
        'defErrors.no_data': Symbol('K_no_data', 'Cardinal'),
        'BIO.cd': Symbol('Mx.CurrentDir', file),
        'BIO.du': Symbol('Mx.DiskUsage', '', ((file, integer, integer), '')),
        'BIO.done': Symbol('Mx.Done', 'Boolean'),
        'BIO.error': Symbol('Mx.Error', 'Cardinal'),
        'BIO.mkdir': Symbol('Mx.MakeDir', '', (('string', 'Boolean'), '')),
        'BIO.open': Symbol('Mx.Open', '', ((file, 'string', char), '')),
        'BIO.close': Symbol('Mx.Close', '', ((file,), '')),
        'BIO.eof': Symbol('Mx.Eof', integer, ((file,), integer)),
        'BIO.get': Symbol('Mx.Get', '', ((file, chars, integer), '')),
        'BIO.put': Symbol('Mx.Put', '', ((file, chars, integer), '')),
        'BIO.getch': Symbol('Mx.GetCh', '', ((file, char), '')),
        'BIO.putch': Symbol('Mx.PutCh', '', ((file, char), '')),
        'StdIO.in': Symbol('Task.IO.Input', file),
        'StdIO.out': Symbol('Mx.StdOut', file),
        'StdIO.is_tty': Symbol('Mx.IsTty', 'Boolean', ((file,), 'Boolean')),
        'StdIO.print': Symbol('Mx.Print', '', ((chars, 'array of const'), ''), True),
        'Terminal.print': Symbol('Mx.Print', '', ((chars, 'array of const'), ''), True),
        'Terminal.perror': Symbol('Mx.PError', '', (('Cardinal', chars, 'array of const'), ''), True),
    }

    def typ(self):
        if self.accept('STRING'):
            return 'TMxString'
        if self.aliases.get(self.word) == 'BIO':
            self.take()
            self.take('.')
            self.take('FILE')
            return self.file
        if self.accept('ARRAY'):
            if self.accept('['):
                self.take('0')
                self.take('..')
                bound = self.convert(self.expr(), self.integer)
                self.take(']')
                self.take('OF')
                self.take('CHAR')
                return f'array[0..{bound}] of TExChar'
            self.take('OF')
            return 'array of ' + self.typ()
        return super().typ()

    def atom(self):
        if self.accept('NOT'):
            return '(not ' + self.convert(self.atom(), 'Boolean') + ')', 'Boolean'
        if self.accept('HALT'):
            code = '0'
            if self.accept('('):
                code, typ = self.expr()
                if typ not in (self.integer, 'Cardinal'):
                    self.fail('expected integer exit status')
                self.take(')')
            return f'Mx.Stop({code})', ''
        if self.word.startswith(("'", '"')):
            data = bytearray()
            while self.word.startswith(("'", '"')):
                try:
                    data.extend(self.word[1:-1].encode('koi8-r'))
                except UnicodeEncodeError:
                    self.fail('literal outside KOI8-R')
                self.take()
            if len(data) == 1:
                return f'#{data[0]}', self.char
            return ''.join(f'#{b}' for b in data) + '#0', self.chars
        if self.word in self.aliases:
            module = self.aliases[self.take()]
            self.take('.')
            key = module + '.' + self.ident()
            if key not in self.api:
                self.fail('unsupported import ' + key)
            self.scope[key] = self.api[key]
            return self.reference(key)
        return super().atom()

    def convert(self, expr, target):
        value, typ = expr
        if target == self.chars and typ == self.char:
            return f'MxChars({value})'
        if target == self.char and typ == self.chars and value == '#0':
            return '#0'
        if target == self.chars and typ == 'string':
            return f'MxChars({value})'
        if target == self.chars and typ.startswith('array['):
            return value
        if target == 'const':
            if typ in (self.chars, 'TMxString'):
                return f'ExFormats.ByteStringOf({value})'
            if typ in ('string', self.integer, self.char):
                return value
        return super().convert(expr, target)

    runtime = 'TMxRuntime'
    units = ''
    type_lines = ()
    unused_imports = ()

    def translate(self):
        module = self.header()
        for dep in self.aliases.values():
            if self.typed and dep == 'SYSTEM':
                continue
            if dep not in self.unused_imports and not any(key.startswith(dep + '.') for key in self.api):
                self.fail('unsupported import ' + dep)
        self.dynamic['TMxString'] = self.char
        for key in ('TRUE', 'FALSE'):
            self.declare(key, Symbol(key.title(), 'Boolean'))
        local, nested = self.declarations('')
        self.take('BEGIN')
        body = self.statements('', '      ')
        self.take('END')
        self.take(module)
        self.take('.')
        if self.word != '<eof>':
            self.fail('trailing input')
        unit = 'ExMx' + module
        run = 'procedure Run(Task: TExTask);'
        lines = [f'unit {unit};', '{$mode objfpc}{$H+}{$B-}', 'interface',
                 'uses ExLoader;', run, 'implementation',
                 f'uses SysUtils, ExKronos, ExBIO, ExDefErrors, ExFormats, ExMxRuntime{self.units};',
                 *self.type_lines,
                 run, f'var Mx: {self.runtime};', *local, *nested, 'begin',
                 f'  Mx := {self.runtime}.Create(Task);', '  try', '    try', *body,
                 '    except', '      on EMxStop do ;', '    end;', '  finally',
                 '    Mx.Free;', '  end;', 'end;', 'end.', '']
        return unit, '\n'.join(lines)


class TreeParser(ProgramParser):
    """Structured programs using the fsWalk directory and metadata bindings."""
    runtime = 'TMxListing'
    units = ', ExMxListing, ExFsWalk, ExTime'
    unused_imports = ('Heap', 'lowLevel')
    text = 'RawByteString'
    node = 'TWalkNode'
    tree = 'TWalkTree'
    user = 'TMxUser'
    bit = 'TExBits'
    integer = ProgramParser.integer
    char = ProgramParser.char

    def __init__(self, path, symbols, *, typed=False):
        super().__init__(path, symbols, typed=typed)
        self.api = dict(self.api)
        self.type_lines = []
        self.alias_types = {}
        self.records = {self.user: dict(usr=self.integer, gro=self.integer,
                                        name=self.text, done='Boolean')}
        self.pointers = set()
        self.level = 0
        self.locals = set()
        self.bind()

    def bind(self):
        s, i, b, t, f = self.text, self.integer, 'Boolean', self.tree, self.node

        def bind(key, name, result, *args, seq=False):
            if seq:
                args += ('array of const',)
            self.api[key] = Symbol(name, result, (args, result), seq)

        for key, name, typ in [
                ('defErrors.ok', 'K_ok', i), ('defErrors.bad_parm', 'K_bad_parm', i),
                ('BIO.ename', 'Mx.EName', s), ('BIO.error', 'Mx.LastError', i),
                ('fsWalk.error', 'Mx.LastError', i), ('fsWalk.done', 'Mx.Done', b),
                ('fsWalk.pos', 'Mx.ErrorPos', i)]:
            self.api[key] = Symbol(name, typ)
        for key, mask in dict(e_dir=1, e_hidden=2, e_esc=4, run_priv=16384,
                              run_uid=32768, is_tty=8, is_disk=16, is_spec=32).items():
            self.api['BIO.' + key] = Symbol(f'TExBits({mask})', self.bit)
        for attr in ('links', 'inode', 'gid', 'uid', 'pro', 'ctime', 'wtime'):
            self.api['BIO.a_' + attr] = Symbol('attr_' + attr, 'TWalkAttr')
        bind('fsWalk.walk', 'Mx.Walk', '', t, s, b)
        bind('fsWalk.next_dir', 'Mx.NextDir', b, t)
        bind('fsWalk.dpath', 'Mx.DirPath', '', t, s)
        bind('fsWalk.dir', 'Mx.Directory', f, t)
        bind('fsWalk.next_entry', 'Mx.NextEntry', b, t, s, self.bit)
        bind('fsWalk.dispose', 'Mx.FinishWalk', '', t)
        bind('BIO.fopen', 'Mx.OpenNode', '', f, f, s, s)
        bind('BIO.get_attr', 'Mx.GetAttr', '', f, 'TWalkAttr', 'attrvalue')
        bind('BIO.kind', 'Mx.NodeKind', self.bit, f)
        bind('BIO.eof', 'Mx.NodeSize', i, f)
        bind('BIO.close', 'Mx.CloseNode', '', f)
        bind('Users.get_user', 'Mx.GetUser', '', self.user)
        bind('Users.get_group', 'Mx.GetGroup', '', self.user)
        bind('Time.time', 'ExTime.Clock', i)
        bind('Time.unpack', 'ExTime.Unpack', '', i, i, i, i, i, i, i)
        bind('Time.scan_date', 'ExTime.ScanDate', '', i, s, b)
        bind('tskArgs.flag', 'Mx.ListFlag', b, self.char, self.char)
        bind('tskArgs.string', 'Mx.ArgString', b, s, s)
        bind('Lexicon.perror', 'Mx.MessageText', '', s, i, s)
        bind('Terminal.perror', 'Mx.Report', '', i, s, seq=True)
        for key in ('set_color', 'set_cursor', 'set_awp'):
            bind('Terminal.' + key, 'Mx.' + key, '', i)
        bind('StdIO.print', 'Mx.OutputText', '', s, seq=True)
        bind('Strings.append', 'Mx.AppendText', '', s, s, seq=True)
        bind('Strings.print', 'Mx.SetText', '', s, s, seq=True)
        bind('Strings.len', 'Length', i, s)
        bind('Strings.copy', 'Mx.CopyText', '', s, s)
        bind('Strings.sub_arr', 'Mx.SubText', '', s, s, i, i)

    def declare(self, key, sym):
        if key.lower() in self.locals:
            self.fail('conflicting name ' + key)
        self.scope[key] = sym
        if sym.args is None:
            self.locals.add(key.lower())

    def procedure(self, *args, **kwargs):
        outer = self.locals
        self.locals = set()
        self.level += 1
        result = super().procedure(*args, **kwargs)
        self.level -= 1
        self.locals = outer
        return result

    def type_section(self):
        if self.level:
            self.fail('nested record types unsupported')
        if not self.type_lines:
            self.type_lines.append('type')
        while self.word not in ('CONST', 'VAR', 'PROCEDURE', 'BEGIN'):
            key = self.ident()
            self.take('=')
            if self.accept('POINTER'):
                self.take('TO')
                typ = 'Tmx_' + self.ident()
                self.pointers.add(typ)
                self.type_lines.append(f'  {typ} = class;')
            elif self.accept('RECORD'):
                typ = 'Tmx_' + key
                if typ not in self.pointers:
                    self.fail('expected pointer-backed record')
                fields = self.records[typ] = {}
                self.type_lines.append(f'  {typ} = class')
                while not self.accept('END'):
                    name = self.ident()
                    self.take(':')
                    fields[name] = self.typ()
                    self.take(';')
                    self.type_lines.append(f'    m_{name}: {fields[name]};')
                self.type_lines.append('  end;')
            elif self.accept('DYNARR'):
                self.take('OF')
                typ = 'Tmx_' + key
                self.dynamic[typ] = self.typ()
                self.type_lines.append(f'  {typ} = array of {self.dynamic[typ]};')
            else:
                typ = self.typ()
            self.alias_types[key] = typ
            self.take(';')

    def typ(self):
        if self.word in self.alias_types:
            return self.alias_types[self.take()]
        if self.accept('STRING'):
            return self.text
        if self.accept('ARRAY'):
            if self.accept('['):
                self.take('0')
                self.take('..')
                self.convert(self.expr(), self.integer)
                self.take(']')
            self.take('OF')
            self.take('CHAR')
            return self.text
        if self.word in self.aliases:
            module = self.aliases[self.take()]
            self.take('.')
            typ = {'BIO.FILE': self.node, 'fsWalk.TREE': self.tree,
                   'Users.USER': self.user}.get(module + '.' + self.ident())
            if not typ:
                self.fail('unknown external type')
            return typ
        return super().typ()

    def atom(self):
        if self.word in ('+', '-'):
            sign = self.take()
            return '(' + sign + self.convert(self.atom(), self.integer) + ')', self.integer
        if self.accept('MAX'):
            self.take('(')
            self.take('INTEGER')
            self.take(')')
            return 'High(TExInteger)', self.integer
        if self.accept('NIL'):
            if len(self.pointers) != 1:
                self.fail('ambiguous pointer')
            return 'nil', next(iter(self.pointers))
        if self.accept('{'):
            mask = 0
            while self.word != '}':
                n = self.take()
                if not n.isdigit() or int(n) > 31:
                    self.fail('invalid bit')
                mask |= 1 << int(n)
                if not self.accept(','):
                    break
            self.take('}')
            return f'TExBits({mask})', self.bit
        if self.word.startswith(("'", '"')):
            quoted_char = self.word.startswith("'")
            chunks = []
            while self.word.startswith(("'", '"')):
                chunks.append(self.take()[1:-1])
            data = ''.join(chunks)
            terminated = self.accept('0c')
            if len(data) == 1 and not terminated and quoted_char:
                return '#' + str(ord(data)), self.char
            return "'" + data.replace("'", "''") + "'", self.text
        if self.word in self.aliases:
            alias = self.word
            if alias in self.scope and self.scope[alias].name.startswith('m_'):
                return self.reference(self.take())
            if self.aliases[alias] == 'Terminal':
                self.take()
                self.take('.')
                key = self.ident()
                if key == 'state':
                    self.take('^')
                    self.take('.')
                    field = self.ident()
                    if field not in ('columns', 'min_color'):
                        self.fail('unsupported terminal state')
                    return 'Mx.' + field, self.integer
                key = 'Terminal.' + key
                if key not in self.api:
                    self.fail('unsupported import ' + key)
                self.scope[key] = self.api[key]
                return self.reference(key)
        return super().atom()

    def reference(self, key):
        sym = self.scope.get(key)
        if sym and sym.typ == self.text and self.accept('['):
            index = self.convert(self.expr(), self.integer)
            self.take(']')
            return f'{sym.name}[1+{index}]', self.char
        value, typ = super().reference(key)
        if self.accept('^') and typ not in self.pointers:
            self.fail('expected pointer')
        while typ in self.records and self.accept('.'):
            field = self.ident()
            if field not in self.records[typ]:
                self.fail('unknown field ' + field)
            value += '.m_' + field
            typ = self.records[typ][field]
        return value, typ

    def convert(self, expr, target):
        value, typ = expr
        if typ == self.text and target == 'const':
            return f'RawByteString({value})'
        if target == self.char and typ == self.text and len(value) == 3 and value[0] == "'":
            return value
        if target == self.text and typ == self.char:
            return f'RawByteString({value})'
        if target == self.text and typ == 'string':
            return f'Mx.EncodeName({value})'
        if target == 'attrvalue' and typ in (self.integer, self.bit):
            return value
        return super().convert(expr, target)

    def extra_statement(self, ret, pad):
        if self.accept('WITH'):
            value, typ = self.atom()
            if typ not in self.records:
                self.fail('expected record')
            self.take('DO')
            outer = self.scope
            self.scope = outer.copy()
            for key, field in self.records[typ].items():
                self.scope[key] = Symbol('m_' + key, field)
            lines = [pad + f'with {value} do begin', *self.statements(ret, pad + '  '), pad + 'end;']
            self.scope = outer
            self.take('END')
            return lines
        if self.word in ('NEW', 'RESIZE', 'DISPOSE'):
            op = self.take()
            self.take('(')
            sym = self.scope.get(self.ident())
            if not sym:
                self.fail('unknown allocation target')
            v = sym.name
            if sym.typ in self.pointers and op == 'NEW':
                line = f'{v} := {sym.typ}.Create; Mx.Track({v});'
            elif sym.typ in self.pointers and op == 'DISPOSE':
                line = f'Mx.Release({v}); {v} := nil;'
            elif sym.typ in self.dynamic and op == 'DISPOSE':
                line = f'{v} := nil;'
            elif sym.typ in self.dynamic:
                self.take(',')
                size = self.convert(self.expr(), self.integer)
                line = f'SetLength({v}, {size});'
            else:
                self.fail('unsupported allocation')
            self.take(')')
            return [pad + line]
        return None


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('module', nargs='?', type=Path, help='path to module without suffix')
    cli.add_argument('--out', type=Path, default=ROOT / 'build/generated')
    cli.add_argument('--program', action='store_true', help='translate a standalone MODULE (.m)')
    args = cli.parse_args()
    if args.program and not args.module:
        cli.error('--program requires a source file')
    jobs = [(args.module, False)] if args.module else [
        (SYS / 'pure/ASCII', False), (SYS / 'api/Sorts', True),
        (SYS / 'lib/Statistics', False), (SYS / 'lib/myEditor', False),
        (SYS / 'os/deBug', False),
        (SYS / 'def/defCodes', False), (SYS / 'def/defErrors', False),
        (SYS / 'pure/Strings', False), (ROOT / 'tests/guest/ArrProbe', False),
        (ROOT / 'tests/guest/FmtProbe', False)]
    if not args.module:
        jobs += [(base, False) for base in DEFINITIONS]
    try:
        if args.program:
            parser = ProgramParser(args.module, {})
            parser.header()
            cls = TreeParser if 'fsWalk' in parser.aliases.values() else ProgramParser
            name, source = cls(args.module, {}).translate()
            output = {name.lower() + '.pas': source}
        else:
            output = {
                f'ex{base.stem.lower()}.pas': translate(base, partial, not args.module and base.stem == 'Strings')
                for base, partial in jobs
            }
    except (TranslationError, OSError) as error:
        sys.exit(str(error))
    args.out.mkdir(parents=True, exist_ok=True)
    for name, source in output.items():
        (args.out / name).write_text(source, encoding='utf8')
        print(name, len(source.splitlines()), 'lines')
    if not args.module:
        print('Strings generated:', ', '.join(sorted(STRING_PROCS)))
        print('Strings native:', ', '.join(sorted(NATIVE_STRINGS)))
        print('Sorts: four generated sorts and three native KOI8-R comparators.')


if __name__ == '__main__':
    main()
