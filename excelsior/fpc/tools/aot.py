"""Translate MX objects to static Pascal basic blocks. No opcode fetch at runtime."""
from pathlib import Path
import re, struct, sys
from aot_sources import ROOT, OBJECTS, ARCHIVE, BATCHES

# Operand sizes in bytes. CASE stores a variable-length offset table separately.
SIZE = {op:1 for op in (0x10,0x14,0x15,0x16,0x1a,0x1b,0x1e,0x1f,
    0x20,0x21,0x23,0x30,0x31,0x33,0x9f,0xb6,0xb7,0xbe,0xbf,0xc4,0xc9,0xcd,0xcf,0xe3,0xf1,0xf2,0xf3,0xf9,0xfc)}
SIZE.update({op:2 for op in (0x11,0x17,0x18,0x19,0x1c,0x1d,0x22,0x32,0xba,0xc2,0xcc,0xeb)})
SIZE.update({0x12:4,0xb8:3,0xb9:3})

class Module:
    def __init__(self, obj):
        data = obj.read_bytes()
        h = struct.unpack_from('<16I',data)
        self.name = data[64:data.index(0,64)].decode('ascii')
        self.file = obj.stem
        base = 64+4*h[3]
        end = base+4*h[4]
        self.code = data[base:end]
        self.entries = struct.unpack_from(f'<{h[9]}I',self.code)
        self.stamp = h[1]
        self.stamps = {}
        self.stamp = h[1]
        self.stamps = {}
        self.stamp = h[1]
        self.stamps = {}
        self.stamp = h[1]
        self.stamps = {}
        self.stamp = h[1]
        self.stamps = {}
        self.stamp = h[1]
        self.stamps = {}
        self.stamp = h[1]
        self.stamps = {}
        self.stamp = h[1]
        self.stamps = {}
        self.stamp = h[1]
        self.stamps = {}
        self.imports = []
        pos = end+8*h[10]
        for _ in range(h[8]-1):
            stop = data.index(0,pos+4)
            self.imports.insert(0,data[pos+4:stop].decode('ascii'))
            self.stamps[self.imports[0]] = struct.unpack_from('<I',data,pos)[0]
            self.stamps[self.imports[0]] = struct.unpack_from('<I',data,pos)[0]
            self.stamps[self.imports[0]] = struct.unpack_from('<I',data,pos)[0]
            self.stamps[self.imports[0]] = struct.unpack_from('<I',data,pos)[0]
            self.stamps[self.imports[0]] = struct.unpack_from('<I',data,pos)[0]
            self.stamps[self.imports[0]] = struct.unpack_from('<I',data,pos)[0]
            self.stamps[self.imports[0]] = struct.unpack_from('<I',data,pos)[0]
            self.stamps[self.imports[0]] = struct.unpack_from('<I',data,pos)[0]
            self.stamps[self.imports[0]] = struct.unpack_from('<I',data,pos)[0]
            pos = (stop+4)&~3
        if pos!=len(data):
            raise ValueError(f'{self.name}: malformed import table')
        self.globals = h[7]-h[8]
        self.pool = data[64:base]
        self.multi = list(struct.iter_unpack('<II',data[end:end+8*h[10]]))
        self.tables = {}
        self.ops = {}
        self.labels = set(self.entries)
        self.discover()
        # MX's indexed CASE stores absolute instruction offsets in the pool.
        # Recover the arms, including shared suffixes after unconditional jumps.
        p=len(self.entries)*4
        while p<len(self.code):
            if p in self.tables:
                p=self.tables[p]
                continue
            if p not in self.ops:
                if len(self.code)-p<=3 and all(x in (0,255) for x in self.code[p:]): break
                self.labels.add(p)
                self.discover([p])
            p=self.ops[p][2]
        if any(op==0xbd for op,*_ in self.ops.values()):
            self.labels.update(x for x, in struct.iter_unpack('<I',self.pool) if x in self.ops)

    def word(self,p):
        return struct.unpack_from('<H',self.code,p)[0]

    def discover(self,pending=None):
        if pending is None: pending = list(self.labels)
        while pending:
            p = pending.pop()
            while p not in self.ops:
                if not len(self.entries)*4<=p<len(self.code):
                    raise ValueError((self.name,p,len(self.code)))
                op = self.code[p]
                q = p+1+SIZE.get(op,0)
                if q>len(self.code):
                    raise ValueError(f'{self.name}: truncated operand at {p}')
                arg = int.from_bytes(self.code[p+1:q],'little')
                targets = []
                if 0x18<=op<=0x1f:
                    targets = [q-arg if op&4 else q+arg]
                    if not op&1: targets.append(q)
                elif op in (0xbe,0xbf): targets = [q,q+arg]
                elif op in (0xb8,0xb9): targets = [q,q+(arg>>8)*(1 if op==0xb8 else -1)]
                elif op==0xba:
                    t=q+arg
                    size=self.word(t+2)-self.word(t)+2
                    targets = [i+2-self.word(i) for i in range(t+4,t+4+size*2,2)]
                    if size<2:
                        raise ValueError(f'{self.name}: invalid CASE at {p}')
                    self.tables[t]=t+4+size*2
                    targets.append(self.tables[t])
                elif op in (0x85,0x87) or 0xcc<=op<=0xdf: targets=[q]
                self.ops[p]=(op,arg,q,targets)
                if targets:
                    pending.extend(targets)
                    self.labels.update(targets)
                    break
                if op in (0xca,0xbb,0xbd,0x84,0x81): break
                if q==len(self.code): break
                p=q

