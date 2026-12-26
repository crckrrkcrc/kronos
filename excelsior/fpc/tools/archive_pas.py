"""Translate archival Modula procedure bodies to Pascal with explicit host imports."""
from pathlib import Path
import re
from hashlib import sha256
from m2pas import TranslationError, TOKEN, SYS
from mxprogram import Program, quote, indent, BUILTINS, SCALARS, STOPS, PREC

SECTIONS=set('CONST TYPE VAR VAL PROCEDURE MODULE BEGIN END CODE IMPORT FROM EXPORT WITH'.split())
OPS={**PREC,'REM':5,'AND':2,'<>':3,'#':3,'**':6}
# Standard Modula-2 tests bind AND more tightly than relations (T6P2D5).
SUITE_OPS={**OPS,"OR":4,"AND":5,"&":5}
SCALAR=set(SCALARS+['REAL'])
ID=re.compile(r'[^\W\d][\w?!]*|[?!][\w?!]*')
NUMBER=re.compile(r'\d+\.(?!\.)(?:\d+)?(?:[Ee][-+]?\d+)?|\d+[Ee][-+]?\d+(?!\w)')
def tokens(text):
    pos=depth=0
    line=1
    while pos<len(text):
        if depth:
            m=re.search(r'\(\*|\*\)',text[pos:])
            if not m: raise TranslationError('unclosed comment')
            depth+=1 if m[0]=='(*' else -1
            end=pos+m.end()
        else:
            m=NUMBER.match(text,pos) or ID.match(text,pos) or TOKEN.match(text,pos)
            end=m.end()
            w=m[0]
            if w[0].isdigit() and w[-1] in 'BCH':
                w=w[:-1]+w[-1].lower()
            if text.startswith('<>',pos):
                w='#'
                end=pos+2
            if w=='(*':depth=1
            elif not w.isspace() and not w.startswith('--'):
                yield w,line
        line+=text.count('\n',pos,end)
        pos=end
    yield '<eof>',line


