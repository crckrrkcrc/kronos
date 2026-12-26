unit ExAot12_login;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/login.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init12(var Image: TCodeModule);
procedure Run12(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init12(var Image: TCodeModule);
  const DataBytes: array[0..239] of Byte = (
    108,111,103,105,110,0,0,0,37,99,0,0,92,110,0,0,92,110,0,0,115,104,101,108,108,0,0,0,92,110,117,115,
    101,114,110,97,109,101,58,32,0,0,0,0,0,0,0,0,0,0,0,0,92,110,112,97,115,115,119,111,114,100,58,32,
    0,0,0,0,37,115,40,37,115,41,58,32,37,37,115,32,37,115,92,110,0,0,0,0,99,108,111,115,101,0,0,0,
    105,108,108,101,103,97,108,32,115,104,101,108,108,32,115,121,110,116,97,120,58,32,37,115,92,110,0,0,0,0,0,0,
    99,114,101,97,116,101,0,0,115,101,116,32,117,115,101,114,0,0,0,0,115,101,116,32,105,112,114,0,114,117,110,0,
    103,101,116,32,115,105,103,110,97,108,0,0,103,101,116,32,115,105,103,110,97,108,0,0,37,115,92,110,0,0,0,0,
    99,108,111,115,101,0,0,0,197,3,0,0,32,0,0,0,166,0,0,0,183,0,0,0,227,0,0,0,9,2,0,0,
    203,1,0,0,239,1,0,0,2,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'login'; Path := Name+'.pas';
    Pool := 50; Procs := 8; Code := Procs;
    Multi := 1; Extra := 32;
    Globals := 16; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 32;
    Imports[1].Target := 45;
    Imports[2].Target := 6;
    Imports[3].Target := 7;
    Imports[4].Target := 39;
    Imports[5].Target := 59;
    Imports[6].Target := 42;
    Imports[7].Target := 43;
    Imports[8].Target := 48;
    Imports[9].Target := 34;
    Imports[10].Target := 35;
  end end;

procedure Run12(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B32, B37, B40, B46, B52, B55, B57, B59, B61, B66, B72, B75, B77, B79, B81, B87, B93, B105, B117, B121, B124, B129, B134, B138, B142, B145, B150, B153, B155;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      32: goto B32;
      37: goto B37;
      40: goto B40;
      46: goto B46;
      52: goto B52;
      55: goto B55;
      57: goto B57;
      59: goto B59;
      61: goto B61;
      66: goto B66;
      72: goto B72;
      75: goto B75;
      77: goto B77;
      79: goto B79;
      81: goto B81;
      87: goto B87;
      93: goto B93;
      105: goto B105;
      117: goto B117;
      121: goto B121;
      124: goto B124;
      129: goto B129;
      134: goto B134;
      138: goto B138;
      142: goto B142;
      145: goto B145;
      150: goto B150;
      153: goto B153;
      155: goto B155;
    else D.Trap('invalid continuation') end;
  B32:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(37); goto B37 end;
  B37:
    PC := 40;
    D.Invoke(D.Target(9),19);
    Exit;
  B40:
    D.ResultWord(4000);
    PC := 46;
    D.Invoke(D.Target(9),6);
    Exit;
  B46:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(61); goto B61 end else begin D.Step(52); goto B52 end;
  B52:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(57); goto B57 end end else begin D.Step(55); goto B55 end;
  B55:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(57); goto B57 end;
  B57:
    v1 := D.Argument();
    if v1=0 then begin D.Step(145); goto B145 end else begin D.Step(59); goto B59 end;
  B59:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B61:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 66;
    D.Invoke(D.Target(9),1);
    Exit;
  B66:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(81); goto B81 end else begin D.Step(72); goto B72 end;
  B72:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(77); goto B77 end end else begin D.Step(75); goto B75 end;
  B75:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Argument();
    if v1=0 then begin D.Step(145); goto B145 end else begin D.Step(79); goto B79 end;
  B79:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B81:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(121); goto B121 end else begin D.Step(87); goto B87 end;
  B87:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 127);
    if v2=0 then begin D.Step(121); goto B121 end else begin D.Step(93); goto B93 end;
  B93:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=0 then begin D.Step(145); goto B145 end else begin D.Step(105); goto B105 end;
  B105:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 117;
    D.Invoke(D.Target(8),5);
    Exit;
  B117:
    D.Release(1);
    begin D.Step(145); goto B145 end;
  B121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(145); goto B145 end else begin D.Step(124); goto B124 end;
  B124:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(145); goto B145 end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(145); goto B145 end else begin D.Step(134); goto B134 end;
  B134:
    D.ResultWord(1);
    PC := 138;
    D.Invoke(D.Target(8),20);
    Exit;
  B138:
    D.ResultWord(1);
    PC := 142;
    D.Invoke(D.Target(8),25);
    Exit;
  B142:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(153); goto B153 end end else begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Argument();
    if v1=0 then begin D.Step(37); goto B37 end else begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B166, B177, B182;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      166: goto B166;
      177: goto B177;
      182: goto B182;
    else D.Trap('invalid continuation') end;
  B166:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 177;
    D.Invoke(D.Target(8),5);
    Exit;
  B177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 182;
    D.Invoke(D.Target(4),7);
    Exit;
  B182:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B183, B189, B203, B213, B222, B226;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      183: goto B183;
      189: goto B189;
      203: goto B203;
      213: goto B213;
      222: goto B222;
      226: goto B226;
    else D.Trap('invalid continuation') end;
  B183:
    D.Reserve(2);
    D.ResultWord(0);
    PC := 189;
    D.Invoke(D.Target(8),27);
    Exit;
  B189:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(222); goto B222 end else begin D.Step(203); goto B203 end;
  B203:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 213;
    D.Invoke(D.Target(8),5);
    Exit;
  B213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(203); goto B203 end else begin D.Step(222); goto B222 end;
  B222:
    D.ResultWord(1);
    PC := 226;
    D.Invoke(D.Target(8),27);
    Exit;
  B226:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B227, B257, B260, B270, B278, B280, B281, B286, B291, B295, B296, B306, B310, B311, B317, B333, B337, B341, B345, B349, B355, B358, B362, B372, B382, B385, B387, B397, B403, B405, B406, B411, B415, B425, B433, B443, B446, B454, B458;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      227: goto B227;
      257: goto B257;
      260: goto B260;
      270: goto B270;
      278: goto B278;
      280: goto B280;
      281: goto B281;
      286: goto B286;
      291: goto B291;
      295: goto B295;
      296: goto B296;
      306: goto B306;
      310: goto B310;
      311: goto B311;
      317: goto B317;
      333: goto B333;
      337: goto B337;
      341: goto B341;
      345: goto B345;
      349: goto B349;
      355: goto B355;
      358: goto B358;
      362: goto B362;
      372: goto B372;
      382: goto B382;
      385: goto B385;
      387: goto B387;
      397: goto B397;
      403: goto B403;
      405: goto B405;
      406: goto B406;
      411: goto B411;
      415: goto B415;
      425: goto B425;
      433: goto B433;
      443: goto B443;
      446: goto B446;
      454: goto B454;
      458: goto B458;
    else D.Trap('invalid continuation') end;
  B227:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Pool()+5;
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (5<0) or (5>v10) then D.Trap('range');
    v11 := LongInt(Int64(5) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v9,v12);
    PC := 257;
    D.Invoke(D.Target(8),39);
    Exit;
  B257:
    PC := 260;
    D.Invoke(D.Target(9),19);
    Exit;
  B260:
    v1 := D.Pool()+7;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 270;
    D.Invoke(D.Target(8),5);
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 278;
    D.Enter(1,D.Frame^);
    Exit;
  B278:
    v1 := D.Argument();
    if v1=0 then begin D.Step(286); goto B286 end else begin D.Step(280); goto B280 end;
  B280:
    PC := 281;
    D.Enter(3,D.Frame^);
    Exit;
  B281:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B286:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(296); goto B296 end else begin D.Step(291); goto B291 end;
  B291:
    D.ResultWord(4000);
    PC := 295;
    D.Enter(2,D.Frame^);
    Exit;
  B295:
    D.ReturnFrame();
    Exit;
  B296:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Pool()+11;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(311); goto B311 end else begin D.Step(306); goto B306 end;
  B306:
    D.ResultWord(500);
    PC := 310;
    D.Enter(2,D.Frame^);
    Exit;
  B310:
    D.ReturnFrame();
    Exit;
  B311:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(333); goto B333 end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+5;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (5<0) or (5>v4) then D.Trap('range');
    v5 := LongInt(Int64(5) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v3,v6);
    D.ReturnFrame();
    Exit;
  B333:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 337;
    D.Invoke(D.Target(3),5);
    Exit;
  B337:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(358); goto B358 end else begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 345;
    D.Invoke(D.Target(3),1);
    Exit;
  B345:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(358); goto B358 end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 355;
    D.Invoke(D.Target(3),6);
    Exit;
  B355:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    begin D.Step(358); goto B358 end;
  B358:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(385); goto B385 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Pool()+12;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(385); goto B385 end else begin D.Step(372); goto B372 end;
  B372:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 382;
    D.Invoke(D.Target(3),7);
    Exit;
  B382:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B385:
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 397;
    D.Invoke(D.Target(8),5);
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 403;
    D.Enter(1,D.Frame^);
    Exit;
  B403:
    v1 := D.Argument();
    if v1=0 then begin D.Step(411); goto B411 end else begin D.Step(405); goto B405 end;
  B405:
    PC := 406;
    D.Enter(3,D.Frame^);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B411:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(446); goto B446 end else begin D.Step(415); goto B415 end;
  B415:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 255);
    if v4=0 then begin D.Step(446); goto B446 end else begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (5));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(446); goto B446 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 443;
    D.Invoke(D.Target(3),7);
    Exit;
  B443:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(387); goto B387 end else begin D.Step(454); goto B454 end;
  B454:
    D.ResultWord(4000);
    PC := 458;
    D.Enter(2,D.Frame^);
    Exit;
  B458:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B459, B492;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      459: goto B459;
      492: goto B492;
    else D.Trap('invalid continuation') end;
  B459:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(5),3);
    v4 := D.Pool()+17;
    v5 := D.Reserve(3);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v6)+1)] := v9;
    v10 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v6)+2)] := v10;
    D.RestoreValues(v6);
    D.ResultWord(2);
    PC := 492;
    D.Invoke(D.Target(8),7);
    Exit;
  B492:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B495, B501, B507, B513, B520;
  var v1, v2: LongInt;
  begin
    case PC of
      495: goto B495;
      501: goto B501;
      507: goto B507;
      513: goto B513;
      520: goto B520;
    else D.Trap('invalid continuation') end;
  B495:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 501;
    D.Invoke(D.Target(5),8);
    Exit;
  B501:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 507;
    D.Invoke(D.Target(5),6);
    Exit;
  B507:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(520); goto B520 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Pool()+22;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 520;
    D.Enter(6,v2);
    Exit;
  B520:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B521, B544, B555, B560, B570, B581, B597, B605, B615, B622, B632, B638, B639, B649, B656, B669, B674, B682, B684, B697, B700, B713, B724, B731, B733, B737, B764, B772, B777, B778, B784, B790, B795, B796, B797, B803, B809, B814, B815, B816, B820, B826, B831, B832, B833, B840, B846, B851, B852, B853, B860, B866, B871, B872, B873, B889, B898, B907, B919, B926, B931, B933, B934, B941, B948, B953, B959, B964;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      521: goto B521;
      544: goto B544;
      555: goto B555;
      560: goto B560;
      570: goto B570;
      581: goto B581;
      597: goto B597;
      605: goto B605;
      615: goto B615;
      622: goto B622;
      632: goto B632;
      638: goto B638;
      639: goto B639;
      649: goto B649;
      656: goto B656;
      669: goto B669;
      674: goto B674;
      682: goto B682;
      684: goto B684;
      697: goto B697;
      700: goto B700;
      713: goto B713;
      724: goto B724;
      731: goto B731;
      733: goto B733;
      737: goto B737;
      764: goto B764;
      772: goto B772;
      777: goto B777;
      778: goto B778;
      784: goto B784;
      790: goto B790;
      795: goto B795;
      796: goto B796;
      797: goto B797;
      803: goto B803;
      809: goto B809;
      814: goto B814;
      815: goto B815;
      816: goto B816;
      820: goto B820;
      826: goto B826;
      831: goto B831;
      832: goto B832;
      833: goto B833;
      840: goto B840;
      846: goto B846;
      851: goto B851;
      852: goto B852;
      853: goto B853;
      860: goto B860;
      866: goto B866;
      871: goto B871;
      872: goto B872;
      873: goto B873;
      889: goto B889;
      898: goto B898;
      907: goto B907;
      919: goto B919;
      926: goto B926;
      931: goto B931;
      933: goto B933;
      934: goto B934;
      941: goto B941;
      948: goto B948;
      953: goto B953;
      959: goto B959;
      964: goto B964;
    else D.Trap('invalid continuation') end;
  B521:
    D.Reserve(17);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    PC := 544;
    D.Enter(3,D.Frame^);
    Exit;
  B544:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 555;
    D.Invoke(D.Target(2),13);
    Exit;
  B555:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(605); goto B605 end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(605); goto B605 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(32);
    PC := 581;
    D.Invoke(D.Target(2),12);
    Exit;
  B581:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(127);
    PC := 597;
    D.Invoke(D.Target(2),9);
    Exit;
  B597:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 = 43);
    if v4=0 then begin D.Step(639); goto B639 end else begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 622;
    D.Invoke(D.Target(2),7);
    Exit;
  B622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Check(D.Frame^+12);
    v4 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 632;
    D.Invoke(D.Target(3),8);
    Exit;
  B632:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 638;
    D.Invoke(D.Target(3),7);
    Exit;
  B638:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 = 91);
    if v4=0 then begin D.Step(733); goto B733 end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 656;
    D.Invoke(D.Target(2),7);
    Exit;
  B656:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+13);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 669;
    D.Invoke(D.Target(2),15);
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(682); goto B682 end end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 93);
    D.ResultWord(v5);
    begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Argument();
    if v1=0 then begin D.Step(700); goto B700 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Pool()+24;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 697;
    D.Invoke(D.Target(8),5);
    Exit;
  B697:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B700:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Cardinal(v1) shl (8 and 31));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 713;
    D.Invoke(D.Target(2),7);
    Exit;
  B713:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 724;
    D.Invoke(D.Target(2),12);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 731;
    D.Invoke(D.Target(2),7);
    Exit;
  B731:
    begin D.Step(737); goto B737 end;
  B733:
    D.Words[D.Check(D.Frame^+13)] := 2048;
    begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Reserve(4);
    v2 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Pool()+31;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(127);
    PC := 764;
    D.Invoke(D.Target(5),2);
    Exit;
  B764:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(778); goto B778 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 777;
    D.Enter(6,D.Frame^);
    Exit;
  B777:
    D.ReturnFrame();
    Exit;
  B778:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 784;
    D.Invoke(D.Target(5),15);
    Exit;
  B784:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(797); goto B797 end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 795;
    D.Enter(6,D.Frame^);
    Exit;
  B795:
    PC := 796;
    D.Enter(7,D.Frame^);
    Exit;
  B796:
    D.ReturnFrame();
    Exit;
  B797:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 803;
    D.Invoke(D.Target(5),15);
    Exit;
  B803:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(816); goto B816 end else begin D.Step(809); goto B809 end;
  B809:
    v1 := D.Pool()+37;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 814;
    D.Enter(6,D.Frame^);
    Exit;
  B814:
    PC := 815;
    D.Enter(7,D.Frame^);
    Exit;
  B815:
    D.ReturnFrame();
    Exit;
  B816:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 820;
    D.Invoke(D.Target(5),3);
    Exit;
  B820:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(833); goto B833 end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 831;
    D.Enter(6,D.Frame^);
    Exit;
  B831:
    PC := 832;
    D.Enter(7,D.Frame^);
    Exit;
  B832:
    D.ReturnFrame();
    Exit;
  B833:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 840;
    D.Invoke(D.Target(5),9);
    Exit;
  B840:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(853); goto B853 end else begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Pool()+40;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 851;
    D.Enter(6,D.Frame^);
    Exit;
  B851:
    PC := 852;
    D.Enter(7,D.Frame^);
    Exit;
  B852:
    D.ReturnFrame();
    Exit;
  B853:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 860;
    D.Invoke(D.Target(5),9);
    Exit;
  B860:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(873); goto B873 end else begin D.Step(866); goto B866 end;
  B866:
    v1 := D.Pool()+43;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 871;
    D.Enter(6,D.Frame^);
    Exit;
  B871:
    PC := 872;
    D.Enter(7,D.Frame^);
    Exit;
  B872:
    D.ReturnFrame();
    Exit;
  B873:
    v1 := D.Check(D.Frame^+19);
    v2 := -(1);
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+20)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 889;
    D.Invoke(D.Target(7),9);
    Exit;
  B889:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(933); goto B933 end else begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+14);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 907;
    D.Invoke(D.Target(5),16);
    Exit;
  B907:
    v1 := D.Pool()+46;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 919;
    D.Invoke(D.Target(8),5);
    Exit;
  B919:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 926;
    D.Invoke(D.Target(5),8);
    Exit;
  B926:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 931;
    D.Invoke(D.Target(7),4);
    Exit;
  B931:
    begin D.Step(934); goto B934 end;
  B933:
    PC := 934;
    D.Enter(3,D.Frame^);
    Exit;
  B934:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 941;
    D.Invoke(D.Target(5),10);
    Exit;
  B941:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 948;
    D.Invoke(D.Target(5),10);
    Exit;
  B948:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 953;
    D.Invoke(D.Target(5),6);
    Exit;
  B953:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(964); goto B964 end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Pool()+48;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 964;
    D.Enter(6,D.Frame^);
    Exit;
  B964:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B965, B966, B972, B973, B978, B983;
  var v1, v2: LongInt;
  begin
    case PC of
      965: goto B965;
      966: goto B966;
      972: goto B972;
      973: goto B973;
      978: goto B978;
      983: goto B983;
    else D.Trap('invalid continuation') end;
  B965:
    PC := 966;
    D.Enter(3,D.Frame^);
    Exit;
  B966:
    v1 := D.Global(3);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 972;
    D.Enter(4,D.Frame^);
    Exit;
  B972:
    PC := 973;
    D.Enter(3,D.Frame^);
    Exit;
  B973:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(966); goto B966 end else begin D.Step(978); goto B978 end;
  B978:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 983;
    D.Enter(5,D.Frame^);
    Exit;
  B983:
    begin D.Step(966); goto B966 end;
  end;
begin
  case PC of
    32..155: Routine1;
    166..182: Routine2;
    183..226: Routine3;
    227..458: Routine4;
    459..492: Routine6;
    495..520: Routine7;
    521..964: Routine5;
    965..983: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
