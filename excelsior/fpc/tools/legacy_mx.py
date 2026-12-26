"""Source adaptations for the legacy namespaces in aot-archive.txt.

These are rules for the dialects in this archive. They do not implement
a general Modula-2 preprocessor. Only the temporary XD copies are changed.
"""
import re
from pathlib import Path
from inventory import strip_text


def wrapper(code):
    """MX allows inline CODE in private routines. Export a normal wrapper."""
    proto, _ = code.split('CODE')
    name = re.search(r'PROCEDURE\s+(\w+)', proto)[1]
    params, result = proto.split('(')[1].split(')')
    args = ','.join(a.split(':')[0].replace('VAR ', '').strip() for a in params.split(';'))
    ret = 'RETURN ' if ':' in result else ''
    inline = re.sub(r'\b'+name+r'\b', 'inline'+name, code)
    return f'{inline}\n{proto}BEGIN {ret}inline{name}({args}) END {name};'


def move_code(path, text):
    definition = path.with_suffix('.d')
    if not definition.exists():
        return text
    interface = definition.read_text()
    codes = re.findall(r'(?m)^PROCEDURE .+;\s*\nCODE\b.*?END \w+;', interface)
    if not codes:
        return text
    if path.name == 'Model.m':
        pos = re.search(r'\bIMPORT\s+[^;]+;', text).end()
        opcodes = re.search(r'FROM mCodeMnem[^;]+;', interface)[0]
        text = text[:pos]+'\n'+opcodes.replace('mCodeMnem', 'defCodes')+text[pos:]
        pos = list(re.finditer(r'\bIMPORT\s+[^;]+;', text))[-1].end()
    elif path.name == 'DWS.m':
        # The inline bodies use the private pointer types declared above CreateDWS.
        pos = text.index('PROCEDURE CreateDWS')
    else:
        raise ValueError(f'Unknown inline interface {definition}')
    return text[:pos]+'\n'+'\n'.join(map(wrapper, codes))+text[pos:]


def expand_import(path, module):
    """Expand the old IMPORT FROM form used by the two CAD snapshots."""
    if module=='Model' and path.name=='cnv.m':
        return 'FROM Model IMPORT Object, Objects, Iterate, power, fantom, fixed;'
    if module not in ('GPHtechnology', 'ModelMisc'):
        raise ValueError(f'{path}: unexpected IMPORT FROM {module}')
    text = strip_text(path.with_name(module+'.d').read_text())
    names = re.findall(r'PROCEDURE\s+(\w+\??)', text)
    for section in re.findall(r'\bVAR\s+([^()]+?)(?=PROCEDURE|END|TYPE|CONST|VAR)', text):
        for field in section.split(';'):
            if ':' in field:
                names.extend(re.findall(r'\w+', field.split(':')[0]))
    return 'FROM '+module+' IMPORT '+','.join(names)+';'


