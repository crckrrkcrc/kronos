"""Lower MX procedures to checked Pascal assignments and local control flow.

The input is the same validated MX object used for bootstrap comparisons.
The expression stack is symbolic at generation time. Materialize reads in
order (a later store may alias them), share duplicates, and transfer live
values at procedure/branch boundaries only. The calling convention still
keeps the same ABI for translated procedures and handwritten adapters.
"""
from bisect import bisect_right
from collections import defaultdict
from hashlib import sha256
from aot import Module


# Addresses refer to these exact MX bodies. Review the source-level fixes
# and the five NativeCAD entry points if a procedure moves.
CAD_CODE = {
    'm182_bcBase': 'e07fc81b0a4b44589e69ec362adb28e9163b08ef0adea26dce51118e1ded0eb0',
    'm184_bcDim': '8d0e897c2427c9ceed9321484a98a25417cf6185af5c17321bfb6adfbf8403fa',
    'm186_bcFile': 'ab579d105fef402d6aecbeb2081f70cf79970ce9ae941c4035532583304a3e34',
    'm188_bcObj': '11d8f9ab605aa9507e718b3794c0381c89acb8569569fa6eab76337ec499eb7b',
    'm192_bcTool': '0a6dca167d6ece3455cacf1fb921fd4a32a0f1e8b891822938dd6bf645e119f2',
    'm193_bcad': 'b882ef96c44bb03348034604702dd7b5c9595608c1e1120e3dd11727bce9af0a',
}


def prepare_cad(m):
    expected = CAD_CODE.get(m.file)
    if expected and sha256(m.code).hexdigest()!=expected:
        raise ValueError(f'{m.file}: review BCAD patches against the new MX output')
    def replace(pc,op,x=0):
        m.ops[pc] = (op,x,*m.ops[pc][2:])
    if m.file=='m184_bcDim':
        # read_angle: put the second English prompt pair into s3/s4.
        replace(6830,0x26)
        replace(6836,0x27)
    elif m.file=='m188_bcObj':
        # dispose_mrk: HIGH(mark_pln), not HIGH(mark_lin).
        replace(765,0x21,19)


