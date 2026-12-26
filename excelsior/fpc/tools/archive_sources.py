"""Adapt the TE window manager and cache simulator for hosted I/O."""
import re
from pathlib import Path


def adapt(path, text):
    if path.name=='teED.d':
        return text.replace('END teED.', 'PROCEDURE key(ch: CHAR);\nEND teED.')
    if path.name=='teED.m':
        text=text.replace('IMPORT  wn:', 'IMPORT Keyboard; IMPORT  wn:')
        keys = Path(__file__).with_name('te_keys.inc').read_text()
        return text.replace('PROCEDURE initmodel;',keys+'PROCEDURE initmodel;').replace('  initmodel;', '  clipboard:=NIL; initmodel;')
    if path.name=='teModel.m':
        delete=Path(__file__).with_name('te_delete.inc').read_text()
        text=text[:text.index('PROCEDURE delete(')]+delete+text[text.index('PROCEDURE setshow('):]
        # Keep the label anchor inside its hit box and store only live bytes.
        text=text.replace('b.x:=x0-len DIV 2; b.w:=(len+3) DIV 4;', 'b.x:=x; b.w:=len;')
        text=text.replace('b.y:=y0-(pm.font^.H+3) DIV 8;', 'b.y:=y;')
        text=text.replace('NEW(txt^.s,HIGH(s)+1);','NEW(txt^.s,str.len(s)+1);')
        text=text.replace('txt^.s:=s;', 'str.copy(txt^.s,s);')
        text=text.replace('IF v^.f.s>3 THEN refreshtext(V,vb) END;', 'refreshtext(V,vb);')
        text=text.replace('OR (y1<x) THEN RETURN END;', 'OR (y1<y) THEN RETURN END;')
        # Reopen an existing model and trim it after writing both workspaces.
        text=text.replace("bio.create(_file,fn,'w',4096);", """bio.open(_file,fn,'rw');
  IF NOT bio.done THEN bio.create(_file,fn,'w',4096) END;""")
        return text.replace('  bio.close(_file);', '''  bio.end(_file,bio.pos(_file)); _wrerror;
  bio.close(_file);''')
    if path.name=='teMN.m':
        return text.replace("bio.create(f,'te.setup','w',0);", "bio.open(f,'te.setup','rw'); IF NOT bio.done THEN bio.create(f,'te.setup','w',0) END;").replace('  bio.close (f);\nEND write;', '  bio.end(f,bio.pos(f)); bio.close(f);\nEND write;')
    if path.name=='te.m':
        text = text.replace('IMPORT  ed:', 'IMPORT Keyboard; IMPORT  ed:').replace('VAR type:', 'VAR ch: CHAR; type:')
        text = text.replace('    mn.ontop;', '''    mn.ontop;
    IF Keyboard.ready()>0 THEN
      Keyboard.read(ch);
      IF ch='n' THEN ed.new(0,100,100,100)
      ELSIF ch='s' THEN mn.write
      ELSIF ch=33c THEN mn.write; HALT
      ELSE ed.key(ch)
      END
    END;''')
        return text.replace('IF wm.active#NIL THEN','IF (wm.active#NIL) & (wm.active^.obj#NIL) THEN')
    if path.name=='csh.m':
        text = 'MODULE csh;\n'+'''IMPORT bio: BIO; IMPORT Terminal;
FROM StdIO IMPORT print;
FROM SYSTEM IMPORT ADR;
FROM lowLevel IMPORT move;
VAR remain: INTEGER; nm: ARRAY [0..31] OF CHAR;
    fl: bio.FILE;
''' + text[text.index('    buf:'):]
        text = text.replace('MOVE(', 'move(').replace('SHL(1,i)','1<<i').replace('SHL(1,j)','1<<j')
        text = text.replace('checkHALT(OpenOnDir(CD(),fl,nm),nm);', "bio.open(fl,nm,'r'); IF NOT bio.done THEN print('Missing ADR.ST'); HALT(1) END; IF bio.eof(fl)<600*4096+4 THEN print('Short ADR.ST'); HALT(1) END;")
        text = text.replace('checkHALT(bRead(fl,blk,ADR(buf),4096),nm);', 'bio.seek(fl,blk*4096,0); remain:=bio.eof(fl)-blk*4096; IF remain>4096 THEN remain:=4096 END; bio.read(fl,ADR(buf),remain); IF NOT bio.done THEN HALT(1) END;')
        text = text.replace('GetEof(fl)', 'bio.eof(fl)').replace('checkHALT(Close(fl),nm);','bio.close(fl);')
        return re.sub(r'      IF File\?\(StdOut.*?      END;', '', text, flags=re.S)

    return text


