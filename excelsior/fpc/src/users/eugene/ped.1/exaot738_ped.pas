unit ExAot738_ped;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/ped.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init738(var Image: TCodeModule);
procedure Run738(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init738(var Image: TCodeModule);
  const DataBytes: array[0..455] of Byte = (
    112,101,100,0,37,115,32,0,37,99,92,110,0,0,0,0,118,32,32,32,32,32,32,32,32,45,32,101,100,105,116,32,
    98,111,97,114,100,92,110,99,32,32,32,32,32,32,32,32,45,32,99,97,110,115,101,108,92,110,114,32,60,110,97,109,
    101,62,32,45,32,114,101,97,100,32,109,111,100,101,108,92,110,119,32,60,110,97,109,101,62,32,45,32,119,114,105,116,
    101,32,109,111,100,101,108,92,110,101,32,32,32,32,32,32,32,32,45,32,119,114,105,116,101,32,109,111,100,101,108,32,
    38,32,101,120,105,116,92,110,110,32,32,32,32,32,32,32,32,45,32,114,101,109,111,118,101,32,109,111,100,101,108,32,
    102,114,111,109,32,109,101,109,111,114,121,92,110,116,32,32,32,32,32,32,32,32,45,32,116,111,111,108,115,32,109,101,
    110,117,92,110,104,32,32,32,32,32,32,32,32,45,32,104,101,108,112,92,110,0,0,0,37,115,92,110,0,0,0,0,
    112,101,100,62,0,0,0,0,92,110,0,0,67,97,110,115,101,108,63,0,87,114,105,116,101,32,116,111,32,102,105,108,
    101,32,37,115,0,0,0,0,63,0,0,0,78,111,32,109,111,100,101,108,32,102,111,114,32,119,114,105,116,101,46,92,
    110,0,0,0,82,101,109,111,118,101,32,109,111,100,101,108,63,0,0,0,73,108,108,101,103,97,108,32,99,111,109,109,
    97,110,100,46,92,110,0,0,210,0,0,0,90,1,0,0,47,1,0,0,90,1,0,0,90,1,0,0,86,1,0,0,
    90,1,0,0,90,1,0,0,90,1,0,0,90,1,0,0,90,1,0,0,65,1,0,0,90,1,0,0,90,1,0,0,
    90,1,0,0,222,0,0,0,90,1,0,0,81,1,0,0,90,1,0,0,204,0,0,0,234,0,0,0,99,0,0,0,
    12,0,0,0,87,0,0,0,6,0,0,0,4,0,0,0,5,0,0,0,18,0,0,0,3,0,0,0,4,0,0,0,
    2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'ped'; Path := Name+'.pas';
    Pool := 103; Procs := 3; Code := Procs;
    Multi := 4; Extra := 37;
    Globals := 20; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 852;
    Imports[1].Target := 622;
    Imports[2].Target := 620;
    Imports[3].Target := 737;
    Imports[4].Target := 736;
    Imports[5].Target := 851;
    Imports[6].Target := 850;
    Imports[7].Target := 845;
    Imports[8].Target := 847;
    Imports[9].Target := 848;
  end end;

procedure Run738(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B12, B32, B34, B37, B44, B50, B56, B60, B62, B74, B82, B86;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12: goto B12;
      32: goto B32;
      34: goto B34;
      37: goto B37;
      44: goto B44;
      50: goto B50;
      56: goto B56;
      60: goto B60;
      62: goto B62;
      74: goto B74;
      82: goto B82;
      86: goto B86;
    else D.Trap('invalid continuation') end;
  B12:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Pool()+1;
    v8 := D.Reserve(0);
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v9);
    D.ResultWord(v7);
    D.ResultWord(3);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 32;
    D.Invoke(D.Target(2),1);
    Exit;
  B32:
    D.Release(1);
    begin D.Step(34); goto B34 end;
  B34:
    PC := 37;
    D.Invoke(D.Target(2),11);
    Exit;
  B37:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(60); goto B60 end end else begin D.Step(44); goto B44 end;
  B44:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(60); goto B60 end end else begin D.Step(50); goto B50 end;
  B50:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 110);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(60); goto B60 end end else begin D.Step(56); goto B56 end;
  B56:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 78);
    D.ResultWord(v2);
    begin D.Step(60); goto B60 end;
  B60:
    v1 := D.Argument();
    if v1=0 then begin D.Step(34); goto B34 end else begin D.Step(62); goto B62 end;
  B62:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 74;
    D.Invoke(D.Target(2),1);
    Exit;
  B74:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(86); goto B86 end end else begin D.Step(82); goto B82 end;
  B82:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 89);
    D.ResultWord(v2);
    begin D.Step(86); goto B86 end;
  B86:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B87, B98;
  var v1, v2: LongInt;
  begin
    case PC of
      87: goto B87;
      98: goto B98;
    else D.Trap('invalid continuation') end;
  B87:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(197);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 98;
    D.Invoke(D.Target(2),1);
    Exit;
  B98:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B99, B110, B118, B122, B124, B127, B141, B145, B148, B155, B156, B166, B176, B184, B189, B201, B204, B208, B210, B215, B217, B220, B222, B230, B234, B239, B247, B256, B271, B278, B280, B288, B290, B301, B303, B308, B316, B319, B321, B326, B331, B333, B337, B340, B342, B343, B345, B346, B357;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      99: goto B99;
      110: goto B110;
      118: goto B118;
      122: goto B122;
      124: goto B124;
      127: goto B127;
      141: goto B141;
      145: goto B145;
      148: goto B148;
      155: goto B155;
      156: goto B156;
      166: goto B166;
      176: goto B176;
      184: goto B184;
      189: goto B189;
      201: goto B201;
      204: goto B204;
      208: goto B208;
      210: goto B210;
      215: goto B215;
      217: goto B217;
      220: goto B220;
      222: goto B222;
      230: goto B230;
      234: goto B234;
      239: goto B239;
      247: goto B247;
      256: goto B256;
      271: goto B271;
      278: goto B278;
      280: goto B280;
      288: goto B288;
      290: goto B290;
      301: goto B301;
      303: goto B303;
      308: goto B308;
      316: goto B316;
      319: goto B319;
      321: goto B321;
      326: goto B326;
      331: goto B331;
      333: goto B333;
      337: goto B337;
      340: goto B340;
      342: goto B342;
      343: goto B343;
      345: goto B345;
      346: goto B346;
      357: goto B357;
    else D.Trap('invalid continuation') end;
  B99:
    v1 := D.Pool()+82;
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(4)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 110;
    D.Invoke(D.Target(3),1);
    Exit;
  B110:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 0);
    D.Words[D.Global(7)] := v3;
    D.Words[D.Global(4)] := 2147483520;
    begin D.Step(118); goto B118 end;
  B118:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 122;
    D.Invoke(D.Target(4),1);
    Exit;
  B122:
    v1 := D.Argument();
    if v1=0 then begin D.Step(145); goto B145 end else begin D.Step(124); goto B124 end;
  B124:
    PC := 127;
    D.Invoke(D.Target(6),3);
    Exit;
  B127:
    v1 := D.Pool()+54;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 141;
    D.Invoke(D.Target(2),1);
    Exit;
  B141:
    D.Release(1);
    begin D.Step(118); goto B118 end;
  B145:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(156); goto B156 end else begin D.Step(148); goto B148 end;
  B148:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 155;
    D.Invoke(D.Target(8),7);
    Exit;
  B155:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Pool()+56;
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(70);
    PC := 166;
    D.Invoke(D.Target(1),1);
    Exit;
  B166:
    v1 := D.Pool()+58;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 176;
    D.Invoke(D.Target(2),1);
    Exit;
  B176:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 184;
    D.Invoke(D.Target(10),10);
    Exit;
  B184:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(145); goto B145 end else begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) - (99));
    v4 := Ord((v3>=0) and (v3<=20));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(345); goto B345 end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Global(8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B204:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 208;
    D.Invoke(D.Target(7),1);
    Exit;
  B208:
    begin D.Step(145); goto B145 end;
  B210:
    v1 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 215;
    D.Enter(1,D.Frame^);
    Exit;
  B215:
    v1 := D.Argument();
    if v1=0 then begin D.Step(145); goto B145 end else begin D.Step(217); goto B217 end;
  B217:
    D.Finished^ := True;
    Exit;
  B220:
    begin D.Step(145); goto B145 end;
  B222:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 230;
    D.Invoke(D.Target(10),10);
    Exit;
  B230:
    D.Words[D.Global(7)] := 1;
    begin D.Step(145); goto B145 end;
  B234:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(290); goto B290 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 247;
    D.Invoke(D.Target(10),10);
    Exit;
  B247:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 256;
    D.Invoke(D.Target(10),3);
    Exit;
  B256:
    v1 := D.Pool()+61;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (6));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 271;
    D.Invoke(D.Target(2),1);
    Exit;
  B271:
    D.Release(1);
    v1 := D.Pool()+66;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 278;
    D.Enter(1,D.Frame^);
    Exit;
  B278:
    v1 := D.Argument();
    if v1=0 then begin D.Step(145); goto B145 end else begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    PC := 288;
    D.Invoke(D.Target(8),9);
    Exit;
  B288:
    begin D.Step(145); goto B145 end;
  B290:
    v1 := D.Pool()+67;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 301;
    D.Invoke(D.Target(2),1);
    Exit;
  B301:
    begin D.Step(145); goto B145 end;
  B303:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(316); goto B316 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    PC := 316;
    D.Invoke(D.Target(8),9);
    Exit;
  B316:
    D.Finished^ := True;
    Exit;
  B319:
    begin D.Step(145); goto B145 end;
  B321:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(145); goto B145 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Pool()+73;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 331;
    D.Enter(1,D.Frame^);
    Exit;
  B331:
    v1 := D.Argument();
    if v1=0 then begin D.Step(145); goto B145 end else begin D.Step(333); goto B333 end;
  B333:
    D.Words[D.Global(4)] := 2147483520;
    begin D.Step(145); goto B145 end;
  B337:
    PC := 340;
    D.Invoke(D.Target(9),1);
    Exit;
  B340:
    begin D.Step(145); goto B145 end;
  B342:
    PC := 343;
    D.Enter(2,D.Frame^);
    Exit;
  B343:
    begin D.Step(145); goto B145 end;
  B345:
    v1 := D.Argument();
    begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Pool()+77;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 357;
    D.Invoke(D.Target(2),1);
    Exit;
  B357:
    begin D.Step(145); goto B145 end;
  end;
begin
  case PC of
    12..86: Routine1;
    87..98: Routine2;
    99..357: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
