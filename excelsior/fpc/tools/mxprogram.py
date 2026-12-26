"""Generate Pascal control flow for mx programs with imported value types.

Unlike ProgramParser, dependencies are passed in at Run time. Keep import
names case sensitive and never infer an import from an undeclared name.
"""
import re
from m2pas import Parser, SYS, lex

PREC = {'OR': 1, '&': 2, '=': 3, '#': 3, '<': 3, '>': 3, '<=': 3, '>=': 3,
        'IN': 3, '+': 4, '-': 4, '*': 5, '/': 5, 'DIV': 5, 'MOD': 5,
        '>>': 5, '<<': 5}
SCALARS = 'INTEGER BITSET BOOLEAN WORD CARDINAL CHAR STRING ADDRESS PROC'.split()
BUILTINS = set(SCALARS + 'HALT ASSERT INC DEC INCL EXCL ORD CHR ABS ODD HIGH LEN SIZE BYTES ADR NEW RESIZE DISPOSE CAP MIN MAX'.split())
STOPS = {'END', 'ELSE', 'ELSIF', 'UNTIL', '|'}
SECTIONS = {'VAR', 'CONST', 'TYPE', 'PROCEDURE', 'BEGIN', 'END'}


def quote(s):
    return "'" + s.replace("'", "''") + "'"


def indent(lines):
    return ['  '+s for s in lines]


