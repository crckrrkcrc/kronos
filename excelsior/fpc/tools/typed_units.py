"""Translate structured MX units against explicit, statically typed host APIs.

The .d file supplies public state and signatures. Each instance owns its .m
state. Required services are abstract Pascal methods, never string dispatch.
"""
from dataclasses import dataclass
import re

from typed_defs import Bindings, word, index
from m2pas import Parser, TranslationError
from typed_api import (API, ARGS, BOOL, BUF, CHAR, FIELDS, GLOBALS, INT, POINTERS,
                       Signature, TEXT, TYPES, VALUES)

SECTIONS = {'CONST','VAR','TYPE','BEGIN','END','PROCEDURE','VAL','CODE','MODULE'}
PREC = {'OR':1, '&':2, '=':3, '#':3, '>':3, '<':3, '>=':3, '<=':3,
        '+':4, '-':4, '*':5, '/':5, 'DIV':5, 'MOD':5, 'REM':5, 'QUOT':5, 'IN':3, '>>':5, '<<':5}
OPS = {'#':'<>', '&':'and'}
BUILTINS = {'ABS':'Abs','HIGH':'High','INC':'Inc','DEC':'Dec',
            'Strings.AppStr':'AppendText','Strings.Str1':'PutText'}
LITERALS = {'TRUE':('True',BOOL), 'FALSE':('False',BOOL), 'NIL':('nil','Pointer')}


@dataclass(frozen=True)
class Expr:
    code: str
    typ: str

    def text(self):
        if self.typ in (BUF, 'TName16', 'TMxBuffer') or self.typ.endswith(' of AnsiChar'):
            return f'BufferText({self.code})'
        return self.code


def indent(lines):
    return ['  '+s for s in lines]


def pas_name(name):
    return name.replace('.', '_').replace('?', '_query').replace('!', '_action')


def literal(data):
    # Avoid implicit UTF-8 conversion when counting legacy buffer positions.
    if data.isascii() and data.isprintable():
        return "'" + data.replace("'", "''") + "'"
    try:
        return ''.join('#'+str(b) for b in data.encode('koi8-r'))
    except UnicodeEncodeError as exc:
        raise TranslationError('literal outside KOI8-R') from exc


SPECIAL = {'SYSTEM.ADR', 'Model.Objects', 'ModelPbl.Exception?',
           'Strings.Str0', 'Strings.Str1', 'Strings.AppStr'}