def read(folder):
    modules = {}
    for key,(stem,_) in OBJECTS.items():
        m=Module(folder/(stem+'.cod'))
        if m.name!=key[1]:
            raise ValueError(f'{key}: wrong module {m.name}')
        modules[key]=m
    for (group,name),m in modules.items():
        # Prefer local implementations. Shared dependencies must come from
        # the base system or from a unique compatible system library.
        refs=[]
        for n in m.imports:
            # Local definitions take precedence in archival scopes. Two
            # incompatible variants can be generated in the same second.
            if group in ARCHIVE and n+'.d' in BATCHES[group] and (group,n) not in modules:
                refs.append((group,n))
                continue
            choices=[(g,n) for g in dict.fromkeys((group,'','support')) if (g,n) in modules]
            if not choices:
                choices=[k for k in modules if k[1]==n and k[0].startswith('sys/')
                         and modules[k].stamp==m.stamps[n]]
                if len(choices)!=1:
                    raise ValueError(f'{group}/{name}: ambiguous or missing {n}: {choices}')
            key=choices[0]
            if modules[key].stamp!=m.stamps[n]:
                raise ValueError(f'{group}/{name}: incompatible import {n}')
            refs.append(key)
        m.imports=refs
        for p,(op,a,_,_) in m.ops.items():
            if op in (0xcd,0xcf) or 0xd0<=op<=0xdf:
                number=a if op<0xd0 else op & 15
                if number>=len(m.entries):
                    raise ValueError(f'{m.name}: local procedure {number} at {p}')
            if op not in (0xcc,0xeb,0x17,0x22,0x32):
                continue
            target,number=a & 255,a>>8
            if target>len(m.imports) or (target==0 and op!=0xeb):
                raise ValueError(f'{m.name}: invalid import {target} at {p}')
            if target and m.imports[target-1] not in modules:
                continue  # external ABI, no implementation to validate slots against
            dest=modules[m.imports[target-1]] if target else m
            limit=len(dest.entries) if op in (0xcc,0xeb) else dest.globals
            if number>=limit:
                raise ValueError(f'{m.name}: invalid {dest.name} slot {number} at {p}')
    # Propagate missing implementations around import cycles to a fixed point.
    for m in modules.values():
        m.missing = {n for g,n in m.imports if (g,n) not in modules}
    changed = True
    while changed:
        changed = False
        for m in modules.values():
            count = len(m.missing)
            for key in m.imports:
                if key in modules:
                    m.missing.update(modules[key].missing)
            changed |= count != len(m.missing)
    return modules

