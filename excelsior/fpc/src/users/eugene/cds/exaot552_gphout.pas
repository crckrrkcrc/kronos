unit ExAot552_GPHout;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/GPHout.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init552(var Image: TCodeModule);
procedure Run552(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init552(var Image: TCodeModule);
  const DataBytes: array[0..643] of Byte = (
    71,80,72,111,117,116,0,0,238,197,212,32,208,207,196,200,207,196,209,221,197,202,32,212,197,200,206,207,204,207,199,201,
    201,32,208,210,207,215,207,196,206,201,203,207,215,46,46,46,92,110,0,0,235,207,204,201,222,197,211,212,215,207,32,211,
    204,207,197,215,58,32,0,0,0,0,0,0,92,110,0,0,235,207,204,201,222,197,211,212,215,207,32,211,204,207,197,215,
    32,196,207,204,214,206,207,32,204,197,214,193,212,216,32,215,32,196,201,193,208,193,218,207,206,197,32,49,46,46,55,46,
    92,110,0,0,238,197,32,208,207,206,201,205,193,192,58,32,37,115,92,110,0,0,0,0,32,32,40,99,41,32,75,114,
    111,110,111,115,32,32,32,32,32,32,0,0,238,197,212,32,208,207,196,200,207,196,209,221,197,202,32,212,197,200,206,207,
    204,207,199,201,201,32,208,197,210,197,200,207,196,206,217,200,32,207,212,215,197,210,211,212,201,202,46,46,46,92,110,0,
    100,114,105,108,108,32,37,100,44,32,115,105,122,101,32,37,100,92,110,0,243,201,211,212,197,205,193,32,67,65,76,65,
    89,32,206,197,32,208,207,218,215,207,204,209,197,212,32,207,194,210,193,194,193,212,217,215,193,212,216,32,194,207,204,216,
    219,197,32,215,207,211,216,205,201,32,211,204,207,197,215,33,92,110,0,0,238,197,212,32,208,207,196,200,207,196,209,221,
    197,202,32,212,197,200,206,207,204,207,199,201,201,32,196,204,209,32,208,201,206,207,215,46,46,46,92,110,0,0,0,0,
    238,197,212,32,205,197,212,193,204,201,218,193,195,201,201,32,208,207,196,32,208,201,206,32,37,115,32,37,100,46,46,46,
    92,110,0,0,46,46,102,114,101,101,46,46,0,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,99,114,101,97,
    116,101,32,102,114,101,101,32,112,105,110,32,105,110,32,99,104,105,112,32,37,115,92,110,0,0,0,0,46,46,102,114,
    101,101,46,46,0,0,0,0,84,111,111,32,109,97,110,121,32,116,114,97,99,107,32,119,105,100,116,104,115,92,110,0,
    85,110,115,117,112,112,111,114,116,101,100,32,100,114,105,108,108,32,116,97,98,108,101,92,110,0,0,0,88,9,0,0,
    232,8,0,0,112,0,0,0,137,0,0,0,199,0,0,0,48,1,0,0,127,1,0,0,215,1,0,0,22,2,0,0,
    85,2,0,0,163,2,0,0,46,3,0,0,80,3,0,0,157,3,0,0,218,3,0,0,57,4,0,0,70,4,0,0,
    193,4,0,0,238,4,0,0,23,5,0,0,163,5,0,0,90,6,0,0,201,6,0,0,237,6,0,0,2,7,0,0,
    103,7,0,0,181,7,0,0,239,7,0,0,8,0,0,0,8,0,0,0,3,0,0,0,0,1,0,0,2,0,0,0,
    32,0,0,0);

  begin with Image do begin
    Name := 'GPHout'; Path := Name+'.pas';
    Pool := 127; Procs := 28; Code := Procs;
    Multi := 3; Extra := 296;
    Globals := 29; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 553;
    Imports[1].Target := 559;
    Imports[2].Target := 845;
    Imports[3].Target := 852;
    Imports[4].Target := 846;
    Imports[5].Target := 848;
    Imports[6].Target := 847;
    Imports[7].Target := 843;
    Imports[8].Target := 844;
    Imports[9].Target := 55;
    Imports[10].Target := 556;
  end end;

procedure Run552(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      112: goto B112;
    else D.Trap('invalid continuation') end;
  B112:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    if (v10<0) or (v10>127) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v8,v10)] := Byte(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B137, B148, B153, B160, B178, B183, B198;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      137: goto B137;
      148: goto B148;
      153: goto B153;
      160: goto B160;
      178: goto B178;
      183: goto B183;
      198: goto B198;
    else D.Trap('invalid continuation') end;
  B137:
    D.Reserve(4);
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
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 8);
    if v2=0 then begin D.Step(178); goto B178 end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(178); goto B178 end else begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v8);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(148); goto B148 end;
  B178:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 8);
    if v2=0 then begin D.Step(198); goto B198 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(32);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(178); goto B178 end;
  B198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B199, B232, B239, B246, B252, B257, B282, B287, B303;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      199: goto B199;
      232: goto B232;
      239: goto B239;
      246: goto B246;
      252: goto B252;
      257: goto B257;
      282: goto B282;
      287: goto B287;
      303: goto B303;
    else D.Trap('invalid continuation') end;
  B199:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Bytes[D.ByteIndex(v3,1)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Global(2)];
    v8 := D.Bytes[D.ByteIndex(v7,1)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(282); goto B282 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 4096);
    if v2=0 then begin D.Step(257); goto B257 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 246;
    D.Invoke(D.Target(4),12);
    Exit;
  B246:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 252;
    D.Invoke(D.Target(4),13);
    Exit;
  B252:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Global(5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(232); goto B232 end else begin D.Step(282); goto B282 end;
  B282:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 127;
    begin D.Step(287); goto B287 end;
  B287:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(287); goto B287 end else begin D.Step(303); goto B303 end;
  B303:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B304, B310, B317, B324, B330, B335, B355, B360, B367, B373, B382;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      304: goto B304;
      310: goto B310;
      317: goto B317;
      324: goto B324;
      330: goto B330;
      335: goto B335;
      355: goto B355;
      360: goto B360;
      367: goto B367;
      373: goto B373;
      382: goto B382;
    else D.Trap('invalid continuation') end;
  B304:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 4096);
    if v2=0 then begin D.Step(335); goto B335 end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 324;
    D.Invoke(D.Target(4),12);
    Exit;
  B324:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 330;
    D.Invoke(D.Target(4),13);
    Exit;
  B330:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Global(5);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(310); goto B310 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(373); goto B373 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 367;
    D.Invoke(D.Target(4),12);
    Exit;
  B367:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 373;
    D.Invoke(D.Target(4),13);
    Exit;
  B373:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Words[D.Global(5)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 382;
    D.Invoke(D.Target(4),10);
    Exit;
  B382:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B383, B399, B412, B432, B436, B445, B450, B452, B463, B467, B470;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      383: goto B383;
      399: goto B399;
      412: goto B412;
      432: goto B432;
      436: goto B436;
      445: goto B445;
      450: goto B450;
      452: goto B452;
      463: goto B463;
      467: goto B467;
      470: goto B470;
    else D.Trap('invalid continuation') end;
  B383:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 100000;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(399); goto B399 end;
  B399:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(436); goto B436 end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Abs(v7);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(436); goto B436 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(399); goto B399 end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(452); goto B452 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B452:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 463;
    D.Invoke(D.Target(5),1);
    Exit;
  B463:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B467:
    D.Trap('TRAP 70');
    Exit;
  B470:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B471, B483, B501, B510, B515, B520, B522, B527, B532, B533;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      471: goto B471;
      483: goto B483;
      501: goto B501;
      510: goto B510;
      515: goto B515;
      520: goto B520;
      522: goto B522;
      527: goto B527;
      532: goto B532;
      533: goto B533;
    else D.Trap('invalid continuation') end;
  B471:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(33);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    v3 := D.ExternalWord(D.Target(10),6);
    D.ResultWord(v3);
    PC := 483;
    D.Enter(6,D.Frame^);
    Exit;
  B483:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(9)];
    v7 := D.ExternalWord(D.Target(10),9);
    v8 := LongInt(Int64(128) * (v7));
    v9 := LongInt(Int64(v6) + (v8));
    D.Bytes[D.ByteIndex(v5,3)] := Byte(v9);
    v10 := D.ExternalWord(D.Target(10),4);
    D.ResultWord(4);
    D.ResultWord(v10);
    PC := 501;
    D.Enter(2,D.Frame^);
    Exit;
  B501:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(522); goto B522 end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.ExternalWord(D.Target(10),2);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 515;
    D.Enter(2,D.Frame^);
    Exit;
  B515:
    v1 := D.ExternalWord(D.Target(10),3);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 520;
    D.Enter(2,D.Frame^);
    Exit;
  B520:
    begin D.Step(532); goto B532 end;
  B522:
    v1 := D.ExternalWord(D.Target(10),3);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 527;
    D.Enter(2,D.Frame^);
    Exit;
  B527:
    v1 := D.ExternalWord(D.Target(10),2);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 532;
    D.Enter(2,D.Frame^);
    Exit;
  B532:
    PC := 533;
    D.Enter(4,D.Frame^);
    Exit;
  B533:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B534, B546, B564, B573, B578, B583, B585, B590, B595, B596;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      534: goto B534;
      546: goto B546;
      564: goto B564;
      573: goto B573;
      578: goto B578;
      583: goto B583;
      585: goto B585;
      590: goto B590;
      595: goto B595;
      596: goto B596;
    else D.Trap('invalid continuation') end;
  B534:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(34);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    v3 := D.ExternalWord(D.Target(10),6);
    D.ResultWord(v3);
    PC := 546;
    D.Enter(6,D.Frame^);
    Exit;
  B546:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(9)];
    v7 := D.ExternalWord(D.Target(10),9);
    v8 := LongInt(Int64(128) * (v7));
    v9 := LongInt(Int64(v6) + (v8));
    D.Bytes[D.ByteIndex(v5,3)] := Byte(v9);
    v10 := D.ExternalWord(D.Target(10),2);
    D.ResultWord(4);
    D.ResultWord(v10);
    PC := 564;
    D.Enter(2,D.Frame^);
    Exit;
  B564:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(585); goto B585 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.ExternalWord(D.Target(10),4);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 578;
    D.Enter(2,D.Frame^);
    Exit;
  B578:
    v1 := D.ExternalWord(D.Target(10),5);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 583;
    D.Enter(2,D.Frame^);
    Exit;
  B583:
    begin D.Step(595); goto B595 end;
  B585:
    v1 := D.ExternalWord(D.Target(10),5);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 590;
    D.Enter(2,D.Frame^);
    Exit;
  B590:
    v1 := D.ExternalWord(D.Target(10),4);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 595;
    D.Enter(2,D.Frame^);
    Exit;
  B595:
    PC := 596;
    D.Enter(4,D.Frame^);
    Exit;
  B596:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B597, B609, B631, B636, B641, B646, B651, B653, B658, B663, B668, B673, B674;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      597: goto B597;
      609: goto B609;
      631: goto B631;
      636: goto B636;
      641: goto B641;
      646: goto B646;
      651: goto B651;
      653: goto B653;
      658: goto B658;
      663: goto B663;
      668: goto B668;
      673: goto B673;
      674: goto B674;
    else D.Trap('invalid continuation') end;
  B597:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(39);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    v3 := D.ExternalWord(D.Target(10),6);
    D.ResultWord(v3);
    PC := 609;
    D.Enter(6,D.Frame^);
    Exit;
  B609:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(9)];
    v7 := D.ExternalWord(D.Target(10),9);
    v8 := LongInt(Int64(128) * (v7));
    v9 := LongInt(Int64(v6) + (v8));
    D.Bytes[D.ByteIndex(v5,3)] := Byte(v9);
    v10 := D.ExternalWord(D.Target(10),2);
    v11 := D.ExternalWord(D.Target(10),3);
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(653); goto B653 end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.ExternalWord(D.Target(10),2);
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 636;
    D.Enter(2,D.Frame^);
    Exit;
  B636:
    v1 := D.ExternalWord(D.Target(10),4);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 641;
    D.Enter(2,D.Frame^);
    Exit;
  B641:
    v1 := D.ExternalWord(D.Target(10),3);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 646;
    D.Enter(2,D.Frame^);
    Exit;
  B646:
    v1 := D.ExternalWord(D.Target(10),5);
    D.ResultWord(10);
    D.ResultWord(v1);
    PC := 651;
    D.Enter(2,D.Frame^);
    Exit;
  B651:
    begin D.Step(673); goto B673 end;
  B653:
    v1 := D.ExternalWord(D.Target(10),3);
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 658;
    D.Enter(2,D.Frame^);
    Exit;
  B658:
    v1 := D.ExternalWord(D.Target(10),5);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 663;
    D.Enter(2,D.Frame^);
    Exit;
  B663:
    v1 := D.ExternalWord(D.Target(10),2);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 668;
    D.Enter(2,D.Frame^);
    Exit;
  B668:
    v1 := D.ExternalWord(D.Target(10),4);
    D.ResultWord(10);
    D.ResultWord(v1);
    PC := 673;
    D.Enter(2,D.Frame^);
    Exit;
  B673:
    PC := 674;
    D.Enter(4,D.Frame^);
    Exit;
  B674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B675, B688, B691, B702, B711, B721, B729, B735, B743, B748, B754, B765, B767, B780, B784, B794, B798, B802, B807, B812, B813;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      675: goto B675;
      688: goto B688;
      691: goto B691;
      702: goto B702;
      711: goto B711;
      721: goto B721;
      729: goto B729;
      735: goto B735;
      743: goto B743;
      748: goto B748;
      754: goto B754;
      765: goto B765;
      767: goto B767;
      780: goto B780;
      784: goto B784;
      794: goto B794;
      798: goto B798;
      802: goto B802;
      807: goto B807;
      812: goto B812;
      813: goto B813;
    else D.Trap('invalid continuation') end;
  B675:
    D.Reserve(3);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(38);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 688;
    D.Enter(2,D.Frame^);
    Exit;
  B688:
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 691;
    D.Enter(2,D.Frame^);
    Exit;
  B691:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 702;
    D.Invoke(D.Target(5),1);
    Exit;
  B702:
    v1 := D.Pool()+18;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 711;
    D.Invoke(D.Target(6),1);
    Exit;
  B711:
    v1 := D.Pool()+19;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 721;
    D.Invoke(D.Target(5),1);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 729;
    D.Invoke(D.Target(7),3);
    Exit;
  B729:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(767); goto B767 end else begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>11) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(767); goto B767 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(754); goto B754 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(784); goto B784 end else begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 765;
    D.Invoke(D.Target(5),1);
    Exit;
  B765:
    begin D.Step(691); goto B691 end;
  B767:
    v1 := D.Pool()+33;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 780;
    D.Invoke(D.Target(5),1);
    Exit;
  B780:
    D.Release(1);
    begin D.Step(691); goto B691 end;
  B784:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RolDWord(Cardinal(v2),13 and 31));
    v4 := LongInt(Int64(8) + (v3));
    D.ResultWord(6);
    D.ResultWord(v4);
    PC := 794;
    D.Enter(2,D.Frame^);
    Exit;
  B794:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(12);
    D.ResultWord(v2);
    PC := 798;
    D.Enter(2,D.Frame^);
    Exit;
  B798:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(14);
    D.ResultWord(v2);
    PC := 802;
    D.Enter(2,D.Frame^);
    Exit;
  B802:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(16);
    D.ResultWord(v2);
    PC := 807;
    D.Enter(2,D.Frame^);
    Exit;
  B807:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(18);
    D.ResultWord(v2);
    PC := 812;
    D.Enter(2,D.Frame^);
    Exit;
  B812:
    PC := 813;
    D.Enter(4,D.Frame^);
    Exit;
  B813:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B814, B824, B830, B836, B841, B846, B847;
  var v1, v2: LongInt;
  begin
    case PC of
      814: goto B814;
      824: goto B824;
      830: goto B830;
      836: goto B836;
      841: goto B841;
      846: goto B846;
      847: goto B847;
    else D.Trap('invalid continuation') end;
  B814:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(48);
    v2 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 824;
    D.Enter(2,D.Frame^);
    Exit;
  B824:
    v1 := D.ExternalWord(D.Target(11),3);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 830;
    D.Enter(2,D.Frame^);
    Exit;
  B830:
    v1 := D.ExternalWord(D.Target(11),3);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 836;
    D.Enter(2,D.Frame^);
    Exit;
  B836:
    v1 := D.ExternalWord(D.Target(11),4);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 841;
    D.Enter(2,D.Frame^);
    Exit;
  B841:
    v1 := D.ExternalWord(D.Target(11),5);
    D.ResultWord(10);
    D.ResultWord(v1);
    PC := 846;
    D.Enter(2,D.Frame^);
    Exit;
  B846:
    PC := 847;
    D.Enter(4,D.Frame^);
    Exit;
  B847:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B848, B859, B874, B923, B924;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      848: goto B848;
      859: goto B859;
      874: goto B874;
      923: goto B923;
      924: goto B924;
    else D.Trap('invalid continuation') end;
  B848:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(49);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(2) + (v2));
    v4 := D.ExternalWord(D.Target(11),6);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 874;
    D.Enter(2,D.Frame^);
    Exit;
  B874:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(34) + (v3));
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(11),6);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v8);
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(35) + (v11));
    if (v12<0) or (v12>127) then D.Trap('range');
    v13 := D.ExternalWord(D.Target(11),6);
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := D.Check(Int64(v13)+Int64(v14)*3);
    v16 := D.Words[D.Check(Int64(v15)+2)];
    D.Bytes[D.ByteIndex(v9,v12)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+4)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(859); goto B859 end else begin D.Step(923); goto B923 end;
  B923:
    PC := 924;
    D.Enter(4,D.Frame^);
    Exit;
  B924:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B925, B936, B952, B969, B978, B984, B985;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      925: goto B925;
      936: goto B936;
      952: goto B952;
      969: goto B969;
      978: goto B978;
      984: goto B984;
      985: goto B985;
    else D.Trap('invalid continuation') end;
  B925:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(50);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(2) + (v2));
    v4 := D.ExternalWord(D.Target(11),7);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 952;
    D.Enter(2,D.Frame^);
    Exit;
  B952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(34) + (v2));
    v4 := D.ExternalWord(D.Target(11),7);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 969;
    D.Enter(2,D.Frame^);
    Exit;
  B969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(936); goto B936 end else begin D.Step(978); goto B978 end;
  B978:
    v1 := D.ExternalWord(D.Target(11),9);
    D.ResultWord(66);
    D.ResultWord(v1);
    PC := 984;
    D.Enter(2,D.Frame^);
    Exit;
  B984:
    PC := 985;
    D.Enter(4,D.Frame^);
    Exit;
  B985:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B986, B997, B1079, B1080;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      986: goto B986;
      997: goto B997;
      1079: goto B1079;
      1080: goto B1080;
    else D.Trap('invalid continuation') end;
  B986:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(51);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(997); goto B997 end;
  B997:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(2) + (v2));
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(11),8);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.ExternalWord(D.Target(11),8);
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Cardinal(v13) shl (4 and 31));
    v15 := LongInt(Int64(v8) + (v14));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v15);
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v17) + (v17));
    v19 := LongInt(Int64(18) + (v18));
    if (v19<0) or (v19>127) then D.Trap('range');
    v20 := D.ExternalWord(D.Target(11),8);
    v21 := D.Words[D.Check(D.Frame^+4)];
    if (v21<0) or (v21>15) then D.Trap('range');
    v22 := LongInt(Cardinal(v21) shl (2 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+2)];
    D.Bytes[D.ByteIndex(v16,v19)] := Byte(v24);
    v25 := D.Words[D.Global(2)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Int64(v26) + (v26));
    v28 := LongInt(Int64(19) + (v27));
    if (v28<0) or (v28>127) then D.Trap('range');
    v29 := D.ExternalWord(D.Target(11),8);
    v30 := D.Words[D.Check(D.Frame^+4)];
    if (v30<0) or (v30>15) then D.Trap('range');
    v31 := LongInt(Cardinal(v30) shl (2 and 31));
    v32 := LongInt(Int64(v29) + (v31));
    v33 := D.Words[D.Check(Int64(v32)+3)];
    D.Bytes[D.ByteIndex(v25,v28)] := Byte(v33);
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := LongInt(Int64(v34) + (1));
    D.Words[D.Check(D.Frame^+4)] := v35;
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := Ord(v35 > v36);
    if v37=0 then begin D.Step(997); goto B997 end else begin D.Step(1079); goto B1079 end;
  B1079:
    PC := 1080;
    D.Enter(4,D.Frame^);
    Exit;
  B1080:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1081, B1093;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1081: goto B1081;
      1093: goto B1093;
    else D.Trap('invalid continuation') end;
  B1081:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+38;
    D.ForwardWords(v1,v2,5);
    v3 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v3,1)] := Byte(52);
    PC := 1093;
    D.Enter(4,D.Frame^);
    Exit;
  B1093:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1094, B1109, B1125, B1157, B1161, B1170, B1175, B1177, B1188, B1207, B1213, B1216;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1094: goto B1094;
      1109: goto B1109;
      1125: goto B1125;
      1157: goto B1157;
      1161: goto B1161;
      1170: goto B1170;
      1175: goto B1175;
      1177: goto B1177;
      1188: goto B1188;
      1207: goto B1207;
      1213: goto B1213;
      1216: goto B1216;
    else D.Trap('invalid continuation') end;
  B1094:
    D.Reserve(5);
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 100000;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(1109); goto B1109 end;
  B1109:
    v1 := D.ExternalWord(D.Target(11),8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.ExternalWord(D.Target(10),7);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1161); goto B1161 end else begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.ExternalWord(D.Target(11),7);
    v2 := D.ExternalWord(D.Target(11),8);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v1) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.ExternalWord(D.Target(10),6);
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v9) - (v11));
    v13 := Abs(v12);
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(1161); goto B1161 end else begin D.Step(1157); goto B1157 end;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1177:
    v1 := D.Pool()+43;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(51);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1188;
    D.Invoke(D.Target(5),1);
    Exit;
  B1188:
    v1 := D.Pool()+56;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),7);
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(10),6);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1207;
    D.Invoke(D.Target(5),1);
    Exit;
  B1207:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1213:
    D.Trap('TRAP 70');
    Exit;
  B1216:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1217, B1228, B1259, B1261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1217: goto B1217;
      1228: goto B1228;
      1259: goto B1259;
      1261: goto B1261;
    else D.Trap('invalid continuation') end;
  B1217:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1228;
    D.Invoke(D.Target(10),1);
    Exit;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(10),2);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.ExternalWord(D.Target(10),2);
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.ExternalWord(D.Target(10),4);
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.ExternalWord(D.Target(10),4);
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    v16 := D.ExternalWord(D.Target(10),6);
    v17 := LongInt(Int64(v16) * (v16));
    v18 := Ord(v15 < v17);
    if v18=0 then begin D.Step(1261); goto B1261 end else begin D.Step(1259); goto B1259 end;
  B1259:
    D.Words[D.Global(11)] := 1;
    begin D.Step(1261); goto B1261 end;
  B1261:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1262, B1268, B1277, B1284, B1286, B1288, B1301;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1262: goto B1262;
      1268: goto B1268;
      1277: goto B1277;
      1284: goto B1284;
      1286: goto B1286;
      1288: goto B1288;
      1301: goto B1301;
    else D.Trap('invalid continuation') end;
  B1262:
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1284); goto B1284 end end else begin D.Step(1268); goto B1268 end;
  B1268:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1284); goto B1284 end end else begin D.Step(1277); goto B1277 end;
  B1277:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1288); goto B1288 end else begin D.Step(1286); goto B1286 end;
  B1286:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1288:
    D.Words[D.Global(11)] := 0;
    v1 := D.ExternalWord(D.Target(10),13);
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,17);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1301;
    D.Invoke(D.Target(1),9);
    Exit;
  B1301:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1303, B1314, B1323, B1327, B1329, B1334, B1343, B1348, B1359, B1363, B1372, B1373, B1375, B1384, B1385, B1387, B1388, B1397, B1402, B1404, B1407, B1423, B1436, B1441, B1442;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1303: goto B1303;
      1314: goto B1314;
      1323: goto B1323;
      1327: goto B1327;
      1329: goto B1329;
      1334: goto B1334;
      1343: goto B1343;
      1348: goto B1348;
      1359: goto B1359;
      1363: goto B1363;
      1372: goto B1372;
      1373: goto B1373;
      1375: goto B1375;
      1384: goto B1384;
      1385: goto B1385;
      1387: goto B1387;
      1388: goto B1388;
      1397: goto B1397;
      1402: goto B1402;
      1404: goto B1404;
      1407: goto B1407;
      1423: goto B1423;
      1436: goto B1436;
      1441: goto B1441;
      1442: goto B1442;
    else D.Trap('invalid continuation') end;
  B1303:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1327); goto B1327 end end else begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1327); goto B1327 end end else begin D.Step(1323); goto B1323 end;
  B1323:
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1327); goto B1327 end;
  B1327:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1397); goto B1397 end else begin D.Step(1329); goto B1329 end;
  B1329:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v1;
    v2 := D.ExternalWord(D.Target(10),8);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1343); goto B1343 end;
  B1343:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1348); goto B1348 end;
  B1348:
    v1 := D.Pool()+61;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(62);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1359;
    D.Invoke(D.Target(5),1);
    Exit;
  B1359:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1363:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1372); goto B1372 end;
  B1372:
    PC := 1373;
    D.Enter(8,D.Frame^);
    Exit;
  B1373:
    begin D.Step(1388); goto B1388 end;
  B1375:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1387); goto B1387 end else begin D.Step(1384); goto B1384 end;
  B1384:
    PC := 1385;
    D.Enter(7,D.Frame^);
    Exit;
  B1385:
    begin D.Step(1388); goto B1388 end;
  B1387:
    PC := 1388;
    D.Enter(9,D.Frame^);
    Exit;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1334); goto B1334 end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.ExternalWord(D.Target(10),7);
    if v1=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1402); goto B1402 end;
  B1402:
    PC := 1404;
    D.Enter(18,D.Frame^);
    Exit;
  B1404:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(35);
    v2 := D.Words[D.Global(2)];
    v3 := D.ExternalWord(D.Target(10),8);
    D.Bytes[D.ByteIndex(v2,2)] := Byte(v3);
    v4 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(3);
    D.SaveValues();
    PC := 1423;
    D.Enter(16,D.Frame^);
    Exit;
  B1423:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    v7 := D.Argument();
    D.Bytes[D.ByteIndex(v7,v6)] := Byte(v5);
    v8 := D.ExternalWord(D.Target(10),2);
    D.ResultWord(4);
    D.ResultWord(v8);
    PC := 1436;
    D.Enter(2,D.Frame^);
    Exit;
  B1436:
    v1 := D.ExternalWord(D.Target(10),4);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 1441;
    D.Enter(2,D.Frame^);
    Exit;
  B1441:
    PC := 1442;
    D.Enter(4,D.Frame^);
    Exit;
  B1442:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1443, B1453, B1459, B1468, B1477, B1508, B1513, B1526, B1549, B1553, B1562, B1567, B1575, B1586, B1590, B1593, B1595, B1616, B1622, B1625;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1443: goto B1443;
      1453: goto B1453;
      1459: goto B1459;
      1468: goto B1468;
      1477: goto B1477;
      1508: goto B1508;
      1513: goto B1513;
      1526: goto B1526;
      1549: goto B1549;
      1553: goto B1553;
      1562: goto B1562;
      1567: goto B1567;
      1575: goto B1575;
      1586: goto B1586;
      1590: goto B1590;
      1593: goto B1593;
      1595: goto B1595;
      1616: goto B1616;
      1622: goto B1622;
      1625: goto B1625;
    else D.Trap('invalid continuation') end;
  B1443:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    PC := 1453;
    D.Invoke(D.Target(10),2);
    Exit;
  B1453:
    v1 := D.ExternalWord(D.Target(10),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1595); goto B1595 end else begin D.Step(1459); goto B1459 end;
  B1459:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1590); goto B1590 end else begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1590); goto B1590 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(10),2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.ExternalWord(D.Target(10),4);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.ExternalWord(D.Target(10),4);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    v16 := D.ExternalWord(D.Target(10),6);
    v17 := LongInt(Int64(v16) * (v16));
    v18 := Ord(v15 < v17);
    if v18=0 then begin D.Step(1590); goto B1590 end else begin D.Step(1508); goto B1508 end;
  B1508:
    v1 := D.ExternalWord(D.Target(10),7);
    if v1=0 then begin D.Step(1590); goto B1590 end else begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 100000;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 15;
    begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.ExternalWord(D.Target(11),7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.ExternalWord(D.Target(10),6);
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) - (v7));
    v9 := Abs(v8);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1553); goto B1553 end else begin D.Step(1549); goto B1549 end;
  B1549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1553); goto B1553 end;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1526); goto B1526 end else begin D.Step(1562); goto B1562 end;
  B1562:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(10),7);
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B1575:
    v1 := D.Pool()+77;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1586;
    D.Invoke(D.Target(5),1);
    Exit;
  B1586:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1590:
    PC := 1593;
    D.Invoke(D.Target(10),3);
    Exit;
  B1593:
    begin D.Step(1453); goto B1453 end;
  B1595:
    v1 := D.Pool()+88;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (11));
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1616;
    D.Invoke(D.Target(5),1);
    Exit;
  B1616:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1622:
    D.Trap('TRAP 70');
    Exit;
  B1625:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1626, B1635, B1639, B1640, B1658, B1666, B1675, B1678, B1688, B1693, B1697, B1700, B1707, B1713, B1718, B1720, B1727, B1736;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1626: goto B1626;
      1635: goto B1635;
      1639: goto B1639;
      1640: goto B1640;
      1658: goto B1658;
      1666: goto B1666;
      1675: goto B1675;
      1678: goto B1678;
      1688: goto B1688;
      1693: goto B1693;
      1697: goto B1697;
      1700: goto B1700;
      1707: goto B1707;
      1713: goto B1713;
      1718: goto B1718;
      1720: goto B1720;
      1727: goto B1727;
      1736: goto B1736;
    else D.Trap('invalid continuation') end;
  B1626:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1635;
    D.Invoke(D.Target(1),1);
    Exit;
  B1635:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1639); goto B1639 end;
  B1639:
    D.ReturnFrame();
    Exit;
  B1640:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(36);
    v2 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v2,5)] := Byte(255);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1658;
    D.Invoke(D.Target(10),1);
    Exit;
  B1658:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1666;
    D.Enter(20,D.Frame^);
    Exit;
  B1666:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v5,3)] := Byte(3);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(6);
    D.ResultWord(v6);
    PC := 1675;
    D.Enter(2,D.Frame^);
    Exit;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 1678;
    D.Enter(2,D.Frame^);
    Exit;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1688;
    D.Invoke(D.Target(1),11);
    Exit;
  B1688:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 1693;
    D.Invoke(D.Target(1),1);
    Exit;
  B1693:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1700); goto B1700 end else begin D.Step(1697); goto B1697 end;
  B1697:
    D.Trap('TRAP 72');
    Exit;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1707); goto B1707 end;
  B1707:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,4)] := Byte(1);
    begin D.Step(1720); goto B1720 end;
  B1713:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1718;
    D.Enter(6,D.Frame^);
    Exit;
  B1718:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 1727;
    D.Enter(3,D.Frame^);
    Exit;
  B1727:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (1));
    D.Bytes[D.ByteIndex(v1,18)] := Byte(v4);
    PC := 1736;
    D.Enter(4,D.Frame^);
    Exit;
  B1736:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1737, B1746, B1750, B1751, B1759, B1767, B1769, B1772;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1737: goto B1737;
      1746: goto B1746;
      1750: goto B1750;
      1751: goto B1751;
      1759: goto B1759;
      1767: goto B1767;
      1769: goto B1769;
      1772: goto B1772;
    else D.Trap('invalid continuation') end;
  B1737:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1746;
    D.Invoke(D.Target(1),1);
    Exit;
  B1746:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1750); goto B1750 end;
  B1750:
    D.ReturnFrame();
    Exit;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1767); goto B1767 end end else begin D.Step(1759); goto B1759 end;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+97;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(1767); goto B1767 end;
  B1767:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1772); goto B1772 end else begin D.Step(1769); goto B1769 end;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1772;
    D.Enter(21,D.Frame^);
    Exit;
  B1772:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1773, B1778, B1780, B1781, B1791, B1793;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1773: goto B1773;
      1778: goto B1778;
      1780: goto B1780;
      1781: goto B1781;
      1791: goto B1791;
      1793: goto B1793;
    else D.Trap('invalid continuation') end;
  B1773:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1778;
    D.Invoke(D.Target(1),1);
    Exit;
  B1778:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1780); goto B1780 end;
  B1780:
    D.ReturnFrame();
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+100;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1793); goto B1793 end else begin D.Step(1791); goto B1791 end;
  B1791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(13)] := v1;
    begin D.Step(1793); goto B1793 end;
  B1793:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1794, B1803, B1807, B1810, B1820, B1826, B1841, B1847, B1853, B1862, B1867, B1870, B1884, B1891;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1794: goto B1794;
      1803: goto B1803;
      1807: goto B1807;
      1810: goto B1810;
      1820: goto B1820;
      1826: goto B1826;
      1841: goto B1841;
      1847: goto B1847;
      1853: goto B1853;
      1862: goto B1862;
      1867: goto B1867;
      1870: goto B1870;
      1884: goto B1884;
      1891: goto B1891;
    else D.Trap('invalid continuation') end;
  B1794:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1803;
    D.Invoke(D.Target(1),1);
    Exit;
  B1803:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1810); goto B1810 end else begin D.Step(1807); goto B1807 end;
  B1807:
    D.Trap('TRAP 72');
    Exit;
  B1810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1820;
    D.Invoke(D.Target(1),11);
    Exit;
  B1820:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1891); goto B1891 end else begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Pool()+103;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1841;
    D.Invoke(D.Target(5),1);
    Exit;
  B1841:
    D.Release(1);
    D.ResultWord(1);
    PC := 1847;
    D.Invoke(D.Target(1),14);
    Exit;
  B1847:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1862); goto B1862 end else begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,23);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1862;
    D.Invoke(D.Target(1),9);
    Exit;
  B1862:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1867); goto B1867 end;
  B1867:
    D.Trap('TRAP 72');
    Exit;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1884;
    D.Invoke(D.Target(1),10);
    Exit;
  B1884:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1891;
    D.Invoke(D.Target(1),7);
    Exit;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1895, B1900, B1904, B1905, B1915, B1922, B1933, B1938, B1944, B1950, B1951, B1963, B1972;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1895: goto B1895;
      1900: goto B1900;
      1904: goto B1904;
      1905: goto B1905;
      1915: goto B1915;
      1922: goto B1922;
      1933: goto B1933;
      1938: goto B1938;
      1944: goto B1944;
      1950: goto B1950;
      1951: goto B1951;
      1963: goto B1963;
      1972: goto B1972;
    else D.Trap('invalid continuation') end;
  B1895:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1900;
    D.Invoke(D.Target(1),1);
    Exit;
  B1900:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1904); goto B1904 end;
  B1904:
    D.ReturnFrame();
    Exit;
  B1905:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 1915;
    D.Enter(3,D.Frame^);
    Exit;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 1922;
    D.Enter(3,D.Frame^);
    Exit;
  B1922:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Bytes[D.ByteIndex(v1,18)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(20);
    D.ResultWord(v5);
    PC := 1933;
    D.Enter(2,D.Frame^);
    Exit;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(22);
    D.ResultWord(v2);
    PC := 1938;
    D.Enter(2,D.Frame^);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(24);
    D.ResultWord(v3);
    PC := 1944;
    D.Enter(2,D.Frame^);
    Exit;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(26);
    D.ResultWord(v3);
    PC := 1950;
    D.Enter(2,D.Frame^);
    Exit;
  B1950:
    PC := 1951;
    D.Enter(4,D.Frame^);
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Token(0,24);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1963;
    D.Invoke(D.Target(1),9);
    Exit;
  B1963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,22);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1972;
    D.Invoke(D.Target(1),9);
    Exit;
  B1972:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1973, B1978, B1980, B1981, B1991, B1992, B2003, B2004, B2013, B2017, B2023, B2025, B2028, B2030;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1973: goto B1973;
      1978: goto B1978;
      1980: goto B1980;
      1981: goto B1981;
      1991: goto B1991;
      1992: goto B1992;
      2003: goto B2003;
      2004: goto B2004;
      2013: goto B2013;
      2017: goto B2017;
      2023: goto B2023;
      2025: goto B2025;
      2028: goto B2028;
      2030: goto B2030;
    else D.Trap('invalid continuation') end;
  B1973:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1978;
    D.Invoke(D.Target(1),1);
    Exit;
  B1978:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1981); goto B1981 end else begin D.Step(1980); goto B1980 end;
  B1980:
    D.ReturnFrame();
    Exit;
  B1981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Pool()+111;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1992); goto B1992 end else begin D.Step(1991); goto B1991 end;
  B1991:
    D.ReturnFrame();
    Exit;
  B1992:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,1)] := Byte(32);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 2003;
    D.Enter(3,D.Frame^);
    Exit;
  B2003:
    PC := 2004;
    D.Enter(4,D.Frame^);
    Exit;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,21);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2013;
    D.Invoke(D.Target(1),9);
    Exit;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2017;
    D.Invoke(D.Target(10),2);
    Exit;
  B2017:
    v1 := D.ExternalWord(D.Target(10),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2030); goto B2030 end else begin D.Step(2023); goto B2023 end;
  B2023:
    PC := 2025;
    D.Enter(19,D.Frame^);
    Exit;
  B2025:
    PC := 2028;
    D.Invoke(D.Target(10),3);
    Exit;
  B2028:
    begin D.Step(2017); goto B2017 end;
  B2030:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2031, B2038, B2040, B2041, B2045, B2051, B2059, B2065, B2076, B2093, B2098, B2104, B2115, B2119, B2135, B2141, B2153, B2171, B2185, B2187, B2192, B2198, B2203, B2205, B2216, B2220, B2274, B2277, B2279;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2031: goto B2031;
      2038: goto B2038;
      2040: goto B2040;
      2041: goto B2041;
      2045: goto B2045;
      2051: goto B2051;
      2059: goto B2059;
      2065: goto B2065;
      2076: goto B2076;
      2093: goto B2093;
      2098: goto B2098;
      2104: goto B2104;
      2115: goto B2115;
      2119: goto B2119;
      2135: goto B2135;
      2141: goto B2141;
      2153: goto B2153;
      2171: goto B2171;
      2185: goto B2185;
      2187: goto B2187;
      2192: goto B2192;
      2198: goto B2198;
      2203: goto B2203;
      2205: goto B2205;
      2216: goto B2216;
      2220: goto B2220;
      2274: goto B2274;
      2277: goto B2277;
      2279: goto B2279;
    else D.Trap('invalid continuation') end;
  B2031:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2038;
    D.Invoke(D.Target(1),1);
    Exit;
  B2038:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2041); goto B2041 end else begin D.Step(2040); goto B2040 end;
  B2040:
    D.ReturnFrame();
    Exit;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2045;
    D.Invoke(D.Target(10),2);
    Exit;
  B2045:
    v1 := D.ExternalWord(D.Target(10),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2279); goto B2279 end else begin D.Step(2051); goto B2051 end;
  B2051:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2059); goto B2059 end;
  B2059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2065); goto B2065 end;
  B2065:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2076); goto B2076 end;
  B2076:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.ExternalWord(D.Target(10),6);
    v6 := LongInt(Int64(2) * (v5));
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2093); goto B2093 end;
  B2093:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2059); goto B2059 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(2119); goto B2119 end else begin D.Step(2104); goto B2104 end;
  B2104:
    v1 := D.Pool()+114;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2115;
    D.Invoke(D.Target(5),1);
    Exit;
  B2115:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2119:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.ExternalWord(D.Target(10),6);
    v5 := LongInt(Int64(2) * (v4));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    begin D.Step(2274); goto B2274 end;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.ExternalWord(D.Target(11),7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2153); goto B2153 end;
  B2153:
    v1 := D.ExternalWord(D.Target(11),7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.ExternalWord(D.Target(10),6);
    v7 := LongInt(Int64(2) * (v6));
    v8 := Ord(v5 <> v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(2185); goto B2185 end end else begin D.Step(2171); goto B2171 end;
  B2171:
    v1 := D.ExternalWord(D.Target(11),8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.ExternalWord(D.Target(10),7);
    v7 := Ord(v5 <> v6);
    D.ResultWord(v7);
    begin D.Step(2185); goto B2185 end;
  B2185:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2187); goto B2187 end;
  B2187:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2135); goto B2135 end;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 16);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2203); goto B2203 end end else begin D.Step(2198); goto B2198 end;
  B2198:
    v1 := D.ExternalWord(D.Target(10),7);
    v2 := Ord(v1 > 15);
    D.ResultWord(v2);
    begin D.Step(2203); goto B2203 end;
  B2203:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2205); goto B2205 end;
  B2205:
    v1 := D.Pool()+120;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2216;
    D.Invoke(D.Target(5),1);
    Exit;
  B2216:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2220:
    v1 := D.ExternalWord(D.Target(11),7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.ExternalWord(D.Target(10),6);
    v6 := LongInt(Int64(2) * (v5));
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.ExternalWord(D.Target(11),7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.ExternalWord(D.Target(10),6);
    v12 := LongInt(Int64(2) * (v11));
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.ExternalWord(D.Target(11),8);
    v14 := D.Words[D.Check(D.Frame^+5)];
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := LongInt(Cardinal(v14) shl (2 and 31));
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v16)+0)] := v17;
    v18 := D.ExternalWord(D.Target(11),8);
    v19 := D.Words[D.Check(D.Frame^+5)];
    if (v19<0) or (v19>15) then D.Trap('range');
    v20 := LongInt(Cardinal(v19) shl (2 and 31));
    v21 := LongInt(Int64(v18) + (v20));
    v22 := D.ExternalWord(D.Target(10),7);
    D.Words[D.Check(Int64(v21)+1)] := v22;
    begin D.Step(2274); goto B2274 end;
  B2274:
    PC := 2277;
    D.Invoke(D.Target(10),3);
    Exit;
  B2277:
    begin D.Step(2045); goto B2045 end;
  B2279:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2280, B2312, B2317, B2323, B2324, B2329, B2332, B2341, B2342, B2343, B2344, B2345, B2346, B2355, B2364, B2365, B2368, B2375, B2381, B2385, B2391;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2280: goto B2280;
      2312: goto B2312;
      2317: goto B2317;
      2323: goto B2323;
      2324: goto B2324;
      2329: goto B2329;
      2332: goto B2332;
      2341: goto B2341;
      2342: goto B2342;
      2343: goto B2343;
      2344: goto B2344;
      2345: goto B2345;
      2346: goto B2346;
      2355: goto B2355;
      2364: goto B2364;
      2365: goto B2365;
      2368: goto B2368;
      2375: goto B2375;
      2381: goto B2381;
      2385: goto B2385;
      2391: goto B2391;
    else D.Trap('invalid continuation') end;
  B2280:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(5)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v10;
    D.Words[D.Global(13)] := 2147483520;
    v11 := D.Words[D.Global(8)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(31);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2312;
    D.Invoke(D.Target(8),3);
    Exit;
  B2312:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 2317;
    D.Invoke(D.Target(4),3);
    Exit;
  B2317:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2323;
    D.Invoke(D.Target(4),13);
    Exit;
  B2323:
    PC := 2324;
    D.Enter(10,D.Frame^);
    Exit;
  B2324:
    D.ResultWord(116);
    PC := 2329;
    D.Invoke(D.Target(9),4);
    Exit;
  B2329:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2341); goto B2341 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,27);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2341;
    D.Invoke(D.Target(1),9);
    Exit;
  B2341:
    PC := 2342;
    D.Enter(11,D.Frame^);
    Exit;
  B2342:
    PC := 2343;
    D.Enter(12,D.Frame^);
    Exit;
  B2343:
    PC := 2344;
    D.Enter(13,D.Frame^);
    Exit;
  B2344:
    PC := 2345;
    D.Enter(14,D.Frame^);
    Exit;
  B2345:
    PC := 2346;
    D.Enter(15,D.Frame^);
    Exit;
  B2346:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,25);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2355;
    D.Invoke(D.Target(1),9);
    Exit;
  B2355:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,26);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2364;
    D.Invoke(D.Target(1),9);
    Exit;
  B2364:
    PC := 2365;
    D.Enter(5,D.Frame^);
    Exit;
  B2365:
    PC := 2368;
    D.Invoke(D.Target(4),1);
    Exit;
  B2368:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 2375;
    D.Invoke(D.Target(4),6);
    Exit;
  B2375:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2381;
    D.Invoke(D.Target(4),13);
    Exit;
  B2381:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2385;
    D.Invoke(D.Target(4),2);
    Exit;
  B2385:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2391;
    D.Invoke(D.Target(4),13);
    Exit;
  B2391:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2392, B2406, B2423, B2429, B2447;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2392: goto B2392;
      2406: goto B2406;
      2423: goto B2423;
      2429: goto B2429;
      2447: goto B2447;
    else D.Trap('invalid continuation') end;
  B2392:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 127;
    begin D.Step(2406); goto B2406 end;
  B2406:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(15)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(15)] := v4;
    v5 := D.Words[D.Global(16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2406); goto B2406 end else begin D.Step(2423); goto B2423 end;
  B2423:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 255;
    begin D.Step(2429); goto B2429 end;
  B2429:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 64;
    v3 := D.Words[D.Global(14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(14)] := v4;
    v5 := D.Words[D.Global(16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2429); goto B2429 end else begin D.Step(2447); goto B2447 end;
  B2447:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+33)] := 5;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+34)] := 5;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+35)] := 4;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+36)] := 10;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+39)] := 6;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+4)] := 26;
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+52)] := 9;
    v8 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v8)+32)] := 6;
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v9)+37)] := 4;
    v10 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+38)] := 18;
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v11)+48)] := 6;
    v12 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v12)+49)] := 34;
    v13 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v13)+51)] := 25;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    112..112: Routine2;
    137..198: Routine3;
    199..303: Routine4;
    304..382: Routine5;
    383..470: Routine6;
    471..533: Routine7;
    534..596: Routine8;
    597..674: Routine9;
    675..813: Routine10;
    814..847: Routine11;
    848..924: Routine12;
    925..985: Routine13;
    986..1080: Routine14;
    1081..1093: Routine15;
    1094..1216: Routine16;
    1217..1261: Routine17;
    1262..1301: Routine18;
    1303..1442: Routine19;
    1443..1625: Routine20;
    1626..1736: Routine21;
    1737..1772: Routine22;
    1773..1793: Routine23;
    1794..1891: Routine24;
    1895..1972: Routine25;
    1973..2030: Routine26;
    2031..2279: Routine27;
    2280..2391: Routine1;
    2392..2447: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