class Program(Parser):
    def __init__(self, path):
        super().__init__(path, {})
        if path.resolve() == SYS/'util/major/diff.m':
            # diff starts its word scan at ADR(buffer)-1. With no full
            # word the sentinel precedes the first read. Compare bytes.
            tokens = [(self.word,self.line),*self.tokens]
            for i,(word,line) in enumerate(tokens):
                if word=='IF' and [t for t,_ in tokens[i:i+4]]==['IF','NOT','log','THEN']:
                    tokens[i+3:i+3] = [(w,line) for w in ('&','(','len','>=','4',')')]
                    break
            self.tokens = iter(tokens)
            self.word,self.line = next(self.tokens)
        self.types = {name: "Scalar("+quote(name)+")" for name in SCALARS}
        self.required = set()
        self.procs = {}
        self.module_callbacks = set()
        self.driver_callbacks = set()
        self.thread_callbacks = set()
        self.imported_values = set()
        self.seq = 0
        self.loops = 0

    def unique(self, prefix):
        self.seq += 1
        return f'{prefix}{self.seq}'

    def ident(self):
        name = super().ident()
        if self.accept('?'):
            name += '?'
        return name

    def imports(self):
        while self.word in ('FROM', 'IMPORT'):
            base = self.ident() if self.accept('FROM') else None
            self.take('IMPORT')
            if self.accept('FROM'):
                module = self.ident()
                d = self.path.with_name(module+'.d')
                if not d.exists():
                    self.fail('missing interface '+module)
                tokens = [w for w, _ in lex(d)]
                for i,w in enumerate(tokens):
                    if w == 'PROCEDURE' and tokens[i+1].isidentifier():
                        self.external[tokens[i+1]] = module+'.'+tokens[i+1]
                for fields in re.findall(r'VAR\s+([^()]+?)(?=PROCEDURE|END)', ' '.join(tokens)):
                    for group in fields.split(';'):
                        if ':' in group:
                            for key in group.split(':')[0].split(','):
                                self.external[key.strip()] = module+'.'+key.strip()
                self.take(';')
                continue
            while True:
                key = self.ident()
                if base:
                    self.external[key] = base+'.'+key
                    if base == 'Model' and key == 'SigTypes':
                        for tag in 'power fantom fixed'.split():
                            self.external[tag] = base+'.'+tag
                    if base == 'Model' and key == 'Objects':
                        for tag in 'signal pin externalpin chip chiptype conductor bus picture'.split():
                            self.external[tag] = base+'.'+tag
                else:
                    self.aliases[key] = self.ident() if self.accept(':') else key
                if not self.accept(','):
                    break
            self.take(';')

    def symbol(self, key):
        if key in self.scope or key in self.procs:
            return None
        if key in self.aliases:
            self.take('.')
            return self.aliases[key]+'.'+self.ident()
        return self.external.get(key)

    def names(self):
        names = [self.ident()]
        while self.accept(','):
            names.append(self.ident())
        return names

    def typ(self):
        if self.accept('SET'):
            self.take('OF')
            self.typ()
            return self.types['BITSET']
        if self.accept('PROCEDURE'):
            if self.accept('('):
                while self.word != ')':
                    if self.word in ('VAR','VAL','SEQ'):
                        self.take()
                    self.typ()
                    if not (self.accept(',') or self.accept(';')):
                        break
                self.take(')')
            if self.accept(':'):
                self.typ()
            return self.types['PROC']
        if self.word in ('ARRAY', 'DYNARR'):
            self.take()
            count, lower = '0', '0'
            if self.accept('['):
                lower = self.expr()+'.V.N'
                self.take('..')
                count = self.expr()+'.V.N+1'
                self.take(']')
            self.take('OF')
            return f'Vector({count}-({lower}),{self.typ()},{lower})'
        if self.accept('['):
            self.expr()
            self.take('..')
            self.expr()
            self.take(']')
            return self.types['INTEGER']
        if self.accept('('):
            for i, name in enumerate(self.names()):
                self.scope[name] = f'Num({i})'
            self.take(')')
            return self.types['INTEGER']
        if self.accept('POINTER'):
            self.take('TO')
            self.typ()
            return self.types['ADDRESS']
        name = self.ident()
        if name in self.types:
            return self.types[name]
        external = self.symbol(name)
        if external and external.startswith('SYSTEM.') and external[7:] in self.types:
            return self.types[external[7:]]
        if external:
            self.required.add(external)
            return f'H.NewValue({quote(external)})'
        self.fail('unknown type '+name)

    def expr(self, level=1):
        left = self.atom()
        while PREC.get(self.word, 0) >= level:
            op = self.take()
            right = self.expr(PREC[op]+1)
            if op in ('&', 'OR'):
                logic = 'and' if op == '&' else 'or'
                left = f'Bool({left}.V.Truth {logic} {right}.V.Truth)'
            else:
                left = f'Binary({quote(op)},{left},{right})'
        return left

    def atom(self, stmt=False):
        w = self.word
        if w in ('NOT', '~', '-', '+'):
            self.take()
            return f'Unary({quote(w)},{self.atom()})'
        if w == 'ARRAY':
            self.take()
            self.take('OF')
            typ = self.typ()
            self.take('{')
            items = []
            while self.word != '}':
                items.append(self.expr())
                if not self.accept(','):
                    break
            self.take('}')
            return 'ArrayValue('+typ+',['+','.join(items)+'])'
        if self.accept('('):
            result = self.expr()
            self.take(')')
        elif self.accept('{'):
            result = "Scalar('BITSET')"
            while self.word != '}':
                lo = self.expr()
                hi = self.expr() if self.accept('..') else 'nil'
                result = f'AddRange({result},{lo},{hi})'
                if not self.accept(','):
                    break
            self.take('}')
        elif w[0] in "'\"":
            data = b''
            while self.word[0] in "'\"":
                data += self.take()[1:-1].encode('koi8-r')
                while re.fullmatch('[0-7]+c',self.word):
                    n = int(self.take()[:-1],8)
                    if n > 255:
                        self.fail('bad byte')
                    data += bytes([n])
            if data == bytes([0]):
                return 'Vector(1,Character(0))'
            return 'TextValue(' + (''.join('#'+str(b) for b in data) or "''") + ')'
        elif w[0].isdigit():
            self.take()
            if not re.fullmatch(r'[0-9A-Fa-f]+h|[0-7]+[bc]|\d+', w):
                self.fail('invalid number '+w)
            if w.endswith('c'):
                return f"Character({int(w[:-1],8)})"
            radix = {'b': 8, 'h': 16}.get(w[-1], 10)
            n = int(w if radix == 10 else w[:-1], radix)
            if n > 0xffffffff:
                self.fail('integer overflow')
            return f'Num({n})'
        elif w in ('TRUE', 'FALSE', 'NIL'):
            self.take()
            return {'TRUE': 'Bool(True)', 'FALSE': 'Bool(False)', 'NIL': "Scalar('ADDRESS')"}[w]
        else:
            name = self.ident()
            if name in self.types and name not in self.scope and self.word == '{' and self.types.get(name) == self.types['BITSET']:
                return self.atom()
            external = self.symbol(name)
            if external and external.startswith('SYSTEM.') and external[7:] in BUILTINS:
                name, external = external[7:], None
            if external:
                self.required.add(external)
            calling = self.word == '(' or (stmt and self.word in STOPS | {';'})
            if calling:
                args = []
                if self.accept('('):
                    if self.word != ')':
                        args.append(self.expr())
                        while self.accept(','):
                            args.append(self.expr())
                    self.take(')')
                if external in ('Threads.fork','Threads.xfork') and (len(args)<(4 if external=='Threads.fork' else 5)
                        or (args[1] not in self.thread_callbacks and args[1] not in self.imported_values)):
                    self.fail('fork requires a module-level SEQ procedure')
                if external=='osFiles.define_driver' and (len(args)!=5 or (args[4] not in self.driver_callbacks
                        and args[4] not in self.imported_values)):
                    self.fail('define_driver requires a module-level procedure')
                if external=='tskEnv.final' and (len(args)!=1 or (args[0] not in self.module_callbacks
                        and args[0] not in self.imported_values)):
                    self.fail('final requires a module-level procedure')
                actual = '['+','.join(args)+']'
                if external:
                    result = f'H.Call({quote(external)},{actual})'
                elif name in self.procs:
                    func, count, variadic = self.procs[name]
                    if variadic and len(args) >= count-1:
                        args[count-1:] = ["SequenceOf(["+','.join(args[count-1:])+"])"]
                        actual = '['+','.join(args)+']'
                    if len(args) != count:
                        self.fail('argument count '+name)
                    result = f'{func}({actual})'
                elif name in self.scope:
                    result = f'{self.scope[name]}.V.Invoke({actual})'
                elif name in BUILTINS:
                    result = f'Builtin({quote(name)},{actual})'
                elif name in self.types and len(args) == 1:
                    result = f'CastTo({self.types[name]},{args[0]})'
                else:
                    self.fail('unknown procedure '+name)
            elif external:
                result = f'H.Lookup({quote(external)})'
                # Imported procedure values are supplied by the task provider.
                self.imported_values.add(result)
            elif name in self.scope:
                result = self.scope[name]
            elif name in self.procs:
                result = f'Callback(@{self.procs[name][0]})'
            elif name in self.types:
                result = self.types[name]
            else:
                self.fail('undeclared '+name)
        while self.word in ('[', '^', '.'):
            if self.accept('^'):
                result += '.V.Deref'
            elif self.accept('.'):
                result += '.V.Field('+quote(self.ident())+')'
            else:
                self.take('[')
                result += '.V.Item('+self.expr()+'.V.N)'
                while self.accept(','):
                    result += '.V.Item('+self.expr()+'.V.N)'
                self.take(']')
        return result

    def block(self):
        lines = []
        while self.word not in STOPS:
            lines.extend(self.statement())
            if not self.accept(';'):
                break
        return lines

    def temp(self, typ='Integer'):
        var = self.unique('tmp')
        self.vars.append(var+': '+typ+';')
        return var

    def statement(self):
        if self.accept('IF'):
            lines = []
            while True:
                cond = self.expr()
                self.take('THEN')
                lines += [f'if {cond}.V.Truth then begin', *indent(self.block()), 'end']
                if not self.accept('ELSIF'):
                    break
                lines.append('else')
            if self.accept('ELSE'):
                lines += ['else begin', *indent(self.block()), 'end']
            self.take('END')
            lines[-1] += ';'
            return lines
        if self.accept('CASE'):
            var = self.temp('ICell')
            lines = [var+' := '+self.expr()+'.V.Clone;']
            self.take('OF')
            self.accept('|')
            while True:
                tests = []
                while True:
                    lo = self.expr()
                    hi = self.expr() if self.accept('..') else 'nil'
                    tests.append(f'Matches({var},{lo},{hi})')
                    if not self.accept(','):
                        break
                self.take(':')
                lines += ['if '+' or '.join(tests)+' then begin', *indent(self.block()), 'end else']
                if not self.accept('|'):
                    break
            if self.accept('ELSE'):
                lines += ['begin', *indent(self.block()), 'end;']
            else:
                lines.append("raise EMxFault.Create('CASE range');")
            self.take('END')
            return lines
        if self.word in ('WHILE', 'LOOP', 'REPEAT', 'FOR'):
            kind = self.take()
            start, end = ['while True do begin'], ['end;']
            if kind == 'WHILE':
                start = ['while '+self.expr()+'.V.Truth do begin']
                self.take('DO')
            elif kind == 'FOR':
                var = self.atom()
                self.take(':=')
                first = self.expr()
                self.take('TO')
                bound, step = self.temp(), self.temp()
                last = self.expr()
                by = self.expr() if self.accept('BY') else 'Num(1)'
                self.take('DO')
                start = [f'{var}.V.Put({first});', f'{bound} := {last}.V.N;',
                         f'{step} := {by}.V.N;', f'while InLoop({var},{bound},{step}) do begin']
                end = [f'  Advance({var},{step});', 'end;']
            self.loops += 1
            body = self.block()
            self.loops -= 1
            if kind == 'REPEAT':
                self.take('UNTIL')
                return ['repeat', '  ExCheckpoint;', *indent(body), 'until '+self.expr()+'.V.Truth;']
            self.take('END')
            return start+indent(['ExCheckpoint;']+body)+end
        if self.accept('EXIT'):
            if not self.loops:
                self.fail('EXIT outside loop')
            return ['Break;']
        if self.accept('RETURN'):
            if self.word in STOPS | {';'}:
                return ['Exit;']
            return ['Exit('+self.expr()+'.V.Clone);']
        target = self.atom(True)
        if self.accept(':='):
            if '.V.Deref' in target:
                return ['StoreValue('+target+','+self.expr()+');']
            return [target+'.V.Put('+self.expr()+');']
        if not target.endswith(')'):
            self.fail('expected call')
        return [target+';']

    def parameters(self):
        args = []
        if self.accept('('):
            while self.word != ')':
                mode = self.take() if self.word in ('VAR','VAL','SEQ') else 'value'
                keys = self.names()
                self.take(':')
                self.typ()
                args.extend((k,mode) for k in keys)
                if not self.accept(';'):
                    break
            self.take(')')
        if self.accept(':'):
            self.typ()
        self.take(';')
        return args

    def routine(self, name, fn, params, main=False):
        old = self.scope, self.types, self.procs, getattr(self,'vars',None)
        self.scope, self.types, self.procs = self.scope.copy(), self.types.copy(), self.procs.copy()
        self.vars, init, children = [], [], []
        def local(key, expr):
            var = self.unique('v')
            self.scope[key] = var
            self.vars.append(var+': ICell; { '+key+' }')
            init.append(f'{var} := {expr};')
        for i,(key,mode) in enumerate(params):
            local(key, f'A[{i}]'+('.V.Clone' if mode == 'value' else ''))
        while self.word not in ('BEGIN','END'):
            section = self.take()
            if section == 'PROCEDURE':
                sub = self.ident()
                ident = self.unique('proc')
                args = self.parameters()
                variadic = bool(args and args[-1][1] == 'SEQ')
                self.procs[sub] = ident,len(args),variadic
                if main and len(args)==1 and variadic:
                    self.thread_callbacks.add(f'Callback(@{ident})')
                if main and len(args)==1 and args[0][1]=='VAR':
                    self.driver_callbacks.add(f'Callback(@{ident})')
                if main and not args:
                    self.module_callbacks.add(f'Callback(@{ident})')
                children += self.routine(sub,ident,args)
                self.take(';')
            elif section in ('VAR','CONST','TYPE'):
                while self.word not in SECTIONS:
                    keys = self.names()
                    if section == 'VAR':
                        self.take(':')
                        typ = self.typ()
                        for key in keys:
                            local(key,typ)
                    else:
                        self.take('=')
                        if section == 'TYPE':
                            self.types[keys[0]] = self.typ()
                        else:
                            local(keys[0],self.expr())
                    self.take(';')
            else:
                self.fail('unsupported declaration '+section)
        body = self.block() if self.accept('BEGIN') else []
        self.take('END')
        if self.ident() != name:
            self.fail('closing name mismatch '+name)
        head = [f'function {fn}(const A: array of ICell): ICell; {{ {name} }}']
        if self.vars:
            head += ['var', *indent(self.vars)]
        if not main:
            init.insert(0, f'CheckCount(A,{len(params)});')
        if main and (self.required.intersection({'tskEnv.final', 'osFiles.define_driver'})
                     or any(x.startswith(('Threads.', 'Signals.', 'Tasks.')) for x in self.required)):
            # Callback static links are valid until Main returns.
            body = ['try', *indent(body), 'finally', '  H.RunFinals;', 'end;']
        lines = head+indent(children)+['begin', '  Result := nil;', *indent(init+body), 'end;']
        self.scope,self.types,self.procs,self.vars = old
        return lines

    def generate(self):
        self.take('MODULE')
        name = self.ident()
        if self.accept('['):
            self.take('1')
            self.take(']')
        self.take(';')
        self.external = {}
        self.imports()
        if self.accept('WITH'):
            self.take('STORAGE')
            if self.accept('('):
                while self.word != ')':
                    op = self.ident()
                    if op not in ('NEW','DISPOSE','RESIZE'):
                        self.fail('unknown allocator')
                    self.take(':')
                    target = self.symbol(self.ident())
                    if not target:
                        self.fail('allocator must be imported')
                    self.external[op] = target
                    if not self.accept(';'):
                        break
                self.take(')')
            else:
                self.take(':')
                module = self.aliases.get(self.ident())
                if not module:
                    self.fail('unknown allocator')
                if module != 'Heap':
                    for op in ('NEW','DISPOSE','RESIZE'):
                        self.external[op] = module+'.'+op
            self.take(';')
        body = self.routine(name,'Main',[],True)
        self.take('.')
        if self.word != '<eof>':
            self.fail('trailing tokens')
        unit = 'ExProgram'+name
        imports = ','.join(map(quote,sorted(self.required)))
        lines = ['unit '+unit+';', '{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}',
                 'interface', 'uses ExValues;', 'function Run(H: TImports): Integer;',
                 'implementation', 'uses ExKronos;', 'function Run(H: TImports): Integer;', *indent(body),
                 'begin', '  Result := 0;', '  try',
                 *(["    if H=nil then raise EMxFault.Create('Missing import provider');",
                    f'    H.Require([{imports}]);'] if imports else []),
                 '    Main([]);', '  except', '    on E: EMxHalt do Result := E.Status;',
                 '  end;', 'end;', 'end.']
        return unit.lower(), '\n'.join(lines)+'\n'


if __name__ == '__main__':
    import argparse
    from pathlib import Path
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, required=True)
    parser.add_argument('sources', nargs='+', type=Path)
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    for source in args.sources:
        name, code = Program(source).generate()
        (args.out/(name+'.pas')).write_text(code)