def templates(cpu):
    """Share the checked word operations with the interpreter at generation time."""
    body = cpu.split('      Op := Fetch;',1)[1].split("      else Trap('unsupported opcode",1)[0]
    arms = list(re.finditer(r'^        ([0-9A-F$.,]+):',body,re.M))
    result = {}
    for i,match in enumerate(arms):
        text=body[match.end():arms[i+1].start() if i+1<len(arms) else None].strip()
        for span in match[1].split(','):
            bounds=[int(x.replace('$','0x'),0) for x in span.split('..')]
            for op in range(bounds[0],bounds[-1]+1):
                result[op]=text
    result.update({
        0x80:'FillChar(Ports[0],Length(Ports)*SizeOf(Integer),0);',
        0x92:'StaticDisk;',
        0x93:'TestResetByte;',
        0x96:'C := Pop; B := Pop; A := Pop; CopyWords(A,B,C);',
        0x97:'BitTransfer(False);',
        0xee:'BitTransfer(False);',
        0xf8:'BoxesIntersect;',
        0xf9:'Graphics(X);',
        0x81:'Finished := True;',
        0x85:'TransferProcess;',
        0x86:'A := Addr(Pop); Push(Mem[A]); Mem[A] := 0;',
        0x87:'if Mask=0 then Finished := True else Task.Kernel.Delay(1);',
        0x90:'Push(Ports[Word(Pop)]);',
        0x91:'B := Pop; Ports[Word(Pop)] := B;',
        0xfc:"case X of 0: Push(7); 2: Push(2); else Trap('system query') end;",
        0x12:'Push(LongInt(X));',
    })
    return result

def helpers(cpu, used):
    ops=templates(cpu)
    names={int(v,16):'K_'+n for n,v in re.findall(r'(\w+)\s*=\s*([A-F0-9]+)h;', (ROOT.parent/'src/sys/def/defCodes.d').read_text())}
    lines=[]
    for op in sorted(used):
        if 0x18<=op<=0x1f or op==0xba: continue
        text=ops[op]
        param='(X: Cardinal)' if op==0x12 else ('(X: Integer)' if op in SIZE else '')
        if op in (0xb8,0xb9):
            text=text.replace('Fetch16','(X shr 8)').replace('Fetch','(X and 255)')
        elif op in (0x17,0x22,0x32,0xcc,0xeb):
            text=text.replace('Fetch','(X and 255)',1).replace('Fetch','(X shr 8)')
        elif 0x98<=op<=0x9f:
            text=f'FloatOp({op},'+('X' if op==0x9f else '0')+');'
        else:
            text=text.replace('Fetch16','X').replace('Fetch','X')
        text=re.sub(r'\bOp\b',str(op),text)
        text=text.replace('Continue;','Exit;').replace('if A = 71 then Exit;', 'if A = 71 then begin Finished := True; Exit end;')
        text=text.replace("if M.Name = 'echo' then IO.WriteLn('');","Finished := True;")
        local=' var I: Integer;' if 'for I :=' in text else ''
        lines.append(f'  procedure {names[op]}{param};{local}\n  begin\n    {text}\n  end;')
    return names, '\n'.join(lines)