class Block:
    def __init__(self, module, local, start, visited):
        self.lines = []
        self.start = start
        self.module = module
        self.diagnostic = module.name in ('krest','krest7')
        self.stack = []
        self.count = 0
        self.local = local
        p = start
        while True:
            if p in visited:
                raise ValueError(f'{module.name}: overlapping code at {p}')
            visited.add(p)
            op, x, q, targets = module.ops[p]
            if module.file=='m193_bcad' and start in (1816,1821,3486,3491):
                # Leave Radius and Diameter enabled in both menu languages.
                if op==0xcc:
                    self.emit(self.branch(q))
                    break
                p=q
                continue
            if module.file=='m182_bcBase' and p in (14133,14135):
                # wmonitor: the menu bar may have no active object or view.
                ref = self.stack[-1] if p==14133 else 'D.Words[D.Check(D.Frame^+7)]'
                self.emit(f'if {ref}=$7FFFFF80 then begin D.ReturnFrame(); Exit end')
            if module.file=='m186_bcFile':
                if 4980<=p<=4983:
                    # Keep the old view mask descriptor for RESIZE.
                    p=q
                    continue
                if p==7340:
                    # create_model: initialize fname from name.
                    model=self.temp('D.Words[D.Check(D.Frame^+8)]')
                    self.emit(f'D.ForwardWords({model}+8,{model},8)')
                if p==1515:
                    # write_all: prompt for a destination on unnamed models.
                    self.emit('if D.Bytes[D.ByteIndex(D.Words[D.Check(D.Frame^+5)],0)]=0 then begin '
                              'D.ResultWord(200); D.ResultWord(220); PC := 1645; D.Enter(1,D.Frame^); Exit end')
                if p==6418:
                    q=6416  # resume after Files.Write in the added continuation
            if 0x18 <= op <= 0x1f:
                condition = None if op & 1 else self.pop()
                self.flush()
                if condition is not None and condition.lstrip('-').isdigit():
                    self.emit(self.branch(q if int(condition) else targets[0]))
                elif condition is None:
                    self.emit(self.branch(targets[0]))
                else:
                    self.emit(f'if {condition}=0 then {self.branch(targets[0])} else {self.branch(q)}')
                break
            if op in (0xbe, 0xbf):
                a = self.pop()
                self.flush()
                test, flag = ('<>', 1) if op == 0xbe else ('=', 0)
                if a.lstrip('-').isdigit():
                    taken = bool(int(a)) == bool(flag)
                    if taken:
                        self.emit(f'D.ResultWord({flag})')
                    self.emit(self.branch(q+x if taken else q))
                else:
                    self.emit(f'if {a}{test}0 then begin D.ResultWord({flag}); {self.branch(q+x)} end else {self.branch(q)}')
                break
            if op == 0xbd:
                a = self.pop()
                self.flush()
                self.emit(f'PC := {a}')
                self.emit('Exit')
                break
            if 0xcc <= op <= 0xdf or op in (0x81,0x84,0x85,0x87,0xca):
                self.transfer(op,x,q)
                break
            if self.diagnostic and op in (0xc6,0xc7):
                if op==0xc6: a,b,c = self.args(3)
                else:
                    a,c = self.args(2)
                    b = '0'
                self.stack.append(a)
                self.flush()
                self.emit(f'PC := {q}')
                self.emit(f'if ({a}<{b}) or ({a}>{c}) then D.Interrupt($4A)')
                self.emit('Exit')
                break
            self.lower(op,x)
            if q in module.labels:
                self.flush()
                self.emit(self.branch(q))
                break
            p = q

    def branch(self, dest):
        if self.diagnostic and dest<=self.start and dest in self.local:
            # Return to the dispatcher while clock interrupts are enabled.
            return f'begin D.Step({dest}); if D.Mask^ and 2<>0 then Exit; goto B{dest} end'
        if dest in self.local:
            return f'begin D.Step({dest}); goto B{dest} end'
        return f'begin PC := {dest}; Exit end'

    def emit(self, text):
        self.lines.append('  '+text+';')

    def temp(self, expr=None):
        self.count += 1
        name = f'v{self.count}'
        if expr is not None:
            self.emit(f'{name} := {expr}')
        return name

    def pop(self):
        return self.stack.pop() if self.stack else self.temp('D.Argument()')

    def args(self, n):
        return [self.pop() for _ in range(n)][::-1]

    def value(self, expr):
        self.stack.append(self.temp(expr))

    def flush(self):
        for arg in self.stack:
            self.emit(f'D.ResultWord({arg})')
        self.stack.clear()

    def transfer(self, op, x, q):
        if op == 0x84:
            a = self.pop()
            self.flush()
            halt = "D.Trap('HALT '+IntToStr(D.Argument()))"
            if self.diagnostic and a=='255':
                self.emit(f'PC := {q}')
                self.emit('D.Interrupt(255)')
            elif a == '71':
                self.emit('D.Finished^ := True')
            elif a == '77':
                self.emit(halt)
            elif a.lstrip('-').isdigit():
                self.emit(f"D.Trap('TRAP {a}')")
            else:
                self.lines.append(f'  if {a}=71 then D.Finished^ := True')
                self.lines.append(f'  else if {a}=77 then {halt}')
                self.emit(f"else D.Trap('TRAP '+IntToStr({a}))")
        else:
            link = self.pop() if op == 0xcd else 'D.Frame^'
            self.flush()
            if op not in (0xca,0x81):
                self.emit(f'PC := {q}')
            if op==0x81 and self.diagnostic:
                self.emit("D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4))")
            elif op == 0xca:
                self.emit('D.ReturnFrame()')
            elif op == 0xcc:
                self.emit(f'D.Invoke(D.Target({x&255}),{x>>8})')
            elif op in (0x81,0x85,0x87,0xce):
                self.emit({0x81:'D.Finished^ := True',0x85:'D.TransferProcess()',
                           0x87:'D.Idle()',0xce:'D.IndirectCall()'}[op])
            else:
                self.emit(f'D.Enter({x if op<0xd0 else op&15},{link})')
        self.emit('Exit')

    def lower(self, op, x):
        emit, val, pop = self.emit, self.value, self.pop
        if op <= 0x13:
            n = op if op<16 else (0x7fffff80 if op==0x13 else x)
            self.stack.append(str(n if n<2**31 else n-2**32))
        elif op in (0x14,0x15,0x16,0x17,0xf1):
            if op == 0x14: val(f'D.Check(D.Frame^+{x})')
            if op == 0x15: val(f'D.Global(0)+{x}' if self.diagnostic else f'D.Global({x})')
            if op == 0x16:
                # MX also uses address addition for signed grid coordinates
                # in DWS.Pnt and gc11.view. Check addresses when dereferenced.
                signed = self.diagnostic or self.module.name in ('DWS','gc11')
                val(f'LongInt(Int64({pop()})+{x})' if signed else f'D.Check(Int64({pop()})+{x})')
            if op == 0x17: val(f'D.ExternalAddress(D.Target({x&255}),{x>>8})')
            if op == 0xf1: val(f'D.Frame^-{x+1}' if self.diagnostic else f'D.Check(D.Frame^-{x+1})')
        elif 0x20<=op<=0x7f or op in (0xf2,0xf3):
            self.memory(op,x)
        elif op == 0x80: emit('D.ResetPorts()')
        elif op == 0x82: val('D.Mask^')
        elif op == 0x83: emit(f'D.Mask^ := {pop()}')
        elif op == 0x86:
            ptr = self.temp(f'D.Check({pop()})')
            val(f'D.Words[{ptr}]')
            emit(f'D.Words[{ptr}] := 0')
        elif 0x88<=op<=0x8a:
            a,b = self.args(2)
            sign = '+-*'[op-0x88]
            cast = 'CPUWord' if self.module.name=='krest' else 'LongInt'
            val(f'{cast}(Int64({a}) {sign} ({b}))')
        elif op in (0x8b,0xaf,0xe3):
            a,b = self.args(2)
            kind = {0x8b:'kdDiv',0xaf:'kdMod'}.get(op,{1:'kdQuot',3:'kdRem'}.get(x))
            if kind:
                if not b.isdigit() or b == '0':
                    emit(f"if {b}=0 then D.Trap('division by zero')")
                val(f'KronosDivide({a},{b},{kind})')
            elif x == 0: val(f'LongInt(Cardinal({a}) shr ({b} and 31))')
            elif x == 2: val(f'LongInt({a} and ((Int64(1) shl ({b} and 31))-1))')
            else: raise ValueError(f'QUOT {x}')
        elif 0x8c<=op<=0x8f:
            a,b = self.args(2)
            if op==0x8c:
                val(f'LongInt(Cardinal({a}) shl ({b} and 31))')
            elif op==0x8d:
                val(f'SarLongInt({a},{b} and 31)')
            else:
                fn = 'RolDWord' if op==0x8e else 'RorDWord'
                val(f'LongInt({fn}(Cardinal({a}),{b} and 31))')
        elif op==0x90: val(f'D.Ports[Word({pop()})]')
        elif op==0x91:
            a,b = self.args(2)
            if self.module.name in ('krest','krest7','UTK6','her','tst'):
                emit(f'D.WritePort({a},{b})')
            else:
                emit(f'D.Ports[Word({a})] := {b}')
        elif op in (0x92,0x93,0x97,0xee,0xf9):
            self.flush()
            emit({0x92:'D.StaticDisk()',0x93:'D.TestResetByte()',0xf9:f'D.Graphics({x})'}.get(op,'D.BitTransfer(False)'))
        elif 0x98<=op<=0x9f:
            self.floating(op,x)
        elif 0xa0<=op<=0xa5:
            a,b = self.args(2)
            rel = ('<','<=','>','>=','=','<>')[op-0xa0]
            val(f'Ord({a} {rel} {b})')
        elif op in (0xa6,0xa7):
            cast = 'CPUWord' if self.module.name=='krest' else 'LongInt'
            fn = 'Abs' if op==0xa6 else '-'
            a = pop()
            val(f'{cast}({fn}(Int64({a})))' if self.diagnostic else f'{fn}({a})')
        elif 0xa8<=op<=0xab:
            a,b = self.args(2)
            sign = ('or','and','xor','and not')[op-0xa8]
            val(f'{a} {sign} ({b})')
        elif op==0xac:
            a,b = self.args(2)
            val(f'Ord((Cardinal({a})<32) and Odd(Cardinal({b}) shr ({a} and 31)))')
        elif op==0xad:
            a = pop()
            if not a.isdigit() or int(a)>31:
                emit(f"if Cardinal({a})>31 then D.Trap('set element')")
            val(f'LongInt(Cardinal(1) shl {a})')
        elif op==0xae: val(f'Ord({pop()}=0)')
        elif op==0xb0: emit(f'D.Release({pop()})')
        elif op==0xb1: pop()
        elif op in (0xb2,0xb3,0xb4):
            a = pop() if op!=0xb3 else None
            self.flush()
            if op==0xb2: emit(f'D.RestoreValues({a})')
            else:
                emit('D.SaveValues()')
                if a: emit(f'D.Store({a})')
        elif op==0xb5:
            a=pop()
            self.stack.extend((a,a))
        elif op in (0xb6,0xb7):
            a,b = self.args(2)
            size = self.temp(f'{b} div 4+1' if op==0xb6 else f'{b}+1')
            dest = self.temp(f'D.Reserve({size})')
            emit(f'D.Words[D.Check(D.Frame^+{x})] := {dest}')
            emit(f'D.CopyWords({dest},{a},{size})')
        elif op in (0x96,0xc0):
            a,b,c = self.args(3)
            fn = 'CopyWords' if op==0x96 else 'ForwardWords'
            emit(f'D.{fn}({a},{b},{c})')
        elif op==0xc1:
            a = pop()
            emit(f"if {a}=$7FFFFF80 then D.Trap('NIL')")
            self.stack.append(a)
        elif op==0xc2: val(f'D.Pool()+{x}')
        elif op==0xc3:
            a,b = self.args(2)
            left,right = self.temp(),self.temp()
            emit(f'D.CompareText({a},{b},{left},{right})')
            self.stack.extend((left,right))
        elif op in (0xc4,0xc5):
            a = 'D.Frame^'
            for _ in range(x if op==0xc4 else 1):
                a = self.temp(f'D.Words[D.Check({a})]')
            self.stack.append(a)
        elif op in (0xc6,0xc7,0xf5,0xf6):
            if op in (0xc6,0xf5): a,b,c = self.args(3)
            else:
                a,c = self.args(2)
                b='0'
            if op<0xf0:
                if not (all(v.lstrip('-').isdigit() for v in (a,b,c)) and int(b)<=int(a)<=int(c)):
                    emit(f"if ({a}<{b}) or ({a}>{c}) then D.Trap('range')")
                self.stack.append(a)
            else: val(f'Ord(({a}>={b}) and ({a}<={c}))')
        elif op==0xc8: val(f'D.Reserve({pop()})')
        elif op==0xc9: emit(f'D.Reserve({x})')
        elif op in (0xe0,0xe1):
            a,b = self.args(2)
            addr = self.temp(f'D.Check({a})')
            if not b.isdigit() or int(b)>31:
                emit(f"if Cardinal({b})>31 then D.Trap('set element')")
            sign = 'or' if op==0xe0 else 'and not'
            emit(f'D.Words[{addr}] := D.Words[{addr}] {sign} (1 shl {b})')
        elif op==0xe2:
            bit,base,size = self.args(3)
            read = f'Ord(Odd(Cardinal(D.Words[D.Check(Int64({base})+({bit}) div 32)]) shr ({bit} and 31)))'
            if bit.lstrip('-').isdigit() and size.lstrip('-').isdigit():
                if 0<=int(bit)<int(size):
                    val(read)
                else:
                    self.stack.append('0')
            else:
                result = self.temp('0')
                emit(f'if ({bit}>=0) and ({bit}<{size}) then {result} := {read}')
                self.stack.append(result)
        elif op in (0xec,0xed,0xf8):
            self.flush()
            emit('D.BoxesIntersect()' if op==0xf8 else f'D.BitField({op==0xed})')
        elif 0xe4<=op<=0xe7:
            b = pop() if op>=0xe6 else '1'
            fn = 'Dec' if op&1 else 'Inc'
            emit(f'{fn}(D.Words[D.Check({pop()})],{b})')
        elif op==0xe8: emit(f'D.Store({pop()})')
        elif op==0xe9: val('D.Take()')
        elif op==0xea:
            a,b,c = self.args(3)
            val(f'D.Check(Int64({a})+Int64({b})*{c})')
        elif op==0xeb: val(f'D.Token({x&255},{x>>8})')
        elif op==0xef:
            a,b = self.args(2)
            addr = self.temp(f'D.Check({a})')
            emit(f"if ({b}<0) or ({b}>D.Words[D.Check({addr}+1)]) then D.Trap('dynamic array range')")
            val(f'D.Words[{addr}]')
            self.stack.append(b)
        elif op==0xf0:
            a,b = self.args(2)
            self.stack.extend((b,a))
        elif op==0xfa: val('D.ProcessBase^')
        elif op==0xfc and x in (0,2): self.stack.append(str((6 if self.module.name=='krest' else 7) if x==0 else 2))
        else: raise ValueError(f'unsupported MX operation {op:02x} ({x})')

    def memory(self, op, x):
        if op==0x22:
            self.value(f'D.ExternalWord(D.Target({x&255}),{x>>8})')
            return
        store = (op<0x60 and bool(op&0x10)) or (0x70<=op<0x80) or op==0xf3
        value = self.pop() if store else None
        if op in (0x40,0x41,0x50,0x51):
            a,b = self.args(2)
            if not op&1:
                cell = f'D.Bytes[D.ByteIndex({a},{b})]'
                if store:
                    if value.lstrip('-').isdigit() and not 0<=int(value)<=255:
                        value = str(int(value) & 255)
                    self.emit(f'{cell} := Byte({value})')
                else: self.value(cell)
                return
            address = f'D.Check(Int64({a})+({b}))'
        elif op in (0x23,0x33) or 0x60<=op<=0x7f:
            offset = x if op<0x60 else op&15
            address = f'D.Check(Int64({self.pop()})+{offset})'
        elif op in (0x21,0x31) or 0x42<=op<=0x5f:
            address = f'D.Global({x if op<0x40 else op&15})'
        elif op==0x32: address = f'D.ExternalAddress(D.Target({x&255}),{x>>8})'
        elif op in (0xf2,0xf3): address = f'D.Check(D.Frame^-{x+1})'
        else: address = f'D.Check(D.Frame^+{x if op in (0x20,0x30) else op&15})'
        cell = f'D.Words[{address}]'
        if store: self.emit(f'{cell} := {value}')
        else: self.value(cell)

    def floating(self, op, x):
        if op<=0x9c:
            a,b = self.args(2)
            if op==0x9c:
                def ordered_word(v):
                    if v.lstrip('-').isdigit():
                        return str((int(v) & 0x7fffffff)<=0x7f800000)
                    return f'(({v} and $7fffffff)<=$7f800000)'
                ordered = f'{ordered_word(a)} and {ordered_word(b)}'
                for rel in ('>','<'):
                    self.value(f'Ord({ordered} and (RealValue({a}){rel}RealValue({b})))')
            else:
                sign = '+-*/'[op-0x98]
                if op==0x9b: self.emit(f"if RealValue({b})=0 then D.Trap('real division by zero')")
                self.value(f'RealBits(RealValue({a}) {sign} RealValue({b}))')
        elif op==0x9d: self.value(f'RealBits(Abs(RealValue({self.pop()})))')
        elif op==0x9e: self.value(f'RealBits(-RealValue({self.pop()}))')
        elif x==0: self.value(f'RealBits({self.pop()})')
        elif x==1: self.value(f'Trunc(RealValue({self.pop()}))')
        else: raise ValueError(f'unknown floating conversion {x}')


