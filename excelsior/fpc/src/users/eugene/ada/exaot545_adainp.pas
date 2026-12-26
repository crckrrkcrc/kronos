unit ExAot545_adaInp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ada/adaInp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init545(var Image: TCodeModule);
procedure Run545(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init545(var Image: TCodeModule);
  const DataBytes: array[0..71] of Byte = (
    97,100,97,73,110,112,0,0,0,0,0,0,0,0,0,0,0,0,0,0,37,115,46,97,0,0,0,0,0,0,0,0,
    160,0,0,0,16,0,0,0,84,0,0,0,126,0,0,0,9,0,0,0,8,0,0,0,8,0,0,0,8,0,0,0,
    4,0,0,0,0,4,0,0);

  begin with Image do begin
    Name := 'adaInp'; Path := Name+'.pas';
    Pool := 8; Procs := 4; Code := Procs;
    Multi := 3; Extra := 1040;
    Globals := 17; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 845;
    Imports[2].Target := 32;
    Imports[3].Target := 844;
    Imports[4].Target := 843;
  end end;

procedure Run545(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B16, B29, B31, B38, B56, B63, B80, B82;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      16: goto B16;
      29: goto B29;
      31: goto B31;
      38: goto B38;
      56: goto B56;
      63: goto B63;
      80: goto B80;
      82: goto B82;
    else D.Trap('invalid continuation') end;
  B16:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Global(2)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(2)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(31); goto B31 end else begin D.Step(29); goto B29 end;
  B29:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B31:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 >= 4096);
    if v2=0 then begin D.Step(63); goto B63 end else begin D.Step(38); goto B38 end;
  B38:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(6);
    Dec(D.Words[D.Check(v2)],4096);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4096);
    PC := 56;
    D.Invoke(D.Target(1),11);
    Exit;
  B56:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 63;
    D.Invoke(D.Target(1),13);
    Exit;
  B63:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Global(6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 30);
    if v6=0 then begin D.Step(82); goto B82 end else begin D.Step(80); goto B80 end;
  B80:
    D.Words[D.Check(D.Frame^+4)] := 10;
    begin D.Step(82); goto B82 end;
  B82:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B84, B102, B107, B118, B125;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      84: goto B84;
      102: goto B102;
      107: goto B107;
      118: goto B118;
      125: goto B125;
    else D.Trap('invalid continuation') end;
  B84:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,12 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (4095);
    D.Words[D.Global(6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(7)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(125); goto B125 end else begin D.Step(102); goto B102 end;
  B102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(125); goto B125 end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 118;
    D.Invoke(D.Target(1),11);
    Exit;
  B118:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 125;
    D.Invoke(D.Target(1),13);
    Exit;
  B125:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B126, B130, B143, B152, B159;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      126: goto B126;
      130: goto B130;
      143: goto B143;
      152: goto B152;
      159: goto B159;
    else D.Trap('invalid continuation') end;
  B126:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 130;
    D.Invoke(D.Target(1),9);
    Exit;
  B130:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(6)] := 0;
    v2 := -(1);
    D.Words[D.Global(2)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(159); goto B159 end else begin D.Step(143); goto B143 end;
  B143:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 152;
    D.Invoke(D.Target(1),11);
    Exit;
  B152:
    v1 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 159;
    D.Invoke(D.Target(1),13);
    Exit;
  B159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B160, B163, B169, B194, B199, B207, B214, B215;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      160: goto B160;
      163: goto B163;
      169: goto B169;
      194: goto B194;
      199: goto B199;
      207: goto B207;
      214: goto B214;
      215: goto B215;
    else D.Trap('invalid continuation') end;
  B160:
    PC := 163;
    D.Invoke(D.Target(4),3);
    Exit;
  B163:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 169;
    D.Invoke(D.Target(4),1);
    Exit;
  B169:
    v1 := D.Reserve(1);
    D.Words[D.Global(10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+5;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 194;
    D.Invoke(D.Target(5),1);
    Exit;
  B194:
    D.Release(3);
    PC := 199;
    D.Invoke(D.Target(1),1);
    Exit;
  B199:
    v1 := D.Global(3);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 207;
    D.Invoke(D.Target(1),4);
    Exit;
  B207:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 214;
    D.Invoke(D.Target(1),13);
    Exit;
  B214:
    PC := 215;
    D.Enter(3,D.Frame^);
    Exit;
  B215:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    16..82: Routine1;
    84..125: Routine2;
    126..159: Routine3;
    160..215: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
