"""Adapt editor startup and saving while retaining the archived glyph tools."""
import re


def adapt(path, text):
    if path.name=='bcBase.m' and path.parent.name=='bcad':
        # A keyboard menu selection need not have a drawing window.
        return text.replace('  view:= pwm.active^.obj;', """  IF pwm.active=NIL THEN RETURN END;
  view:= pwm.active^.obj;
  IF view=NIL THEN RETURN END;""").replace('tty.print("view=%08x\\n", view);','')
    if path.name in ('pf.m','pfe.m'):
        return vector(path,text)
    if path.name=='Fonts.m':
        # FNT tables have padding on disk. At first=33, last=255 a
        # rounded transfer at offset 33 overruns a 256-byte table.
        text = text.replace('      len:=(len+3) DIV 4*4;\n      bio.fread(f,ptr,ofs,len);', '''      bio.fread(f,ptr,ofs,len);
      IF bio.done & (len MOD 4#0) THEN bio.read(f,ADR(fill),4-len MOD 4) END;''')
        text = text.replace('  BEGIN\n    len:=(len+3) DIV 4 * 4;\n    bio.fwrite(f,ptr,ofs,len);', '''    VAR pad: INTEGER;
  BEGIN
    bio.fwrite(f,ptr,ofs,len);
    pad:=0;
    IF bio.done & (len MOD 4#0) THEN bio.write(f,ADR(pad),4-len MOD 4) END;''')
        return text.replace('  bio.create(f,file_name,"w",fnt^.size*4);','''  bio.open(f,file_name,"rw");
  IF NOT bio.done THEN bio.create(f,file_name,"w",fnt^.size*4) END;''').replace('  bio.close(f);\n  IF NOT bio.done THEN bio_error; bio.purge(f) END\nEND write;', '''  bio.end(f,bio.pos(f));
  IF NOT bio.done THEN bio_error; bio.close(f); RETURN END;
  bio.close(f);
  IF NOT bio.done THEN bio_error END
END write;''')
    if path.name=='t.m':
        # The hosted VIDEO surface is initialized by fill, without a TV driver.
        return text.replace('start; fill(0)','fill(0)').replace(
            'FROM Terminal   IMPORT  Read, print, Home;', 'FROM Terminal IMPORT print; FROM Keyboard IMPORT ReadKey;'
        ).replace('IF Read()=0c THEN END;', 'IF ReadKey()=33c THEN HALT END;')
    if path.name=='fed.m' and path.parent.name=='cds':
        text = text.replace('mem.ALLOCATE(fnt^.p_w,256);\n    FOR i', 'mem.ALLOCATE(fnt^.p_w,256); a:=fnt^.p_w;\n    FOR i')
        return text.replace("bio.create(f,nm,'w',0);","""bio.open(f,nm,'rw');
  IF NOT bio.done THEN bio.create(f,nm,'w',0) END;""").replace(
            '  bio.close(f);','  bio.end(f,bio.pos(f)); bio.close(f);',1)
    if path.name=='fedBase.m':
        text = re.sub(r'^tty.print.*$', '', text, flags=re.M)
        return text.replace('    size:=(sz+31) DIV 32;', '''    size:=(sz+31) DIV 32;
    low._zero(BASE,size);''')
    if path.name=='fedMenus.d':
        return text.replace('END fedMenus.', 'PROCEDURE commit;\nEND fedMenus.')
    if path.name=='fedMenus.m':
        text = text.replace('IMPORT  tty: Terminal;', 'IMPORT tty: Terminal; IMPORT arg: tskArgs;')
        text = text.replace('  pup.dselect(direx);', '''  IF (HIGH(arg.words)>=0) & (fontname="") THEN
    str.copy(fontname,arg.words[0])
  ELSE
  pup.dselect(direx);''',1).replace('  pup.dfullname(direx,fontname);','  pup.dfullname(direx,fontname) END;',1)
        # Reuse the original Save button's proportional-metric adjustments.
        i = text.index('scr.savechar(img.main,schar);')
        j = text.index('|Read: scr.readchar',i)
        save = text[i:j].rstrip()
        text = text[:i]+'store(schar)\n             '+text[j:]
        text = text.replace('PROCEDURE readsave(op: INTEGER);', '''PROCEDURE store(schar: CHAR);
  VAR cx,px: INTEGER;
BEGIN
  '''+save+r'''
END store;

PROCEDURE commit;
BEGIN
  IF (scr.efnt=NIL) OR (fontname="") THEN RETURN END;
  store(rsmv[Read].schar);
  IF scr.done THEN scr.writefont(fontname) END;
  IF scr.done THEN tty.print("FED saved %s\n",fontname)
  ELSE perr(scr.error,'Save "%s": %%s',fontname) END
END commit;

PROCEDURE readsave(op: INTEGER);''')
        return text.replace('  initselectchar\nEND fedMenus.', '''  initselectchar;
  IF HIGH(arg.words)>=0 THEN readfont END
END fedMenus.''')
    if path.name=='fed.m':
        text = text.replace('VAR s: BITSET;', 'VAR s: BITSET; c: CHAR;',1)
        text = text.replace('VAR c: CHAR;       x,y','VAR x,y').replace('VAR c: CHAR;\n\nBEGIN','BEGIN')
        return text.replace('  s:=cpd.state^.keys;   crs.toggle(FALSE)', '''  s:=cpd.state^.keys;   crs.toggle(FALSE);
  c:=0c;
  IF key.ready()>0 THEN
    key.read(c);
    IF CAP(c)='W' THEN men.commit END
  END''')
    return text


