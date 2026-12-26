unit ExAot731_ped;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/ped.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init731(var Image: TCodeModule);
procedure Run731(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init731(var Image: TCodeModule);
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
    97,110,100,46,92,110,0,0,223,0,0,0,106,1,0,0,64,1,0,0,106,1,0,0,106,1,0,0,102,1,0,0,
    106,1,0,0,106,1,0,0,106,1,0,0,106,1,0,0,106,1,0,0,78,1,0,0,106,1,0,0,106,1,0,0,
    106,1,0,0,235,0,0,0,106,1,0,0,97,1,0,0,106,1,0,0,217,0,0,0,248,0,0,0,99,0,0,0,
    12,0,0,0,87,0,0,0,6,0,0,0,18,0,0,0,5,0,0,0,18,0,0,0,3,0,0,0,21,0,0,0,
    2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'ped'; Path := Name+'.pas';
    Pool := 103; Procs := 3; Code := Procs;
    Multi := 4; Extra := 68;
    Globals := 22; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 852;
    Imports[1].Target := 568;
    Imports[2].Target := 730;
    Imports[3].Target := 729;
    Imports[4].Target := 851;
    Imports[5].Target := 850;
    Imports[6].Target := 558;
    Imports[7].Target := 55;
    Imports[8].Target := 556;
    Imports[9].Target := 845;
    Imports[10].Target := 847;
    Imports[11].Target := 848;
  end end;

procedure Run731(var PC: Integer; const D: TDirectContext);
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
  label B99, B111, B119, B123, B125, B128, B142, B146, B149, B156, B161, B167, B168, B178, B188, B197, B202, B214, B217, B221, B223, B228, B230, B233, B235, B244, B248, B253, B262, B267, B277, B292, B299, B301, B305, B307, B318, B320, B325, B329, B332, B334, B339, B344, B346, B351, B353, B356, B358, B359, B361, B362, B373;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      99: goto B99;
      111: goto B111;
      119: goto B119;
      123: goto B123;
      125: goto B125;
      128: goto B128;
      142: goto B142;
      146: goto B146;
      149: goto B149;
      156: goto B156;
      161: goto B161;
      167: goto B167;
      168: goto B168;
      178: goto B178;
      188: goto B188;
      197: goto B197;
      202: goto B202;
      214: goto B214;
      217: goto B217;
      221: goto B221;
      223: goto B223;
      228: goto B228;
      230: goto B230;
      233: goto B233;
      235: goto B235;
      244: goto B244;
      248: goto B248;
      253: goto B253;
      262: goto B262;
      267: goto B267;
      277: goto B277;
      292: goto B292;
      299: goto B299;
      301: goto B301;
      305: goto B305;
      307: goto B307;
      318: goto B318;
      320: goto B320;
      325: goto B325;
      329: goto B329;
      332: goto B332;
      334: goto B334;
      339: goto B339;
      344: goto B344;
      346: goto B346;
      351: goto B351;
      353: goto B353;
      356: goto B356;
      358: goto B358;
      359: goto B359;
      361: goto B361;
      362: goto B362;
      373: goto B373;
    else D.Trap('invalid continuation') end;
  B99:
    v1 := D.Pool()+82;
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(4)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(80);
    PC := 111;
    D.Invoke(D.Target(3),1);
    Exit;
  B111:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 0);
    D.Words[D.Global(7)] := v3;
    D.Words[D.Global(4)] := 2147483520;
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 123;
    D.Invoke(D.Target(7),1);
    Exit;
  B123:
    v1 := D.Argument();
    if v1=0 then begin D.Step(146); goto B146 end else begin D.Step(125); goto B125 end;
  B125:
    PC := 128;
    D.Invoke(D.Target(9),3);
    Exit;
  B128:
    v1 := D.Pool()+54;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(7),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 142;
    D.Invoke(D.Target(2),1);
    Exit;
  B142:
    D.Release(1);
    begin D.Step(119); goto B119 end;
  B146:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(168); goto B168 end else begin D.Step(149); goto B149 end;
  B149:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(161); goto B161 end else begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 161;
    D.Invoke(D.Target(4),17);
    Exit;
  B161:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 167;
    D.Invoke(D.Target(6),1);
    Exit;
  B167:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Pool()+56;
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(70);
    PC := 178;
    D.Invoke(D.Target(1),1);
    Exit;
  B178:
    v1 := D.Pool()+58;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 188;
    D.Invoke(D.Target(2),1);
    Exit;
  B188:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(70);
    PC := 197;
    D.Invoke(D.Target(12),10);
    Exit;
  B197:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(146); goto B146 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) - (99));
    v4 := Ord((v3>=0) and (v3<=20));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(361); goto B361 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Global(8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B217:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 221;
    D.Invoke(D.Target(10),1);
    Exit;
  B221:
    begin D.Step(146); goto B146 end;
  B223:
    v1 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 228;
    D.Enter(1,D.Frame^);
    Exit;
  B228:
    v1 := D.Argument();
    if v1=0 then begin D.Step(146); goto B146 end else begin D.Step(230); goto B230 end;
  B230:
    D.Finished^ := True;
    Exit;
  B233:
    begin D.Step(146); goto B146 end;
  B235:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(80);
    PC := 244;
    D.Invoke(D.Target(12),10);
    Exit;
  B244:
    D.Words[D.Global(7)] := 1;
    begin D.Step(146); goto B146 end;
  B248:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(307); goto B307 end else begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(70);
    PC := 262;
    D.Invoke(D.Target(12),10);
    Exit;
  B262:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(277); goto B277 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(70);
    PC := 277;
    D.Invoke(D.Target(12),3);
    Exit;
  B277:
    v1 := D.Pool()+61;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 292;
    D.Invoke(D.Target(2),1);
    Exit;
  B292:
    D.Release(1);
    v1 := D.Pool()+66;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 299;
    D.Enter(1,D.Frame^);
    Exit;
  B299:
    v1 := D.Argument();
    if v1=0 then begin D.Step(146); goto B146 end else begin D.Step(301); goto B301 end;
  B301:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 305;
    D.Invoke(D.Target(6),4);
    Exit;
  B305:
    begin D.Step(146); goto B146 end;
  B307:
    v1 := D.Pool()+67;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 318;
    D.Invoke(D.Target(2),1);
    Exit;
  B318:
    begin D.Step(146); goto B146 end;
  B320:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(329); goto B329 end else begin D.Step(325); goto B325 end;
  B325:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 329;
    D.Invoke(D.Target(6),4);
    Exit;
  B329:
    D.Finished^ := True;
    Exit;
  B332:
    begin D.Step(146); goto B146 end;
  B334:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(146); goto B146 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Pool()+73;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 344;
    D.Enter(1,D.Frame^);
    Exit;
  B344:
    v1 := D.Argument();
    if v1=0 then begin D.Step(146); goto B146 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 351;
    D.Invoke(D.Target(4),17);
    Exit;
  B351:
    begin D.Step(146); goto B146 end;
  B353:
    PC := 356;
    D.Invoke(D.Target(11),1);
    Exit;
  B356:
    begin D.Step(146); goto B146 end;
  B358:
    PC := 359;
    D.Enter(2,D.Frame^);
    Exit;
  B359:
    begin D.Step(146); goto B146 end;
  B361:
    v1 := D.Argument();
    begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Pool()+77;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 373;
    D.Invoke(D.Target(2),1);
    Exit;
  B373:
    begin D.Step(146); goto B146 end;
  end;
begin
  case PC of
    12..86: Routine1;
    87..98: Routine2;
    99..373: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
