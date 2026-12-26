unit ExAot366_nst;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ns/nst.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init366(var Image: TCodeModule);
procedure Run366(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init366(var Image: TCodeModule);
  const DataBytes: array[0..175] of Byte = (
    116,0,0,0,109,97,103,105,99,32,61,32,37,56,36,104,92,110,0,0,42,42,42,32,105,108,108,101,103,97,108,32,
    109,97,103,105,99,32,42,42,42,92,110,0,102,114,101,101,32,32,61,32,37,56,36,104,92,110,0,0,99,121,99,108,
    101,32,61,32,37,56,36,104,92,110,0,0,99,109,100,32,32,32,61,32,37,56,36,104,92,110,0,0,116,111,32,32,
    32,32,61,32,37,56,36,104,92,110,0,0,102,114,111,109,32,32,61,32,37,56,36,104,92,110,0,0,108,101,110,32,
    32,32,61,32,37,56,36,104,92,110,0,0,114,101,115,32,32,32,61,32,37,56,36,104,92,110,0,0,37,36,56,104,
    92,114,0,0,223,0,0,0,12,0,0,0,154,0,0,0);

  begin with Image do begin
    Name := 't'; Path := Name+'.pas';
    Pool := 41; Procs := 3; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 6; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
  end end;

procedure Run366(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B12, B25, B37, B48, B61, B76, B91, B106, B121, B136, B151;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12: goto B12;
      25: goto B25;
      37: goto B37;
      48: goto B48;
      61: goto B61;
      76: goto B76;
      91: goto B91;
      106: goto B106;
      121: goto B121;
      136: goto B136;
      151: goto B151;
    else D.Trap('invalid continuation') end;
  B12:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 25;
    D.Invoke(D.Target(1),5);
    Exit;
  B25:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1879535623);
    if v3=0 then begin D.Step(48); goto B48 end else begin D.Step(37); goto B37 end;
  B37:
    v1 := D.Pool()+5;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 48;
    D.Invoke(D.Target(1),5);
    Exit;
  B48:
    v1 := D.Pool()+11;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 61;
    D.Invoke(D.Target(1),5);
    Exit;
  B61:
    D.Release(1);
    v1 := D.Pool()+15;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 76;
    D.Invoke(D.Target(1),5);
    Exit;
  B76:
    D.Release(1);
    v1 := D.Pool()+19;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 91;
    D.Invoke(D.Target(1),5);
    Exit;
  B91:
    D.Release(1);
    v1 := D.Pool()+23;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 106;
    D.Invoke(D.Target(1),5);
    Exit;
  B106:
    D.Release(1);
    v1 := D.Pool()+27;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 121;
    D.Invoke(D.Target(1),5);
    Exit;
  B121:
    D.Release(1);
    v1 := D.Pool()+31;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 136;
    D.Invoke(D.Target(1),5);
    Exit;
  B136:
    D.Release(1);
    v1 := D.Pool()+35;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 151;
    D.Invoke(D.Target(1),5);
    Exit;
  B151:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B154, B210, B213;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      154: goto B154;
      210: goto B210;
      213: goto B213;
    else D.Trap('invalid continuation') end;
  B154:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 15728640;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(1015824) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>1048575) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    if (v10<0) or (v10>1048575) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v8,v10)];
    v12 := LongInt(Cardinal(v11) shl (8 and 31));
    v13 := LongInt(Int64(v7) + (v12));
    v14 := LongInt(Int64(v13) + (983040));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := v15 and (3);
    if v16=0 then begin D.Step(213); goto B213 end else begin D.Step(210); goto B210 end;
  B210:
    D.Trap('TRAP 72');
    Exit;
  B213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(15728640) + (v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B223, B229, B230, B243;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      223: goto B223;
      229: goto B229;
      230: goto B230;
      243: goto B243;
    else D.Trap('invalid continuation') end;
  B223:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.ResultWord(15);
    PC := 229;
    D.Enter(2,D.Frame^);
    Exit;
  B229:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Pool()+39;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 243;
    D.Invoke(D.Target(1),5);
    Exit;
  B243:
    D.Release(1);
    begin D.Step(230); goto B230 end;
  end;
begin
  case PC of
    12..151: Routine1;
    154..213: Routine2;
    223..243: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
