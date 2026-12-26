"""Compile individual Modula-2 procedures from stock modules, including static MX translations.

A fragment borrows its module state and sibling routines through TImports.
Never count declaration-only, CODE or nested procedures separately.
"""
import argparse
import csv
from collections import Counter
from pathlib import Path
import re
import shlex
import subprocess

from inventory import ROOT, SYS, strip_text
from m2pas import TOKEN, TranslationError
from mxprogram import Program, indent, quote

PRIORITY = ('tskArgs', 'Terminal', 'StdIO', 'Strings', 'Keyboard', 'BIO')
NAME = r'[A-Za-z_]\w*\??'
PROC = re.compile(r'\bPROCEDURE\s+('+NAME+r')(?=\s|\(|;|:)')
HEADER = re.compile(r'\bMODULE\s+(\w+)[^;]*;')
IMPORT = re.compile(r'\s*(?:FROM\s+(\w+)\s+)?IMPORT\s+([^;]+);')


def source(path):
    text = path.read_text().replace('\x1e', '\n')
    text = re.split(r'(?m)^END\s+'+re.escape(path.stem)+r'\s*\.',text,maxsplit=1)[0]
    # Preserve a marker for local compiler directives. A procedure whose
    # semantics depend on one must be handled by a specialised translator.
    return strip_text(text.replace('(*$', ' @directive (*$'))


def split(text):
    """Skip complete outer procedures, retaining line breaks for diagnostics."""
    masked = re.sub(r'''(?:'[^'\n]*'|"[^"\n]*")''', lambda m: ' '*len(m[0]), text)
    # Local modules have their own imports and can reuse procedure names.
    # Leave them out until we can bind their enclosing scopes independently.
    local = re.compile(r'\bMODULE\s+(\w+)\b.*?\bEND\s+\1\s*;', re.S)
    start = HEADER.search(masked).end()
    masked = masked[:start] + local.sub(
        lambda m: re.sub(r'[^\n]', ' ', m[0]), masked[start:])
    chunks, bodies = [], []
    pos = 0
    while match := PROC.search(masked,pos):
        name = match[1]
        forward = re.match(r'\s*(?:\([^)]*\))?[^;]*;\s*FORWARD\s*;',masked[match.end():])
        if forward:
            chunks.append(text[pos:match.start()])
            pos = match.end()+forward.end()
            continue
        close = re.compile(r'\bEND\s+'+re.escape(name)+r'\s*;')
        end = close.search(masked,match.end())
        if not end:
            break
        chunks.append(text[pos:match.start()])
        pos = end.end()
        line = text.count('\n',0,match.start())+1
        bodies.append((name,line,text[match.start():pos]))
        chunks.append('\n')
    chunks.append(text[pos:])
    return ''.join(chunks),bodies


def declarations(text, module, aliases, names):
    text = text.replace('@directive',' ')
    header = HEADER.search(text)
    if not header:
        return
    pos = header.end()
    while match := IMPORT.match(text,pos):
        pos = match.end()
        for item in match[2].split(','):
            parts = item.strip().split(':')
            key = parts[0].strip()
            if match[1]:
                names[key] = match[1]+'.'+key
            else:
                aliases[key] = parts[-1].strip()
    text = re.sub(r'\bPROCEDURE\s+'+NAME+r'(?:\s*\([^)]*\))?[^;]*;', ' ', text[pos:])
    # Only accept symbols declared by the module, never arbitrary identifiers.
    for match in re.finditer(r'(?:\b(?:VAR|VAL|CONST|TYPE)\s+|;)\s*('+
                             NAME+r'(?:\s*,\s*'+NAME+r')*)\s*[:=](?!=)',text):
        for key in match[1].split(','):
            names[key.strip()] = module+'.'+key.strip()


class Routine(Program):
    def __init__(self, path, text, line, aliases, names):
        super().__init__(path)
        self.aliases = aliases
        self.external = names
        tokens = [(m[0],line+text.count('\n',0,m.start())) for m in TOKEN.finditer(text)
                  if not m[0].isspace()]
        self.signature = tuple(w for w,_ in tokens)
        self.tokens = iter(tokens+[('<eof>',line+text.count('\n'))])
        self.word,self.line = next(self.tokens)

    def generate_one(self, name, ident):
        self.take('PROCEDURE')
        if self.ident() != name:
            self.fail('name mismatch')
        params = self.parameters()
        # Parameter types do not allocate storage. Only actual accesses
        # require a provider, including construction of local named types.
        self.required.clear()
        self.procs[name] = 'Body',len(params),bool(params and params[-1][1]=='SEQ')
        body = self.routine(name,'Body',params)
        # Inside Body, FPC resolves @Body to the address of Result.
        if any('Callback(@Body)' in line for line in body):
            self.fail('self reference as callback')
        self.take(';')
        if self.word != '<eof>':
            self.fail('tokens after procedure')
        api = f'function {ident}(H: TImports; const Args: array of ICell): ICell;'
        lines = [api,*indent(body),'begin']
        if self.required:
            imports = ','.join(map(quote,sorted(self.required)))
            lines.extend(["  if H=nil then raise EMxFault.Create('Missing import provider');",
                          f'  H.Require([{imports}]);'])
        lines.extend(['  Result := Body(Args);','end;',''])
        return api,lines