class Archive(Program):
    def __init__(self,path,source=None):
        self.path=path
        self.ops=SUITE_OPS if source is not None else OPS
        self.seq=self.loops=0
        self.required=set()
        self.withs=[]
        self.scope={}
        self.aliases={}
        self.types={n:f'Scalar({quote(n)})' for n in SCALAR}
        self.procs={}
        self.external={}
        self.storage={}
        self.exports=[]
        self.fragments=False
        text=source if source is not None else path.read_text().replace('\x1e','\n')
        if path.name=='vector.m':
            self.fragments=True
            text='MODULE VectorFragment;\n'+text+'\nEND VectorFragment.'
        if path.name=='menu_fmt.m':
            self.fragments=True
            text='MODULE MenuFragment;\n'+text+'\nEND MenuFragment.'
        if path.name=='igd.m':
            self.fragments=True
            prefix,rest=text.split('MODULE pedGD;')
            text='MODULE pedGD;'+rest.replace('*)\n\nVAR i: INTEGER;', 'VAR i: INTEGER;').replace('PROCEDURE BBP',prefix+'\nPROCEDURE BBP',1)
        if path.name=='testgraphics0.m':
            text=text.replace('\nsadasd\n','\n')
        if path.name=='teTop.m':text=text.replace('p.^seg_no','p^.seg_no')
        if path.name=='bmu6.m':
            backup=path.with_suffix('.m#').read_text()
            for start,end in [('Ошибка генератора констант:', 'END testinhib;'),
                              ('INCL(cmd[j DIV 32],j MOD 32); INC(par);', '  parity error')]:
                i=text.index(start,text.index('PROCEDURE testcsh;'))
                j=backup.index(start,backup.index('PROCEDURE testcsh;'))
                text=text[:i]+backup[j:backup.index(end,j)]+text[text.index(end,i):]
        if path.name=='intCPU.m':
            text=text.replace('push(unpack(k,i))\n','push(unpack(k,i));\n').replace('CoreWR(L-Next()-1),pop())','CoreWR(L-Next()-1,pop())').replace('END intCPU.m','END intCPU.')
        if path.name in ('abcTT.m','Poly.m'):
            text=text.partition('END '+path.stem+'.')[0]+'END '+path.stem+'.'
        if source is None and path.parent.name in ("pc_test","modula2tests"):
            text=""
        self.stream=list(tokens(text))
        self.i=0
        self.word,self.line=self.stream[0]
        source_id=str(path.resolve().relative_to(SYS.parent)) if SYS.parent in path.resolve().parents else path.name
        self.unit='exarc'+sha256(source_id.encode()).hexdigest()[:14]
        self.assembly={}
        self.fixtures={}

    def peek(self,n=1):
        return self.stream[min(self.i+n,len(self.stream)-1)][0]

    def take(self,expected=None):
        w=self.word
        if w=='<eof>' or expected and w!=expected:self.fail('expected '+str(expected))
        self.i+=1
        self.word,self.line=self.stream[self.i]
        return w

    def fail(self,msg):
        raise TranslationError(f'{self.line} {msg} at '+repr(' '.join(w for w,_ in self.stream[max(self.i-4,0):self.i+6])))

    def ident(self):
        if not ID.fullmatch(self.word):self.fail('identifier')
        return self.take()

    def need(self,n):
        self.required.add(n)
        return quote(n)

    def group(self):
        stop={'(':')','[':']','{':'}'}[self.take()]
        while not self.accept(stop):
            if self.word in ('(','[','{'):self.group()
            else:self.take()

    def semicolon(self):
        i=self.i
        while self.word!=';':
            if self.word in ('(','[','{'):self.group()
            else:self.take()
        self.take()
        return ' '.join(w for w,_ in self.stream[i:self.i-1])

    def imports(self):
        if self.accept('EXPORT'):
            self.semicolon()
            return
        base=self.ident() if self.accept('FROM') else None
        self.take('IMPORT')
        if self.accept('FROM'):
            self.wild.append(self.ident())
        else:
            while True:
                key=self.ident()
                target=self.ident() if self.accept(':') or self.accept(':=') else key
                if base:self.external[key]=base+'.'+target
                elif target not in self.scope and target not in self.procs:self.aliases[key]=target
                if not self.accept(','):break
        self.take(';')

    def typ(self):
        if self.accept('POINTER'):
            self.take('TO')
            self.typ()
            return self.types['ADDRESS']
        if self.accept('PROCEDURE'):
            if self.word=='(':self.group()
            if self.accept(':'):self.typ()
            return self.types['PROC']
        if self.accept('SET'):
            self.take('OF')
            self.typ()
            return self.types['BITSET']
        if self.word in ('ARRAY','DYNARR'):
            self.take()
            ranges=[]
            while self.word!='OF':
                if self.accept('('):
                    tags=self.names()
                    self.take(')')
                    for i,k in enumerate(tags):self.scope[k]=f'Num({i})'
                    ranges.append(('Num(0)',f'Num({len(tags)-1})'))
                elif self.accept('['):
                    lo=self.expr()
                    self.take('..')
                    hi=self.expr()
                    self.take(']')
                    ranges.append((lo,hi))
                else:
                    name=self.ident()
                    if name=='CHAR':ranges.append(('Num(0)','Num(255)'))
                    else:ranges.append(('Num(0)',f"H.Lookup({self.need(self.module+'.HIGH.'+name)})"))
                if not self.accept(','):break
            self.take('OF')
            elem=self.typ()
            for lo,hi in reversed(ranges or [('Num(0)','Num(-1)')]):
                elem=f'ArcVector({lo},{hi},{elem})'
            return elem
        if self.word in ('[','{'):
            self.group()
            return self.types['INTEGER']
        if self.accept('('):
            for i,k in enumerate(self.names()):self.scope[k]=f'Num({i})'
            self.take(')')
            return self.types['INTEGER']
        if self.accept('RECORD'):
            fields=[]
            while self.word not in ('END','CASE'):
                names=self.names()
                self.take(':')
                t=self.typ()
                fields.extend((n,t) for n in names)
                if not self.accept(';'):break
            if self.word=='CASE':
                depth=1
                while depth:
                    w=self.take()
                    depth+=int(w in ('RECORD','CASE'))-int(w=='END')
                return f'H.NewValue({self.need(self.module+".variant."+str(self.line))})'
            self.take('END')
            keys=','.join(quote(k) for k,t in fields)
            return 'ArcRecord(['+keys+'],['+','.join(t for k,t in fields)+'])'
        n=self.ident()
        if n in self.types:return self.types[n]
        n=self.qualified(n)
        if n.startswith('SYSTEM.') and n[7:] in SCALAR:return self.types[n[7:]]
        return f'H.NewValue({self.need(n)})'

    def qualified(self,n):
        if self.fragments and self.word=='.' and n in ('wnd','vg'):
            self.aliases[n]=n
        if n in self.aliases and self.accept('.'):
            return self.aliases[n]+'.'+self.ident()
        return self.external.get(n,('+'.join(self.wild) if self.wild else self.module)+'.'+n)

    def expr(self,level=1):
        left=self.atom()
        while self.ops.get(self.word,0)>=level:
            op=self.take()
            right=self.expr(self.ops[op]+1)
            if op in ('&','AND','OR'):
                logic='or' if op=='OR' else 'and'
                left=f'Bool({left}.V.Truth {logic} {right}.V.Truth)'
            else:left=f'ArcBinary({quote(op)},{left},{right})'
        return left

    def args(self):
        a=[]
        self.take('(')
        while self.word!=')':
            a.append(self.expr())
            if not self.accept(','):break
        self.take(')')
        return a

    def atom(self,stmt=False):
        w=self.word
        call=False
        if w=='ARRAY':
            t=self.typ()
            self.take('{')
            items=[]
            while self.word!='}':
                items.append(self.expr())
                if not self.accept(','):break
            self.take('}')
            return 'ArcArray('+t+',['+','.join(items)+'])'
        if w in ('NOT','~','-','+'):
            self.take()
            return f'ArcUnary({quote(w)},{self.atom()})'
        if self.accept('('):
            x=self.expr()
            self.take(')')
        elif self.accept('{'):
            x="Scalar('BITSET')"
            while self.word!='}':
                lo=self.expr()
                hi=self.expr() if self.accept('..') else 'nil'
                x=f'AddRange({x},{lo},{hi})'
                if not self.accept(','):break
            self.take('}')
        elif w[0] in "'\"":
            return super().atom()
        elif w[0].isdigit():
            if '.' in w or NUMBER.fullmatch(w) and not w.endswith('h'):
                self.take()
                return 'ArcReal('+repr(float(w))+')'
            return super().atom()
        elif w in ('TRUE','FALSE','NIL'):
            return super().atom()
        else:
            n=self.ident()
            local=n in self.scope or n in self.procs or n in self.types
            key=n if local else self.qualified(n)
            if key.startswith('SYSTEM.') and key[7:] in BUILTINS:n=key[7:]
            if self.word=='{':
                return self.atom()
            call=self.word=='(' or stmt and self.word in STOPS|{';'}
            if call:
                args=self.args() if self.word=='(' else []
                if n in self.procs:
                    fn,modes=self.procs[n]
                    if modes and modes[-1]=='SEQ':
                        args[len(modes)-1:]=['SequenceOf(['+','.join(args[len(modes)-1:])+'])']
                    x=fn+'(['+','.join(args)+'])'
                elif n in self.scope:x=self.scope[n]+'.V.Invoke(['+','.join(args)+'])'
                elif n in self.types and len(args)==1:x=f'CastTo({self.types[n]},{args[0]})'
                elif n in self.storage:
                    hook=self.module+'.STORAGE.'+n+'.'+self.storage[n]
                    x=f'H.Call({self.need(hook)},['+','.join(args)+'])'
                elif n in BUILTINS:x=f'Builtin({quote(n)},['+','.join(args)+'])'
                else:x=f'H.Call({self.need(key)},['+','.join(args)+'])'
            elif n in self.scope:x=self.scope[n]
            elif n in self.procs:x='Callback(@'+self.procs[n][0]+')'
            elif n in self.types:x=self.types[n]
            elif self.withs and n not in self.external and n not in self.aliases:
                x=f"ArcField(H,[{','.join(self.withs)}],{quote(n)},{quote(key)})"
            else:x=f'H.Lookup({self.need(key)})'
        while self.word in ('[','^','.','('):
            if self.accept('^'):x+='.V.Deref'
            elif self.accept('.'):x+=f'.V.Field({quote(self.ident())})'
            elif self.word=='(':x+='.V.Invoke(['+','.join(self.args())+'])'
            else:
                self.take('[')
                while True:
                    x+=f'.V.Item({self.expr()}.V.N)'
                    if not self.accept(','):break
                self.take(']')
        if stmt and self.word in STOPS|{';'} and not call:
            x+='.V.Invoke([])'
        return x

    def statement(self):
        if self.word==';':return []
        if self.word=='FOR' and self.peek(2)==':':
            key=self.peek()
            self.scope[key]=self.temp('ICell')
            del self.stream[self.i+2:self.i+4]
            return [self.scope[key]+':=Num(0);',*super().statement()]
        if self.accept('WITH'):
            tmp=self.temp('ICell')
            value=self.expr()
            self.take('DO')
            self.withs.append(tmp)
            body=self.block()
            self.withs.pop()
            self.take('END')
            return [f'{tmp}:={value};',*body]
        return super().statement()

    def params(self):
        params=[]
        if self.accept('('):
            while self.word!=')':
                mode=self.take() if self.word in ('VAR','VAL','SEQ') else 'value'
                keys=self.names()
                self.take(':')
                self.typ()
                params.extend((k,mode) for k in keys)
                if not self.accept(';'):break
            self.take(')')
        if self.accept(':'):self.typ()
        self.take(';')
        return params

    def routine(self,name,fn,params,main=False):
        saved=vars(self).copy()
        for attr in ('types','scope','procs','aliases','external','storage','wild'):
            setattr(self,attr,getattr(self,attr).copy())
        self.vars=[]
        init,children,body=[],[],[]
        forwards={}
        def bind(n,x):
            ident=self.unique('v')
            self.scope[n]=ident
            self.vars.append(f'{ident}: ICell;')
            init.append(f'{ident}:={x};')
        for i,(k,mode) in enumerate(params):
            bind(k,f'A[{i}]'+('.V.Clone' if mode in ('value','VAL') else ''))
        while self.word not in ('BEGIN','END','CODE'):
            if self.word in ('FROM','IMPORT','EXPORT'):
                self.imports()
                continue
            if self.accept('WITH'):
                self.take('STORAGE')
                if self.accept(':'):
                    provider=self.ident()
                    module=self.aliases.get(provider,provider)
                    for op in ('NEW','RESIZE','DISPOSE'):
                        self.storage[op]=module+'.'+op
                else:
                    self.take('(')
                    while self.word!=')':
                        op=self.ident()
                        self.take(':')
                        target=self.ident()
                        self.storage[op]=self.qualified(target)
                        if not self.accept(';'):break
                    self.take(')')
                self.take(';')
                continue
            section=self.take()
            if section in ('MODULE','PROCEDURE'):
                sub=self.ident()
                child=forwards.pop(sub,None) or self.unique('p')
                if section=='MODULE':
                    self.semicolon()
                    args=[]
                else:args=self.params()
                self.procs[sub]=child,[m for k,m in args]
                if self.accept('FORWARD'):
                    self.take(';')
                    forwards[sub]=child
                    children.append(f'function {child}(const A:array of ICell):ICell; forward;')
                    continue
                routine=self.routine(sub,child,args)
                # A Pascal function's own @name denotes its result slot.
                # Take recursive callbacks from the enclosing lexical scope.
                ref='Callback(@'+child+')'
                if any(ref in line for line in routine):
                    forward=f'function {child}(const A:array of ICell):ICell; forward;'
                    if forward not in children:children.append(forward)
                    children.append(f'function Ref{child}:ICell; begin Result:={ref} end;')
                    routine=[line.replace(ref,'Ref'+child+'()') for line in routine]
                children+=routine
                if section=='MODULE':init.append(child+'([]);')
                self.take(';')
            elif section in ('TYPE','VAR','CONST','VAL'):
                while self.word not in SECTIONS:
                    keys=self.names()
                    if section in ('VAR','VAL'):
                        self.take(':')
                        typ=self.typ()
                        for k in keys:bind(k,typ)
                    else:
                        self.take('=')
                        if section=='TYPE':self.types[keys[0]]=self.typ()
                        else:bind(keys[0],self.expr())
                    self.take(';')
            else:self.fail('declaration '+section)
        if self.accept('CODE'):
            start=self.i
            while not (self.word=='END' and self.peek()==name):self.take()
            code=' '.join(w for w,_ in self.stream[start:self.i])
            if code in ('mcd . move','cod . move','move','0C0h') and len(params)==3:
                body=['ArcMove(A[0],A[1],A[2]);']
            elif code in ('copt mul','copt fmul') and len(params)==1:
                body=["Result:=ArcBinary('*',A[0],A[0]);"]
            elif code=='bit' and len(params)==1:
                body=['Result:=ArcBit(A[0]);']
            elif code=='0EDh' and len(params)==4:
                body=['ArcFieldBits(A[0],A[1],A[2],A[3]);']
            elif code=='0ECh' and len(params)==3:
                body=['Result:=ArcFieldBits(A[0],A[1],A[2],nil);']
            else:
                key=self.module+'.CODE.'+name+'.'+sha256(code.encode()).hexdigest()[:10]
                self.assembly[key]=code
                body=[f'Result:=H.Call({self.need(key)},A);']
        elif self.accept('BEGIN'):body=self.block()
        self.take('END')
        self.take(name)
        if main:
            for n,(child,modes) in self.procs.items():
                body.append(f'if Entry={quote(n)} then Exit({child}(Args));')
            body.append("if Entry<>'' then raise EMxFault.Create('Unknown entry '+Entry);")
        else:init.insert(0,f'CheckCount(A,{len(params)});')
        lines=[f'function {fn}(const A: array of ICell): ICell; {{ {name} }}']
        if self.vars:lines+=['var',*indent(self.vars)]
        lines+=indent(children)+['begin','  Result:=nil;',*indent(init+body),'end;']
        for k in ('types','scope','procs','aliases','external','storage','wild','vars'):
            setattr(self,k,saved.get(k))
        return lines

    def status(self):
        if 'cases.txt' in self.fixtures:return 'suite'
        if self.fragments:return 'fragment'
        if self.path.name in ('intVM.m','pedDigitizer.m'):return 'incomplete'
        return 'archive'

    def generate(self):
        if self.path.parent.name in ('pc_test','modula2tests'):
            return self.suite()
        return self.translate()

    def translate(self):
        self.wild=[]
        self.implementation=self.accept('IMPLEMENTATION')
        self.take('MODULE')
        self.module=self.ident()
        self.semicolon()
        body=self.routine(self.module,'Main',[],True)
        self.take('.')
        if self.word!='<eof>':self.fail('trailing')
        head='function Run(H:TImports; const Entry:string; const Args:array of ICell):ICell;'
        lines=['unit '+self.unit+';', '{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}',
               'interface','uses ExValues;',head,'implementation','uses ExArchive,ExKronos;',head,
               *indent(body),'begin']
        if self.required:
            lines+=["  if H=nil then raise EMxFault.Create('Missing archive provider');"]
            for n in sorted(self.required):lines.append(f'  H.Require([{quote(n)}]);')
        return self.unit,'\n'.join(lines+['  Result:=Main([]);','end;','end.',''])

    def suite(self):
        # '$' separates compiler inputs. Only $c and $cx request compilation.
        # Keep malformed inputs intact for diagnostics instead of repairing them.
        cases=re.findall(r'(?ms)^\$(\w*)[ \t]*\n(.*?)(?=^\$|\Z)',self.path.read_text())
        if not cases:raise TranslationError('Missing test sections')
        head='function RunCase(H:TImports; Index:Integer):ICell;'
        lines=['unit '+self.unit+';', '{$mode objfpc}{$H+}{$B-}{$modeswitch nestedprocvars}',
               'interface','uses ExValues;',f'const CaseCount={len(cases)};',head,
               'implementation','uses ExArchive,ExKronos;']
        dispatch=[]
        mode=[]
        definition=None
        for i,(tag,text) in enumerate(cases,1):
            if tag not in ('','c','cx'):raise TranslationError('Unknown test mode '+tag)
            if not tag:
                self.fixtures[f'input{i}.m']=text
                mode.append('input')
                continue
            part=Archive(self.path,text)
            if part.word=='DEFINITION':
                part.take()
                part.take('MODULE')
                definition=part.ident()
                self.fixtures[definition+'.d']=text
                mode.append('definition')
                continue
            _,code=part.translate()
            if definition:
                if not part.implementation or part.module!=definition:
                    raise TranslationError('Unpaired suite interface '+definition)
                definition=None
            self.required.update(part.required)
            self.assembly.update(part.assembly)
            routine=code.split('implementation\nuses ExArchive,ExKronos;\n',1)[1].removesuffix('end.\n')
            lines.append(routine.replace('function Run(',f'function Case{i}(',1))
            dispatch.append(f"    {i}: Result:=Case{i}(H,'',[]);")
            mode.append(tag)
        if definition:raise TranslationError('Missing test implementation')
        lines.extend([head,'begin','  case Index of',*dispatch,
                      "  else raise EMxFault.Create('No executable test at this index') end;",
                      'end;','end.',''])
        self.fixtures['cases.txt']=''.join(f'{i} {tag}\n' for i,tag in enumerate(mode,1))
        return self.unit,'\n'.join(lines)
