unit ExAot191_bcText;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bCad/bcText.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init191(var Image: TCodeModule);
procedure Run191(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init191(var Image: TCodeModule);
  const DataBytes: array[0..123] of Byte = (
    98,99,84,101,120,116,0,0,0,0,0,0,114,0,0,0,98,99,77,97,105,110,46,112,108,102,0,0,102,105,108,101,
    32,98,99,77,97,105,110,46,112,108,102,0,48,6,0,0,75,2,0,0,110,2,0,0,13,3,0,0,63,3,0,0,
    25,4,0,0,193,3,0,0,65,4,0,0,227,4,0,0,80,0,0,0,86,0,0,0,93,0,0,0,112,0,0,0,
    130,0,0,0,190,0,0,0,153,1,0,0,12,1,0,0,179,2,0,0,138,3,0,0,154,4,0,0);

  begin with Image do begin
    Name := 'bcText'; Path := Name+'.pas';
    Pool := 11; Procs := 20; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 16; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 34;
    Imports[2].Target := 7;
    Imports[3].Target := 36;
    Imports[4].Target := 56;
    Imports[5].Target := 55;
    Imports[6].Target := 67;
    Imports[7].Target := 68;
    Imports[8].Target := 134;
  end end;

procedure Run191(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B80;
  begin
    case PC of
      80: goto B80;
    else D.Trap('invalid continuation') end;
  B80:
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B86;
  var v1: LongInt;
  begin
    case PC of
      86: goto B86;
    else D.Trap('invalid continuation') end;
  B86:
    D.Words[D.Global(4)] := 0;
    v1 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B93, B102, B110, B111;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      93: goto B93;
      102: goto B102;
      110: goto B110;
      111: goto B111;
    else D.Trap('invalid continuation') end;
  B93:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 102;
    D.Invoke(D.Target(9),4);
    Exit;
  B102:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(4)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(111); goto B111 end else begin D.Step(110); goto B110 end;
  B110:
    PC := 111;
    D.Enter(10,D.Frame^);
    Exit;
  B111:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B112, B120, B128, B129;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      112: goto B112;
      120: goto B120;
      128: goto B128;
      129: goto B129;
    else D.Trap('invalid continuation') end;
  B112:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 120;
    D.Invoke(D.Target(9),6);
    Exit;
  B120:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(4)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(129); goto B129 end else begin D.Step(128); goto B128 end;
  B128:
    PC := 129;
    D.Enter(10,D.Frame^);
    Exit;
  B129:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B130, B169, B174, B182, B188;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      130: goto B130;
      169: goto B169;
      174: goto B174;
      182: goto B182;
      188: goto B188;
    else D.Trap('invalid continuation') end;
  B130:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.ProcessBase^;
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Mask^;
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v8 := v6 and not (v7);
    D.Mask^ := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v11,v12,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Mask^;
    v15 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v16 := v14 or (v15);
    D.Mask^ := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    v19 := Ord(v18 = 65);
    if v19=0 then begin D.Step(188); goto B188 end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(182); goto B182 end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(188); goto B188 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B190, B200, B207, B209, B210, B211, B237, B245, B256, B264;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      190: goto B190;
      200: goto B200;
      207: goto B207;
      209: goto B209;
      210: goto B210;
      211: goto B211;
      237: goto B237;
      245: goto B245;
      256: goto B256;
      264: goto B264;
    else D.Trap('invalid continuation') end;
  B190:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(207); goto B207 end end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+(776))];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Argument();
    if v1=0 then begin D.Step(211); goto B211 end else begin D.Step(209); goto B209 end;
  B209:
    PC := 210;
    D.Enter(9,D.Frame^);
    Exit;
  B210:
    D.ReturnFrame();
    Exit;
  B211:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+(772))];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+(773))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(1000);
    PC := 237;
    D.Enter(13,D.Frame^);
    Exit;
  B237:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1000);
    PC := 245;
    D.Enter(13,D.Frame^);
    Exit;
  B245:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1000);
    PC := 256;
    D.Enter(13,D.Frame^);
    Exit;
  B256:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1000);
    PC := 264;
    D.Enter(13,D.Frame^);
    Exit;
  B264:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B268, B284, B298, B312, B326, B344, B361, B379, B396, B403, B408;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      268: goto B268;
      284: goto B284;
      298: goto B298;
      312: goto B312;
      326: goto B326;
      344: goto B344;
      361: goto B361;
      379: goto B379;
      396: goto B396;
      403: goto B403;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B268:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+(770))];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 284;
    D.Enter(13,D.Frame^);
    Exit;
  B284:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+(770))];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 298;
    D.Enter(13,D.Frame^);
    Exit;
  B298:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+(771))];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 312;
    D.Enter(13,D.Frame^);
    Exit;
  B312:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+(771))];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 326;
    D.Enter(13,D.Frame^);
    Exit;
  B326:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(Int64(v9)+(775))];
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(1000);
    PC := 344;
    D.Enter(13,D.Frame^);
    Exit;
  B344:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(Int64(v10)+(774))];
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(1000);
    PC := 361;
    D.Enter(13,D.Frame^);
    Exit;
  B361:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(Int64(v9)+(775))];
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(1000);
    PC := 379;
    D.Enter(13,D.Frame^);
    Exit;
  B379:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(Int64(v10)+(774))];
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(1000);
    PC := 396;
    D.Enter(13,D.Frame^);
    Exit;
  B396:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 403;
    D.Enter(14,D.Frame^);
    Exit;
  B403:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 408;
    D.Enter(14,D.Frame^);
    Exit;
  B408:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B409, B421, B428, B430, B431, B432, B448, B458, B480, B538, B561, B573;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      409: goto B409;
      421: goto B421;
      428: goto B428;
      430: goto B430;
      431: goto B431;
      432: goto B432;
      448: goto B448;
      458: goto B458;
      480: goto B480;
      538: goto B538;
      561: goto B561;
      573: goto B573;
    else D.Trap('invalid continuation') end;
  B409:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 9+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(428); goto B428 end end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+(776))];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Argument();
    if v1=0 then begin D.Step(432); goto B432 end else begin D.Step(430); goto B430 end;
  B430:
    PC := 431;
    D.Enter(9,D.Frame^);
    Exit;
  B431:
    D.ReturnFrame();
    Exit;
  B432:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+(770))];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 448;
    D.Enter(13,D.Frame^);
    Exit;
  B448:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+15);
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 458;
    D.Enter(14,D.Frame^);
    Exit;
  B458:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(573); goto B573 end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := v9 and (255);
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(RorDWord(Cardinal(v11),8 and 31));
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := v12 and (255);
    D.Words[D.Check(D.Frame^+12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := LongInt(RorDWord(Cardinal(v14),8 and 31));
    D.Words[D.Check(D.Frame^+10)] := v15;
    v16 := v15 and (255);
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := LongInt(RorDWord(Cardinal(v17),8 and 31));
    D.Words[D.Check(D.Frame^+10)] := v18;
    v19 := v18 and (255);
    D.Words[D.Check(D.Frame^+14)] := v19;
    v20 := D.Check(D.Frame^+11);
    v21 := D.Check(D.Frame^+12);
    v22 := D.Check(D.Frame^+13);
    v23 := D.Check(D.Frame^+14);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 538;
    D.Enter(16,D.Frame^);
    Exit;
  B538:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v15) + (v17));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v14);
    D.ResultWord(v18);
    PC := 561;
    D.Invoke(D.Target(1),34);
    Exit;
  B561:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(480); goto B480 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+0)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B587, B599, B606, B608, B609, B610, B619;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      587: goto B587;
      599: goto B599;
      606: goto B606;
      608: goto B608;
      609: goto B609;
      610: goto B610;
      619: goto B619;
    else D.Trap('invalid continuation') end;
  B587:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 9+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(606); goto B606 end end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+(776))];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Argument();
    if v1=0 then begin D.Step(610); goto B610 end else begin D.Step(608); goto B608 end;
  B608:
    PC := 609;
    D.Enter(9,D.Frame^);
    Exit;
  B609:
    D.ReturnFrame();
    Exit;
  B610:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 619;
    D.Enter(15,D.Frame^);
    Exit;
  B619:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B622, B644, B651, B653, B654, B655, B657, B662, B669, B683, B690;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      622: goto B622;
      644: goto B644;
      651: goto B651;
      653: goto B653;
      654: goto B654;
      655: goto B655;
      657: goto B657;
      662: goto B662;
      669: goto B669;
      683: goto B683;
      690: goto B690;
    else D.Trap('invalid continuation') end;
  B622:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^-1)] := v2;
    D.ForwardWords(v2,v1,10);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := Ord(v7 = 2147483520);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(651); goto B651 end end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+(776))];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Argument();
    if v1=0 then begin D.Step(655); goto B655 end else begin D.Step(653); goto B653 end;
  B653:
    PC := 654;
    D.Enter(9,D.Frame^);
    Exit;
  B654:
    D.ReturnFrame();
    Exit;
  B655:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(690); goto B690 end else begin D.Step(662); goto B662 end;
  B662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(690); goto B690 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v6,v7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 683;
    D.Enter(15,D.Frame^);
    Exit;
  B683:
    D.Release(1);
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(657); goto B657 end;
  B690:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B691, B710, B716, B718, B719, B731, B735, B736, B755, B767, B775, B778, B780;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      691: goto B691;
      710: goto B710;
      716: goto B716;
      718: goto B718;
      719: goto B719;
      731: goto B731;
      735: goto B735;
      736: goto B736;
      755: goto B755;
      767: goto B767;
      775: goto B775;
      778: goto B778;
      780: goto B780;
    else D.Trap('invalid continuation') end;
  B691:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(4)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(716); goto B716 end end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Argument();
    if v1=0 then begin D.Step(719); goto B719 end else begin D.Step(718); goto B718 end;
  B718:
    D.ReturnFrame();
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Check(Int64(v5)+32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 731;
    D.Enter(12,D.Frame^);
    Exit;
  B731:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(736); goto B736 end else begin D.Step(735); goto B735 end;
  B735:
    D.ReturnFrame();
    Exit;
  B736:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    D.Store(v4);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v5 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 755;
    D.Invoke(D.Target(8),4);
    Exit;
  B755:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v3 >= 256);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(778); goto B778 end end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 775;
    D.Invoke(D.Target(8),1);
    Exit;
  B775:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    D.ResultWord(v4);
    begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Argument();
    if v1=0 then begin D.Step(719); goto B719 end else begin D.Step(780); goto B780 end;
  B780:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B781, B811, B828;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      781: goto B781;
      811: goto B811;
      828: goto B828;
    else D.Trap('invalid continuation') end;
  B781:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^-3)] := v2;
    D.ForwardWords(v2,v1,10);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.CopyWords(v6,v3,v5);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Check(D.Frame^+9);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 811;
    D.Enter(17,D.Frame^);
    Exit;
  B811:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 828;
    D.Enter(2,D.Frame^);
    Exit;
  B828:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B831, B853, B862, B886, B899;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      831: goto B831;
      853: goto B853;
      862: goto B862;
      886: goto B886;
      899: goto B899;
    else D.Trap('invalid continuation') end;
  B831:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v5;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v6 := D.Check(D.Frame^+11);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 853;
    D.Enter(17,D.Frame^);
    Exit;
  B853:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(886); goto B886 end else begin D.Step(862); goto B862 end;
  B862:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v3)+(v7))];
    v9 := LongInt(Int64(v1) + (v8));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(862); goto B862 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+(770))];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(1000);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 899;
    D.Enter(13,D.Frame^);
    Exit;
  B899:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) * (v2));
    v5 := KronosDivide(v4,1000,kdDiv);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B906, B914, B917, B922, B924, B930, B938, B952, B957, B959;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      906: goto B906;
      914: goto B914;
      917: goto B917;
      922: goto B922;
      924: goto B924;
      930: goto B930;
      938: goto B938;
      952: goto B952;
      957: goto B957;
      959: goto B959;
    else D.Trap('invalid continuation') end;
  B906:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(917); goto B917 end else begin D.Step(914); goto B914 end;
  B914:
    D.Trap('TRAP 72');
    Exit;
  B917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    if v2=0 then begin D.Step(924); goto B924 end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B924:
    D.Words[D.Check(D.Frame^+5)] := 2;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 > 1);
    if v5=0 then begin D.Step(952); goto B952 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v9;
    begin D.Step(930); goto B930 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(959); goto B959 end else begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B959:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B961, B972, B980, B982, B983, B984, B988, B992, B1008, B1017, B1031, B1046;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      961: goto B961;
      972: goto B972;
      980: goto B980;
      982: goto B982;
      983: goto B983;
      984: goto B984;
      988: goto B988;
      992: goto B992;
      1008: goto B1008;
      1017: goto B1017;
      1031: goto B1031;
      1046: goto B1046;
    else D.Trap('invalid continuation') end;
  B961:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(980); goto B980 end end else begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+(776))];
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Argument();
    if v1=0 then begin D.Step(984); goto B984 end else begin D.Step(982); goto B982 end;
  B982:
    PC := 983;
    D.Enter(9,D.Frame^);
    Exit;
  B983:
    D.ReturnFrame();
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1008); goto B1008 end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1008); goto B1008 end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (775));
    D.Words[D.Check(Int64(v3)+0)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (774));
    D.Words[D.Check(Int64(v6)+0)] := 0;
    begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 1017;
    D.Enter(18,D.Frame^);
    Exit;
  B1017:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (775));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(1000);
    D.ResultWord(v6);
    PC := 1031;
    D.Enter(13,D.Frame^);
    Exit;
  B1031:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (774));
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(1000);
    D.ResultWord(v8);
    PC := 1046;
    D.Enter(13,D.Frame^);
    Exit;
  B1046:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1049, B1060, B1068, B1070, B1071, B1072;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1049: goto B1049;
      1060: goto B1060;
      1068: goto B1068;
      1070: goto B1070;
      1071: goto B1071;
      1072: goto B1072;
    else D.Trap('invalid continuation') end;
  B1049:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1068); goto B1068 end end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+(776))];
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(1068); goto B1068 end;
  B1068:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1072); goto B1072 end else begin D.Step(1070); goto B1070 end;
  B1070:
    PC := 1071;
    D.Enter(9,D.Frame^);
    Exit;
  B1071:
    D.ReturnFrame();
    Exit;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (770));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (771));
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1089, B1100, B1108, B1110, B1111, B1112, B1116, B1120, B1137, B1146, B1160, B1175;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1089: goto B1089;
      1100: goto B1100;
      1108: goto B1108;
      1110: goto B1110;
      1111: goto B1111;
      1112: goto B1112;
      1116: goto B1116;
      1120: goto B1120;
      1137: goto B1137;
      1146: goto B1146;
      1160: goto B1160;
      1175: goto B1175;
    else D.Trap('invalid continuation') end;
  B1089:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1108); goto B1108 end end else begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+(776))];
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(1108); goto B1108 end;
  B1108:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1110); goto B1110 end;
  B1110:
    PC := 1111;
    D.Enter(9,D.Frame^);
    Exit;
  B1111:
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1116); goto B1116 end;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (773));
    D.Words[D.Check(Int64(v3)+0)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (772));
    D.Words[D.Check(Int64(v6)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 1146;
    D.Enter(18,D.Frame^);
    Exit;
  B1146:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (773));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(1000);
    D.ResultWord(v6);
    PC := 1160;
    D.Enter(13,D.Frame^);
    Exit;
  B1160:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (772));
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(1000);
    D.ResultWord(v8);
    PC := 1175;
    D.Enter(13,D.Frame^);
    Exit;
  B1175:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1178, B1187, B1195, B1197, B1198, B1199, B1216, B1234, B1243, B1250;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1178: goto B1178;
      1187: goto B1187;
      1195: goto B1195;
      1197: goto B1197;
      1198: goto B1198;
      1199: goto B1199;
      1216: goto B1216;
      1234: goto B1234;
      1243: goto B1243;
      1250: goto B1250;
    else D.Trap('invalid continuation') end;
  B1178:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1195); goto B1195 end end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+(776))];
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1197); goto B1197 end;
  B1197:
    PC := 1198;
    D.Enter(9,D.Frame^);
    Exit;
  B1198:
    D.ReturnFrame();
    Exit;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := LongInt(Int64(v2) + (776));
    v4 := D.Words[D.Global(5)];
    v5 := D.Check(Int64(v4)+20);
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 255;
    begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1234;
    D.Enter(12,D.Frame^);
    Exit;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(777);
    PC := 1250;
    D.Invoke(D.Target(9),5);
    Exit;
  B1250:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1251, B1269, B1273, B1274, B1285, B1291, B1296, B1304, B1335, B1341, B1347, B1352, B1360, B1366, B1371, B1431, B1438, B1444, B1449, B1454, B1478, B1482, B1483, B1517, B1523, B1528, B1537, B1542, B1555, B1561, B1566, B1575;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1251: goto B1251;
      1269: goto B1269;
      1273: goto B1273;
      1274: goto B1274;
      1285: goto B1285;
      1291: goto B1291;
      1296: goto B1296;
      1304: goto B1304;
      1335: goto B1335;
      1341: goto B1341;
      1347: goto B1347;
      1352: goto B1352;
      1360: goto B1360;
      1366: goto B1366;
      1371: goto B1371;
      1431: goto B1431;
      1438: goto B1438;
      1444: goto B1444;
      1449: goto B1449;
      1454: goto B1454;
      1478: goto B1478;
      1482: goto B1482;
      1483: goto B1483;
      1517: goto B1517;
      1523: goto B1523;
      1528: goto B1528;
      1537: goto B1537;
      1542: goto B1542;
      1555: goto B1555;
      1561: goto B1561;
      1566: goto B1566;
      1575: goto B1575;
    else D.Trap('invalid continuation') end;
  B1251:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Global(4)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(777);
    PC := 1269;
    D.Enter(11,D.Frame^);
    Exit;
  B1269:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1273); goto B1273 end;
  B1273:
    D.ReturnFrame();
    Exit;
  B1274:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1285;
    D.Invoke(D.Target(6),1);
    Exit;
  B1285:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(1304); goto B1304 end else begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1341;
    D.Invoke(D.Target(6),30);
    Exit;
  B1341:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1360;
    D.Invoke(D.Target(6),30);
    Exit;
  B1360:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1371); goto B1371 end else begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1371:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (770));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (771));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v9) + (773));
    D.Words[D.Check(Int64(v10)+0)] := 1000;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := LongInt(Int64(v11) + (772));
    D.Words[D.Check(Int64(v12)+0)] := 0;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v13) + (775));
    D.Words[D.Check(Int64(v14)+0)] := 0;
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := LongInt(Int64(v15) + (774));
    D.Words[D.Check(Int64(v16)+0)] := 1000;
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := LongInt(Int64(v17) + (776));
    v19 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v18)+0)] := v19;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1438;
    D.Invoke(D.Target(6),30);
    Exit;
  B1438:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1449); goto B1449 end else begin D.Step(1444); goto B1444 end;
  B1444:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 1478;
    D.Enter(12,D.Frame^);
    Exit;
  B1478:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1483); goto B1483 end else begin D.Step(1482); goto B1482 end;
  B1482:
    D.ReturnFrame();
    Exit;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (258));
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v8) + (258));
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := LongInt(Cardinal(v14) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v15);
    PC := 1517;
    D.Invoke(D.Target(6),30);
    Exit;
  B1517:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1431); goto B1431 end else begin D.Step(1537); goto B1537 end;
  B1537:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(1542); goto B1542 end;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1555;
    D.Invoke(D.Target(6),30);
    Exit;
  B1555:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1542); goto B1542 end else begin D.Step(1575); goto B1575 end;
  B1575:
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1584, B1599, B1603, B1614, B1617, B1623, B1629, B1634;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1584: goto B1584;
      1599: goto B1599;
      1603: goto B1603;
      1614: goto B1614;
      1617: goto B1617;
      1623: goto B1623;
      1629: goto B1629;
      1634: goto B1634;
    else D.Trap('invalid continuation') end;
  B1584:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(5)] := 1346785108;
    v1 := D.Global(2);
    v2 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 1599;
    D.Enter(8,D.Frame^);
    Exit;
  B1599:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1617); goto B1617 end else begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1614;
    D.Invoke(D.Target(7),7);
    Exit;
  B1614:
    D.Finished^ := True;
    Exit;
  B1617:
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(100);
    D.ResultWord(0);
    PC := 1623;
    D.Enter(7,D.Frame^);
    Exit;
  B1623:
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(100);
    PC := 1629;
    D.Enter(6,D.Frame^);
    Exit;
  B1629:
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(10);
    PC := 1634;
    D.Enter(5,D.Frame^);
    Exit;
  B1634:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    80..80: Routine9;
    86..86: Routine10;
    93..111: Routine11;
    112..129: Routine12;
    130..188: Routine13;
    190..264: Routine14;
    268..408: Routine16;
    409..573: Routine15;
    587..619: Routine1;
    622..690: Routine2;
    691..780: Routine17;
    781..828: Routine3;
    831..899: Routine4;
    906..959: Routine18;
    961..1046: Routine6;
    1049..1072: Routine5;
    1089..1175: Routine7;
    1178..1250: Routine19;
    1251..1575: Routine8;
    1584..1634: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
