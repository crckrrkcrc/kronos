unit ExAot275_teMN;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from box/teMN.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init275(var Image: TCodeModule);
procedure Run275(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init275(var Image: TCodeModule);
  const DataBytes: array[0..239] of Byte = (
    116,101,77,78,0,0,0,0,37,99,0,0,37,99,0,0,110,101,119,32,0,0,0,0,111,112,101,110,0,0,0,0,
    113,117,105,116,0,0,0,0,116,101,46,115,101,116,117,112,0,0,0,0,114,0,0,0,37,100,92,110,92,110,0,0,
    37,100,32,37,100,32,37,100,32,37,100,32,0,0,0,0,37,100,32,0,92,110,37,115,92,110,92,110,0,0,0,0,
    116,101,46,115,101,116,117,112,0,0,0,0,114,119,0,0,116,101,46,115,101,116,117,112,0,0,0,0,119,0,0,0,
    37,100,32,37,100,92,110,92,110,0,0,0,65,114,101,32,121,111,117,32,115,117,114,101,63,0,0,0,215,4,0,0,
    237,4,0,0,220,4,0,0,237,4,0,0,232,4,0,0,253,4,0,0,175,4,0,0,188,4,0,0,189,4,0,0,
    190,4,0,0,248,4,0,0,111,2,0,0,9,4,0,0,64,0,0,0,184,1,0,0,98,2,0,0,38,3,0,0,
    100,3,0,0,2,4,0,0,125,4,0,0,150,4,0,0);

  begin with Image do begin
    Name := 'teMN'; Path := Name+'.pas';
    Pool := 44; Procs := 16; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 132;
    Imports[1].Target := 133;
    Imports[2].Target := 37;
    Imports[3].Target := 34;
    Imports[4].Target := 274;
    Imports[5].Target := 36;
    Imports[6].Target := 67;
    Imports[7].Target := 68;
    Imports[8].Target := 134;
    Imports[9].Target := 276;
  end end;

procedure Run275(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B64, B77, B83, B87, B93, B99, B103, B111, B114, B117, B121, B129, B133, B150, B158, B162, B179, B187, B191, B209, B217, B221, B239, B247, B251, B269, B277, B281, B308, B338, B360, B382, B404, B412, B418, B422, B433, B439;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      64: goto B64;
      77: goto B77;
      83: goto B83;
      87: goto B87;
      93: goto B93;
      99: goto B99;
      103: goto B103;
      111: goto B111;
      114: goto B114;
      117: goto B117;
      121: goto B121;
      129: goto B129;
      133: goto B133;
      150: goto B150;
      158: goto B158;
      162: goto B162;
      179: goto B179;
      187: goto B187;
      191: goto B191;
      209: goto B209;
      217: goto B217;
      221: goto B221;
      239: goto B239;
      247: goto B247;
      251: goto B251;
      269: goto B269;
      277: goto B277;
      281: goto B281;
      308: goto B308;
      338: goto B338;
      360: goto B360;
      382: goto B382;
      404: goto B404;
      412: goto B412;
      418: goto B418;
      422: goto B422;
      433: goto B433;
      439: goto B439;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 77;
    D.Invoke(D.Target(9),1);
    Exit;
  B77:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(87); goto B87 end else begin D.Step(83); goto B83 end;
  B83:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B87:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 93;
    D.Invoke(D.Target(2),5);
    Exit;
  B93:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(103); goto B103 end else begin D.Step(99); goto B99 end;
  B99:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(64);
    PC := 111;
    D.Invoke(D.Target(2),6);
    Exit;
  B111:
    v1 := D.ExternalWord(D.Target(9),2);
    D.ResultWord(v1);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(121); goto B121 end else begin D.Step(117); goto B117 end;
  B117:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B121:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 129;
    D.Invoke(D.Target(2),8);
    Exit;
  B129:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 133;
    D.Invoke(D.Target(9),4);
    Exit;
  B133:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v3 := -(14);
    D.ResultWord(0);
    D.ResultWord(16);
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 150;
    D.Invoke(D.Target(9),6);
    Exit;
  B150:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(162); goto B162 end else begin D.Step(158); goto B158 end;
  B158:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B162:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v3 := -(14);
    D.ResultWord(0);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 179;
    D.Invoke(D.Target(9),6);
    Exit;
  B179:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(191); goto B191 end else begin D.Step(187); goto B187 end;
  B187:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B191:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v3 := -(30);
    D.ResultWord(0);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(41);
    D.ResultWord(13);
    PC := 209;
    D.Invoke(D.Target(9),6);
    Exit;
  B209:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(221); goto B221 end else begin D.Step(217); goto B217 end;
  B217:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B221:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 3;
    v3 := -(46);
    D.ResultWord(0);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(41);
    D.ResultWord(13);
    PC := 239;
    D.Invoke(D.Target(9),6);
    Exit;
  B239:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(251); goto B251 end else begin D.Step(247); goto B247 end;
  B247:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B251:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 4;
    v3 := -(62);
    D.ResultWord(0);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(41);
    D.ResultWord(13);
    PC := 269;
    D.Invoke(D.Target(9),6);
    Exit;
  B269:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(281); goto B281 end else begin D.Step(277); goto B277 end;
  B277:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B281:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v4 := D.ExternalWord(D.Target(9),4);
    v5 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := 14;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 308;
    D.Invoke(D.Target(9),10);
    Exit;
  B308:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v4 := D.ExternalWord(D.Target(9),4);
    v5 := D.Pool()+3;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := 16;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 338;
    D.Invoke(D.Target(9),10);
    Exit;
  B338:
    D.Release(3);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v3 := D.ExternalWord(D.Target(10),18);
    v4 := D.Pool()+4;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 360;
    D.Invoke(D.Target(9),10);
    Exit;
  B360:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 3;
    v3 := D.ExternalWord(D.Target(10),18);
    v4 := D.Pool()+6;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 382;
    D.Invoke(D.Target(9),10);
    Exit;
  B382:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 4;
    v3 := D.ExternalWord(D.Target(10),18);
    v4 := D.Pool()+8;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 404;
    D.Invoke(D.Target(9),10);
    Exit;
  B404:
    D.Release(2);
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 412;
    D.Invoke(D.Target(8),4);
    Exit;
  B412:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(422); goto B422 end else begin D.Step(418); goto B418 end;
  B418:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 433;
    D.Invoke(D.Target(2),25);
    Exit;
  B433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 439;
    D.Invoke(D.Target(2),3);
    Exit;
  B439:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B440, B459, B465, B466, B474, B480, B481, B495, B499, B500, B512, B516, B517, B529, B533, B534, B546, B550, B551, B555, B572, B576, B577, B586, B594, B600, B601, B609;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      440: goto B440;
      459: goto B459;
      465: goto B465;
      466: goto B466;
      474: goto B474;
      480: goto B480;
      481: goto B481;
      495: goto B495;
      499: goto B499;
      500: goto B500;
      512: goto B512;
      516: goto B516;
      517: goto B517;
      529: goto B529;
      533: goto B533;
      534: goto B534;
      546: goto B546;
      550: goto B550;
      551: goto B551;
      555: goto B555;
      572: goto B572;
      576: goto B576;
      577: goto B577;
      586: goto B586;
      594: goto B594;
      600: goto B600;
      601: goto B601;
      609: goto B609;
    else D.Trap('invalid continuation') end;
  B440:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(79);
    D.ResultWord(0);
    PC := 459;
    D.Invoke(D.Target(5),38);
    Exit;
  B459:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(466); goto B466 end else begin D.Step(465); goto B465 end;
  B465:
    D.ReturnFrame();
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(0);
    PC := 474;
    D.Invoke(D.Target(5),38);
    Exit;
  B474:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(481); goto B481 end else begin D.Step(480); goto B480 end;
  B480:
    D.ReturnFrame();
    Exit;
  B481:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 495;
    D.Invoke(D.Target(7),15);
    Exit;
  B495:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(500); goto B500 end else begin D.Step(499); goto B499 end;
  B499:
    D.ReturnFrame();
    Exit;
  B500:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 512;
    D.Invoke(D.Target(7),15);
    Exit;
  B512:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(517); goto B517 end else begin D.Step(516); goto B516 end;
  B516:
    D.ReturnFrame();
    Exit;
  B517:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 529;
    D.Invoke(D.Target(7),15);
    Exit;
  B529:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(534); goto B534 end else begin D.Step(533); goto B533 end;
  B533:
    D.ReturnFrame();
    Exit;
  B534:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 546;
    D.Invoke(D.Target(7),15);
    Exit;
  B546:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(551); goto B551 end else begin D.Step(550); goto B550 end;
  B550:
    D.ReturnFrame();
    Exit;
  B551:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 4;
    begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>4) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Check(D.Frame^+11);
    v7 := D.Check(D.Frame^+13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(79);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 572;
    D.Invoke(D.Target(7),15);
    Exit;
  B572:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(577); goto B577 end else begin D.Step(576); goto B576 end;
  B576:
    D.ReturnFrame();
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(555); goto B555 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(0);
    PC := 594;
    D.Invoke(D.Target(5),38);
    Exit;
  B594:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(601); goto B601 end else begin D.Step(600); goto B600 end;
  B600:
    D.ReturnFrame();
    Exit;
  B601:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 609;
    D.Invoke(D.Target(6),2);
    Exit;
  B609:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B610, B616, B622;
  var v1, v2: LongInt;
  begin
    case PC of
      610: goto B610;
      616: goto B616;
      622: goto B622;
    else D.Trap('invalid continuation') end;
  B610:
    D.ResultWord(400);
    D.ResultWord(100);
    PC := 616;
    D.Enter(8,D.Frame^);
    Exit;
  B616:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 622;
    D.Invoke(D.Target(5),3);
    Exit;
  B622:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B623, B644, B650, B651, B652, B660, B666, B667, B668, B682, B686, B689, B691, B692, B693, B701, B707, B708, B709, B717, B723, B724, B725, B739, B743, B744, B745, B757, B761, B762, B763, B766, B777, B779, B785, B790, B791, B800, B805;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      623: goto B623;
      644: goto B644;
      650: goto B650;
      651: goto B651;
      652: goto B652;
      660: goto B660;
      666: goto B666;
      667: goto B667;
      668: goto B668;
      682: goto B682;
      686: goto B686;
      689: goto B689;
      691: goto B691;
      692: goto B692;
      693: goto B693;
      701: goto B701;
      707: goto B707;
      708: goto B708;
      709: goto B709;
      717: goto B717;
      723: goto B723;
      724: goto B724;
      725: goto B725;
      739: goto B739;
      743: goto B743;
      744: goto B744;
      745: goto B745;
      757: goto B757;
      761: goto B761;
      762: goto B762;
      763: goto B763;
      766: goto B766;
      777: goto B777;
      779: goto B779;
      785: goto B785;
      790: goto B790;
      791: goto B791;
      800: goto B800;
      805: goto B805;
    else D.Trap('invalid continuation') end;
  B623:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Pool()+10;
    v4 := D.Pool()+13;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 644;
    D.Invoke(D.Target(5),1);
    Exit;
  B644:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(652); goto B652 end else begin D.Step(650); goto B650 end;
  B650:
    PC := 651;
    D.Enter(10,D.Frame^);
    Exit;
  B651:
    D.ReturnFrame();
    Exit;
  B652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(0);
    PC := 660;
    D.Invoke(D.Target(5),38);
    Exit;
  B660:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(668); goto B668 end else begin D.Step(666); goto B666 end;
  B666:
    PC := 667;
    D.Enter(10,D.Frame^);
    Exit;
  B667:
    D.ReturnFrame();
    Exit;
  B668:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 682;
    D.Invoke(D.Target(7),15);
    Exit;
  B682:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(689); goto B689 end end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Argument();
    if v1=0 then begin D.Step(693); goto B693 end else begin D.Step(691); goto B691 end;
  B691:
    PC := 692;
    D.Enter(10,D.Frame^);
    Exit;
  B692:
    D.ReturnFrame();
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(0);
    PC := 701;
    D.Invoke(D.Target(5),38);
    Exit;
  B701:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(709); goto B709 end else begin D.Step(707); goto B707 end;
  B707:
    PC := 708;
    D.Enter(10,D.Frame^);
    Exit;
  B708:
    D.ReturnFrame();
    Exit;
  B709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(0);
    PC := 717;
    D.Invoke(D.Target(5),38);
    Exit;
  B717:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(725); goto B725 end else begin D.Step(723); goto B723 end;
  B723:
    PC := 724;
    D.Enter(10,D.Frame^);
    Exit;
  B724:
    D.ReturnFrame();
    Exit;
  B725:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 739;
    D.Invoke(D.Target(7),15);
    Exit;
  B739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(745); goto B745 end else begin D.Step(743); goto B743 end;
  B743:
    PC := 744;
    D.Enter(10,D.Frame^);
    Exit;
  B744:
    D.ReturnFrame();
    Exit;
  B745:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 757;
    D.Invoke(D.Target(7),15);
    Exit;
  B757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(763); goto B763 end else begin D.Step(761); goto B761 end;
  B761:
    PC := 762;
    D.Enter(10,D.Frame^);
    Exit;
  B762:
    D.ReturnFrame();
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 766;
    D.Enter(8,D.Frame^);
    Exit;
  B766:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(800); goto B800 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 779;
    D.Enter(9,D.Frame^);
    Exit;
  B779:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(791); goto B791 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 790;
    D.Invoke(D.Target(5),3);
    Exit;
  B790:
    D.ReturnFrame();
    Exit;
  B791:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(777); goto B777 end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 805;
    D.Invoke(D.Target(5),3);
    Exit;
  B805:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B806, B819, B824, B832, B838, B841, B845, B848, B865;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      806: goto B806;
      819: goto B819;
      824: goto B824;
      832: goto B832;
      838: goto B838;
      841: goto B841;
      845: goto B845;
      848: goto B848;
      865: goto B865;
    else D.Trap('invalid continuation') end;
  B806:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(848); goto B848 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(841); goto B841 end else begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(841); goto B841 end else begin D.Step(838); goto B838 end;
  B838:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 845;
    D.Invoke(D.Target(2),21);
    Exit;
  B845:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(819); goto B819 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+14;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 865;
    D.Invoke(D.Target(5),40);
    Exit;
  B865:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B868, B883, B888, B896, B902, B932, B940, B941, B947, B951, B974, B982, B983, B992, B1009, B1017, B1018, B1022, B1025;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      868: goto B868;
      883: goto B883;
      888: goto B888;
      896: goto B896;
      902: goto B902;
      932: goto B932;
      940: goto B940;
      941: goto B941;
      947: goto B947;
      951: goto B951;
      974: goto B974;
      982: goto B982;
      983: goto B983;
      992: goto B992;
      1009: goto B1009;
      1017: goto B1017;
      1018: goto B1018;
      1022: goto B1022;
      1025: goto B1025;
    else D.Trap('invalid continuation') end;
  B868:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1025); goto B1025 end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1018); goto B1018 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1018); goto B1018 end else begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+16;
    v3 := D.Reserve(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(Int64(v4)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v12;
    D.RestoreValues(v4);
    D.ResultWord(3);
    PC := 932;
    D.Invoke(D.Target(5),40);
    Exit;
  B932:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(941); goto B941 end else begin D.Step(940); goto B940 end;
  B940:
    D.ReturnFrame();
    Exit;
  B941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 947;
    D.Invoke(D.Target(6),1);
    Exit;
  B947:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(951); goto B951 end;
  B951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+20;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(Int64(v5)+16);
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>4) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v4)+0)] := v8;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 974;
    D.Invoke(D.Target(5),40);
    Exit;
  B974:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(983); goto B983 end else begin D.Step(982); goto B982 end;
  B982:
    D.ReturnFrame();
    Exit;
  B983:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(951); goto B951 end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+21;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 1009;
    D.Invoke(D.Target(5),40);
    Exit;
  B1009:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1017); goto B1017 end;
  B1017:
    D.ReturnFrame();
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1022;
    D.Invoke(D.Target(2),21);
    Exit;
  B1022:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(883); goto B883 end;
  B1025:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1026, B1032;
  var v1, v2: LongInt;
  begin
    case PC of
      1026: goto B1026;
      1032: goto B1032;
    else D.Trap('invalid continuation') end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1032;
    D.Invoke(D.Target(5),3);
    Exit;
  B1032:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1033, B1050, B1056, B1071, B1073, B1079, B1080, B1081, B1083, B1089, B1090, B1091, B1113, B1121, B1122, B1123, B1125, B1131, B1132, B1133, B1139, B1143, B1148;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1033: goto B1033;
      1050: goto B1050;
      1056: goto B1056;
      1071: goto B1071;
      1073: goto B1073;
      1079: goto B1079;
      1080: goto B1080;
      1081: goto B1081;
      1083: goto B1083;
      1089: goto B1089;
      1090: goto B1090;
      1091: goto B1091;
      1113: goto B1113;
      1121: goto B1121;
      1122: goto B1122;
      1123: goto B1123;
      1125: goto B1125;
      1131: goto B1131;
      1132: goto B1132;
      1133: goto B1133;
      1139: goto B1139;
      1143: goto B1143;
      1148: goto B1148;
    else D.Trap('invalid continuation') end;
  B1033:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Pool()+24;
    v3 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1050;
    D.Invoke(D.Target(5),1);
    Exit;
  B1050:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+28;
    v3 := D.Pool()+31;
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1071;
    D.Invoke(D.Target(5),2);
    Exit;
  B1071:
    D.Release(1);
    begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1081); goto B1081 end else begin D.Step(1079); goto B1079 end;
  B1079:
    PC := 1080;
    D.Enter(13,D.Frame^);
    Exit;
  B1080:
    D.ReturnFrame();
    Exit;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1083;
    D.Enter(11,D.Frame^);
    Exit;
  B1083:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1089); goto B1089 end;
  B1089:
    PC := 1090;
    D.Enter(13,D.Frame^);
    Exit;
  B1090:
    D.ReturnFrame();
    Exit;
  B1091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+32;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v8;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1113;
    D.Invoke(D.Target(5),40);
    Exit;
  B1113:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1121); goto B1121 end;
  B1121:
    PC := 1122;
    D.Enter(13,D.Frame^);
    Exit;
  B1122:
    D.ReturnFrame();
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1125;
    D.Enter(12,D.Frame^);
    Exit;
  B1125:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1131); goto B1131 end;
  B1131:
    PC := 1132;
    D.Enter(13,D.Frame^);
    Exit;
  B1132:
    D.ReturnFrame();
    Exit;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1139;
    D.Invoke(D.Target(5),17);
    Exit;
  B1139:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1143;
    D.Invoke(D.Target(5),20);
    Exit;
  B1143:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1148;
    D.Invoke(D.Target(5),3);
    Exit;
  B1148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1149, B1165, B1169, B1170, B1173;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1149: goto B1149;
      1165: goto B1165;
      1169: goto B1169;
      1170: goto B1170;
      1173: goto B1173;
    else D.Trap('invalid continuation') end;
  B1149:
    v1 := D.Argument();
    D.Store(v1);
    D.Store(100);
    v2 := D.Pool()+35;
    v3 := -(1);
    D.ResultWord(100);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1165;
    D.Invoke(D.Target(1),1);
    Exit;
  B1165:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1169); goto B1169 end;
  B1169:
    PC := 1170;
    D.Enter(7,D.Frame^);
    Exit;
  B1170:
    D.Finished^ := True;
    Exit;
  B1173:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1174, B1183, B1186, B1195, B1198;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1174: goto B1174;
      1183: goto B1183;
      1186: goto B1186;
      1195: goto B1195;
      1198: goto B1198;
    else D.Trap('invalid continuation') end;
  B1174:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1186); goto B1186 end else begin D.Step(1183); goto B1183 end;
  B1183:
    D.Trap('TRAP 72');
    Exit;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1195); goto B1195 end;
  B1195:
    D.Trap('TRAP 72');
    Exit;
  B1198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1199, B1211;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1199: goto B1199;
      1211: goto B1211;
    else D.Trap('invalid continuation') end;
  B1199:
    v1 := D.ExternalWord(D.Target(9),5);
    v2 := D.ExternalWord(D.Target(9),9);
    v3 := D.ExternalWord(D.Target(9),10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1211;
    D.Invoke(D.Target(2),5);
    Exit;
  B1211:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1212;
  begin
    case PC of
      1212: goto B1212;
    else D.Trap('invalid continuation') end;
  B1212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1213;
  begin
    case PC of
      1213: goto B1213;
    else D.Trap('invalid continuation') end;
  B1213:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1214, B1228, B1236, B1239, B1242, B1244, B1254, B1256, B1258, B1260, B1261, B1271;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1214: goto B1214;
      1228: goto B1228;
      1236: goto B1236;
      1239: goto B1239;
      1242: goto B1242;
      1244: goto B1244;
      1254: goto B1254;
      1256: goto B1256;
      1258: goto B1258;
      1260: goto B1260;
      1261: goto B1261;
      1271: goto B1271;
    else D.Trap('invalid continuation') end;
  B1214:
    D.Reserve(2);
    v1 := D.Pool()+39;
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v2 := D.Check(D.Frame^+4);
    v3 := D.ExternalWord(D.Target(9),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1228;
    D.Enter(15,D.Frame^);
    Exit;
  B1228:
    v1 := D.ExternalWord(D.Target(9),6);
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1239:
    PC := 1242;
    D.Invoke(D.Target(10),64);
    Exit;
  B1242:
    begin D.Step(1261); goto B1261 end;
  B1244:
    D.ResultWord(0);
    D.ResultWord(100);
    D.ResultWord(100);
    D.ResultWord(100);
    PC := 1254;
    D.Invoke(D.Target(6),7);
    Exit;
  B1254:
    begin D.Step(1261); goto B1261 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1258;
    D.Enter(14,D.Frame^);
    Exit;
  B1258:
    begin D.Step(1261); goto B1261 end;
  B1260:
    v1 := D.Argument();
    begin D.Step(1261); goto B1261 end;
  B1261:
    v1 := D.ExternalWord(D.Target(9),5);
    v2 := D.ExternalWord(D.Target(9),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1271;
    D.Invoke(D.Target(9),8);
    Exit;
  B1271:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1272, B1276;
  var v1: LongInt;
  begin
    case PC of
      1272: goto B1272;
      1276: goto B1276;
    else D.Trap('invalid continuation') end;
  B1272:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1276;
    D.Invoke(D.Target(2),10);
    Exit;
  B1276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1277, B1280;
  begin
    case PC of
      1277: goto B1277;
      1280: goto B1280;
    else D.Trap('invalid continuation') end;
  B1277:
    D.Words[D.Global(2)] := 2147483520;
    PC := 1280;
    D.Enter(6,D.Frame^);
    Exit;
  B1280:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..439: Routine8;
    440..609: Routine9;
    610..622: Routine10;
    623..805: Routine6;
    806..865: Routine11;
    868..1025: Routine12;
    1026..1032: Routine13;
    1033..1148: Routine7;
    1149..1173: Routine14;
    1174..1198: Routine15;
    1199..1211: Routine1;
    1212..1212: Routine2;
    1213..1213: Routine3;
    1214..1271: Routine4;
    1272..1276: Routine5;
    1277..1280: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