def adapt(path):
    source = path.read_text()
    text = re.sub(r'\bCARDINAL\b', 'INTEGER', source)
    text = re.sub(r'\bmCodeMnem\b', 'defCodes', text)
    if path.parent.name=='cds' and path.parent.parent.name=='cds':
        import legacy_cds
        text = legacy_cds.adapt(path,text)
    if path.parent.name=='wordmaker':
        from legacy_wm import adapt_wm
        return adapt_wm(path,text)
    if path.name=='Model.m' and path.parent.name in ('cds','ped.10') and path.parent.parent.name=='eugene':
        # ModelIO traverses the pin conductor too. Clear its old object
        # number as in the later PED release before rebuilding the table.
        text = text.replace('  ELSE        setPoz(o,-1);', '''   |externalpin: setPoz(o,-1); c:=o^.PinType;
              IF c#NIL THEN setPoz(c,-1) END;
  ELSE        setPoz(o,-1);''')
    if path.parent.parent.name=='eugene' and path.parent.name in ('cds','ped.10','ped.6','ped-exciv'):
        from legacy_ped import adapt_tool
        text = adapt_tool(path,text)
    if path.name=='ped.m':
        text = text.replace('WriteLn, CR, Read','WriteLn, Read')
    if path.name=='pedScreen.m':
        from legacy_ped import adapt_screen
        text = adapt_screen(text)
    if path.name=='pedEditor.m':
        text = text.replace('IMPORT FROM pedModel;', 'FROM pedModel IMPORT board,signal_arr,string,signal,pin,ctype,chip;')
        text = text.replace('|insln:', '|212c:')
        text = text.replace('signal(sa^[i])','sa^[i]').replace('chip(mdl^.chps^[i])','mdl^.chps^[i]')
    if path.name=='Poly.m':
        # Append to the caller's initialized buffer, preserving prior terms.
        text=text.replace('IMPORT  Str2, App','IMPORT  App').replace('Str2(s);','')
    if path.name=='intMemory.m' and path.parent.name=='int':
        # Cache replacement selects a new line before returning. MX FOR
        # counters are read-only, so use a distinct replacement index.
        text=text.replace('VAR p : POINTER TO CashBlock;', 'VAR slot: INTEGER; p : POINTER TO CashBlock;', 2)
        text=re.sub(r'i:=rep;.*?RETURN[^;]*;',lambda m:re.sub(r'\bi\b','slot',m[0]),text,count=2,flags=re.S)
    if path.name=='cdsIcon.m':
        text=text.replace('ik_on_off_ik_close','ik_on_off,ik_close')
        text=text.replace('PROCEDURE drow_on_off',"""PROCEDURE move(w: window; VAR i: ICON; x,y: INTEGER);
BEGIN
  IF i#NIL THEN i^.ww:=w; i^.x:=x; i^.y:=y END
END move;

PROCEDURE drow_on_off""")
    if path.name=='adaLex.m':
        text=text.replace('IMPORT adaInp;',"""IMPORT adaInp;
FROM adaNum IMPORT long_int,long_float,ovr;""")
        text=text.replace('PROCEDURE get_number_ovr', (Path(__file__).parent/'legacy/ada_numbers.inc').read_text()+'\nPROCEDURE get_number_ovr')
        text=text.replace('int_float(m,fn); fdiv','int_float(m,fm); fdiv')
    if path.name == 'pcTab.d':
        # Earlier backends pass a column number and omit the position in gen_const.
        text = text.replace('INTEGER,BOOLEAN,ARRAY OF CHAR', 'INTEGER,INTEGER,ARRAY OF CHAR')
        text = text.replace('gen_const: PROCEDURE (INTEGER,mode', 'gen_const: PROCEDURE (mode')
    if path.suffix == '.d':
        text = re.sub(r'\bVAL\s+(?=\w+\s*:)', '', text)
        text = re.sub(r'(?m)^CODE\b.*?END \w+;', '', text)
        text = re.sub(r'^VAL\b', 'VAR', text, flags=re.M)
    else:
        text = move_code(path, text)
    if path.parent.name == 'lib286p':
        text = re.sub(r'=\s*\{(-?\w+\.\.\w+)\}', r'= [\1]', text)

    # MX does not accept a cast as the writable argument of INC or INCL.
    if path.name in ('ModelMisc.m', 'pedTopology.m', 'pedCU.m'):
        text = re.sub(r'INCL\(BITSET\((size|c)\),(\d)\)', r'\1:=INTEGER(BITSET(\1)+{\2})', text)
    if path.name == 'pedModel.m':
        text = re.sub(r'INC\(ADDRESS\((p[tp])\),(\d)\)', r'\1:=ADDRESS(\1)+\2', text)
    if path.name in ('pedCU.m', 'pedTopology.m', 'cdsSeq.m', 'pedScreen.m', 'pedMacro.m'):
        text = re.sub(r'INC\(INTEGER\(([pq])\),(\d+|T?SIZE\(\w+\))\)', r'\1:=ADDRESS(\1)+\2', text)
        text = text.replace('TSIZE(', 'SIZE(')
        if 'ADDRESS' not in source and 'ADDRESS' in text:
            text = re.sub(r'(MODULE\s+\w+;)', r'\1 FROM SYSTEM IMPORT ADDRESS;', text, count=1)
    if path.name == 'DWS.m':
        # Both views take ADR(v^[1]) to copy from the next word.
        for typename in ('Vec ', 'Patr'):
            prefix = typename+'=POINTER TO ARRAY '
            text = text.replace(prefix+'[0..0]', prefix+'[0..1]')
        text = text.replace('IMPORT lxw, stot', 'IMPORT ssw0, lxw, stot')
    if path.name == 'TV.m':
        text = text.replace('CONST writestr=Terminal.WriteString;', 'CONST')
        text = text.replace('writestr(', 'Terminal.WriteString(')

    # MX requires local loop counters. Preserve the shared callback state.
    if path.name in ('GPHout.m', 'bmpGrafic.m') and 'FOR layer:=' in text:
        text = re.sub(r'(PROCEDURE (?:Drow|WriteSeg);)', r'\1 VAR layerIndex: INTEGER;', text)
        text = re.sub(r'FOR layer:=(.+?) DO', r'FOR layerIndex:=\1 DO layer:=layerIndex;', text)
    if path.name in ('Chain.m', 'pedChain.m'):
        text = text.replace('PROCEDURE Next;', 'PROCEDURE Next; VAR parmIndex: INTEGER;')
        text = text.replace('FOR p:=p+1 TO 9 DO Parms[p,0]',
                            'FOR parmIndex:=p+1 TO 9 DO p:=parmIndex; Parms[p,0]')
    return re.sub(r'IMPORT\s+FROM\s+(\w+);', lambda m: expand_import(path, m[1]), text)
