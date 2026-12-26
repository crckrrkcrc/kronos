unit ExAot276_teMS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from box/teMS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init276(var Image: TCodeModule);
procedure Run276(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init276(var Image: TCodeModule);
  const DataBytes: array[0..19] of Byte = (
    116,101,77,83,0,0,0,0,184,0,0,0,12,0,0,0,15,0,0,0);

  begin with Image do begin
    Name := 'teMS'; Path := Name+'.pas';
    Pool := 2; Procs := 3; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 11; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 66;
    Imports[2].Target := 128;
    Imports[3].Target := 130;
    Imports[4].Target := 67;
    Imports[5].Target := 68;
    Imports[6].Target := 134;
  end end;

procedure Run276(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B12;
  begin
    case PC of
      12: goto B12;
    else D.Trap('invalid continuation') end;
  B12:
    D.SaveValues();
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B15, B28, B29, B48, B58, B63, B73, B82, B88, B97, B103, B108, B111, B113, B114, B134, B183;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      15: goto B15;
      28: goto B28;
      29: goto B29;
      48: goto B48;
      58: goto B58;
      63: goto B63;
      73: goto B73;
      82: goto B82;
      88: goto B88;
      97: goto B97;
      103: goto B103;
      108: goto B108;
      111: goto B111;
      113: goto B113;
      114: goto B114;
      134: goto B134;
      183: goto B183;
    else D.Trap('invalid continuation') end;
  B15:
    D.SaveValues();
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(29); goto B29 end else begin D.Step(28); goto B28 end;
  B28:
    D.ReturnFrame();
    Exit;
  B29:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(58); goto B58 end else begin D.Step(48); goto B48 end;
  B48:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(58); goto B58 end;
  B58:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(73); goto B73 end else begin D.Step(63); goto B63 end;
  B63:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(1),4);
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(88); goto B88 end else begin D.Step(82); goto B82 end;
  B82:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(1),5);
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(103); goto B103 end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(103); goto B103 end;
  B103:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(111); goto B111 end end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(111); goto B111 end;
  B111:
    v1 := D.Argument();
    if v1=0 then begin D.Step(114); goto B114 end else begin D.Step(113); goto B113 end;
  B113:
    D.ReturnFrame();
    Exit;
  B114:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Check(D.Frame^+14)] := v9;
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) * (v17));
    D.Words[D.Check(D.Frame^+15)] := v18;
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v7) + (6));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.BitTransfer(False);
    v14 := D.Words[D.Global(2)];
    v15 := LongInt(Int64(v14) + (6));
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+15)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(D.Frame^+13)];
    v21 := LongInt(Int64(v20) + (6));
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Check(D.Frame^+14)];
    v24 := LongInt(Int64(v22) + (v23));
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(v26);
    D.BitTransfer(False);
    v27 := D.Check(D.Frame^+14);
    v28 := D.Words[D.Check(D.Frame^+13)];
    v29 := D.Words[D.Check(Int64(v28)+2)];
    Inc(D.Words[D.Check(v27)],v29);
    v30 := D.Check(D.Frame^+15);
    v31 := D.Words[D.Global(2)];
    v32 := D.Words[D.Check(Int64(v31)+2)];
    Inc(D.Words[D.Check(v30)],v32);
    v33 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v33)],1);
    v34 := D.Words[D.Check(D.Frame^+11)];
    v35 := Ord(v34=0);
    if v35=0 then begin D.Step(134); goto B134 end else begin D.Step(183); goto B183 end;
  B183:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B184, B196, B202, B208;
  var v1, v2: LongInt;
  begin
    case PC of
      184: goto B184;
      196: goto B196;
      202: goto B202;
      208: goto B208;
    else D.Trap('invalid continuation') end;
  B184:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Global(2);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 196;
    D.Invoke(D.Target(4),8);
    Exit;
  B196:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(208); goto B208 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.ExternalWord(D.Target(4),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B208:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    12..12: Routine1;
    15..183: Routine2;
    184..208: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
