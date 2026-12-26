IMPORT dic: dicFile, tty: Terminal, kbd: Keyboard, sle: strEditor,
       str: Strings, bio: BIO, arg: tskArgs, Heap, Shell;
TYPE Word = RECORD org,trn: dic.text END;
VAR dict: dic.dictionary; line: sle.descriptor;
    count,row: INTEGER;
    output: bio.FILE;
    writing: BOOLEAN;
    history: ARRAY [0..19] OF Word;
    marks: ARRAY [0..20] OF CHAR;
    used: INTEGER;

PROCEDURE finish;
BEGIN
  IF writing THEN bio.close(output); writing:=FALSE END;
  dic.close(dict); tty.set_pos(23,0); tty.erase_line(0)
END finish;


PROCEDURE clear;
BEGIN
  tty.home; tty.erase(0);
  tty.print('ABC   English / Russian    vvv.abc');
  tty.set_pos(23,0);
  tty.print('word  * %% search    word/e edit   word/d delete   word/b buffer   /? help   /q');
  tty.set_pos(2,0); row:=2
END clear;

PROCEDURE show_stop(org,trn: dic.text): BOOLEAN;
  VAR ch: CHAR; i,j,n: INTEGER; part: ARRAY [0..75] OF CHAR;
BEGIN
  IF row>=18 THEN
    tty.set_pos(22,0); tty.print('Space: next page   Esc: stop');
    kbd.read(ch);
    IF ch#' ' THEN RETURN TRUE END;
    clear
  END;
  IF trn#'' THEN
    IF used=20 THEN
      FOR i:=0 TO 18 DO history[i]:=history[i+1]; marks[i]:=marks[i+1] END;
      DEC(used)
    END;
    history[used].org:=org; history[used].trn:=trn; marks[used]:=' '; INC(used)
  END;
  IF writing & (trn#'') THEN
    bio.print(output,'%s = %s\n',org,trn);
    IF NOT bio.done THEN finish; tty.print('Output error'); HALT(1) END
  END;
  INC(count); tty.set_pos(row,0); tty.print('%s = ',org);
  i:=0; j:=str.len(org)+3;
  WHILE (i<=HIGH(trn)) & (trn[i]#0c) DO
    IF j>=76 THEN INC(row); tty.set_pos(row,2); j:=2 END;
    n:=str.len(trn)-i; IF n>76-j THEN n:=76-j END;
    str.sub_arr(part,trn,i,n); tty.print('%s',part);
    INC(i,n); j:=76;

  END;
  INC(row); RETURN FALSE
END show_stop;

PROCEDURE show_buffer(s: ARRAY OF CHAR): BOOLEAN;
  VAR word,empty: dic.text;
BEGIN word:=s; empty:=''; RETURN show_stop(word,empty) END show_buffer;

PROCEDURE missing;
BEGIN tty.print('Word not found. Use word/e to add it.') END missing;

CONST session='.ABC.SAVE'; signature='abc v2.5.0 /11-Mar-89/ (c) KRONOS';
VAR state: bio.FILE; path: dic.text;
    saved: BOOLEAN;

PROCEDURE save_word(s: ARRAY OF CHAR): BOOLEAN;
BEGIN
  IF saved THEN bio.print(state,'%s\n',s); saved:=bio.done END;
  RETURN NOT saved
END save_word;

PROCEDURE suspend;
  VAR i: INTEGER;
BEGIN
  bio.create(state,session,'w',0);
  IF NOT bio.done THEN tty.print('Cannot create session'); RETURN END;
  bio.print(state,'%s\n%s\n',signature,path); saved:=bio.done;
  FOR i:=0 TO 19 DO
    IF i<used THEN
      IF save_word(history[i].org) THEN END;
      IF save_word(history[i].trn) THEN END
    ELSE
      IF save_word('') OR save_word('') THEN END;
      marks[i]:=' '
    END
  END;
  marks[20]:=0c;
  IF NOT save_word(marks) THEN buffer.ShowBuffer(save_word) END;
  IF NOT saved THEN bio.purge(state); tty.print('Cannot write session'); RETURN END;
  bio.close(state);
  IF NOT bio.done THEN tty.print('Cannot close session'); RETURN END;
  finish; HALT
END suspend;

PROCEDURE resume;
  VAR s: dic.text; i: INTEGER; classic: BOOLEAN;
  PROCEDURE bad;
  BEGIN bio.close(state); finish; tty.print('Cannot restore .ABC.SAVE'); HALT(1) END bad;
BEGIN
  bio.open(state,session,'r');
  IF NOT bio.done THEN RETURN END;
  bio.getstr(state,s,0);
  classic:=s=signature;
  IF NOT bio.done OR (NOT classic & (s#'ABC-FPC-1')) THEN bad END;
  bio.getstr(state,path,0);
  IF NOT bio.done THEN bad END;
  IF classic THEN
    FOR i:=0 TO 19 DO
      bio.getstr(state,history[i].org,0); IF NOT bio.done THEN bad END;
      bio.getstr(state,history[i].trn,0); IF NOT bio.done THEN bad END;
      IF history[i].org#'' THEN used:=i+1 END
    END;
    bio.getstr(state,s,0);
    IF NOT bio.done OR (str.len(s)#20) THEN bad END;
    FOR i:=0 TO 19 DO marks[i]:=s[i] END
  END;
  WHILE bio.pos(state)<bio.eof(state) DO
    bio.getstr(state,s,0);
    IF NOT bio.done OR (str.len(s)>79) OR (s='') THEN bad END;
    IF buffer.PutString(s)<0 THEN bad END
  END;
  IF path#'' THEN
    bio.open(output,path,'rw'); IF NOT bio.done THEN bad END;
    writing:=TRUE; bio.seek(output,bio.eof(output),0); IF NOT bio.done THEN bad END
  END;
  bio.close(state); bio.unlink(session);
  IF NOT bio.done THEN finish; tty.print('Cannot remove session'); HALT(1) END
END resume;

PROCEDURE inpStr(VAR s: dic.text);
  VAR n: INTEGER; op,ch: CHAR; trn: dic.text;
BEGIN
  LOOP
    tty.set_pos(1,0); tty.erase_line(0); s:='';
    sle.read_str('ABC> ',s,line);
    IF s='/q' THEN finish; HALT END;
    clear;
    count:=0; n:=str.len(s);
    IF s='/r' THEN
      FOR n:=0 TO used-1 DO
        IF history[n].org#'' THEN
          tty.set_pos(n+2,0); tty.print('%c%s = %s',marks[n],history[n].org,history[n].trn)
        END
      END
    ELSIF (s='/?') OR (s='/h') THEN
      tty.print('word/b   Keep a word for later lookup');
      tty.set_pos(4,0); tty.print('/v       List buffered words in alphabetical order');
      tty.set_pos(5,0); tty.print('/n       Take the next word from the buffer');
      tty.set_pos(6,0); tty.print('word/e   Add or replace a translation');
      tty.set_pos(7,0); tty.print('word/d   Delete a word after confirmation');
      tty.set_pos(8,0); tty.print('/q       Close dictionary and output file');
      tty.set_pos(9,0); tty.print('/e       Save queue and output path, then exit');
      tty.set_pos(10,0); tty.print('/!       Excelsior shell, empty line to return');
      tty.set_pos(11,0); tty.print('/r       Recall the last 20 translations')
    ELSIF s='/!' THEN
      LOOP
        s:=''; sle.read_str('ABC>>> ',s,line);
        IF s='' THEN EXIT END;
        tty.print('\n'); Shell.system(s,'')
      END;
      clear
    ELSIF s='/e' THEN suspend
    ELSIF s='/v' THEN
      buffer.ShowBuffer(show_buffer);
      IF count=0 THEN tty.print('Empty buffer') END
    ELSIF s='/n' THEN
      IF buffer.GetString(s)>0 THEN RETURN END; tty.print('Empty buffer')
    ELSIF (n>2) & (s[n-2]='/') & ((s[n-1]='e') OR (s[n-1]='d') OR (s[n-1]='b')) THEN
      op:=s[n-1]; s[n-2]:=0c;
      IF Regular?(s) THEN tty.print('Enter one word')
      ELSIF op='b' THEN
        IF n>81 THEN tty.print('Maximum 79 characters')
        ELSIF buffer.PutString(s)<0 THEN tty.print('Out of memory')
        ELSE tty.print('Buffered %s',s) END
      ELSIF op='e' THEN
        IF dic.get(dict,s,trn) THEN tty.print('%s = %s',s,trn) END;
        tty.set_pos(7,0); trn:=''; sle.read_str('Translation> ',trn,line);
        IF trn#'' THEN dic.put(dict,s,trn); dic.flash_cash; clear; RETURN END
      ELSIF dic.get(dict,s,trn) THEN
        tty.print('Delete %s? y/n ',s); kbd.read(ch);
        IF ch='y' THEN dic.remove(dict,s); dic.flash_cash; tty.print('Deleted') END
      ELSE missing END
    ELSIF n>0 THEN RETURN END
  END
END inpStr;
