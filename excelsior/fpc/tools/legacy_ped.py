"""Adapt the Labtam PED display process to synchronous SDL updates."""
import re


def adapt_screen(text):
    text = text.replace('IMPORT FROM VIDEO;', '''FROM VIDEO IMPORT dotszX,dotszY,clipW,clipE,clipN,clipS,rollX,rollY,
  color,mode,fill,vect,dot,circ,cursor,print,com,rep,add;''')
    text = re.sub(r'FROM (History|Resource|Scheduler)\b[^;]+;', '', text)
    text = re.sub(r'^\s*(Wsp|Outer|OutRequest|OutHalted|SegOK|Lock)\s*:(?!=)[^;]*;', '', text, flags=re.M)
    text = re.sub(r'(EnterGate|ExitGate)\(Lock\);|Send\(SegOK\);|Wait\(SegOK\);|Final\(CloseWindow\);', '', text)
    # The SDL host repaints the viewport on pan instead of rolling TV memory.
    text = re.sub(r'PROCEDURE MoveScreen;.*?END MoveScreen;', '''PROCEDURE MoveScreen;
  BEGIN
    fill(0); Bad:=Bad+rs{wnd,crs,txt}; TextSet:={0..3};
    wndX1:=0; wndX2:=-1; wndY1:=0; wndY2:=-1;
    scrX:=x1; scrY:=y1
  END MoveScreen;''', text, flags=re.S)
    text = text.replace('LOOP\n    Wait(OutRequest);','').replace('  END;\nEND Out;', 'END Out;')
    text = re.sub(r'Outer:=MakeProcess.*?Start\(Outer\);','fill(0);',text,flags=re.S)
    text = re.sub(r'INCL\(Req,stop\);.*?Wait\(OutHalted\);','fill(0);',text,flags=re.S)
    text = text.replace('finish; HALT', 'RETURN').replace('  finish;', '')
    text = re.sub(r'  PutHis.*?Terminal.print[^;]*;', '', text, flags=re.S)
    return text.replace('Send(OutRequest);','Out;')


