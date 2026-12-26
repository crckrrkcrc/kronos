"""Run the archived CDS painter in the SDL event loop."""
import re


def adapt(path,text):
    if path.name=='t.m':
        # cdsMenu.m# used a private tty removed in the last menu revision.
        return text.replace('VAR w: wnd.window;', '''IMPORT mem: libHeap;
IMPORT tty: Terminal;
FROM SYSTEM IMPORT ADDRESS;
VAR blocks,words: INTEGER;
PROCEDURE count(a: ADDRESS; size: INTEGER);
BEGIN INC(blocks); INC(words,size) END count;
VAR w: wnd.window;''').replace('men.free_mem(0,0);',r'''blocks:=0; words:=0;
  mem.show_mem(mem.FREE,count);
  tty.print("Free: %d words, %d blocks\n",words,blocks);
  men.message(0,0,1,4,"Free: %d words, %d blocks",words,blocks);
  wnd.job;''')
    if path.name=='pedModel.m':
        text = text.replace('IMPORT  bio : libBIO;', 'IMPORT raw: BIO; IMPORT bio: libBIO;')
        text = text.replace("bio.create(f,nm,'w',0);", """raw.open(f,nm,'rw');
  IF NOT raw.done THEN bio.create(f,nm,'w',0) END;""")
        return text.replace('bio.close(f);\nEND WrModel;', 'bio.end(f,raw.pos(f)); bio.close(f);\nEND WrModel;')
    if path.name!='pedEditor.m':
        return text
    text = text.replace('PROCEDURE picture_mode_job','PROCEDURE painter(m: model); FORWARD;\nPROCEDURE picture_mode_job')
    text = re.sub(r'PROCEDURE painter;.*?p:=m\^\.pictures;', '''PROCEDURE painter(m: model);
  VAR p: picture; w: wnd.window;
      buf: ARRAY [0..SIZE(w^)-1] OF INTEGER;
BEGIN
  w:=ADR(buf);
  p:=m^.pictures;''',text,flags=re.S)
    text = text.replace('    os.release(m^.lock);\n  END;\nEND painter;', 'END painter;')
    text = re.sub(r'  IF os.make_process.*?os.start\(m\^\.process\);','',text,flags=re.S)
    text = re.sub(r'  IF m\^\.process#NIL THEN.*?  END;', '', text,flags=re.S)
    text = re.sub(r'os\.(acquire|release|ini_signal|ini_mutex)\([^;]+;', '',text)
    text = re.sub(r'os.send\(([^)]+)\^\.wakeup\)',r'painter(\1)',text)
    text = re.sub(r"^tty.print.*x1,y1,x2,y2.*$", "", text, flags=re.M)
    return text.replace('END open_picture;', r"""  tty.print('CDS picture %s\n',m^.brd^.name);
END open_picture;""")
