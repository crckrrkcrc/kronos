unit ExAot254_intRAM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from int/intRAM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init254(var Image: TCodeModule);
procedure Run254(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init254(var Image: TCodeModule);
  const DataBytes: array[0..55] of Byte = (
    105,110,116,82,65,77,0,0,76,0,0,0,79,0,0,0,86,0,0,0,115,0,0,0,28,0,0,0,41,0,0,0,
    96,0,0,0,97,0,0,0,114,0,0,0,58,0,0,0,6,0,0,0,0,0,1,0);

  begin with Image do begin
    Name := 'intRAM'; Path := Name+'.pas';
    Pool := 5; Procs := 7; Code := Procs;
    Multi := 1; Extra := 65536;
    Globals := 8; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
  end end;

procedure Run254(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      28: goto B28;
    else D.Trap('invalid continuation') end;
  B28:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(5)];
    v5 := v3 and not (v4);
    v6 := D.Words[D.Global(4)];
    v7 := v5 or (v6);
    if (v7<0) or (v7>65535) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v2)+(v7))];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B41;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      41: goto B41;
    else D.Trap('invalid continuation') end;
  B41:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(5)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(4)];
    v8 := v6 or (v7);
    if (v8<0) or (v8>65535) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v8))] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B58, B73, B76, B79, B86, B91, B95;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      58: goto B58;
      73: goto B73;
      76: goto B76;
      79: goto B79;
      86: goto B86;
      91: goto B91;
      95: goto B95;
    else D.Trap('invalid continuation') end;
  B58:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((v4>=0) and (v4<=2));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(91); goto B91 end else begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B76:
    D.Words[D.Global(4)] := 0;
    D.ReturnFrame();
    Exit;
  B79:
    D.Words[D.Global(4)] := 1073741824;
    D.ReturnFrame();
    Exit;
  B86:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B91:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B95:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B96;
  begin
    case PC of
      96: goto B96;
    else D.Trap('invalid continuation') end;
  B96:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B97;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      97: goto B97;
    else D.Trap('invalid continuation') end;
  B97:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (1048575);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>65535) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B114;
  begin
    case PC of
      114: goto B114;
    else D.Trap('invalid continuation') end;
  B114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B115, B123;
  begin
    case PC of
      115: goto B115;
      123: goto B123;
    else D.Trap('invalid continuation') end;
  B115:
    D.Words[D.Global(5)] := -1073741824;
    D.ResultWord(0);
    PC := 123;
    D.Enter(6,D.Frame^);
    Exit;
  B123:
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..28: Routine1;
    41..41: Routine2;
    58..95: Routine6;
    96..96: Routine3;
    97..97: Routine4;
    114..114: Routine5;
    115..123: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
