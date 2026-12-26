"""Terminal entry points for dictionary operations with the surviving dicFile data."""
def section(text,start,end):
    pos=text.index(start)
    return text[pos:text.index(end,pos)+len(end)]


def adapt(name,text):
    if name=='abc_test.m':
        return text.replace("sle.read_str('',cmd,","sle.read_str('ABC> ',cmd,").replace('MODULE abc;', 'MODULE abc_test;').replace('END abc.', 'END abc_test.')
    if name=='voc.m':
        # The -m branch of voc shares dicFile with the later ABC monitor.
        merge=section(text,'PROCEDURE app_word','END app_word;')
        merge=merge.replace('ch:=Terminal.Read()', 'Keyboard.read(ch)')
        return '''MODULE voc;
IMPORT dicFile, Keyboard, Terminal, tskArgs;
VAR tmp,dict: dicFile.dictionary; count,i: INTEGER;
''' + merge + '''
BEGIN
  IF (HIGH(tskArgs.words)<0) OR NOT tskArgs.flag('-','m') THEN
    Terminal.print('usage: voc -m dictionary ...'); HALT
  END;
  IF dicFile.open(tmp,'tmp') THEN
    dicFile.close(tmp); Terminal.print('tmp.abc already exists'); HALT(1)
  END;
  count:=0; dicFile.create(tmp,'tmp');
  FOR i:=0 TO HIGH(tskArgs.words) DO
    IF NOT dicFile.open(dict,tskArgs.words[i]) THEN
      dicFile.close(tmp); Terminal.print('Missing dictionary'); HALT(1)
    END;
    dicFile.rebalance(dict,app_word);
    dicFile.close(dict)
  END;
  dicFile.close(tmp);
  Terminal.print('Total vocabulary volume %d words',count)
END voc.
'''
    header='''IMPORT dic: dicFile;
IMPORT io: StdIO;
IMPORT arg: tskArgs;
VAR dict: dic.dictionary; i: INTEGER; word: dic.text;
PROCEDURE show_stop(org,trn: dic.text): BOOLEAN;
BEGIN io.print('%s = %s\\n',org,trn); RETURN FALSE END show_stop;
'''
    if name=='abcsem.m':
        lookup=section(text,'PROCEDURE tryToTrans','END tryToTrans;')
        lookup=lookup.replace('; wrd: old.Word','')
        lookup=lookup.replace(section(lookup,'    IF SCR.vt220','    END;'),
                              '    dic.find(dict,w,show_stop);')
        lookup=lookup.replace("Message('Слово не найдено')","io.print('%s: ?\\n',w)")
        lookup=lookup.replace(section(lookup,'      strs.Str1','      SCR.show(wrd);'),
                              '      IF show_stop(w,trn) THEN END;')
        return 'MODULE abcsem;\n'+header+section(text,'PROCEDURE Regular?', 'END Regular?;')+lookup+'''
BEGIN
  IF NOT dic.open(dict,'vvv') THEN io.print('Missing vvv.abc'); HALT(1) END;
  FOR i:=0 TO HIGH(arg.words) DO word:=arg.words[i]; tryToTrans(word) END;
  dic.close(dict)
END abcsem.
'''
    # The editor used to supply a line and cursor. Walk the argument in
    # the same fashion, with an explicit bound at the end of the line.
    getword=section(text,'  PROCEDURE get_word;', '  END get_word;')
    getword=getword.replace('misc.reg_lett?(bump[i]) & (i<=len)', '(i<len) & misc.reg_lett?(bump[i])')
    return 'MODULE abcFilter;\n'+header+section(text,'MODULE misc;', 'END misc;')+section(text,'PROCEDURE regular?', 'END regular?;')+'''
PROCEDURE scan(bump: dic.text);
  VAR i,len: INTEGER; s,trn: dic.text;
''' + getword + '''
BEGIN
  len:=0;
  WHILE (len<HIGH(bump)) & (bump[len]#0c) DO INC(len) END;
  i:=0;
  WHILE i<len DO
    IF misc.reg_lett?(bump[i]) THEN
      get_word;
      IF regular?(s) THEN dic.find(dict,s,show_stop)
      ELSIF dic.get(dict,s,trn) THEN IF show_stop(s,trn) THEN END
      ELSE io.print('%s: ?\\n',s) END
    ELSE INC(i) END
  END
END scan;
BEGIN
  IF NOT dic.open(dict,'vvv') THEN io.print('Missing vvv.abc'); HALT(1) END;
  FOR i:=0 TO HIGH(arg.words) DO word:=arg.words[i]; scan(word) END;
  dic.close(dict)
END abcFilter.
'''


def fullscreen(name,text,buf):
    """Keep the two ABC lookup loops, using the surviving dicFile backend."""
    from pathlib import Path
    regular=section(text,'PROCEDURE Regular?', 'END Regular?;')
    screen=Path(__file__).with_name('abc_screen.inc').read_text()
    # abcBuf exports a sorted queue through the old Heap API. Link it
    # locally, with Heap.allocate returning NIL on allocation failure.
    tree='''MODULE buffer;
IMPORT Heap;
EXPORT QUALIFIED PutString,GetString,ShowBuffer;
TYPE showProc = PROCEDURE (ARRAY OF CHAR): BOOLEAN;
''' + section(buf,'CONST    -- ERRORS --','END ShowBuffer;') + '''
BEGIN buffer:=NIL END buffer;
'''
    tree=tree.replace('DEALLOCATE(', 'Heap.deallocate(').replace('ALLOCATE(', 'Heap.allocate(')
    screen=screen.replace('PROCEDURE clear;',tree+regular+'\nPROCEDURE clear;')
    if name=='abc':
        lookup=section(text,'PROCEDURE tryToTrans','END tryToTrans;')
        lookup=lookup.replace('voc.Word','Word')
        a=lookup.index('    IF SCR.vt220')
        lookup=lookup[:a]+'''    dic.find(dict,w.org,show_stop);
    IF count=0 THEN missing END
  ELSIF dic.get(dict,w.org,w.trn) THEN
    IF show_stop(w.org,w.trn) THEN END
  ELSE missing END
END tryToTrans;
'''
        loop=section(text,'PROCEDURE monitor;', 'END monitor;').replace('voc.Word','Word')
    else:
        lookup=''
        # The earlier Monitor uses abcTerm and abcVoc. Map the same
        # pattern and exact-match branches to dicFile.
        loop=section(text,'PROCEDURE Monitor();','END Monitor;')
        branch=loop[loop.index('    IF Regular?(comm) THEN'):loop.index('      Ist:=TRUE;')]
        loop='''PROCEDURE monitor; VAR comm,trn: dic.text; BEGIN
  LOOP
    inpStr(comm);
'''+branch+'''      dic.find(dict,comm,show_stop);
      IF count=0 THEN missing END
    ELSIF dic.get(dict,comm,trn) THEN
      IF show_stop(comm,trn) THEN END
    ELSE missing END
  END
END monitor;
'''
    return 'MODULE '+name+';\n'+screen+lookup+loop+'''
BEGIN
  IF NOT dic.open(dict,'vvv') THEN tty.print('Missing vvv.abc'); HALT(1) END;
  used:=0; writing:=FALSE; path:='';
  IF HIGH(arg.words)<0 THEN resume ELSE
    path:=arg.words[0]; writing:=TRUE;
    bio.create(output,arg.words[0],'w',0);
    IF NOT bio.done THEN dic.close(dict); tty.print('Cannot create output file'); HALT(1) END
  END;
  sle.new(line,8); clear; monitor
END '''+name+'.'
