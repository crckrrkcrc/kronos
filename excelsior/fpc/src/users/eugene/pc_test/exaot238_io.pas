unit ExAot238_IO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pc_test/IO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init238(var Image: TCodeModule);
procedure Run238(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init238(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    73,79,0,0,37,100,0,0,37,42,100,0,37,42,46,42,102,0,0,0,145,0,0,0,40,0,0,0,46,0,0,0,
    56,0,0,0,72,0,0,0,77,0,0,0,86,0,0,0,96,0,0,0,100,0,0,0,121,0,0,0);

  begin with Image do begin
    Name := 'IO'; Path := Name+'.pas';
    Pool := 5; Procs := 10; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 6; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 36;
    Imports[2].Target := 41;
  end end;

procedure Run238(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B40, B45;
  var v1, v2: LongInt;
  begin
    case PC of
      40: goto B40;
      45: goto B45;
    else D.Trap('invalid continuation') end;
  B40:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 45;
    D.Invoke(D.Target(1),1);
    Exit;
  B45:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B46, B55;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      46: goto B46;
      55: goto B55;
    else D.Trap('invalid continuation') end;
  B46:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 55;
    D.Invoke(D.Target(1),3);
    Exit;
  B55:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B56, B69;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      56: goto B56;
      69: goto B69;
    else D.Trap('invalid continuation') end;
  B56:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Pool()+1;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 69;
    D.Invoke(D.Target(1),12);
    Exit;
  B69:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B72, B76;
  begin
    case PC of
      72: goto B72;
      76: goto B76;
    else D.Trap('invalid continuation') end;
  B72:
    D.ResultWord(2);
    PC := 76;
    D.Invoke(D.Target(3),5);
    Exit;
  B76:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B77, B85;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      77: goto B77;
      85: goto B85;
    else D.Trap('invalid continuation') end;
  B77:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 85;
    D.Invoke(D.Target(1),12);
    Exit;
  B85:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B86, B95;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      86: goto B86;
      95: goto B95;
    else D.Trap('invalid continuation') end;
  B86:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 95;
    D.Invoke(D.Target(1),3);
    Exit;
  B95:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B96, B99;
  begin
    case PC of
      96: goto B96;
      99: goto B99;
    else D.Trap('invalid continuation') end;
  B96:
    PC := 99;
    D.Invoke(D.Target(1),4);
    Exit;
  B99:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B100, B118;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      100: goto B100;
      118: goto B118;
    else D.Trap('invalid continuation') end;
  B100:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v6);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 118;
    D.Invoke(D.Target(1),12);
    Exit;
  B118:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B121, B142;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      121: goto B121;
      142: goto B142;
    else D.Trap('invalid continuation') end;
  B121:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+3;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v8);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 142;
    D.Invoke(D.Target(1),12);
    Exit;
  B142:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B145;
  begin
    case PC of
      145: goto B145;
    else D.Trap('invalid continuation') end;
  B145:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..45: Routine1;
    46..55: Routine2;
    56..69: Routine3;
    72..76: Routine4;
    77..85: Routine5;
    86..95: Routine6;
    96..99: Routine7;
    100..118: Routine8;
    121..142: Routine9;
    145..145: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
