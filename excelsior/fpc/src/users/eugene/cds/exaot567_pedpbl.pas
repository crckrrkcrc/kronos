unit ExAot567_pedPbl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedPbl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init567(var Image: TCodeModule);
procedure Run567(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init567(var Image: TCodeModule);
  const DataBytes: array[0..123] of Byte = (
    112,101,100,80,98,108,0,0,67,117,114,115,111,114,58,32,0,0,0,0,32,32,115,111,108,100,101,114,32,0,0,0,
    99,111,109,112,111,110,101,110,116,0,0,0,32,37,51,100,46,37,36,51,100,32,37,51,100,46,37,36,51,100,32,40,
    37,53,100,32,37,53,100,41,32,0,0,0,46,46,46,0,32,98,111,120,101,100,0,0,32,102,105,120,101,100,0,0,
    32,99,104,101,99,107,32,79,70,70,0,0,216,0,0,0,8,0,0,0,12,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'pedPbl'; Path := Name+'.pas';
    Pool := 27; Procs := 2; Code := Procs;
    Multi := 1; Extra := 21;
    Globals := 20; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 569;
    Imports[1].Target := 729;
    Imports[2].Target := 852;
    Imports[3].Target := 846;
    Imports[4].Target := 55;
    Imports[5].Target := 556;
  end end;

procedure Run567(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8, B16, B26, B30, B40, B42, B52, B137, B144, B154, B156, B166, B169, B179, B182, B192, B198, B208, B215;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      8: goto B8;
      16: goto B16;
      26: goto B26;
      30: goto B30;
      40: goto B40;
      42: goto B42;
      52: goto B52;
      137: goto B137;
      144: goto B144;
      154: goto B154;
      156: goto B156;
      166: goto B166;
      169: goto B169;
      179: goto B179;
      182: goto B182;
      192: goto B192;
      198: goto B198;
      208: goto B208;
      215: goto B215;
    else D.Trap('invalid continuation') end;
  B8:
    D.Reserve(5);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 16;
    D.Invoke(D.Target(4),2);
    Exit;
  B16:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(81);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 26;
    D.Invoke(D.Target(4),5);
    Exit;
  B26:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(42); goto B42 end else begin D.Step(30); goto B30 end;
  B30:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(81);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 40;
    D.Invoke(D.Target(4),5);
    Exit;
  B40:
    begin D.Step(52); goto B52 end;
  B42:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+8;
    D.ResultWord(v1);
    D.ResultWord(81);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 52;
    D.Invoke(D.Target(4),5);
    Exit;
  B52:
    v1 := D.Words[D.Global(3)];
    v2 := Abs(v1);
    v3 := LongInt(Int64(v2) * (625));
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := KronosDivide(v4,1000,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := KronosDivide(v6,1000,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Global(4)];
    v9 := Abs(v8);
    v10 := LongInt(Int64(v9) * (625));
    v11 := KronosDivide(v10,24,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := KronosDivide(v11,1000,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := KronosDivide(v13,1000,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := D.Reserve(2);
    v17 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v16)+1)] := v17;
    D.Words[D.Check(Int64(v16)+0)] := 81;
    v18 := D.Pool()+11;
    D.ResultWord(v18);
    D.ResultWord(29);
    D.SaveValues();
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v19)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v19)+2)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v19)+3)] := v23;
    v24 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v19)+4)] := v24;
    v25 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v19)+5)] := v25;
    D.RestoreValues(v19);
    D.ResultWord(5);
    PC := 137;
    D.Invoke(D.Target(3),2);
    Exit;
  B137:
    D.Release(8);
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(156); goto B156 end else begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(81);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 154;
    D.Invoke(D.Target(4),5);
    Exit;
  B154:
    begin D.Step(166); goto B166 end;
  B156:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(81);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 166;
    D.Invoke(D.Target(4),5);
    Exit;
  B166:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(179); goto B179 end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+20;
    D.ResultWord(v1);
    D.ResultWord(81);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 179;
    D.Invoke(D.Target(4),5);
    Exit;
  B179:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(192); goto B192 end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(81);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 192;
    D.Invoke(D.Target(4),5);
    Exit;
  B192:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(208); goto B208 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(81);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 208;
    D.Invoke(D.Target(4),5);
    Exit;
  B208:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 215;
    D.Invoke(D.Target(5),5);
    Exit;
  B215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B216;
  begin
    case PC of
      216: goto B216;
    else D.Trap('invalid continuation') end;
  B216:
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    8..215: Routine1;
    216..216: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