def vector(path,text):
    pf = path.name=='pf.m'
    imports = 'IMPORT arg: tskArgs;\n' + ('' if pf else 'IMPORT tty: Terminal;\n')
    text = text.replace('IMPORT  sys:',imports+'IMPORT  sys:')
    # Use the existing editor and writer for direct project opens.
    text = re.sub(r'  IF font\?\(nm,font.*?ELSE RETURN END;', '''  IF (HIGH(arg.words)>=0) & (name="") THEN
    str.copy(nm,arg.words[0]); str.copy(font,nm)
  ELSIF NOT font?(nm,font''' + ('' if pf else ',286,198') + ''') THEN RETURN END;''',text,flags=re.S)
    text = text.replace("bio.create(f,name,'w',fsize); e;", """bio.open(f,name,'rw');
  IF NOT bio.done THEN bio.create(f,name,'w',fsize) END; e;""")
    text = text.replace('bio.purge(f);','bio.close(f);')
    text = text.replace('  bio.put(f,bFONT,fsize); e;\n  bio.close(f); e;',r'''  bio.put(f,bFONT,fsize); e;
  bio.end(f,fsize); e; bio.close(f); e;
  tty.print("PLF saved %s\n",name);''')
    if pf:
        text = text.replace('PROCEDURE _edit(ch: CHAR);','PROCEDURE _write; FORWARD;\nPROCEDURE _edit(ch: CHAR);')
        text = text.replace('  IF NOT font?(fname,name) THEN  RETURN  END;', '  IF (HIGH(arg.words)<0) OR (name="") THEN IF NOT font?(name,fname) THEN RETURN END END;')
        text = text.replace('edit.patt[ch]:=wrk;', 'edit.patt[ch]:=wrk; IF HIGH(arg.words)>=0 THEN _write END;',1)
        text = text.replace('  monitor\nEND pf.',"""  IF HIGH(arg.words)>=0 THEN
    _load; init_work; IF name#"" THEN _edit('A') END
  END;
  monitor
END pf.""")
    else:
        text = text.replace('  FOR ch:=0c TO 377c DO edit.propW[ch]:= edit.w END;', '')
        text = text.replace('  fname:=name;\n  IF (edit.w', '  fname:=name;\n  FOR ch:=0c TO 377c DO edit.propW[ch]:=edit.w END;\n  IF (edit.w')
        text = text.replace('edit.patt[ch]:=wrk; (*$X-*)', 'edit.patt[ch]:=wrk; (*$X-*) IF HIGH(arg.words)>=0 THEN write_font END;',1)
        text = text.replace('  Edit\nEND pfe.',"""  IF HIGH(arg.words)>=0 THEN
    load_font; IF name#"" THEN edit_char('A') END
  END;
  Edit
END pfe.""")
    return text