def adapt_tool(path, text):
    from pathlib import Path
    if path.name=='GPHout.m':
        text = text.replace('FROM Model ', 'FROM Args IMPORT Flag?; FROM Model ', 1)
        collect = (Path(__file__).parent/'legacy/ped_technology.inc').read_text()
        call = 'Iterate(mdl^.All,CollectTools)'
        if 'StartConductor(o,FALSE)' in text:
            collect = collect.replace('(o: Object)', '(o: Object; unused: INTEGER)').replace(
                'StartConductor(o)', 'StartConductor(o,FALSE)')
            call = 'Iterate(mdl^.All,CollectTools,0)'
        text = text.replace('PROCEDURE WriteGPH', collect+'\nPROCEDURE WriteGPH')
        return text.replace('  TechnologyHeader;', "  IF NOT Flag?('t') THEN "+call+' END;\n  TechnologyHeader;')
    if path.name=='veSeg.m':
        return text.replace('2+SIZE(Segment)', '3+SIZE(Segment)').replace(
            'SIZE(Segment)+2','SIZE(Segment)+3').replace('s^.pLines^.cLen+2','s^.pLines^.cLen+3')
    if path.name=='tl.m':
        return text.replace('Iterate(mdl^.All,LayoutSignal);', "Iterate(mdl^.All,LayoutSignal); IF Flag?('p') THEN Abort:=TRUE END;")
    if path.name=='Speed.m':
        return text.replace('IMPORT  RanGe;', 'IMPORT  Rand;').replace(
            'RanGe(0,HIGH(ind))','Rand() MOD MaxReqs')
    if path.name=='bmpGrafic.m' and 'FOR kk:' in text:
        return text.replace('PROCEDURE Drow;','PROCEDURE Drow; VAR kk: INTEGER;').replace(
            'FOR kk: INTEGER :=', 'FOR kk:=')
    if path.name=='ve.m':
        text = re.sub(r'FROM Misc\s+IMPORT[^;]+;', '', text)
        text = re.sub(r'FROM Keyboard\s+IMPORT[^;]+;', '''FROM Keyboard IMPORT ReadKey,cr,lf,space,up,dw,left,right,delc,insc,uppg,dwpg,end,home;
CONST rtab=11c; silver='c'; dupln='+'; eraln='-'; exit='s';
      insln=211c; delln=210c; gold='g'; upswp=']'; dwswp='[';''', text)
        # The SDL panel owns display lifetime.
        return text.replace('Final(finish);','').replace('finish; print','print').replace('  start;', '')
    if path.name=='VisModel.m':
        text = text.replace('FROM Model     IMPORT Iterate;', '')
        text = re.sub(r'FROM StdIO\s+IMPORT[^;]+;', '''FROM Model IMPORT Iterate,Object,Tag,Objects; FROM StdIO IMPORT Show, WriteString, WriteLn, Write, print, Stream;
PROCEDURE WriteInt(v,w: INTEGER);
BEGIN print('%3d',v) END WriteInt;
PROCEDURE WriteLeft(s: ARRAY OF CHAR; w: INTEGER);
BEGIN print('%-15s',s) END WriteLeft;''', text)
        text = text.replace("WriteString('Pin '); WriteString(o^.Name);", "WriteString('Pin ');")
        text = text.replace('CASE o^.Tag OF','CASE Tag(o) OF').replace('   |bus:', '   |externalpin: ShowPins2(o)\n   |picture: Show(o^.Name)\n   |bus:')
        text = re.sub(r'WriteNum\([^;]+;', r"print('    x=%d y=%d r=%d\\n',o^.XB,o^.YB,o^.RB);", text)
        return text.replace('Sv:=StdOut; StdOut:=Output;', '').replace('StdOut:=Sv;', '').replace('Output:=StdOut;', 'Output:=0;')
    if path.name=='vs.m':
        text = re.sub(r'FROM StdIO\s+IMPORT[^;]+;', 'FROM Args IMPORT TakeWord; FROM Edit IMPORT ReadString;',text)
        return text.replace("AskStr('File name: ',Name); WriteLn;", "TakeWord(Name); IF Name='' THEN ReadString('File name: ',Name) END; IF Name='' THEN HALT END;").replace('Output:=StdOut;', '')
    if path.name=='cdsEmul.m':
        text = re.sub(r'FROM cdsEmulLib\s+IMPORT[^;]+;', '', text)
        text = text.replace('RETURN BOOLEAN(Lget(Chip^.Pins,n-1)^.State);',
                            'RETURN BOOLEAN(p^.State);').replace('PROCEDURE State?(n: INTEGER): BOOLEAN;\nBEGIN',
                            'PROCEDURE State?(n: INTEGER): BOOLEAN; VAR p: Object;\nBEGIN p:=Lget(Chip^.Pins,n-1);')
        jobs = (Path(__file__).parent/'legacy/ped_jobs.inc').read_text()
        text = text.replace('PROCEDURE InitPin',jobs+'\nPROCEDURE InitPin')
        text = text.replace('InitEmulation(o);','Iterate(o^.All,Setup);')
        text = re.sub(r'pr:=JobPROC\(Chip\^\.c(Befor|Init|After)\);\s*', '', text)
        text = text.replace('pr(p^.No+1,PinState);','SetPin(p^.No+1,PinState);')
        text = text.replace('pr(p^.No+1,TRUE);','')
        text = text.replace('pr(p^.No+1,BOOLEAN(p^.State));',"IF NOT Flag?('p') & (p^.No=0) THEN Gate(1,BOOLEAN(p^.State)) END;")
        text = text.replace('pr(p^.No+1,Next^.state);','Gate(p^.No+1,Next^.state);').replace('pr(Next^.pin,Next^.state);','Gate(Next^.pin,Next^.state);')
        text = text.replace('END Emulate;',"""  IF Flag?('v') OR Flag?('p') THEN PinProc:=ShowPin; Iterate(o^.All,AllPin) END;
  print('time %d ms %d ps\\n',TMms,TMps)
END Emulate;""")
    return text