def translate(path):
    text, bodies = split(source(path))
    module = HEADER.search(text)[1]
    aliases,names = {},{}
    if path.with_suffix('.d').exists():
        declarations(source(path.with_suffix('.d')),module,aliases,names)
    declarations(text,module,aliases,names)
    for name,_,_ in bodies:
        names[name] = module+'.'+name
    unit = 'ExParts'+module
    public,private,rows = [],[],[]
    for number,(name,line,body) in enumerate(bodies,1):
        if '@directive' in body:
            continue
        ident = 'P'+str(number)+'_'+name.replace('?','_q')
        try:
            parser = Routine(path,body,line,aliases,names)
            if 'BEGIN' not in parser.signature or {'CODE', 'MODULE'}.intersection(parser.signature):
                continue
            # Exclude empty definitions and traps used as placeholders.
            if re.search(r'\bBEGIN\s*(?:ASSERT\s*\(\s*FALSE[^)]*\)\s*;?\s*)?END\s+'
                         + re.escape(name) + r'\s*;$', body):
                continue
            api,lines = parser.generate_one(name,ident)
        except TranslationError:
            continue
        public.append(api)
        private.extend(lines)
        rows.append((name,line,ident,parser.required,parser.signature))
    entry = 'function Invoke(const Name: string; H: TImports; const A: array of ICell): ICell;'
    public.append(entry)
    private.extend([entry, 'begin', '  case Name of'])
    for name,_,ident,_,_ in rows:
        private.append(f'    {quote(name)}: Result := {ident}(H,A);')
    private.extend(["  else raise EMxFault.Create('Unknown procedure '+Name);", '  end;', 'end;'])
    lines = ['unit '+unit+';', '{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}',
             'interface','uses ExValues;',*public,'implementation','uses ExKronos;',*private,'end.']
    return unit.lower(), '\n'.join(lines)+'\n',rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out',type=Path,required=True)
    parser.add_argument('--fpc',default='fpc')
    parser.add_argument('--shell', action='store_true',
                        help='emit the procedures used by the task provider')
    opts = parser.parse_args()
    out = opts.out.resolve()
    out.mkdir(exist_ok=True,parents=True)
    if opts.shell:
        for path in (SYS/'pure/Strings.m', SYS/'lib/tskArgs.m', SYS/'lib/Keyboard.m', SYS/'lib/Terminal.m'):
            unit,body,_ = translate(path)
            (out/(unit+'.pas')).write_text(body)
        return
    with (out.parent/'report.csv').open(encoding='utf-8-sig') as f:
        fragment_sources = {SYS.parent/p for p,stock,kind,_ in list(csv.reader(f))[1:]
                   if stock=='1' and kind in ('blocked','static')}
    targets = list(fragment_sources)
    # Keep fragments used by the cross-checks even after a whole-unit port.
    targets.extend(p for p in (SYS/'pure/Strings.m', SYS/'lib/StdIO.m', SYS/'lib/tskArgs.m', SYS/'lib/BIO.m', SYS/'lib/Keyboard.m', SYS/'lib/Terminal.m') if p not in fragment_sources)
    targets.sort(key=lambda p:(p.stem not in PRIORITY, p.parent.name not in ('lib','os','cool','api','pure'), p))
    seen,report = set(),[]
    for path in targets:
        unit,body,rows = translate(path)
        if not rows:
            continue
        dest = out/path.relative_to(SYS)
        dest.mkdir(exist_ok=True,parents=True)
        filename = dest/(unit+'.pas')
        filename.write_text(body)
        subprocess.run([*shlex.split(opts.fpc),'-Mobjfpc','-Cr','-Co','-Ci','-Furuntime','-Fusrc/sys/lib','-Fusrc/sys/pure',
                        '-FU'+str(dest),str(filename)],cwd=ROOT,check=True)
        if path not in fragment_sources:
            continue
        for name,line,ident,required,signature in rows:
            # Count equal executable bodies once even when the enclosing
            # module, exported procedure name or parameter list differs.
            key = signature[signature.index('BEGIN'):-3]
            if key in seen:
                continue
            seen.add(key)
            report.append([path.relative_to(SYS),line,name,filename.relative_to(out),ident,
                           ', '.join(sorted(required))])
    counts = Counter(Path(row[0]).stem for row in report)
    print('Distinct standalone procedures:',len(report),'units:',len(counts),'no imports:',
          sum(not row[-1] for row in report),{k:counts[k] for k in PRIORITY if counts[k]})
    with (out/'routines.csv').open('w',encoding='utf-8-sig',newline='') as f:
        writer = csv.writer(f)
        writer.writerow(['Файл в src/sys','Строка','Процедура','Файл в routines','Pascal','TImports'])
        writer.writerows(report)


if __name__ == '__main__':
    main()
