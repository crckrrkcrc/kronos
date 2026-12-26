unit ExAot405_VF;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/VF.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init405(var Image: TCodeModule);
procedure Run405(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init405(var Image: TCodeModule);
  const DataBytes: array[0..67] of Byte = (
    86,70,0,0,112,101,100,95,99,46,98,109,102,0,0,0,114,0,0,0,67,97,110,32,110,111,116,32,114,101,97,100,
    32,102,111,110,116,32,102,114,111,109,32,102,105,108,101,32,34,37,115,34,46,92,110,0,141,0,0,0,113,0,0,0,
    12,0,0,0);

  begin with Image do begin
    Name := 'VF'; Path := Name+'.pas';
    Pool := 14; Procs := 3; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 36;
    Imports[2].Target := 408;
  end end;

procedure Run405(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B12, B24, B35, B41, B43, B47, B58, B63, B68, B70, B78, B83, B89, B95, B97;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      12: goto B12;
      24: goto B24;
      35: goto B35;
      41: goto B41;
      43: goto B43;
      47: goto B47;
      58: goto B58;
      63: goto B63;
      68: goto B68;
      70: goto B70;
      78: goto B78;
      83: goto B83;
      89: goto B89;
      95: goto B95;
      97: goto B97;
    else D.Trap('invalid continuation') end;
  B12:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.ResultWord(0);
    PC := 24;
    D.Invoke(D.Target(2),29);
    Exit;
  B24:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 35;
    D.Invoke(D.Target(2),1);
    Exit;
  B35:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(43); goto B43 end else begin D.Step(41); goto B41 end;
  B41:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B43:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 47;
    D.Invoke(D.Target(2),18);
    Exit;
  B47:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Global(4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 58;
    D.Invoke(D.Target(1),1);
    Exit;
  B58:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(70); goto B70 end else begin D.Step(63); goto B63 end;
  B63:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 68;
    D.Invoke(D.Target(2),3);
    Exit;
  B68:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B70:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 78;
    D.Invoke(D.Target(2),30);
    Exit;
  B78:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 83;
    D.Invoke(D.Target(2),3);
    Exit;
  B83:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(97); goto B97 end else begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 95;
    D.Invoke(D.Target(1),2);
    Exit;
  B95:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B97:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Cardinal(v6) shl (8 and 31));
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(Int64(v3)+3)] := v8;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B113, B120, B122, B135, B140;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      113: goto B113;
      120: goto B120;
      122: goto B122;
      135: goto B135;
      140: goto B140;
    else D.Trap('invalid continuation') end;
  B113:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 120;
    D.Enter(2,D.Frame^);
    Exit;
  B120:
    v1 := D.Argument();
    if v1=0 then begin D.Step(140); goto B140 end else begin D.Step(122); goto B122 end;
  B122:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 135;
    D.Invoke(D.Target(3),5);
    Exit;
  B135:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B140:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B141, B152;
  var v1, v2: LongInt;
  begin
    case PC of
      141: goto B141;
      152: goto B152;
    else D.Trap('invalid continuation') end;
  B141:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Pool()+1;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 152;
    D.Enter(1,D.Frame^);
    Exit;
  B152:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    12..97: Routine2;
    113..140: Routine1;
    141..152: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
