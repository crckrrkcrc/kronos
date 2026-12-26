unit ExAot584_inEmul;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inEmul.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init584(var Image: TCodeModule);
procedure Run584(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init584(var Image: TCodeModule);
  const DataBytes: array[0..95] of Byte = (
    105,110,69,109,117,108,0,0,108,105,98,46,97,115,0,0,69,84,67,0,114,0,0,0,82,84,83,32,112,114,111,99,
    101,100,117,114,101,32,34,37,115,34,32,110,111,116,32,102,111,117,110,100,0,0,0,0,2,3,0,0,209,2,0,0,
    246,2,0,0,40,0,0,0,61,0,0,0,73,1,0,0,129,0,0,0,142,0,0,0,237,0,0,0,89,2,0,0);

  begin with Image do begin
    Name := 'inEmul'; Path := Name+'.pas';
    Pool := 14; Procs := 10; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 16; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 7;
    Imports[2].Target := 580;
    Imports[3].Target := 587;
    Imports[4].Target := 862;
    Imports[5].Target := 591;
    Imports[6].Target := 227;
    Imports[7].Target := 232;
    Imports[8].Target := 234;
    Imports[9].Target := 231;
    Imports[10].Target := 226;
  end end;

procedure Run584(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B40, B53, B60;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      40: goto B40;
      53: goto B53;
      60: goto B60;
    else D.Trap('invalid continuation') end;
  B40:
    D.SaveValues();
    D.Store(0);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(5),10);
    D.Store(v5);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 53;
    D.IndirectCall();
    Exit;
  B53:
    D.Release(1);
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B60:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B61, B66, B107;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      61: goto B61;
      66: goto B66;
      107: goto B107;
    else D.Trap('invalid continuation') end;
  B61:
    D.Reserve(3);
    PC := 66;
    D.Invoke(D.Target(6),2);
    Exit;
  B66:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),11);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(6),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := 0;
    v8 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.ExternalAddress(D.Target(8),3);
    v14 := D.ExternalAddress(D.Target(8),4);
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(4);
    PC := 107;
    D.Invoke(D.Target(1),10);
    Exit;
  B107:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(8),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := 1;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B129, B134, B135, B141;
  var v1: LongInt;
  begin
    case PC of
      129: goto B129;
      134: goto B134;
      135: goto B135;
      141: goto B141;
    else D.Trap('invalid continuation') end;
  B129:
    v1 := D.ExternalWord(D.Target(11),8);
    if v1=0 then begin D.Step(135); goto B135 end else begin D.Step(134); goto B134 end;
  B134:
    D.ReturnFrame();
    Exit;
  B135:
    v1 := D.ExternalWord(D.Target(11),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B141:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B142, B144, B154, B162, B189, B193, B201, B204, B212, B215, B229, B230, B236;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      142: goto B142;
      144: goto B144;
      154: goto B154;
      162: goto B162;
      189: goto B189;
      193: goto B193;
      201: goto B201;
      204: goto B204;
      212: goto B212;
      215: goto B215;
      229: goto B229;
      230: goto B230;
      236: goto B236;
    else D.Trap('invalid continuation') end;
  B142:
    D.Reserve(1);
    begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(236); goto B236 end else begin D.Step(154); goto B154 end;
  B154:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 >= 4096);
    if v3=0 then begin D.Step(215); goto B215 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],4096);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    Dec(D.Words[D.Check(v4)],4096);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := Ord(v9 > 4096);
    if v10=0 then begin D.Step(193); goto B193 end else begin D.Step(189); goto B189 end;
  B189:
    D.Words[D.Check(D.Frame^+4)] := 4096;
    begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 201;
    D.Invoke(D.Target(11),16);
    Exit;
  B201:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 204;
    D.Enter(6,v1);
    Exit;
  B204:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 212;
    D.Invoke(D.Target(11),30);
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 215;
    D.Enter(6,v1);
    Exit;
  B215:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>4095) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := Ord(v5 = 63);
    if v6=0 then begin D.Step(230); goto B230 end else begin D.Step(229); goto B229 end;
  B229:
    D.ReturnFrame();
    Exit;
  B230:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(144); goto B144 end;
  B236:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B237, B249, B252, B260, B287, B291, B299, B302, B310, B313;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      237: goto B237;
      249: goto B249;
      252: goto B252;
      260: goto B260;
      287: goto B287;
      291: goto B291;
      299: goto B299;
      302: goto B302;
      310: goto B310;
      313: goto B313;
    else D.Trap('invalid continuation') end;
  B237:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := Ord(v5 >= v7);
    if v8=0 then begin D.Step(252); goto B252 end else begin D.Step(249); goto B249 end;
  B249:
    D.ResultWord(30);
    D.ReturnFrame();
    Exit;
  B252:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 >= 4096);
    if v3=0 then begin D.Step(313); goto B313 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],4096);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    Dec(D.Words[D.Check(v4)],4096);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := Ord(v9 > 4096);
    if v10=0 then begin D.Step(291); goto B291 end else begin D.Step(287); goto B287 end;
  B287:
    D.Words[D.Check(D.Frame^+4)] := 4096;
    begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 299;
    D.Invoke(D.Target(11),16);
    Exit;
  B299:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 302;
    D.Enter(6,v1);
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 310;
    D.Invoke(D.Target(11),30);
    Exit;
  B310:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 313;
    D.Enter(6,v1);
    Exit;
  B313:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>4095) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v7)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B329, B365, B366, B382, B385, B390, B391, B395, B405, B406, B413, B418, B419, B430, B434, B437, B442, B445, B453, B467, B471, B474, B479, B494, B499, B520, B526, B527, B535, B536, B541, B542, B549, B554, B557, B586, B589, B598;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      329: goto B329;
      365: goto B365;
      366: goto B366;
      382: goto B382;
      385: goto B385;
      390: goto B390;
      391: goto B391;
      395: goto B395;
      405: goto B405;
      406: goto B406;
      413: goto B413;
      418: goto B418;
      419: goto B419;
      430: goto B430;
      434: goto B434;
      437: goto B437;
      442: goto B442;
      445: goto B445;
      453: goto B453;
      467: goto B467;
      471: goto B471;
      474: goto B474;
      479: goto B479;
      494: goto B494;
      499: goto B499;
      520: goto B520;
      526: goto B526;
      527: goto B527;
      535: goto B535;
      536: goto B536;
      541: goto B541;
      542: goto B542;
      549: goto B549;
      554: goto B554;
      557: goto B557;
      586: goto B586;
      589: goto B589;
      598: goto B598;
    else D.Trap('invalid continuation') end;
  B329:
    D.Reserve(15);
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
    v7 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+17)] := v9;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    v10 := D.Check(D.Frame^+18);
    v11 := D.Pool()+4;
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(3);
    PC := 365;
    D.Invoke(D.Target(11),62);
    Exit;
  B365:
    PC := 366;
    D.Enter(6,D.Frame^);
    Exit;
  B366:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Pool()+2;
    v4 := D.Pool()+5;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 382;
    D.Invoke(D.Target(11),63);
    Exit;
  B382:
    D.Release(1);
    PC := 385;
    D.Enter(6,D.Frame^);
    Exit;
  B385:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    PC := 390;
    D.Invoke(D.Target(11),61);
    Exit;
  B390:
    PC := 391;
    D.Enter(6,D.Frame^);
    Exit;
  B391:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 395;
    D.Invoke(D.Target(11),18);
    Exit;
  B395:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 4096;
    v2 := -(4096);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(405); goto B405 end;
  B405:
    PC := 406;
    D.Enter(7,D.Frame^);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(434); goto B434 end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 418;
    D.Invoke(D.Target(11),3);
    Exit;
  B418:
    PC := 419;
    D.Enter(6,D.Frame^);
    Exit;
  B419:
    v1 := D.Pool()+6;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 430;
    D.Enter(3,D.Frame^);
    Exit;
  B430:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B434:
    D.Words[D.Check(D.Frame^+13)] := 0;
    PC := 437;
    D.Enter(8,D.Frame^);
    Exit;
  B437:
    v1 := D.Argument();
    v2 := Ord(v1 <> 63);
    if v2=0 then begin D.Step(445); goto B445 end else begin D.Step(442); goto B442 end;
  B442:
    D.Trap('TRAP 72');
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 453;
    D.Enter(8,D.Frame^);
    Exit;
  B453:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := Ord(v7 = 30);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(471); goto B471 end end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 31);
    D.ResultWord(v2);
    begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(479); goto B479 end else begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(445); goto B445 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(405); goto B405 end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    PC := 499;
    D.Enter(7,D.Frame^);
    Exit;
  B499:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+12);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 520;
    D.Invoke(D.Target(1),10);
    Exit;
  B520:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 526;
    D.Invoke(D.Target(11),16);
    Exit;
  B526:
    PC := 527;
    D.Enter(6,D.Frame^);
    Exit;
  B527:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 535;
    D.Invoke(D.Target(11),30);
    Exit;
  B535:
    PC := 536;
    D.Enter(6,D.Frame^);
    Exit;
  B536:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 541;
    D.Invoke(D.Target(11),3);
    Exit;
  B541:
    PC := 542;
    D.Enter(6,D.Frame^);
    Exit;
  B542:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    PC := 549;
    D.Enter(4,D.Frame^);
    Exit;
  B549:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    PC := 554;
    D.Invoke(D.Target(8),1);
    Exit;
  B554:
    PC := 557;
    D.Invoke(D.Target(8),3);
    Exit;
  B557:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := D.ExternalWord(D.Target(6),11);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.ExternalWord(D.Target(6),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.ExternalWord(D.Target(8),4);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+(v7))] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 586;
    D.Invoke(D.Target(9),1);
    Exit;
  B586:
    PC := 589;
    D.Invoke(D.Target(8),2);
    Exit;
  B589:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 598;
    D.Invoke(D.Target(1),10);
    Exit;
  B598:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B601, B614, B627, B635, B644, B647, B662, B671, B676, B682, B689, B707;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      601: goto B601;
      614: goto B614;
      627: goto B627;
      635: goto B635;
      644: goto B644;
      647: goto B647;
      662: goto B662;
      671: goto B671;
      676: goto B676;
      682: goto B682;
      689: goto B689;
      707: goto B707;
    else D.Trap('invalid continuation') end;
  B601:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(644); goto B644 end else begin D.Step(614); goto B614 end;
  B614:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*9);
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(635); goto B635 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*9);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B635:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(614); goto B614 end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 647;
    D.Enter(5,D.Frame^);
    Exit;
  B647:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Global(2);
    v3 := D.Global(3);
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(36);
    PC := 662;
    D.Invoke(D.Target(1),10);
    Exit;
  B662:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(707); goto B707 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 31);
    if v2=0 then begin D.Step(707); goto B707 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(707); goto B707 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(671); goto B671 end;
  B707:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B721, B732, B746, B751, B757;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      721: goto B721;
      732: goto B732;
      746: goto B746;
      751: goto B751;
      757: goto B757;
    else D.Trap('invalid continuation') end;
  B721:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    PC := 732;
    D.Invoke(D.Target(8),1);
    Exit;
  B732:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    PC := 746;
    D.Invoke(D.Target(8),2);
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 751;
    D.Enter(9,D.Frame^);
    Exit;
  B751:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    PC := 757;
    D.Invoke(D.Target(8),3);
    Exit;
  B757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B758;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      758: goto B758;
    else D.Trap('invalid continuation') end;
  B758:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B770;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      770: goto B770;
    else D.Trap('invalid continuation') end;
  B770:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    v2 := D.Global(2);
    v3 := D.Global(3);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..60: Routine3;
    61..107: Routine4;
    129..141: Routine6;
    142..236: Routine7;
    237..313: Routine8;
    329..598: Routine5;
    601..707: Routine9;
    721..757: Routine1;
    758..758: Routine2;
    770..770: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
