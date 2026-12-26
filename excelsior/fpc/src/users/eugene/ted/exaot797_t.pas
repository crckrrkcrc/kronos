unit ExAot797_t;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ted/t.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init797(var Image: TCodeModule);
procedure Run797(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init797(var Image: TCodeModule);
  const DataBytes: array[0..39] of Byte = (
    116,0,0,0,40,37,52,100,44,37,52,100,41,45,40,37,52,100,44,37,52,100,41,32,37,100,92,110,0,0,0,0,
    40,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 't'; Path := Name+'.pas';
    Pool := 8; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 864;
    Imports[1].Target := 859;
    Imports[2].Target := 847;
    Imports[3].Target := 857;
    Imports[4].Target := 681;
  end end;

procedure Run797(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8, B37;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      8: goto B8;
      37: goto B37;
    else D.Trap('invalid continuation') end;
  B8:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Pool()+1;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    D.Store(v15);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 37;
    D.Invoke(D.Target(3),1);
    Exit;
  B37:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B40, B44, B58, B61, B66, B69, B74, B77, B86, B95, B110, B152, B158, B167;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      40: goto B40;
      44: goto B44;
      58: goto B58;
      61: goto B61;
      66: goto B66;
      69: goto B69;
      74: goto B74;
      77: goto B77;
      86: goto B86;
      95: goto B95;
      110: goto B110;
      152: goto B152;
      158: goto B158;
      167: goto B167;
    else D.Trap('invalid continuation') end;
  B40:
    D.ResultWord(0);
    PC := 44;
    D.Invoke(D.Target(2),5);
    Exit;
  B44:
    v1 := D.Token(1,4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(800);
    D.ResultWord(300);
    D.ResultWord(v1);
    PC := 58;
    D.Invoke(D.Target(1),2);
    Exit;
  B58:
    PC := 61;
    D.Invoke(D.Target(4),1);
    Exit;
  B61:
    v1 := D.Argument();
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(69); goto B69 end else begin D.Step(66); goto B66 end;
  B66:
    D.Finished^ := True;
    Exit;
  B69:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 99;
    begin D.Step(74); goto B74 end;
  B74:
    PC := 77;
    D.Invoke(D.Target(5),1);
    Exit;
  B77:
    v1 := D.Argument();
    v2 := KronosDivide(v1,100,kdMod);
    v3 := D.Check(Int64(v2)+30);
    D.Words[D.Global(4)] := v3;
    PC := 86;
    D.Invoke(D.Target(5),1);
    Exit;
  B86:
    v1 := D.Argument();
    v2 := KronosDivide(v1,50,kdMod);
    v3 := LongInt(Int64(v2) + (15));
    D.Words[D.Global(5)] := v3;
    PC := 95;
    D.Invoke(D.Target(5),1);
    Exit;
  B95:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(699) - (v1));
    v3 := LongInt(Int64(v2) - (20));
    v4 := D.Argument();
    if v3=0 then D.Trap('division by zero');
    v5 := KronosDivide(v4,v3,kdMod);
    v6 := LongInt(Int64(v5) + (10));
    D.Words[D.Global(2)] := v6;
    PC := 110;
    D.Invoke(D.Target(5),1);
    Exit;
  B110:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(199) - (v1));
    v3 := LongInt(Int64(v2) - (5));
    v4 := D.Argument();
    if v3=0 then D.Trap('division by zero');
    v5 := KronosDivide(v4,v3,kdMod);
    v6 := LongInt(Int64(v5) + (5));
    D.Words[D.Global(3)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := KronosDivide(v7,10,kdDiv);
    v9 := LongInt(Int64(v8) * (10));
    D.Words[D.Global(4)] := v9;
    v10 := D.Words[D.Global(5)];
    v11 := KronosDivide(v10,5,kdDiv);
    v12 := LongInt(Int64(v11) * (5));
    D.Words[D.Global(5)] := v12;
    v13 := D.Words[D.Global(2)];
    v14 := KronosDivide(v13,10,kdDiv);
    v15 := LongInt(Int64(v14) * (10));
    D.Words[D.Global(2)] := v15;
    v16 := D.Words[D.Global(3)];
    v17 := KronosDivide(v16,5,kdDiv);
    v18 := LongInt(Int64(v17) * (5));
    D.Words[D.Global(3)] := v18;
    v19 := D.Words[D.Global(2)];
    v20 := D.Words[D.Global(3)];
    v21 := D.Words[D.Global(4)];
    v22 := D.Words[D.Global(5)];
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.SaveValues();
    PC := 152;
    D.Invoke(D.Target(5),1);
    Exit;
  B152:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and (3);
    D.ResultWord(v3);
    PC := 158;
    D.Invoke(D.Target(1),1);
    Exit;
  B158:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(74); goto B74 end else begin D.Step(167); goto B167 end;
  B167:
    begin D.Step(44); goto B44 end;
  end;
begin
  case PC of
    8..37: Routine1;
    40..167: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