def signature(index):
    return f'procedure Run{index}(var PC: Integer; const D: TDirectContext);'


def translate(obj, index):
    """Use entry addresses, not source order: MX reorders nested routines."""
    m = Module(obj)
    prepare_cad(m)
    if m.name in ('krest','krest7'):
        m.labels.update(q for op,x,q,_ in m.ops.values() if op in (0xc6,0xc7))
    entries = sorted(set(m.entries))
    numbers = {address: i for i,address in enumerate(m.entries)}
    grouped = defaultdict(list)
    for p in sorted(m.labels):
        i = bisect_right(entries,p)-1
        grouped[entries[i] if i>=0 else -1].append(p)
    visited = set()
    routes, out = [], []
    if m.name=='krest':
        out.append('''  function CPUWord(V: Int64): LongInt;
  begin
    if (V<Low(LongInt)) or (V>High(LongInt)) then
      D.Words[D.Check(D.ProcessBase^+6)]:=$41;
    Result:=LongInt(V)
  end;''')
    for entry,labels in grouped.items():
        # Limit the size of the Pascal label table for very large procedures.
        for pos in range(0,len(labels),96):
            chunk = labels[pos:pos+96]
            local = set(chunk)
            name = 'Routine'+str(numbers.get(entry,'Prefix'))
            if pos: name += '_'+str(pos//96)
            routes.append(f'    {chunk[0]}..{chunk[-1]}: {name};')
            blocks = [Block(m,local,p,visited) for p in chunk]
            out.append('  procedure '+name+';')
            out.append('  label '+', '.join(f'B{p}' for p in chunk)+';')
            count = max(b.count for b in blocks)
            if count:
                out.append('  var '+', '.join(f'v{i+1}' for i in range(count))+': LongInt;')
            out.append('  begin')
            out.append('    case PC of')
            out.extend(f'      {p}: goto B{p};' for p in chunk)
            out.append("    else D.Trap('invalid continuation') end;")
            for p,block in zip(chunk,blocks):
                out.append(f'  B{p}:')
                # human.create leaves shells[0] empty, but its own parser
                # requires a shell name. Keep "shell" alive through write_passwd.
                if m.name=='human' and (int(index),p)==(165,6015):
                    if block.lines[-3]!='  PC := 6043;':
                        raise ValueError('review human.create')
                    block.lines[-3:-3]=[
                        '  v1 := D.Reserve(2);',
                        '  D.Words[D.Check(v1)] := $6C656873;',
                        "  D.Words[D.Check(v1+1)] := Ord('l');",
                        '  v2 := D.Words[D.Global(7)];',
                        '  D.Words[D.Check(v2)] := v1;',
                        '  D.Words[D.Check(v2+1)] := 5;']
                # kar.check_magic probes ordinary files too. A short read
                # (BIO.error = no_data) cannot match the eight-byte signature.
                if m.name=='kar' and (int(index),p)==(166,7112):
                    if block.lines[0]!='  v1 := D.Pool()+622;':
                        raise ValueError('review kar.check_magic')
                    block.lines.insert(0,'  if (D.ExternalWord(D.Target(2),8)=0) and (D.ExternalWord(D.Target(2),9)=$A3) then begin D.ResultWord(0); D.ReturnFrame(); Exit end;')
                # config.listsys prints link before reading the code list.
                # Kernel modules have no stored link counter.
                if m.name=='config' and (int(index),p) in ((158,4933),(292,4804)):
                    if block.lines[0]!='  D.Reserve(15);':
                        raise ValueError('review config.listsys frame')
                    block.lines.insert(1,'  D.Words[D.Check(D.Frame^+8)] := 0;')
                # fsdb.verify_disk.unpack sees eight zero references in an
                # empty BAD.BLOCKS inode. Check Eof before counting them.
                if m.name=='fsdb' and (int(index),p) in ((162,18954),(294,18954)):
                    if block.lines[1]!='  v2 := D.Words[D.Check(Int64(v1)+17)];':
                        raise ValueError('review fsdb.unpack inode')
                    block.lines.insert(2,'  if D.Words[D.Check(Int64(v2)+10)]=0 then begin D.ReturnFrame(); Exit end;')
                # sk86.g takes the address of a local CHAR. BIO.read fills
                # one byte, while the following LLW reads all four bytes.
                if m.name=='sk86' and p==149:
                    if block.lines[0] != '  v1 := D.Words[D.Check(D.Frame^+4)];':
                        raise ValueError('review sk86.g frame')
                    block.lines[0] = '  v1 := D.Bytes[D.ByteIndex(D.Frame^+4,0)];'
                # These Proc2 variants decrement IntLoc before assigning it.
                # Restore the initialization from users/leo/test/dry.m.
                if m.name=='dry' and (int(index),p) in ((159,374),(451,374),(577,398)):
                    if len(block.lines)!=4 or 'Frame^+4' not in block.lines[2]:
                        raise ValueError('review dry Proc2 frame')
                    block.lines.insert(3,'  D.Words[D.Check(D.Frame^+5)] := D.Words[D.Check(v1)]+10;')
                out.extend('  '+s for s in block.lines)
            out.append('  end;')
    if visited != m.ops.keys():
        raise ValueError(f'{m.name}: incomplete procedure translation')
    out.append('begin')
    if m.file=='m186_bcFile':
        # After a successful write, synchronize the file name and window title.
        resume = '''  if PC=6416 then begin
      if D.ExternalWord(D.Target(1),8)=0 then begin D.ReturnFrame(); Exit end;
      D.ForwardWords(D.Words[D.Check(D.ExternalWord(D.Target(12),14)+16)],D.Words[D.Check(D.Frame^+7)],8);
      D.ForwardWords(D.Words[D.Check(D.ExternalWord(D.Target(12),14)+16)]+8,D.Words[D.Check(D.Frame^+6)],64);
      D.ResultWord(D.ExternalWord(D.Target(12),14));
      PC := 6420;
      D.Invoke(D.Target(12),52);
      Exit;
  end;'''
        out.append(resume)
    return '\n'.join([signature(index),*out,'  case PC of',*routes,
                      "  else D.Trap('invalid procedure') end;",'end;',''])