def prom(text):
    # The editor and file commands are original. Replace only the serial chip.
    text=re.sub(r'^(FROM Gtek .*|IMPORT\s+Gtek;)$','',text,flags=re.M)
    text=text.replace('Gtek.Stop;', '').replace('Gtek.', '')
    chip=Path(__file__).with_name('prom_host.inc').read_text()
    text=text.replace('PROCEDURE MOVE',chip+'\nPROCEDURE MOVE',1)
    text=text.replace('    bio.get(inp,rom,',"""    IF bio.eof(inp)>BYTES(rom) THEN tty.print('File too large'); HALT(1) END;
    bio.get(inp,rom,""")
    text=text.replace('    IF skew#8 THEN',"""    IF Last>=BYTES(rom) DIV skew THEN
      Last:=BYTES(rom) DIV skew-1; IF First>Last THEN First:=Last END;
      tty.print('Range limited to buffer size')
    END;
    IF skew#8 THEN""")
    return text.replace('IF (i<0) OR (i>HIGH(rom)) THEN EXIT END;', 'IF (i<0) OR (i>=BYTES(rom) DIV skew) THEN EXIT END;')


def interpreter(text):
    header=Path(__file__).with_name('int_host.inc').read_text()
    text='MODULE int;\n'+header+text[text.index('TYPE I=INTEGER;'):]
    text=text[:text.index('PROCEDURE ShowRegs;')]+text[text.index('PROCEDURE Next():'):]
    text=text.replace('  INC(PC); RETURN',"""  IF (F<0) OR (F>65535) OR (PC<0) OR (PC>65535) OR (F+PC DIV 4>65535) THEN
    print('Bad instruction address'); HALT(1)
  END;
  INC(PC); RETURN""")
    text=text.replace('INCL(BITSET(j),i)', 'j:=INTEGER({i})')
    text=text.replace('Pressed()', 'key.ready()').replace('push(ORD(BusyRead()));','key.read(ch); push(ORD(ch));')
    text=text.replace('VAR i,j,k,Adr: INTEGER;', 'VAR i,j,k,Adr: INTEGER; ch: CHAR;')
    text=text.replace('Write(CHAR(i))',"print('%c',CHAR(i))")
    text=text.replace('j:=pop();\n                IF i MOD', 'j:=pop();\n                IF (i<0) OR (i>4096) THEN push(1); RETURN END;\n                IF i MOD')
    text=text.replace('push(I(bRead(disk,j,ADR(buf),i)));','k:=block(disk,j,ADR(buf),i,FALSE); push(k); IF k#0 THEN RETURN END;')
    text=text.replace('j:=pop();\n                FOR k:=', 'j:=pop();\n                IF (i<0) OR (i>4096) THEN push(1); RETURN END;\n                FOR k:=')
    text=text.replace('bWrite(disk,j,ADR(buf),i)','block(disk,j,ADR(buf),i,TRUE)').replace('OpenOnDir(CD(),disk,diskName)','OpenDisk(disk,diskName)')
    text=text.replace('IF Time>500 THEN',"""IF Executed>=10000000 THEN print('Instruction limit'); HALT(1) END;
    IF Time>500 THEN""")
    return text[:text.index('VAR nm: FileName;')]+r"""
BEGIN
  opened:=FALSE; writable:=args.flag('-','w');
  diskName:='INT.DISK';
  IF HIGH(args.words)>=0 THEN diskName:=args.words[0] END;
  IF OpenDisk(disk,diskName)#0 THEN print('Cannot open %s',diskName); HALT(1) END;
  IF block(disk,0,GetCode(0),4096,FALSE)#0 THEN print('Bad boot block'); HALT(1) END;
  IF Close(disk)#0 THEN HALT(1) END;
  Executed:=0; sp:=0; Ipt:=FALSE;
  Interpreter;
  IF opened THEN IF Close(disk)#0 THEN HALT(1) END END;
  print('\nKronos P4.1 stopped after %d instructions\n',Executed)
END int.
"""
