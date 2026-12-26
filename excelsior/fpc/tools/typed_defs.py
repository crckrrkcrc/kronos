"""Read MX interface declarations without loading executable modules.

Prefer sibling definitions to the system tree. The legacy directory contains
reconstructed interfaces for APIs predating the system tree.
"""
from dataclasses import dataclass
from functools import lru_cache
import re
from pathlib import Path
from m2pas import ROOT, SYS, Parser, TranslationError
from typed_api import ARGS, BUF, TEXT, Signature

@dataclass(frozen=True)
class Export:
    path: Path
    line: int
    kind: str
    tokens: tuple


def word(p):
    name = p.ident()
    if p.word in ('?', '!'):
        name += p.take()
    return name


def index(path):
    stat = path.stat()
    return _index(path, stat.st_mtime_ns, stat.st_size)


@lru_cache(maxsize=512)
def _index(path, mtime, size):
    p = Parser(path, {}, typed=True)
    p.header('DEFINITION', resolve=False)
    symbols = {}
    aliases = {i.local:i.module+('.'+i.member if i.member else '') for i in p.import_nodes}
    while p.word not in ('END','<eof>'):
        if p.word in ('TYPE','VAR','VAL','PROCEDURE','CONST','CODE'):
            section = p.take()
        else:
            p.fail('unsupported interface section')
        while p.word not in ('TYPE','VAR','VAL','PROCEDURE','CONST','CODE','END','<eof>'):
            at = p.line
            names = [word(p)]
            if section in ('VAR','VAL'):
                while p.accept(','):
                    names.append(word(p))
                p.take(':')
            elif section in ('TYPE','CONST') and p.word!=';':
                p.take('=')
            depth = 0
            items = []
            while depth or p.word!=';':
                if p.word in ('(','[','{','RECORD','CASE'):
                    depth += 1
                if p.word in (')',']','}','END'):
                    depth -= 1
                if depth<0:
                    p.fail('unterminated interface declaration')
                items.append((p.word,p.line))
                p.take()
            p.take(';')
            for name in names:
                symbols[name] = Export(path,at,section,tuple(items))
            if section=='TYPE' and items and items[0][0]=='(':
                for n,(member,_) in enumerate(items[1:-1:2]):
                    symbols[member] = Export(path,at,'CONST',((str(n),at),))
            if section in ('PROCEDURE','CODE'):
                if p.accept('CODE'):
                    while p.word!='END':
                        p.take()
                    p.take('END')
                    if word(p)!=names[0]:
                        p.fail('CODE name mismatch')
                    p.take(';')
                break
    p.take('END')
    p.take(p.module)
    p.take('.')
    return p.module, aliases, symbols


def lookup(folder, module, name):
    local = folder/(module+'.d')
    candidates = [local] if local.is_file() else [
        d/(module+'.d') for d in (SYS/'def', SYS/'lib', SYS/'pure', SYS/'api',
                                   SYS/'os', SYS/'drvvm', ROOT/'tools/legacy')]
    for path in candidates:
        if not path.is_file():
            continue
        try:
            owner, aliases, symbols = index(path)
        except (TranslationError, UnicodeError):
            continue
        if owner==module and name in symbols:
            return aliases, symbols[name]
    raise TranslationError(f'no matching definition for {module}.{name}')


class Declaration(Parser):
    def __init__(self, export, resolve, aliases):
        self.path = export.path
        self.resolve = resolve
        self.imports = aliases
        self.tokens = iter((*export.tokens, ('<eof>',export.line)))
        self.word,self.line = next(self.tokens)

    def typ(self):
        if self.accept('DYNARR'):
            self.take('OF')
            return 'TMxBuffer' if self.accept('CHAR') else 'array of '+self.typ()
        if self.accept('ARRAY'):
            size = ''
            if self.accept('['):
                lo = self.take()
                self.take('..')
                hi = self.take()
                self.take(']')
                if not lo.isdigit() or not hi.isdigit():
                    self.fail('nonliteral array bounds')
                size = f'[{lo}..{hi}]'
            self.take('OF')
            return 'array'+size+' of '+self.typ()
        key = self.ident()
        key = self.imports.get(key,key)
        if self.accept('.'):
            key += '.'+self.ident()
        return self.resolve(key)

    def signature(self):
        args = []
        if self.accept('('):
            while self.word!=')':
                mode = self.take() if self.word in ('VAL','SEQ','VAR') else ''
                keys = [word(self)]
                while self.accept(','):
                    keys.append(word(self))
                self.take(':')
                typ = self.typ()
                if mode=='SEQ':
                    if typ!='TExWord':
                        self.fail('expected SEQ WORD')
                    typ = ARGS
                elif mode=='VAR':
                    typ = 'var '+typ
                elif typ==BUF:
                    typ = TEXT
                args.extend([typ]*len(keys))
                if not self.accept(';'):
                    break
            self.take(')')
        return Signature(tuple(args),self.typ() if self.accept(':') else '')


class Bindings:
    def __init__(self, folder, types, values, api, globals_):
        self.folder = folder
        self.types, self.values, self.api, self.globals = types,values,api,globals_
        self.origins = {}
        self.busy = set()

    def load(self,key):
        if key in self.types or key in self.values or key in self.api or key in self.globals:
            return
        if '.' not in key or key in self.busy:
            raise TranslationError('unresolved name '+key)
        module,name = key.split('.',1)
        aliases, decl = lookup(self.folder,module,name)
        self.busy.add(key)
        def resolve(t):
            if t not in self.types and '.' not in t:
                t = module+'.'+t
            self.load(t)
            if t not in self.types:
                raise TranslationError('not a type '+t)
            return self.types[t]
        p = Declaration(decl,resolve,aliases)
        try:
            if decl.kind=='PROCEDURE':
                table,value = self.api,p.signature()
            elif decl.kind=='TYPE':
                if not decl.tokens:
                    value = 'Pointer'
                elif p.word in ('POINTER','RECORD','ARRAY','PROCEDURE'):
                    value = self.shapes(key,aliases,decl)
                    p.word = '<eof>'
                elif p.word=='(':
                    value = 'LongInt'
                    while p.word!='<eof>':
                        p.take()
                else:
                    value = p.typ()
                table = self.types
            elif decl.kind in ('VAR','VAL'):
                table = self.globals
                if p.word in ('DYNARR','PROCEDURE','RECORD','POINTER'):
                    value = self.shapes(key,aliases,decl)
                    p.word = '<eof>'
                else:
                    value = p.typ()
            elif decl.kind=='CONST':
                table = self.values
                sign = '-' if p.accept('-') else ''
                v = p.take()
                if re.fullmatch(r'[0-9A-F]+h|[0-7]+b|\d+',v):
                    value = (sign+str(int(v[:-1],16 if v[-1]=='h' else 8) if v[-1] in 'hb' else int(v)),'LongInt')
                elif re.fullmatch('[0-7]+c',v):
                    value = ('#'+str(int(v[:-1],8)),'AnsiChar')
                elif v.startswith(("'",'"')):
                    value = ("'"+v[1:-1].replace("'","''")+"'",TEXT)
                else:
                    p.fail('unsupported imported constant')
            else:
                p.fail('unsupported import '+key)
            if p.word!='<eof>':
                p.fail('incomplete import '+key)
            table[key] = value
            self.origins[key] = decl
        finally:
            self.busy.remove(key)
