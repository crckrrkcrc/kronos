unit ExAot448_intRAM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from vmcpu/intRAM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init448(var Image: TCodeModule);
procedure Run448(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init448(var Image: TCodeModule);
  const DataBytes: array[0..63] of Byte = (
    105,110,116,82,65,77,0,0,201,0,0,0,204,0,0,0,243,0,0,0,48,0,0,0,111,0,0,0,71,0,0,0,
    97,0,0,0,125,0,0,0,148,0,0,0,171,0,0,0,216,0,0,0,183,0,0,0,214,0,0,0,235,0,0,0);

  begin with Image do begin
    Name := 'intRAM'; Path := Name+'.pas';
    Pool := 4; Procs := 12; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 696;
  end end;

procedure Run448(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B48, B52, B54, B69;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      48: goto B48;
      52: goto B52;
      54: goto B54;
      69: goto B69;
    else D.Trap('invalid continuation') end;
  B48:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    if v2=0 then begin D.Step(54); goto B54 end else begin D.Step(52); goto B52 end;
  B52:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B54:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := v1 and not (v2);
    D.Words[D.Global(4)] := v3;
    D.Words[D.Global(3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(7)];
    v6 := v4 or (v5);
    v7 := D.Global(5);
    D.ResultWord(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 69;
    D.Invoke(D.Target(1),1);
    Exit;
  B69:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B71, B78, B79, B96;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      71: goto B71;
      78: goto B78;
      79: goto B79;
      96: goto B96;
    else D.Trap('invalid continuation') end;
  B71:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    if v3=0 then begin D.Step(79); goto B79 end else begin D.Step(78); goto B78 end;
  B78:
    D.ReturnFrame();
    Exit;
  B79:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := v1 and not (v2);
    D.Words[D.Global(4)] := v3;
    D.Words[D.Global(3)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(7)];
    v7 := v5 or (v6);
    v8 := D.Global(5);
    D.ResultWord(2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 96;
    D.Invoke(D.Target(1),1);
    Exit;
  B96:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B97, B110;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      97: goto B97;
      110: goto B110;
    else D.Trap('invalid continuation') end;
  B97:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(8)];
    v5 := v3 and not (v4);
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 110;
    D.Invoke(D.Target(1),1);
    Exit;
  B110:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B111, B123;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      111: goto B111;
      123: goto B123;
    else D.Trap('invalid continuation') end;
  B111:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(8)];
    v4 := v2 and not (v3);
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 123;
    D.Invoke(D.Target(1),1);
    Exit;
  B123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B125, B131, B132, B147;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      125: goto B125;
      131: goto B131;
      132: goto B132;
      147: goto B147;
    else D.Trap('invalid continuation') end;
  B125:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    if v2=0 then begin D.Step(132); goto B132 end else begin D.Step(131); goto B131 end;
  B131:
    D.ReturnFrame();
    Exit;
  B132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := v1 and not (v2);
    D.Words[D.Global(4)] := v3;
    D.Words[D.Global(3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(7)];
    v6 := v4 or (v5);
    v7 := D.Check(D.Frame^+5);
    D.ResultWord(5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 147;
    D.Invoke(D.Target(1),1);
    Exit;
  B147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B148, B154, B155, B170;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      148: goto B148;
      154: goto B154;
      155: goto B155;
      170: goto B170;
    else D.Trap('invalid continuation') end;
  B148:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    if v2=0 then begin D.Step(155); goto B155 end else begin D.Step(154); goto B154 end;
  B154:
    D.ReturnFrame();
    Exit;
  B155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := v1 and not (v2);
    D.Words[D.Global(4)] := v3;
    D.Words[D.Global(3)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(7)];
    v6 := v4 or (v5);
    v7 := D.Check(D.Frame^+5);
    D.ResultWord(6);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 170;
    D.Invoke(D.Target(1),1);
    Exit;
  B170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B171, B182;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      171: goto B171;
      182: goto B182;
    else D.Trap('invalid continuation') end;
  B171:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 182;
    D.Invoke(D.Target(1),2);
    Exit;
  B182:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B183, B198, B201, B204, B209, B213;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      183: goto B183;
      198: goto B198;
      201: goto B201;
      204: goto B204;
      209: goto B209;
      213: goto B213;
    else D.Trap('invalid continuation') end;
  B183:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((v4>=0) and (v4<=1));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(209); goto B209 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B201:
    D.Words[D.Global(7)] := 0;
    D.ReturnFrame();
    Exit;
  B204:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  B209:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B213:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B214;
  var v1: LongInt;
  begin
    case PC of
      214: goto B214;
    else D.Trap('invalid continuation') end;
  B214:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B216, B221, B224, B232, B234;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      216: goto B216;
      221: goto B221;
      224: goto B224;
      232: goto B232;
      234: goto B234;
    else D.Trap('invalid continuation') end;
  B216:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 221;
    D.Enter(10,D.Frame^);
    Exit;
  B221:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 224;
    D.Enter(9,D.Frame^);
    Exit;
  B224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Global(7)];
    v5 := v3 or (v4);
    D.ResultWord(v5);
    PC := 232;
    D.Invoke(D.Target(1),3);
    Exit;
  B232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 234;
    D.Enter(9,D.Frame^);
    Exit;
  B234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B235, B242;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      235: goto B235;
      242: goto B242;
    else D.Trap('invalid continuation') end;
  B235:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(8)];
    v4 := v2 and not (v3);
    D.ResultWord(v4);
    PC := 242;
    D.Invoke(D.Target(1),4);
    Exit;
  B242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B243, B251, B258, B263, B266, B269, B276, B281, B294, B303;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      243: goto B243;
      251: goto B251;
      258: goto B258;
      263: goto B263;
      266: goto B266;
      269: goto B269;
      276: goto B276;
      281: goto B281;
      294: goto B294;
      303: goto B303;
    else D.Trap('invalid continuation') end;
  B243:
    D.Words[D.Global(8)] := -1073741824;
    D.ResultWord(0);
    PC := 251;
    D.Enter(9,D.Frame^);
    Exit;
  B251:
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ResultWord(1024);
    PC := 258;
    D.Enter(4,D.Frame^);
    Exit;
  B258:
    D.ResultWord(1);
    D.ResultWord(1024);
    PC := 263;
    D.Enter(4,D.Frame^);
    Exit;
  B263:
    D.ResultWord(2);
    D.ResultWord(4);
    PC := 266;
    D.Enter(4,D.Frame^);
    Exit;
  B266:
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 269;
    D.Enter(4,D.Frame^);
    Exit;
  B269:
    D.ResultWord(1024);
    D.ResultWord(2079);
    PC := 276;
    D.Enter(4,D.Frame^);
    Exit;
  B276:
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 31;
    begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(2048) + (v1));
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Cardinal(v3) shl (10 and 31));
    v5 := LongInt(Int64(3072) + (v4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 294;
    D.Enter(4,D.Frame^);
    Exit;
  B294:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(281); goto B281 end else begin D.Step(303); goto B303 end;
  B303:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..69: Routine1;
    71..96: Routine3;
    97..110: Routine4;
    111..123: Routine2;
    125..147: Routine5;
    148..170: Routine6;
    171..182: Routine7;
    183..213: Routine9;
    214..214: Routine10;
    216..234: Routine8;
    235..242: Routine11;
    243..303: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
