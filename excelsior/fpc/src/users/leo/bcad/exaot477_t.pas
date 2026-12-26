unit ExAot477_t;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bcad/t.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init477(var Image: TCodeModule);
procedure Run477(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init477(var Image: TCodeModule);
  const DataBytes: array[0..39] of Byte = (
    116,0,0,0,121,61,37,100,32,99,111,108,111,114,61,37,100,92,110,0,185,0,0,0,12,0,0,0,17,0,0,0,
    3,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 't'; Path := Name+'.pas';
    Pool := 5; Procs := 3; Code := Procs;
    Multi := 1; Extra := 10;
    Globals := 18; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 129;
    Imports[1].Target := 6;
    Imports[2].Target := 7;
    Imports[3].Target := 35;
    Imports[4].Target := 55;
    Imports[5].Target := 130;
    Imports[6].Target := 67;
    Imports[7].Target := 68;
    Imports[8].Target := 128;
    Imports[9].Target := 66;
  end end;

procedure Run477(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B12, B16;
  var v1: LongInt;
  begin
    case PC of
      12: goto B12;
      16: goto B16;
    else D.Trap('invalid continuation') end;
  B12:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 16;
    D.Invoke(D.Target(2),3);
    Exit;
  B16:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B17, B30, B51, B65, B81, B97, B108, B119, B128, B148, B150, B159, B166, B175, B184;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      17: goto B17;
      30: goto B30;
      51: goto B51;
      65: goto B65;
      81: goto B81;
      97: goto B97;
      108: goto B108;
      119: goto B119;
      128: goto B128;
      148: goto B148;
      150: goto B150;
      159: goto B159;
      166: goto B166;
      175: goto B175;
      184: goto B184;
    else D.Trap('invalid continuation') end;
  B17:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 359;
    begin D.Step(30); goto B30 end;
  B30:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Global(4)];
    D.Store(v6);
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(479);
    D.ResultWord(0);
    PC := 51;
    D.Invoke(D.Target(2),8);
    Exit;
  B51:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(479);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 65;
    D.Invoke(D.Target(2),8);
    Exit;
  B65:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(479);
    D.ResultWord(359);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 81;
    D.Invoke(D.Target(2),8);
    Exit;
  B81:
    D.Release(1);
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(359);
    D.ResultWord(479);
    D.ResultWord(v3);
    PC := 97;
    D.Invoke(D.Target(2),8);
    Exit;
  B97:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(30); goto B30 end else begin D.Step(108); goto B108 end;
  B108:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 359;
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := KronosDivide(v1,22,kdMod);
    v3 := Ord(v2 = 21);
    if v3=0 then begin D.Step(150); goto B150 end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Pool()+1;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v7);
    D.ResultWord(v4);
    D.ResultWord(15);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 148;
    D.Invoke(D.Target(8),5);
    Exit;
  B148:
    D.Release(2);
    begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 479;
    begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 166;
    D.Invoke(D.Target(2),7);
    Exit;
  B166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(159); goto B159 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(119); goto B119 end else begin D.Step(184); goto B184 end;
  B184:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B185, B199, B205, B209, B213, B219, B223, B227, B233, B237, B275, B276, B281;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      185: goto B185;
      199: goto B199;
      205: goto B205;
      209: goto B209;
      213: goto B213;
      219: goto B219;
      223: goto B223;
      227: goto B227;
      233: goto B233;
      237: goto B237;
      275: goto B275;
      276: goto B276;
      281: goto B281;
    else D.Trap('invalid continuation') end;
  B185:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Global(4);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 199;
    D.Invoke(D.Target(5),8);
    Exit;
  B199:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(209); goto B209 end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.ExternalWord(D.Target(5),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B209:
    D.ResultWord(0);
    PC := 213;
    D.Invoke(D.Target(5),3);
    Exit;
  B213:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(223); goto B223 end else begin D.Step(219); goto B219 end;
  B219:
    v1 := D.ExternalWord(D.Target(5),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B223:
    D.ResultWord(0);
    PC := 227;
    D.Invoke(D.Target(5),2);
    Exit;
  B227:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(237); goto B237 end else begin D.Step(233); goto B233 end;
  B233:
    v1 := D.ExternalWord(D.Target(5),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B237:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(6)] := v1;
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+6)] := 480;
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+3)] := 0;
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v6)+9)] := 0;
    v7 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v7)+5)] := 0;
    v8 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v8)+7)] := 360;
    v9 := D.Words[D.Global(6)];
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v12)+2)] := 15;
    PC := 275;
    D.Enter(1,D.Frame^);
    Exit;
  B275:
    PC := 276;
    D.Enter(2,D.Frame^);
    Exit;
  B276:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 281;
    D.Invoke(D.Target(9),1);
    Exit;
  B281:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    12..16: Routine1;
    17..184: Routine2;
    185..281: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