def blocks(m, index, names):
    groups={}
    emitted=set()
    for p in sorted(m.labels):
        stmts=[]
        start=p
        while True:
            if p in emitted:
                raise ValueError(f'{m.name}: overlapping blocks at {p}')
            emitted.add(p)
            op,arg,q,targets=m.ops[p]
            if op==0xba:
                lo=m.word(q+arg)
                stmts.append(f'Store({targets[-1]}); case Pop of')
                stmts.extend(f'{lo+i}: PC:={address};' for i,address in enumerate(targets[1:-1]))
                stmts.append(f'else PC:={targets[0]} end;')
            elif 0x18<=op<=0x1f:
                stmts.append(f'PC:={targets[0]};' if op&1 else f'if Pop=0 then PC:={targets[0]} else PC:={q};')
            else:
                if targets or op in (0x85,0x87): stmts.append(f'PC:={q};')
                stmts.append(names[op]+(f'({arg})' if op in SIZE else '')+';')
            if targets or op in (0xca,0xbb,0xbd,0x84,0x81,0x85,0x87): break
            if q in m.labels or q>=len(m.code):
                stmts.append(f'PC:={q};')
                break
            p=q
        groups.setdefault(start//1024,[]).append(f'    {start}: begin '+ ' '.join(stmts)+' end;')
    if emitted!=m.ops.keys():
        raise ValueError(f'{m.name}: untranslated instructions')
    lines=[]
    for g,body in groups.items():
        lines.extend([f'  procedure Block{index}_{g};','  begin','    case PC of',*body,
                      "    else Trap('invalid block') end;",'  end;'])
    lines.extend([f'  procedure Module{index};','  begin','    case PC div 1024 of'])
    lines.extend(f'    {g}: Block{index}_{g};' for g in groups)
    lines.extend(["    else Trap('invalid page') end;",'  end;'])
    return '\n'.join(lines)+'\n'

def metadata(m,index,ids):
    # Store only constants, procedure entries and multi-global descriptors.
    data=m.pool+struct.pack(f'<{len(m.entries)}I',*m.entries)+b''.join(struct.pack('<II',*pair) for pair in m.multi)
    lines=[f'  procedure Init{index};',f'  const DataBytes: array[0..{len(data)-1}] of Byte = (']
    lines.append(',\n'.join('    '+','.join(map(str,data[i:i+32])) for i in range(0,len(data),32))+');')
    lines += [f'  begin with Modules[{index}] do begin',f"    Name := '{m.name}'; Path := Name+'.pas';",
        f'    Pool := {len(m.pool)//4}; Procs := {len(m.entries)}; Code := Procs;',
        f'    Multi := {len(m.multi)}; Extra := {sum(s for _,s in m.multi)};',
        f'    Globals := {m.globals+len(m.imports)+1}; SetLength(Imports,{len(m.imports)});',
        '    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));']
    for i,n in enumerate(reversed(m.imports)):
        lines.append(f'    Imports[{i}].Target := {ids.get(n,-1)};')
        if n not in ids:
            lines.append(f"    Imports[{i}].Name := '{n[1]}';")
    if m.missing:
        lines.append(f"    Missing := '{', '.join(sorted(m.missing))}';")
    return '\n'.join(lines+['  end end;',''])

def generate(folder,modules):
    cpu=(ROOT/'runtime/excpu.inc').read_text()
    used={op for m in modules.values() for op,*_ in m.ops.values()}
    names,support=helpers(cpu,used)
    ids={n:i for i,n in enumerate(modules)}
    lines=[support]
    shared={}
    for name,m in modules.items():
        i=ids[name]
        file=f'static_{m.file}.inc'
        # Identical instructions and CASE labels can share code, but never
        # globals, import slots, or the constant pool of a different variant.
        owner=shared.setdefault((m.code,frozenset(m.labels)),i)
        body=blocks(m,i,names) if owner==i else (
            f'  procedure Module{i}; begin Module{owner} end;\n')
        (folder/file).write_text(metadata(m,i,ids)+body)
        lines.append('  {$I '+file+'}')
    lines.extend(['  procedure InitModules;', '  begin', f'    SetLength(Modules,{len(ids)});'])
    lines.extend(f'    Init{i};' for i in ids.values())
    lines.extend(['  end;', '  procedure RunBlock;', '  begin', '    case Current of'])
    lines.extend(f'      {i}: Module{i};' for i in ids.values())
    lines.extend(["    else Trap('static module') end;", '  end;'])
    (folder/'exstatic.inc').write_text('\n'.join(lines)+'\n')


if __name__=='__main__':
    folder=Path(sys.argv[1])
    modules=read(folder)
    generate(folder,modules)
    print(f'{len(modules)} modules, {sum(len(m.entries) for m in modules.values())} entries, '
          f'{sum(len(m.labels) for m in modules.values())} basic blocks')
