"""Bind WordMaker's process workspace, terminal and XD files to the hosted runtime."""
import re
from pathlib import Path


def adapt_wm(path, text):
    text = text.replace('TSIZE(Line)', 'SIZE(Line)')
    if path.name in ('WMEdBuf.m','WMScreen.m'):
        text = re.sub(r'FROM WMBuffer\s+IMPORT', 'FROM WMBuffer IMPORT LineType,PosNo,',text, count=1)
        text = text.replace("FOR lpos:=lpos TO Cols DO Write(' '); END;", "WHILE lpos<=Cols DO Write(' '); INC(lpos) END;")
    text = re.sub(r'FROM TTYs\s+IMPORT\s+Write;', 'FROM Terminal IMPORT Write;',text)
    text = re.sub(r'SetMode\(\s*(FALSE|TRUE)\s*\);','',text)
    text = text.replace('FROM Misc       IMPORT Capital,Ord16?,Dig?,Min;', 'FROM WMHost IMPORT Capital,Ord16?,Dig?,ReadStr; FROM Misc IMPORT Min;')
    text = text.replace('FROM Misc       IMPORT Capital;', 'FROM WMHost IMPORT Capital;')
    text = text.replace('IMPORT ReadStr,ClearLine','IMPORT ClearLine')
    if path.name=='WMScreen.m':
        text = text.replace('Text_Beg( VAR srcline:', 'Text_Beg( srcline:').replace('IMPORT Mes_Write','IMPORT Int_Type,Mes_Write')
    # Rem_Line moves backwards at EOF. Reformat must instead insert the
    # rebuilt last paragraph immediately before the chain sentinel.
    if path.name=='WMBuffer.d':
        return text.replace('END WMBuffer.', 'PROCEDURE ConsumeLine(): BOOLEAN;\nEND WMBuffer.')
    if path.name=='WMBuffer.m':
        text = text.replace('END Freeze_Line;', '''END Freeze_Line;
PROCEDURE ConsumeLine(): BOOLEAN;
  VAR prev: pLine;
BEGIN
  prev:=CurLine; CurLine:=prev^.Nxt;
  Freeze_Line(prev^);
  RETURN CurLine#ADR(TBeg)
END ConsumeLine;''')
    if path.name=='WMReform.m':
        text = text.replace('Ins_Line,Rem_Line','Ins_Line,ConsumeLine')
        text = text.replace('IF NOT Rem_Line() THEN RETURN FALSE; END;\n    DEC(AddedLines);',
                            'DEC(AddedLines); IF NOT ConsumeLine() THEN RETURN FALSE END;')
    # The cyclic imports can initialize WMBuffer after WMUtil. Wait until
    # all module globals have been initialized before setting editor state.
    if path.name=='WMUtil.d':
        return text.replace('END WMUtil.', 'PROCEDURE InitEditor;\nEND WMUtil.')
    if path.name=='wm.m':
        # The first and last node also coincide for a one-line file.
        text = text.replace('FROM WMEdBuf   IMPORT Print_Menu;', 'FROM SYSTEM IMPORT ADR; FROM WMEdBuf IMPORT Print_Menu;')
        text = text.replace('TBeg.First=TBeg.Last', 'TBeg.First=ADR(TBeg)')
        text = text.replace('IMPORT Message,YNGet','IMPORT InitEditor,Message,YNGet')
        text = text.replace('  Show( "WordMaker 2" );', '  InitEditor; Show( "WordMaker 2" );')
    if path.name=='WMUtil.m':
        text = text.replace('VAR Pd: ProcessDesc;', 'PROCEDURE InitEditor;')
        text = text.replace('END WMUtil.', 'END InitEditor;\nEND WMUtil.')
        text = re.sub(r'    Show\("t=<term.*?    HALT;', '    HALT;',text,flags=re.S)
        text = text.replace('Overlay,Next_Proc,LowIni','Overlay,Next_Proc,pLine,LowIni')
        text = re.sub(r'FROM TTYs.*?FROM Universe[^;]+;', 'FROM SYSTEM IMPORT WORD; FROM WMHost IMPORT Workspace;', text, flags=re.S)
        text = text.replace('Esc,WriteString','WriteString').replace('SetMode,Pressed;', 'Pressed?;')
        text = re.sub(r'\bMayBeAbo\([^;]*;', '',text)
        text = text.replace('Pressed()>0','Pressed?()').replace('Sleep;', '')
        text = re.sub(r"  IF NOT NumFlag\?\('t'.*?  Cols := 80;",'  MyTerm:=2; Lines:=24; Cols:=80;',text,flags=re.S)
        text = re.sub(r'  LowIni := ALLOC.*?  Cur_Menu :=', '''  LowIni:=Workspace();
  HighIni:=pLine(INTEGER(LowIni)+131072);
  Cur_Menu :=''',text,flags=re.S)
        text = text.replace('PROCEDURE DROP', 'PROCEDURE Esc(c: CHAR); BEGIN Write(33c); Write(c) END Esc;\nPROCEDURE DROP')
        text = text.replace('REPEAT UNTIL KeyPressed();', 'IF inch=0c THEN inch:=Read() END;')
    if path.name=='WMBlMenu.m':
        # The hosted save publishes only after the last block. On failure
        # there is no partial output to unlink.
        text = re.sub(r'IF File_Delete\(DestFNo\) THEN Message\(.*?END;', '',text)
    if path.name=='WMFiles.m':
        text = text.replace('    wf.osfn[i] := fn[i]; END;', '''    IF (i>HIGH(fn)) OR (fn[i]=0c) THEN wf.osfn[i]:=0c; RETURN END;
    IF i=HIGH(wf.osfn) THEN Show("File name too long"); HALT(1) END;
    wf.osfn[i] := fn[i]; END;''')
        reader = (Path(__file__).parent/'legacy/wm_read.inc').read_text()
        text = re.sub(r'PROCEDURE Read_Line.*?END Read_Line;',reader,text,flags=re.S)
        text = text.replace('    wf.block[0] := 0c;', '    wf.blnr:=1; wf.blinx:=0; wf.block[0] := 0c;')
        text = text.replace('File, VolumeName, dNode;', 'File; FROM WMHost IMPORT Save,Remove,Directory;').replace('Ls, Go, GoPath,','Go,')
        text = re.sub(r'VAR filn: FsPublic.FileName;\s+DestDir: File;.*?END tCreate;', '''BEGIN
  IF Create(wf.osFile) THEN RETURN TRUE END;
  wf.blnr:=0; wf.blinx:=0; RETURN FALSE
END tCreate;''',text,flags=re.S)
        text = text.replace('  RETURN Close(wf.osFile);\nEND tClose;',"""  IF Save(wf.osFile,wf.osfn,Flag?('b')) THEN DROP(Close(wf.osFile)); RETURN TRUE END;
  RETURN Close(wf.osFile);
END tClose;""")
        text = re.sub(r'  fnm:= wf.osfn;.*?END File_Delete;', '  RETURN Remove(wf.osfn)\nEND File_Delete;',text,flags=re.S)
        text = text.replace('  Str2(wf.osfn);','  IF Len(wf.osfn)=0 THEN RETURN FALSE END;')
        text = text.replace('VAR d: dNode','VAR d: FsPublic.FileName').replace('d.Name','d')
        text = re.sub(r'  fn:= wf.osfn;.*?END PrintDir;', '''  fc:=0; lins:=lines;
  LOOP
    CASE Directory(wf.osfn,fc,fn) OF
       0: RETURN FALSE
      |1: PrintOne(fn)
      ELSE RETURN TRUE
    END
  END
END PrintDir;''',text,flags=re.S)
    return text
