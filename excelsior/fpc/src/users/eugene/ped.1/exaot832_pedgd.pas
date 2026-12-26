unit ExAot832_pedGD;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/pedGD.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init832(var Image: TCodeModule);
procedure Run832(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init832(var Image: TCodeModule);
  const DataBytes: array[0..35] of Byte = (
    112,101,100,71,68,0,0,0,37,52,100,32,37,52,100,32,37,49,48,103,92,110,0,0,45,0,0,0,12,0,0,0,
    43,0,0,0);

  begin with Image do begin
    Name := 'pedGD'; Path := Name+'.pas';
    Pool := 6; Procs := 3; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 7; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 849;
    Imports[1].Target := 74;
  end end;

procedure Run832(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B12, B20, B22, B26, B41;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12: goto B12;
      20: goto B20;
      22: goto B22;
      26: goto B26;
      41: goto B41;
    else D.Trap('invalid continuation') end;
  B12:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 2);
    if v3=0 then begin D.Step(22); goto B22 end else begin D.Step(20); goto B20 end;
  B20:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B22:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(26); goto B26 end;
  B26:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 >= v8);
    if v9=0 then begin D.Step(26); goto B26 end else begin D.Step(41); goto B41 end;
  B41:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B43;
  begin
    case PC of
      43: goto B43;
    else D.Trap('invalid continuation') end;
  B43:
    D.SaveValues();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B45, B50, B61, B70, B76, B87;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      45: goto B45;
      50: goto B50;
      61: goto B61;
      70: goto B70;
      76: goto B76;
      87: goto B87;
    else D.Trap('invalid continuation') end;
  B45:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 20;
    begin D.Step(50); goto B50 end;
  B50:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    PC := 61;
    D.Enter(1,D.Frame^);
    Exit;
  B61:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(2)];
    v4 := RealBits(v3);
    D.ResultWord(v4);
    PC := 70;
    D.Invoke(D.Target(1),2);
    Exit;
  B70:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(2);
    PC := 76;
    D.Invoke(D.Target(2),12);
    Exit;
  B76:
    D.Release(3);
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(2)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(50); goto B50 end else begin D.Step(87); goto B87 end;
  B87:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    12..41: Routine1;
    43..43: Routine2;
    45..87: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
