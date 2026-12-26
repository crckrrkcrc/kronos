"""Adapt the 1987 netlist reader to the 1990 PWB model interface."""
import re
from pathlib import Path


def adapt(path,text):
    if path.name=='genlib.m':
        # Keep the generator's create-only behavior on populated disks.
        text = text.replace('VAR mdl:', 'IMPORT bio: BIO; VAR existing: bio.FILE; mdl:')
        return text.replace('  pcb.write_mdl(mdl,Name);', '''  bio.open(existing,Name,'r');
  IF bio.done THEN bio.close(existing); RETURN END;
  pcb.write_mdl(mdl,Name);''')
    if path.name=='pwbWorld.m':
        text = text.replace("bio.create(file,name,'w',0);", """bio.open(file,name,'rw');
  IF NOT bio.done THEN bio.create(file,name,'w',0) END;""")
        return text.replace('  wr_mdl(mdl);', """  wr_mdl(mdl);
  IF bio.done THEN bio.end(file,bio.pos(file)) END;""")
    if path.name=='pwb.m':
        text = text.replace('IMPORT       SYSTEM;', 'IMPORT arg: tskArgs; IMPORT tty: Terminal; IMPORT SYSTEM;')
        text = text.replace('      main  : wld.MODEL;', """      net: wld.SIGNAL; nets: wld.ITERMODEL;
      drawing: BOOLEAN; ax,ay,side: INTEGER;
      main  : wld.MODEL;""")
        reset = 'p^.net:=wld.snull; p^.drawing:=FALSE; p^.side:=0; '
        for marker in ('p^.main :=wld.mnull;', 'p^.main:=mdl;', 'p^.main:=wld.mnull;'):
            text = text.replace(marker,reset+marker)
        # pmPUP.rnew requires three font cells even in a 480px window.
        text = text.replace('  pup.dnew(drx,x+w-8,', '''  IF w<3*bfnt^.W THEN w:=3*bfnt^.W END;
  pup.dnew(drx,x+w-8,''')
        text = text.replace('      wnd.circle(wn,tool,X1,Y1,R)', '''      IF R<1 THEN R:=1 END;
      wnd.circle(wn,tool,X1,Y1,R)''')
        route = Path(__file__).with_name('pwb_route.inc').read_text()
        text = text.replace('PROCEDURE editor;',route+'PROCEDURE editor;')
        text = text.replace("|'X'     : coff; zoomin", """|'A','T','N','C','D','L','W': coff; route(loc,ASCII.CAPITAL(ch))
      |'X'     : coff; zoomin""")
        return text.replace('  restoresetup;', r'''  IF HIGH(arg.words)>=0 THEN
    newwindow(drop,TRUE);
    _read(drop,arg.words[0],FALSE);
    IF done THEN
      updatename(drop); overview(drop);
      tty.print("PWB opened %s\n",arg.words[0])
    ELSE
      tty.print("PWB cannot open %s\n",arg.words[0]);
      info(drop,"Open failed: %s",arg.words[0])
    END
  ELSE restoresetup END;''')
    if path.name not in ('Chain.d','Chain.m','chn.m'):
        return text
    text = text.replace('MODULE chain;', 'MODULE chn;').replace('END chain.', 'END chn.')
    text = text.replace('pedModel','pwbWorld').replace('.MDL','.MODEL').replace('.ITERMDL','.ITERMODEL')
    text = text.replace('pcb.M_NIL','pcb.mnull').replace('pcb.S_NIL','pcb.snull')
    text = text.replace('pcb.mdl_extract','pcb.mdl_name').replace('pcb.chip_extract','pcb.chip_name')
    text = re.sub(r'pcb.sig_extract\((\w+),\w+,(\w+)\)',r'pcb.sig_name(\1,\2)',text)
    text = text.replace('pcb.write_mdl(model);','pcb.write_mdl(model,Name2);')
    text = text.replace('  IF create THEN',"""  str.append(Name2,'.pwb');
  IF create THEN""").replace('pcb.new_mdl(model,Name2)', 'pcb.new_mdl(model,arg.words[0])')
    text = text.replace('d: sed.descriptor;', 'file: ARRAY [0..79] OF CHAR;')
    text = re.sub(r"  tty.WriteString\('Chip type '.*?pcb.read_mdl\(cht,nm\); check;", '''  str.print(file,"%s.pkg",nm);
  pcb.read_mdl(cht,file); check;''',text,flags=re.S)
    text = text.replace('  IF (X>=0)', '  IF (ErrCnt=0) & (X>=0)')
    text = text.replace('      bio.getch(inp,Ch); Check;', '''      IF bio.pos(inp)>=bio.eof(inp) THEN Ch:='$'; RETURN END;
      bio.getch(inp,Ch); Check;''')
    text = text.replace('pcb.connect(sig,ch,pnm) END','pcb.connect(sig,ch,pnm); check END')
    # The old STRING type was a fixed buffer; MX uses a dynamic array.
    text = text.replace(': STRING;', ': ARRAY [0..79] OF CHAR;')
    text = text.replace("  tty.print('%s',str);", "  IF arg.flag('-','y') THEN RETURN TRUE END; tty.print('%s',str);")
    text = text.replace('chain <file name> [-cvit]', 'chn <stem> [-cvity]')
    text = text.replace("  IF HIGH(arg.words)<0", "  IF arg.flag('-','h') OR (HIGH(arg.words)<0)")
    text = text.replace("tty.perror(pcb.error,'%s %%s\\n',Name2); HALT END;", "tty.perror(pcb.error,'%s %%s\\n',Name2); HALT(1) END;")
    return text