class UnitParser(Parser):
    def __init__(self, path, kind, context=None):
        super().__init__(path, {}, typed=True)
        self.header(kind, resolve=False)
        if context is None:
            self.imported = Bindings(path.parent,dict(TYPES),dict(VALUES),dict(API),dict(GLOBALS))
            self.records, self.pointers = dict(FIELDS),dict(POINTERS)
            self.alias_types, self.callbacks, self.typedefs = {},{},[]
            self.imported.shapes = self.external_type
            self.imported.types.update({'BITSET':'TExBits','WORD':'TExWord','STRING':'TMxBuffer',
                               'Model.Objects':'TModelKind','SYSTEM.BITSET':'TExBits'})
        else:
            self.imported = context.imported
            self.records, self.pointers = context.records,context.pointers
            self.alias_types, self.callbacks, self.typedefs = context.alias_types,context.callbacks,context.typedefs
        self.types = self.imported.types
        self.api = self.imported.api
        self.globals = self.imported.globals
        self.names = {}
        for i in self.import_nodes:
            if i.member=='*':
                dep = path.with_name(i.module+'.d')
                if not dep.exists():
                    self.fail('unresolved wildcard import '+i.module)
                owner,_,exports = index(dep)
                if owner!=i.module:
                    self.fail('wrong module '+i.module)
                for member in exports:
                    self.names.setdefault(member,owner+'.'+member)
                continue
            if i.member:
                self.names[i.local] = i.module+'.'+i.member
            else:
                self.aliases[i.local] = i.module
        if self.accept('WITH'):
            self.take('STORAGE')
            self.take(':')
            if self.aliases.get(self.ident()) not in ('pcSystem','Heap'):
                self.fail('unknown storage provider')
            self.take(';')
        self.values = {}
        self.locals = None
        self.return_type = ''
        self.routines = {}
        self.services = {}
        self.external = {}
        self.constants = []
        self.fields = []
        self.methods = []
        self.bodies = []
        self.in_handler = False
        self.counters = []
        self.with_scope = []
        self.nested = []
        self.level = 0
        self.nested_names = {}
        self.needs_halt = False

    def finish(self):
        self.take('END')
        self.take(self.module)
        self.take('.')
        if self.word!='<eof>':
            self.fail('trailing input')

    def qualified(self):
        key = self.ident()
        if key in self.aliases:
            self.take('.')
            return self.aliases[key]+'.'+word(self)
        if self.word in ('?', '!'):
            key += self.take()
        return self.names.get(key, key)

    def external_type(self, key, aliases, decl):
        from copy import copy
        p = copy(self)
        module,member = key.split('.',1)
        p.path = decl.path
        p.tokens = iter((*decl.tokens,('<eof>',decl.line)))
        p.word,p.line = next(p.tokens)
        p.names = dict(aliases)
        p.aliases = {k:v for k,v in aliases.items() if '.' not in v}
        p.owner = module
        result = p.shape(key)
        if p.word!='<eof>':
            p.fail('trailing type tokens')
        return result

    def resolve_type(self,key):
        if key not in self.types and '.' not in key and hasattr(self,'owner'):
            key = self.owner+'.'+key
        if key not in self.types and '.' in key:
            self.imported.load(key)
        if key not in self.types:
            self.fail('unsupported type '+key)
        return self.types[key]

    def shape(self,key):
        name = 'Mx_'+pas_name(key)
        if name.lower() in {n.lower() for n in self.types.values()}:
            name += '_case'
            for ptr, target in self.pointers.items():
                if target=='Mx_'+pas_name(key):
                    self.pointers[ptr] = name
                    self.typedefs[:] = [s.replace('^'+target+';', '^'+name+';') for s in self.typedefs]
        if self.accept('RECORD'):
            self.types[key] = name
            fields = self.records[name] = {}
            lines = [name+' = record']
            while self.word!='END':
                keys = [self.ident()]
                while self.accept(','):
                    keys.append(self.ident())
                self.take(':')
                typ = self.typ()
                for k in keys:
                    if k in fields:
                        self.fail('duplicate field')
                    fields[k] = typ
                lines.append('  '+', '.join('&'+k for k in keys)+': '+typ+';')
                if not self.accept(';'):
                    break
            self.take('END')
            self.typedefs.extend(lines+['end;'])
        elif self.accept('POINTER'):
            self.take('TO')
            if self.word in ('RECORD','ARRAY'):
                target = self.shape(key+'_body')
                self.pointers[name] = target
                self.typedefs.append(name+' = ^'+target+';')
                return name
            target = self.qualified()
            if hasattr(self,'owner') and '.' not in target and target not in TYPES:
                target = self.owner+'.'+target
            self.types[key] = name
            slot = len(self.typedefs)
            self.typedefs.append('')
            typ = self.resolve_type(target) if target in self.types or '.' in target else 'Mx_'+target
            self.pointers[name] = typ
            self.typedefs[slot] = name+' = ^'+typ+';'
        elif self.accept('('):
            n = 0
            while True:
                item = self.ident()
                if '.' not in key:
                    self.values[item] = Expr('c_'+item,INT)
                    self.constants.append(f'c_{item} = {n};')
                n += 1
                if not self.accept(','):
                    break
            self.take(')')
            return INT
        elif self.accept('PROCEDURE'):
            args = []
            if self.accept('('):
                while self.word!=')':
                    mode = 'var ' if self.accept('VAR') else ''
                    seq = self.accept('SEQ')
                    self.accept('VAL')
                    typ = self.typ()
                    args.append(ARGS if seq else mode+typ)
                    if not self.accept(','):
                        break
                self.take(')')
            ret = self.typ() if self.accept(':') else ''
            if args[-1:]==[ARGS]:
                args = [TEXT if t==BUF else t for t in args]
            sig = self.callbacks[name] = Signature(tuple(args),ret)
            self.typedefs.append(name+' = '+sig.declare('')[:-1]+' of object;')
        else:
            typ = self.typ()
            if not typ.startswith('array'):
                return typ
            self.alias_types[name] = typ
            self.typedefs.append(name+' = '+typ+';')
        return name

    def typ(self):
        if self.word in ('RECORD','PROCEDURE'):
            return self.shape('Anonymous'+str(len(self.typedefs)))
        if self.accept('DYNARR'):
            self.take('OF')
            return 'TMxBuffer' if self.accept('CHAR') else 'array of '+self.typ()
        if self.accept('SET'):
            self.take('OF')
            self.typ()
            return 'TExBits'
        if self.accept('ARRAY'):
            bounds = ''
            if self.accept('CHAR'):
                bounds = '[0..255]'
            elif self.accept('['):
                low = self.expression()
                self.take('..')
                high = self.expression()
                self.take(']')
                bounds = f'[{low.code}..{high.code}]'
            self.take('OF')
            return 'array'+bounds+' of '+self.typ()
        if self.accept('POINTER'):
            self.take('TO')
            target = self.typ()
            for ptr, name in self.pointers.items():
                if name==target:
                    return ptr
            if target.startswith('array[0..0]'):
                self.fail('open-ended pointer array requires explicit bounds')
            if target.startswith('array'):
                alias = 'MxArray'+str(len(self.typedefs))
                self.typedefs.append(f'{alias} = {target};')
                self.alias_types[alias] = target
                target = alias
            name = 'MxPtr_'+target
            self.pointers[name] = target
            self.typedefs.append(name+' = ^'+target+';')
            return name
        return self.resolve_type(self.qualified())

    def type_section(self):
        self.take('TYPE')
        while self.word not in SECTIONS:
            key = self.ident()
            self.take('=')
            self.types[key] = self.shape(key)
            self.take(';')

    def arguments(self):
        args = []
        if self.accept('('):
            if self.word!=')':
                while True:
                    args.append(self.expression())
                    if not self.accept(','):
                        break
            self.take(')')
        return args

    def call(self, name, sig):
        args = self.arguments()
        if name=='Host_Model_Iterate' and len(args)==3:
            sig = self.services[name] = Signature(('var Pointer','TVisitInfo',INT))
        variadic = sig.args[-1:] == (ARGS,)
        fixed = len(sig.args)-int(variadic)
        if len(args)<fixed or (not variadic and len(args)!=fixed):
            self.fail('argument count for '+name)
        params = []
        for a, typ in zip(args[:fixed],sig.args):
            if typ==TEXT:
                params.append(a.text())
            elif typ=='var TExAddress' and a.typ in self.pointers:
                self.services[name] = Signature(tuple('var '+v.typ if t=='var TExAddress' and v.typ in self.pointers else t for v,t in zip(args,sig.args)),sig.result)
                params.append(a.code)
            elif typ=='var LongInt' and a.typ in ('Cardinal','TExWord'):
                params.append('LongInt('+a.code+')')
            elif typ in ('var TExWord','var Cardinal') and a.typ==INT:
                params.append(typ[4:]+'('+a.code+')')
            elif typ in ('TVisitModel','TVisitInfo'):
                params.append('@'+a.code)
            elif typ in self.callbacks and (a.typ=='routine' or a.code.endswith('()')):
                params.append('@'+a.code.removesuffix('()'))
            elif typ in self.callbacks and a.typ!=typ:
                self.fail('callback type mismatch for '+name)
            elif typ.removeprefix('var ')=='array of TExWord' and a.typ.startswith('array['):
                params.append(a.code)
                element = a.typ.split(' of ',1)[1]
                if element not in (INT,'TExWord',CHAR):
                    self.fail('unsupported word buffer')
                specialized = name+'_'+element
                self.services.pop(name,None)
                sig = self.services[specialized] = Signature(tuple(
                    t.replace('array of TExWord','array of '+element) for t in sig.args),sig.result)
                name = specialized
            elif typ=='TName16' and a.typ==TEXT:
                params.append('Name16('+a.code+')')
            elif typ=='TExWord' and a.typ==INT:
                params.append('TExWord('+a.code+')')
            else:
                params.append(a.code)
        if name in self.services and any(t=='TExAddress' and a.typ=='Pointer' for a,t in zip(args,sig.args)):
            self.services[name] = Signature(tuple('Pointer' if t=='TExAddress' and a.typ=='Pointer' else t
                                                  for a,t in zip(args,sig.args)),sig.result)
        if variadic:
            rest = args[fixed:]
            if len(rest)==1 and rest[0].typ==ARGS:
                params.append(rest[0].code)
            else:
                params.append('['+', '.join(a.text() for a in rest)+']')
        return Expr(name+'('+', '.join(params)+')',sig.result)

    def atom(self):
        if self.accept('('):
            value = self.expression()
            self.take(')')
            return value
        if self.word in ('-', '+', 'NOT'):
            op = self.take()
            arg = self.atom()
            return Expr(f'({op} {arg.code})',arg.typ)
        if self.word.startswith((chr(34), "'")):
            data = ''
            while self.word.startswith((chr(34), "'")) or re.fullmatch('[0-7]+c',self.word):
                if self.word.endswith('c'):
                    data += bytes([int(self.take()[:-1],8)]).decode('koi8-r')
                else:
                    data += self.take()[1:-1]
            return Expr(literal(data), CHAR if len(data)==1 else TEXT)
        if self.accept('{'):
            bits = []
            while self.word!='}':
                lo = self.expression()
                if self.accept('..'):
                    hi = self.expression()
                    bits.append(f'MxMask({lo.code}, {hi.code})')
                else:
                    bits.append(f'(Cardinal(1) shl {lo.code})')
                if not self.accept(','):
                    break
            self.take('}')
            return Expr('('+(' or '.join(bits) or 'Cardinal(0)')+')','TExBits')
        if self.word[0].isdigit():
            n = self.take()
            if n.isdecimal() and self.accept('.'):
                return Expr(n+'.'+(self.take() if self.word.isdecimal() else '0'),'Single')
            if re.fullmatch('[0-7]+b',n):
                return Expr(str(int(n[:-1],8)),INT)
            if n.isdecimal():
                return Expr(str(int(n)),INT)
            if re.fullmatch('[0-9A-F]+h',n):
                return Expr('$'+n[:-1],INT)
            if re.fullmatch('[0-7]+c',n):
                return Expr('#'+str(int(n[:-1],8)),CHAR)
            self.fail('invalid number '+n)
        key = self.qualified()
        for base in reversed(self.with_scope):
            field = self.records[base.typ].get(key)
            if field:
                return self.select(Expr(base.code+'.&'+key,field))
        if key in ('Heap.ALLOCATE','Heap.DEALLOCATE','cdsHeap.Allocate','cdsHeap.Deallocate') and self.word=='(':
            args = self.arguments()
            if len(args)!=2:
                self.fail('expected allocation length')
            obj,size = args
            if obj.typ in self.pointers:
                svc = 'Host_'+pas_name(key)+'_'+obj.typ
                self.services[svc] = Signature(('var '+obj.typ,INT))
                return Expr(f'{svc}({obj.code}, {size.code})','')
            if key not in API:
                self.fail('untyped allocation')
            svc = 'Host_'+pas_name(key)
            self.services[svc] = API[key]
            return Expr(f'{svc}({obj.code}, {size.code})','')
        if '.' in key and key not in SPECIAL and key not in BUILTINS:
            self.imported.load(key)
        if key in LITERALS:
            return Expr(*LITERALS[key])
        if key in self.values:
            value = self.values[key]
            if value.typ in self.callbacks and self.word=='(':
                value = self.call(value.code,self.callbacks[value.typ])
        elif key in self.routines:
            procname = self.nested_names.get(key,'p_'+pas_name(key))
            if self.word!='(' and self.routines[key].args:
                return Expr(procname,'routine')
            value = self.call(procname, self.routines[key])
        elif key in self.api:
            name = 'Host_'+pas_name(key)
            self.services[name] = self.api[key]
            if self.word!='(' and self.api[key].args:
                return Expr(name,'routine')
            value = self.call(name,self.api[key])
        elif key in self.globals and not (key=='ModelPbl.Message' and self.in_handler):
            name = 'Host_'+pas_name(key)
            self.external[name] = self.globals[key]
            value = Expr(name,self.globals[key])
            if value.typ in self.callbacks and self.word=='(':
                value = self.call(name,self.callbacks[value.typ])
        elif key in self.imported.values:
            if key=='ModelPbl.Message' and not self.in_handler:
                self.fail('message outside handler')
            value = Expr(*self.imported.values[key])
        elif key in 'chiptype externalpin signal pin chip conductor bus picture'.split() and 'Model.Objects' in self.names.values():
            value = Expr('ExTypedBase.'+key,'TModelKind')
        elif key in ('fixed','fantom','power') and 'Model.SigTypes' in self.names.values():
            value = Expr(str(('power','fantom','fixed').index(key)),INT)
        elif key=='Strings.Str0':
            return self.call('ClearText',Signature(('var '+BUF,)))
        elif key in ('Strings.AppStr','Strings.Str1'):
            return self.call(BUILTINS[key],Signature(('var '+BUF,TEXT)))
        elif key=='SYSTEM.ADR':
            args = self.arguments()
            if len(args)!=1:
                self.fail('expected one address operand')
            return Expr('@'+args[0].code, next((k for k,t in self.pointers.items() if t==args[0].typ),'Pointer'))
        elif key=='REAL':
            return self.call('MxReal',Signature((INT,),'Single'))
        elif key in ('INTEGER','CARDINAL','ORD','ODD','FLOAT','CHAR','BITSET','TRUNC',
                     'LEN','BYTES','SIZE','INCL','EXCL','NEW','DISPOSE','RESIZE','ASSERT'):
            return self.intrinsic(key)
        elif key in ('ABS','HIGH','INC','DEC'):
            args = self.arguments()
            ret = '' if key in ('INC','DEC') else INT
            if key=='HIGH' and len(args)==1:
                shape = self.alias_types.get(args[0].typ,args[0].typ)
                bound = re.match(r'array\[0\.\.(\d+)\]',shape)
                if bound:
                    return Expr(bound[1],INT)
            return Expr(BUILTINS[key]+'('+', '.join(a.code for a in args)+')',ret)
        else:
            self.fail('unknown symbol '+key)
        return self.select(value)

    def select(self,value):
        indexed = False
        while self.word in ('^','[','.') or (self.word==',' and indexed):
            if self.accept('^'):
                if value.typ not in self.pointers:
                    self.fail('invalid dereference')
                value = Expr(value.code+'^',self.pointers[value.typ])
            elif self.accept('.'):
                field = self.ident()
                typ = self.records.get(value.typ,{}).get(field)
                if not typ:
                    self.fail('unknown field '+value.typ+'.'+field)
                if field=='Tag' and value.typ=='TModel':
                    field = 'Kind'
                value = Expr(value.code+'.&'+field,typ)
            else:
                self.take()
                index = self.expression()
                indexed = self.word==','
                if not indexed:
                    self.take(']')
                array = self.alias_types.get(value.typ,value.typ)
                if array in ('TName16','TMxBuffer'):
                    typ = CHAR
                elif array.startswith('array'):
                    typ = array.split(' of ',1)[1]
                else:
                    self.fail('invalid indexing')
                value = Expr(f'{value.code}[{index.code}]',typ)
        return value

    def intrinsic(self,key):
        self.take('(')
        if key in ('SIZE','BYTES') and self.word in self.types and self.word not in self.values:
            a = Expr(self.typ(),'type')
        else:
            a = self.expression()
        b = self.expression() if self.accept(',') else None
        self.take(')')
        x = a.code
        y = b.code if b else '0'
        if key=='ASSERT':
            return Expr(f'if not ({x}) then MxFail({y})','')
        if key in ('INCL','EXCL') and b:
            op = 'or' if key=='INCL' else 'and not'
            if x.startswith('Cardinal(') and x.endswith(')'):
                raw = x[9:-1]
                if any(e.code==raw and e.typ==CHAR for e in self.values.values()):
                    return Expr(f'{raw} := AnsiChar(Byte({x} {op} (Cardinal(1) shl {y})))','')
            return Expr(f'{x} := {x} {op} (Cardinal(1) shl {y})','')
        if key in ('NEW','RESIZE','DISPOSE'):
            if a.typ=='TMxBuffer' or a.typ.startswith('array of '):
                return Expr(f'SetLength({x}, {y})','')
            if a.typ in self.pointers and key!='RESIZE' and not b:
                return Expr(f'{key}({x})','')
            self.fail('unsupported allocation')
        if b:
            self.fail('unexpected second argument')
        if key in ('LEN','BYTES','SIZE'):
            n = f'Length({x})' if key=='LEN' or a.typ=='TMxBuffer' else f'SizeOf({x})'
            return Expr(f'(({n}+3) div 4)' if key=='SIZE' else n,INT)
        if key=='INTEGER' and a.typ=='Single':
            return Expr(f'MxBits({x})',INT)
        name,typ = {'ORD':('Ord',INT),'ODD':('Odd',BOOL),'INTEGER':('LongInt',INT),
                    'CARDINAL':('Cardinal','Cardinal'),'CHAR':('AnsiChar',CHAR),
                    'FLOAT':('Single','Single'),'TRUNC':('Trunc',INT),
                    'BITSET':('Cardinal','TExBits')}[key]
        return Expr(f'{name}({x})',typ)

    def expression(self, minimum=0):
        left = self.atom()
        while PREC.get(self.word,-1)>=minimum:
            op = self.take()
            right = self.expression(PREC[op]+1)
            if op=='IN':
                left = Expr(f'Odd({right.code} shr {left.code})',BOOL)
                continue
            if op in ('>>','<<'):
                fn = 'RorDWord' if op=='>>' else 'RolDWord'
                left = Expr(f'{fn}(Cardinal({left.code}),{right.code} and 31)',INT)
                continue
            if left.typ=='TExBits' and op in ('+','-','*','/'):
                fn = {'+':'or','-':'and not','*':'and','/':'xor'}[op]
                left = Expr(f'({left.code} {fn} {right.code})','TExBits')
                continue
            if op=='/' and left.typ==INT and right.typ==INT:
                op = 'QUOT'
            if op in ('DIV', 'MOD', 'REM', 'QUOT'):
                kind = 'kd'+op.title()
                left = Expr(f'KronosDivide({left.code}, {right.code}, {kind})',INT)
                continue
            compare = PREC[op]==3
            a,b = (left.text(),right.text()) if compare else (left.code,right.code)
            typ = BOOL if PREC[op]<=3 else left.typ
            left = Expr(f'({a} {OPS.get(op,op)} {b})',typ)
        return left

    def statements(self):
        out = []
        stops = ('END','ELSE','ELSIF','UNTIL','|')
        while self.word not in stops:
            if self.accept('IF'):
                if self.names.get(self.word+'?')=='ModelPbl.Exception?':
                    # MX restores the saved context on a later Raise. Wrap the
                    # remaining statements in the equivalent typed handler.
                    self.qualified()
                    args = self.arguments()
                    if len(args)!=1 or args[0].typ!='EModelFault':
                        self.fail('expected Reaction')
                    self.take('THEN')
                    self.in_handler = True
                    handler = self.statements()
                    self.in_handler = False
                    retry = self.accept('ELSE')
                    if retry:
                        tail = self.statements()
                        self.take('END')
                    else:
                        if not handler or not handler[-1].startswith('Exit('):
                            self.fail('expected a terminating exception handler')
                        self.take('END')
                        self.take(';')
                        tail = self.statements()
                    out += ['try',*indent(tail),'except','  on Fault: EModelFault do begin',
                            *indent(indent(handler)),'  end;','end;']
                    if retry:
                        self.accept(';')
                        continue
                    return out
                prefix = 'if'
                while True:
                    cond = self.expression()
                    self.take('THEN')
                    out.append(f'{prefix} {cond.code} then begin')
                    out.extend(indent(self.statements()))
                    if not self.accept('ELSIF'):
                        break
                    prefix = 'end else if'
                if self.accept('ELSE'):
                    out.append('end else begin')
                    out.extend(indent(self.statements()))
                self.take('END')
                out.append('end;')
            elif self.accept('WITH'):
                base = self.atom()
                if base.typ not in self.records:
                    self.fail('expected record in WITH')
                self.take('DO')
                self.with_scope.append(base)
                out.extend(self.statements())
                self.with_scope.pop()
                self.take('END')
            elif self.accept('WHILE'):
                cond = self.expression()
                self.take('DO')
                out += [f'while {cond.code} do begin',*indent(self.statements()),'end;']
                self.take('END')
            elif self.accept('REPEAT'):
                out += ['repeat',*indent(self.statements())]
                self.take('UNTIL')
                out.append('until '+self.expression().code+';')
            elif self.accept('EXIT'):
                out.append('Break;')
            elif self.accept('CASE'):
                expr = self.expression()
                self.take('OF')
                self.accept('|')
                branches = []
                while self.word not in ('ELSE','END'):
                    labels = []
                    while True:
                        label = self.expression().code
                        if self.accept('..'):
                            label += '..'+self.expression().code
                        labels.append(label)
                        if not self.accept(','):
                            break
                    self.take(':')
                    branches.append((labels,self.statements()))
                    if not self.accept('|'):
                        break
                fallback = self.statements() if self.accept('ELSE') else ['MxFail(1);']
                self.take('END')
                if any('Host_' in v for labels,_ in branches for v in labels):
                    # Legacy keyboard drivers expose some key codes as VARs.
                    temp = 'Selector'+str(len(self.counters))
                    self.counters.append(temp+': '+expr.typ+';')
                    out.append(f'{temp} := {expr.code};')
                    for i,(labels,body) in enumerate(branches):
                        conditions = []
                        for v in labels:
                            if '..' in v:
                                lo,hi = v.split('..')
                                conditions.append(f'(({temp}>={lo}) and ({temp}<={hi}))')
                            else:
                                conditions.append(f'({temp}={v})')
                        prefix = 'end else if ' if i else 'if '
                        out.extend([prefix+' or '.join(conditions)+' then begin',*indent(body)])
                    out.extend(['end else begin',*indent(fallback),'end;'])
                else:
                    out.append(f'case {expr.code} of')
                    for labels,body in branches:
                        out += ['  '+', '.join(labels)+': begin',*indent(indent(body)),'  end;']
                    out.extend(['else begin',*indent(fallback),'end;','end;'])
            elif self.accept('FOR'):
                declared = None
                if self.word not in self.values:
                    declared = self.ident()
                    self.take(':')
                    declared_type = self.typ()
                    varname = 'loop_'+declared+str(len(self.counters))
                    self.counters.append(varname+': '+declared_type+';')
                    index = self.values[declared] = Expr(varname,declared_type)
                else:
                    index = self.atom()
                self.take(':=')
                low = self.expression()
                self.take('TO')
                high = self.expression()
                stride = 1
                if self.accept('BY'):
                    sign = -1 if self.accept('-') else 1
                    if not self.word.isdecimal() or int(self.word)==0:
                        self.fail('expected constant stride')
                    stride = sign*int(self.take())
                self.take('DO')
                # FPC requires a local induction variable, even when MX
                # exposes the loop index through module state.
                counter = 'Counter'+str(len(self.counters))
                self.counters.append(counter+': '+index.typ+';')
                if abs(stride)==1:
                    direction = 'to' if stride>0 else 'downto'
                    out.append(f'for {counter} := {low.code} {direction} {high.code} do begin')
                    out.append(f'  {index.code} := {counter};')
                else:
                    op = '<=' if stride>0 else '>='
                    out += [f'{counter} := {high.code};', f'{index.code} := {low.code};',
                            f'while {index.code} {op} {counter} do begin']
                out.extend(indent(self.statements()))
                if declared:
                    del self.values[declared]
                if abs(stride)!=1:
                    out.append(f'  Inc({index.code}, {stride});')
                self.take('END')
                out.append('end;')
            elif self.accept('LOOP'):
                out += ['while True do begin','  ExCheckpoint;',*indent(self.statements()),'end;']
                self.take('END')
            elif self.accept('HALT'):
                args = self.arguments()
                if len(args)>1:
                    self.fail('unsupported HALT')
                status = args[0].code if args else '0'
                if self.current=='Run':
                    out.append('Exit('+status+');')
                else:
                    self.needs_halt = True
                    out.append('raise EMxHalt.Create('+status+');')
            elif self.accept('RETURN'):
                if self.word in stops+(';',):
                    out.append('Exit;')
                else:
                    result = self.expression()
                    if result.typ=='Pointer' and result.code.startswith('@') and self.return_type=='TExAddress':
                        self.fail('native pointer returned as guest address')
                    out.append('Exit('+result.code+');')
            else:
                left = self.atom()
                if self.accept(':='):
                    right = self.expression()
                    if (left.typ=='TExAddress' and right.typ=='Pointer' and right.code!='nil') or (
                        left.typ in self.pointers and right.typ in ('TExWord','TExAddress')):
                        self.fail('incompatible native and guest addresses')
                    target = self.alias_types.get(left.typ,left.typ)
                    if target in (BUF,'TName16') or (target.endswith(' of AnsiChar') and left.typ!=right.typ):
                        source = Expr(right.code,self.alias_types.get(right.typ,right.typ))
                        out.append(f'PutText({left.code}, {source.text()});')
                    elif left.typ in self.callbacks and right.typ=='routine':
                        out.append(f'{left.code} := @{right.code};')
                    elif left.typ==INT and right.typ=='TExWord':
                        out.append(f'{left.code} := LongInt({right.code});')
                    else:
                        out.append(f'{left.code} := {right.code};')
                else:
                    if left.typ:
                        self.fail('expected assignment')
                    out.append(left.code+';')
            if not self.accept(';') and self.word not in stops:
                self.fail('expected statement separator')
        return out

    def variable(self, key, typ):
        if self.locals is None:
            name = 'v_'+key
            if key in self.values:
                self.fail('duplicate declaration '+key)
        else:
            name = 'local_'+key
            if key in self.locals:
                self.fail('duplicate local '+key)
            self.locals.add(key)
        if any(e.code.lower()==name.lower() for e in self.values.values()):
            name += '_case'
        self.values[key] = Expr(name,typ)
        return name

    def declarations(self, fields, constants):
        while self.word in ('CONST','VAR','VAL'):
            section = self.take()
            while self.word not in SECTIONS:
                key = self.ident()
                if section=='CONST':
                    self.take('=')
                    expr = self.expression()
                    if key in self.values:
                        self.fail('duplicate constant '+key)
                    self.values[key] = Expr('c_'+key,expr.typ)
                    constants.append(f'c_{key} = {expr.code};')
                else:
                    keys = [key]
                    while self.accept(','):
                        keys.append(self.ident())
                    self.take(':')
                    typ = self.typ()
                    fields.append(', '.join(self.variable(k,typ) for k in keys)+': '+typ+';')
                self.take(';')

    def signature(self):
        self.take('PROCEDURE')
        key = word(self)
        params,types = [],[]
        if self.accept('('):
            while self.word!=')':
                mode = self.take() if self.word in ('VAL','SEQ','VAR') else ''
                keys = [self.ident()]
                while self.accept(','):
                    keys.append(self.ident())
                self.take(':')
                typ = self.typ()
                if mode=='SEQ':
                    if typ!='TExWord':
                        self.fail('unsupported SEQ type')
                    typ = ARGS
                for k in keys:
                    params.append(k)
                    types.append(('var ' if mode=='VAR' else '')+typ)
                if not self.accept(';'):
                    break
            self.take(')')
        ret = self.typ() if self.accept(':') else ''
        self.take(';')
        return key, Signature(tuple(types),ret), params

    def interface(self):
        while self.word!='END':
            if self.word=='TYPE':
                self.type_section()
            elif self.word in ('CONST','VAR','VAL'):
                self.declarations(self.fields,self.constants)
            else:
                key,sig,_ = self.signature()
                if key in self.routines:
                    self.fail('duplicate public procedure '+key)
                self.routines[key] = sig
        self.finish()

    def body(self, name, declaration, local, constants, lines):
        if self.level>1:
            self.bodies.append(declaration)
        else:
            self.methods.append(declaration)
            self.bodies.append(declaration.replace(' '+name,' TModule.'+name,1))
        local = local+self.counters
        self.counters = []
        if constants:
            self.bodies.extend(['const', *indent(constants)])
        if local:
            self.bodies.extend(['var', *indent(local)])
        self.bodies.extend(indent(self.nested))
        self.nested = []
        self.bodies.extend(['begin',*indent(lines),'end;',''])

    def procedure(self):
        state = self.current if self.level else None,self.counters,self.locals,self.nested,self.bodies
        saved_ret = self.return_type
        self.level += 1
        self.counters,self.nested,self.bodies = [],[],[]
        try:
            return self.method()
        finally:
            emitted = self.bodies
            self.level -= 1
            self.return_type = saved_ret
            self.current,self.counters,self.locals,self.nested,self.bodies = state
            (self.nested if self.level else self.bodies).extend(emitted)

    def method(self):
        key, sig, params = self.signature()
        self.return_type = sig.result
        if key in self.routines and self.routines[key]!=sig:
            self.fail('signature mismatch '+key)
        self.routines[key] = sig
        saved = self.values.copy()
        self.locals = set()
        names, copies, buffers = [], [], []
        for k,t in zip(params,sig.args):
            name = self.variable(k,t.removeprefix('var '))
            # Keep value semantics even on FPC targets that leak open array
            # copies on Exit. A managed local is finalized on every path.
            if t == BUF:
                buffers.append(f'{name}: TMxBuffer;')
                copies.append(f'{name} := CopyBuffer(input_{name});')
                name = 'input_'+name
            names.append(name)
        self.current = 'p_'+pas_name(key)
        if self.level>1:
            self.current = 'nested_'+pas_name(key)
            self.nested_names[key] = self.current
        saved_routines = self.routines.copy()
        saved_names = self.nested_names.copy()
        local,constants = [],[]
        self.declarations(local,constants)
        while self.word=='PROCEDURE':
            self.procedure()
            self.declarations(local,constants)
        if self.word=='CODE' and sig==Signature(('PModel',),'TModelKind'):
            self.take()
            self.take('0')
            if self.qualified()!='mCodeMnem.lxb':
                self.fail('unknown tag instruction')
            self.body(self.current,sig.declare(self.current,names),[],[],[f'Result := {names[0]}^.Kind;'])
            self.take('END')
            self.take(key)
            self.take(';')
            self.values = saved
            self.locals = None
            return key
        self.take('BEGIN')
        self.body(self.current,sig.declare(self.current,names),buffers+local,constants,copies+self.statements())
        self.take('END')
        if word(self)!=key:
            self.fail('procedure name mismatch')
        self.take(';')
        self.routines,self.nested_names = saved_routines,saved_names
        self.values = saved
        self.locals = None
        return key

    def generate(self, definition):
        if definition:
            if definition.module!=self.module:
                self.fail('interface name mismatch')
            definition.interface()
            self.names = {**definition.names, **self.names}
            self.fields = definition.fields
            self.constants = definition.constants
            self.routines = definition.routines
            self.values = definition.values
        pending = set(self.routines)
        done = set()
        while self.word not in ('BEGIN','END'):
            if self.word=='TYPE':
                self.type_section()
            elif self.word in ('CONST','VAR','VAL'):
                self.declarations(self.fields,self.constants)
            else:
                key = self.procedure()
                if key in done:
                    self.fail('duplicate body '+key)
                done.add(key)
        if pending-done:
            self.fail('missing implementation '+min(pending-done))
        if self.accept('BEGIN'):
            self.current = 'Initialize' if definition else 'Run'
            decl = 'procedure Initialize();' if definition else 'function Run(): LongInt;'
            lines = self.statements()
            if not definition:
                if self.needs_halt:
                    lines = ['try',*indent(lines),'except','  on E: EMxHalt do Exit(E.Status);','end;']
                lines.insert(0,'Result := 0;')
            self.body(self.current,decl,[],[],lines)
        elif not definition:
            self.fail('missing program body')
        self.finish()
        if not self.methods:
            self.fail('empty module')
        unit = 'ExTyped'+self.module
        result = [f'unit {unit};','{$mode objfpc}{$H+}{$B-}{$codepage utf8}',
                  'interface','uses SysUtils, ExKronos, ExTypedBase;','']
        dependencies = [*definition.import_nodes, *self.import_nodes] if definition else self.import_nodes
        imports = dict.fromkeys(i.module for i in dependencies if i.module!='SYSTEM')
        if imports:
            result += ['{ Host initializes: '+', '.join(imports)+' }']
        if self.constants:
            result += ['const',*indent(self.constants),'']
        for key,decl in sorted(self.imported.origins.items()):
            result.append(f'{{ {key} from {decl.path.name}:{decl.line} }}')
        result.extend(['type',*indent(self.typedefs),'  TModule = class','  public'])
        members = self.fields+[f'{name}: {typ};' for name,typ in self.external.items()]
        members += [sig.declare(name)+' virtual; abstract;' for name,sig in self.services.items()]
        result += [*indent(indent(members+self.methods)),'  end;','','implementation','',
                   *self.bodies,'end.','']
        return unit.lower()+'.pas','\n'.join(result)


def generate_unit(path, origins=None):
    first = Parser(path, {}, typed=True)
    definition = None
    if first.word=='IMPLEMENTATION':
        if not path.with_suffix('.d').is_file():
            first.fail('missing sibling .d')
        definition = UnitParser(path.with_suffix('.d'),'DEFINITION')
    parser = UnitParser(path,'IMPLEMENTATION' if definition else None,definition)
    result = parser.generate(definition)
    if origins is not None:
        origins.update(parser.imported.origins)
    return result
