"""Adapt the old game terminal at MX compile time."""
import re


def adapt(path, text):
    if path.name in ('cave.m','udav.m'):
        text = text.replace('IMPORT  LabtamVDU;', 'IMPORT  LabtamVDU, GameHost;',1)
        text = text.replace('fld(field)[l,c]', 'field[l*cls+c]')
        text = text.replace('Clock, Time','Clock').replace('FROM Time       IMPORT  AppTime;', '')
        text = text.replace("AppTime(s, ' (%d %m3 %y)', date);","")
        text = text.replace('Pressed?, ReadKey;', 'ReadKey;')
        text = text.replace('FROM Keyboard   IMPORT  ReadKey;', 'IMPORT GameHost;')
        text = text.replace('ReadKey()', 'GameHost.key(-1)')
        text = text.replace("Terminal.Home; Edit.ReadString('Your name? ', name);","name:='Player';")
        text = text.replace("Query('Continue?')","GameHost.key(-1)='y'")
        text = text.replace('i:=miliClock()+120;', '').replace('REPEAT UNTIL miliClock()>i;', '')
        text = text.replace('IF Terminal.Read()=0c THEN END;', 'IF GameHost.key(-1)=0c THEN END;')
        if path.name=='cave.m':
            text = text.replace('IF Args.Num?(level) THEN level:=0; END;', 'IF Args.Num?(level) OR (level#22) THEN level:=1 END;')
            text = text.replace('INC(level); inimacros;', 'level:=23-level; inimacros;').replace('DEC(level); inimacros;', 'level:=23-level; inimacros;')
        else:
            text = text.replace('IF Args.Num?(level) THEN level:=0; END;', 'IF Args.Num?(level) OR (level<0) OR (level>9) OR (level=7) OR (level=8) THEN level:=0 END;')
            text = text.replace('INC(level); RETURN TRUE', 'INC(level); IF level=7 THEN level:=9 ELSIF level=10 THEN level:=0 END; RETURN TRUE')
            text = text.replace('DEC(level); RETURN TRUE', 'DEC(level); IF level=8 THEN level:=6 ELSIF level<0 THEN level:=9 END; RETURN TRUE')
        return text.replace(', EOF;', ';')
    if path.name in ('lr.m','tetris.m'):
        rng = (path.parent/'Random.m').read_text()
        rng = 'MODULE GameRandom; EXPORT next;\n'+rng[rng.index('CONST'):].replace('END Random.', 'END GameRandom;')
        text = text.replace('IMPORT  rnd: Random;', '').replace('FROM Random     IMPORT  next;', '')
        trigger = 'CONST _fier' if path.name=='lr.m' else 'TYPE fig'
        text = text.replace(trigger,rng+'\n'+trigger,1)
    if path.name=='lr.m':
        text = text.replace('    InitField(lev);','    lev:=lev MOD 150; InitField(lev);')
        return text.replace('key.pressed()', 'key.ready()').replace('rnd.next()', 'next()').replace('ptr:=buf.ADR;', 'ptr:=SYSTEM.ADR(buf);')
    if path.name=='tetris.m':
        text = re.sub(r'INC\(time,(\d+)\); REPEAT UNTIL tim.sys_time\(tim.tick\)>=time;', r'tim.delay(\1,tim.tick);', text)
        return text.replace('FROM Keyboard   IMPORT  read, busy_read;', '''IMPORT Keyboard;
FROM Keyboard IMPORT read;''').replace('busy_read(ch);', '''IF Keyboard.ready()>0 THEN read(ch) ELSE ch:=0c END;''')
    if path.name in ('robot.m','r2.m'):
        text = text.replace('IMPORT  Keyboard,', 'IMPORT  GameHost, Keyboard,')
        text = text.replace('FROM Clock      IMPORT  miliClock;', 'IMPORT GameHost;')
        text = re.sub(r'PROCEDURE delay;.*?END delay;', '', text, flags=re.S)
        ms = 200 if path.stem=='robot' else 100
        text = re.sub(r"IF BusyRead\(\).*?EXIT END;", '', text)
        text = text.replace('    delay;', f"    IF GameHost.key({ms})#0c THEN res:=-1; EXIT END;")
        text = text.replace('Keyboard.ReadKey()', 'GameHost.key(-1)').replace('CASE ch OF', 'CASE ch OF |33c: HALT')
        text = text.replace("Edit.ReadString('Your name? ', name);","name:='Player';")
        text = text.replace('level:=0;', 'level:=1;')
        text = text.replace('INC(level, res); RETURN', 'level:=(level+res+2) MOD 3+1; RETURN')
        text = text.replace('IF level=0 THEN Terminal.Home; ShowTable END;', 'IF (level<1) OR (level>3) THEN level:=1 END;')
        text = text.replace('IF in<0 THEN HALT END;', "IF in<0 THEN Terminal.print('Missing .robot.pict'); HALT END;")
        text = text.replace('MODULE out;', 'MODULE out; IMPORT Terminal;').replace('MODULE inipict;', 'MODULE inipict; IMPORT Terminal;')
        text = text.replace("IF Query('Want to see?')", "print('Show program? [y/n]'); IF GameHost.key(-1)='y'")
        return text.replace('MODULE recorder;', 'MODULE recorder; IMPORT GameHost;').replace('IF s<0 THEN HALT END;', "IF s<0 THEN Terminal.print('Missing %s',name); HALT END;").replace('IMPORT  out;', 'IMPORT  Terminal, out;')
    if path.name=='perc.m':
        body = text[text.index('VAR p'):].replace('RanGe(0,one-1)','(Random.Rand() MOD one)')
        body = body.replace('oneH(n,i,show[i])','LabtamVDU.layer[1]^[n][i]:=show[i]')
        body = body.replace('  start:=250;', '  LabtamVDU.auto(FALSE); LOOP start:=250;')
        body = body.replace('fillL({}); fillH({});','FOR n:=0 TO 299 DO FOR i:=0 TO HIGH(show) DO LabtamVDU.layer[1]^[n][i]:={} END END;')
        body = body.replace('revealH; wait;', 'IF GameHost.key(16)=33c THEN HALT END;')
        return '''MODULE perc;
IMPORT Random, LabtamVDU, GameHost, Args;
''' + body.replace('Num?(P)','Args.Num?(P)').replace('END perc.', '''  IF GameHost.key(-1)=33c THEN HALT END;
  END;
END perc.''')
    if path.name=='piano.m':
        # Keep the period table and octave shifts for a manual instrument.
        table = text[text.index('TYPE'):text.index('PROCEDURE sound')]
        table += text[text.index('PROCEDURE do_note'):text.index('  ELSE')]
        table += '  ELSE RETURN END;\n' + text[text.index('  CASE oct'):text.index('  IF time>2')]
        return '''MODULE piano;
IMPORT LabtamVDU, GameHost;
''' + table.replace('oct,time:', 'oct:') + '''  GameHost.tone(s)
END do_note;

CONST keys='awsedftgyhuj';
VAR c: CHAR; i,j,y,oct: INTEGER;
BEGIN
  LabtamVDU.auto(FALSE); oct:=2; j:=-1;
  LOOP
    FOR i:=0 TO 11 DO
      FOR y:=64 TO 230 DO
        IF i=j THEN LabtamVDU.layer[1]^[y][1+i*2]:=BITSET(-1)
        ELSE LabtamVDU.layer[1]^[y][1+i*2]:={}
        END;
        IF (i IN {1,3,6,8,10}) & (y>160) THEN LabtamVDU.layer[0]^[y][1+i*2]:={}
        ELSE LabtamVDU.layer[0]^[y][1+i*2]:=BITSET(-1)
        END
      END
    END;
    c:=GameHost.key(-1);
    IF c=33c THEN HALT END;
    IF (c='+') & (oct<3) THEN INC(oct) END;
    IF (c='-') & (oct>-1) THEN DEC(oct) END;
    FOR i:=0 TO 11 DO
      IF c=keys[i] THEN j:=i; do_note(notes(i),oct) END
    END
  END
END piano.
'''
    return text
