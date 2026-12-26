unit ExAot620_pedModel;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/pedModel.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init620(var Image: TCodeModule);
procedure Run620(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init620(var Image: TCodeModule);
  const DataBytes: array[0..127] of Byte = (
    112,101,100,77,111,100,101,108,0,0,0,0,46,46,46,46,46,0,0,0,46,112,99,98,0,0,0,0,116,109,112,0,
    101,11,0,0,224,7,0,0,20,8,0,0,109,8,0,0,55,9,0,0,218,9,0,0,130,10,0,0,84,2,0,0,
    124,6,0,0,226,4,0,0,80,0,0,0,208,0,0,0,225,0,0,0,34,1,0,0,83,1,0,0,148,1,0,0,
    187,1,0,0,225,1,0,0,230,1,0,0,29,2,0,0,4,0,0,0,0,4,0,0,3,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'pedModel'; Path := Name+'.pas';
    Pool := 8; Procs := 20; Code := Procs;
    Multi := 2; Extra := 1032;
    Globals := 12; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 853;
    Imports[2].Target := 844;
    Imports[3].Target := 843;
  end end;

procedure Run620(var PC: Integer; const D: TDirectContext);
  procedure Routine10;
  label B80, B90, B95, B105, B115, B121, B137, B141, B149, B151, B160, B181, B191, B207;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      80: goto B80;
      90: goto B90;
      95: goto B95;
      105: goto B105;
      115: goto B115;
      121: goto B121;
      137: goto B137;
      141: goto B141;
      149: goto B149;
      151: goto B151;
      160: goto B160;
      181: goto B181;
      191: goto B191;
      207: goto B207;
    else D.Trap('invalid continuation') end;
  B80:
    D.Reserve(5);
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
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(137); goto B137 end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 > 32);
    if v5=0 then begin D.Step(137); goto B137 end else begin D.Step(105); goto B105 end;
  B105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(137); goto B137 end else begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 26);
    if v2=0 then begin D.Step(137); goto B137 end else begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(90); goto B90 end;
  B137:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(149); goto B149 end else begin D.Step(141); goto B141 end;
  B141:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+7;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(149); goto B149 end;
  B149:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(151); goto B151 end;
  B151:
    v1 := D.Pool()+5;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(181); goto B181 end else begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Pool()+5;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(151); goto B151 end;
  B181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 31;
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(207); goto B207 end else begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(191); goto B191 end else begin D.Step(207); goto B207 end;
  B207:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B208, B220, B224;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      208: goto B208;
      220: goto B220;
      224: goto B224;
    else D.Trap('invalid continuation') end;
  B208:
    D.Reserve(3);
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
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=0 then begin D.Step(224); goto B224 end else begin D.Step(220); goto B220 end;
  B220:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B225, B240, B247, B261, B265, B289;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      225: goto B225;
      240: goto B240;
      247: goto B247;
      261: goto B261;
      265: goto B265;
      289: goto B289;
    else D.Trap('invalid continuation') end;
  B225:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(289); goto B289 end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 1024);
    if v2=0 then begin D.Step(265); goto B265 end else begin D.Step(247); goto B247 end;
  B247:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 261;
    D.Invoke(D.Target(1),11);
    Exit;
  B261:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 265;
    D.Enter(11,D.Frame^);
    Exit;
  B265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(240); goto B240 end else begin D.Step(289); goto B289 end;
  B289:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B290, B302, B318, B325, B334, B338;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      290: goto B290;
      302: goto B302;
      318: goto B318;
      325: goto B325;
      334: goto B334;
      338: goto B338;
    else D.Trap('invalid continuation') end;
  B290:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(5);
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v4 > 1024);
    if v5=0 then begin D.Step(338); goto B338 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Global(5);
    Dec(D.Words[D.Check(v1)],1024);
    v2 := D.Global(6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v3 <= 1024);
    if v4=0 then begin D.Step(302); goto B302 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 1024);
    if v2=0 then begin D.Step(338); goto B338 end else begin D.Step(325); goto B325 end;
  B325:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 334;
    D.Invoke(D.Target(1),11);
    Exit;
  B334:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 338;
    D.Enter(11,D.Frame^);
    Exit;
  B338:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B339, B354, B361, B370, B374, B379, B403;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      339: goto B339;
      354: goto B354;
      361: goto B361;
      370: goto B370;
      374: goto B374;
      379: goto B379;
      403: goto B403;
    else D.Trap('invalid continuation') end;
  B339:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(403); goto B403 end else begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 1024);
    if v2=0 then begin D.Step(379); goto B379 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 370;
    D.Invoke(D.Target(1),12);
    Exit;
  B370:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 374;
    D.Enter(11,D.Frame^);
    Exit;
  B374:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(354); goto B354 end else begin D.Step(403); goto B403 end;
  B403:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B404, B412, B426, B430;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      404: goto B404;
      412: goto B412;
      426: goto B426;
      430: goto B430;
    else D.Trap('invalid continuation') end;
  B404:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2 = 1024);
    if v3=0 then begin D.Step(430); goto B430 end else begin D.Step(412); goto B412 end;
  B412:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 426;
    D.Invoke(D.Target(1),11);
    Exit;
  B426:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 430;
    D.Enter(11,D.Frame^);
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Global(5);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B443, B451, B460, B464, B469;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      443: goto B443;
      451: goto B451;
      460: goto B460;
      464: goto B464;
      469: goto B469;
    else D.Trap('invalid continuation') end;
  B443:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2 = 1024);
    if v3=0 then begin D.Step(469); goto B469 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 460;
    D.Invoke(D.Target(1),12);
    Exit;
  B460:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 464;
    D.Enter(11,D.Frame^);
    Exit;
  B464:
    D.Words[D.Global(5)] := 0;
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(5);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B481, B485;
  begin
    case PC of
      481: goto B481;
      485: goto B485;
    else D.Trap('invalid continuation') end;
  B481:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B485:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B486, B502, B516, B526, B535, B537, B540;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      486: goto B486;
      502: goto B502;
      516: goto B516;
      526: goto B526;
      535: goto B535;
      537: goto B537;
      540: goto B540;
    else D.Trap('invalid continuation') end;
  B486:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(535); goto B535 end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(526); goto B526 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(502); goto B502 end else begin D.Step(535); goto B535 end;
  B535:
    PC := 537;
    D.Enter(17,D.Frame^);
    Exit;
  B537:
    D.Trap('TRAP 70');
    Exit;
  B540:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B541, B557, B571, B581, B590, B592, B595;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      541: goto B541;
      557: goto B557;
      571: goto B571;
      581: goto B581;
      590: goto B590;
      592: goto B592;
      595: goto B595;
    else D.Trap('invalid continuation') end;
  B541:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(590); goto B590 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(581); goto B581 end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(557); goto B557 end else begin D.Step(590); goto B590 end;
  B590:
    PC := 592;
    D.Enter(17,D.Frame^);
    Exit;
  B592:
    D.Trap('TRAP 70');
    Exit;
  B595:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B596, B615, B618, B626, B630, B640, B647, B649, B655, B660, B664, B668, B672, B675, B681, B683, B687, B695, B708, B711, B717, B731, B733, B737, B741, B745, B749, B753, B763, B765, B782, B784, B788, B792, B796, B806, B813, B827, B837, B840, B847, B849, B853, B859, B872, B878, B892, B896, B900, B904, B908, B912, B922, B929, B939, B942, B949, B951, B955, B963, B976, B979, B985, B999, B1002, B1007, B1013, B1017, B1021, B1025, B1035, B1037, B1054, B1063, B1068, B1089, B1099, B1103, B1107, B1120, B1140, B1160, B1173, B1195, B1238, B1248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      596: goto B596;
      615: goto B615;
      618: goto B618;
      626: goto B626;
      630: goto B630;
      640: goto B640;
      647: goto B647;
      649: goto B649;
      655: goto B655;
      660: goto B660;
      664: goto B664;
      668: goto B668;
      672: goto B672;
      675: goto B675;
      681: goto B681;
      683: goto B683;
      687: goto B687;
      695: goto B695;
      708: goto B708;
      711: goto B711;
      717: goto B717;
      731: goto B731;
      733: goto B733;
      737: goto B737;
      741: goto B741;
      745: goto B745;
      749: goto B749;
      753: goto B753;
      763: goto B763;
      765: goto B765;
      782: goto B782;
      784: goto B784;
      788: goto B788;
      792: goto B792;
      796: goto B796;
      806: goto B806;
      813: goto B813;
      827: goto B827;
      837: goto B837;
      840: goto B840;
      847: goto B847;
      849: goto B849;
      853: goto B853;
      859: goto B859;
      872: goto B872;
      878: goto B878;
      892: goto B892;
      896: goto B896;
      900: goto B900;
      904: goto B904;
      908: goto B908;
      912: goto B912;
      922: goto B922;
      929: goto B929;
      939: goto B939;
      942: goto B942;
      949: goto B949;
      951: goto B951;
      955: goto B955;
      963: goto B963;
      976: goto B976;
      979: goto B979;
      985: goto B985;
      999: goto B999;
      1002: goto B1002;
      1007: goto B1007;
      1013: goto B1013;
      1017: goto B1017;
      1021: goto B1021;
      1025: goto B1025;
      1035: goto B1035;
      1037: goto B1037;
      1054: goto B1054;
      1063: goto B1063;
      1068: goto B1068;
      1089: goto B1089;
      1099: goto B1099;
      1103: goto B1103;
      1107: goto B1107;
      1120: goto B1120;
      1140: goto B1140;
      1160: goto B1160;
      1173: goto B1173;
      1195: goto B1195;
      1238: goto B1238;
      1248: goto B1248;
    else D.Trap('invalid continuation') end;
  B596:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 615;
    D.Enter(10,D.Frame^);
    Exit;
  B615:
    PC := 618;
    D.Invoke(D.Target(1),1);
    Exit;
  B618:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 626;
    D.Invoke(D.Target(1),4);
    Exit;
  B626:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 630;
    D.Enter(11,D.Frame^);
    Exit;
  B630:
    D.Words[D.Global(5)] := 1024;
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    v2 := D.Check(D.Frame^+14);
    D.ResultWord(v2);
    PC := 640;
    D.Enter(15,D.Frame^);
    Exit;
  B640:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 334);
    if v2=0 then begin D.Step(649); goto B649 end else begin D.Step(647); goto B647 end;
  B647:
    PC := 649;
    D.Enter(17,D.Frame^);
    Exit;
  B649:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 655;
    D.Invoke(D.Target(4),1);
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 660;
    D.Enter(12,D.Frame^);
    Exit;
  B660:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 664;
    D.Enter(15,D.Frame^);
    Exit;
  B664:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    PC := 668;
    D.Enter(15,D.Frame^);
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    PC := 672;
    D.Enter(15,D.Frame^);
    Exit;
  B672:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 675;
    D.Enter(15,D.Frame^);
    Exit;
  B675:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 145);
    if v2=0 then begin D.Step(683); goto B683 end else begin D.Step(681); goto B681 end;
  B681:
    PC := 683;
    D.Enter(17,D.Frame^);
    Exit;
  B683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 687;
    D.Enter(15,D.Frame^);
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 695;
    D.Invoke(D.Target(4),1);
    Exit;
  B695:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(837); goto B837 end else begin D.Step(708); goto B708 end;
  B708:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 711;
    D.Enter(15,D.Frame^);
    Exit;
  B711:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 717;
    D.Invoke(D.Target(4),1);
    Exit;
  B717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (3));
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 731;
    D.Enter(12,D.Frame^);
    Exit;
  B731:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 733;
    D.Enter(15,D.Frame^);
    Exit;
  B733:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 737;
    D.Enter(15,D.Frame^);
    Exit;
  B737:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 741;
    D.Enter(15,D.Frame^);
    Exit;
  B741:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 745;
    D.Enter(15,D.Frame^);
    Exit;
  B745:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 749;
    D.Enter(15,D.Frame^);
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 753;
    D.Enter(15,D.Frame^);
    Exit;
  B753:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) * (5));
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(765); goto B765 end else begin D.Step(763); goto B763 end;
  B763:
    PC := 765;
    D.Enter(17,D.Frame^);
    Exit;
  B765:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(827); goto B827 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 784;
    D.Enter(15,D.Frame^);
    Exit;
  B784:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 788;
    D.Enter(15,D.Frame^);
    Exit;
  B788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 792;
    D.Enter(15,D.Frame^);
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 796;
    D.Enter(15,D.Frame^);
    Exit;
  B796:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 806;
    D.Invoke(D.Target(4),1);
    Exit;
  B806:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 813;
    D.Enter(12,D.Frame^);
    Exit;
  B813:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(782); goto B782 end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(708); goto B708 end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 840;
    D.Enter(15,D.Frame^);
    Exit;
  B840:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 789);
    if v2=0 then begin D.Step(849); goto B849 end else begin D.Step(847); goto B847 end;
  B847:
    PC := 849;
    D.Enter(17,D.Frame^);
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 853;
    D.Enter(15,D.Frame^);
    Exit;
  B853:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 859;
    D.Invoke(D.Target(4),1);
    Exit;
  B859:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(939); goto B939 end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 878;
    D.Invoke(D.Target(4),1);
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 892;
    D.Enter(12,D.Frame^);
    Exit;
  B892:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 896;
    D.Enter(15,D.Frame^);
    Exit;
  B896:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 900;
    D.Enter(15,D.Frame^);
    Exit;
  B900:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 904;
    D.Enter(15,D.Frame^);
    Exit;
  B904:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 908;
    D.Enter(15,D.Frame^);
    Exit;
  B908:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 912;
    D.Enter(15,D.Frame^);
    Exit;
  B912:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 922;
    D.Invoke(D.Target(4),1);
    Exit;
  B922:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 929;
    D.Enter(12,D.Frame^);
    Exit;
  B929:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(872); goto B872 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 942;
    D.Enter(15,D.Frame^);
    Exit;
  B942:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 666);
    if v2=0 then begin D.Step(951); goto B951 end else begin D.Step(949); goto B949 end;
  B949:
    PC := 951;
    D.Enter(17,D.Frame^);
    Exit;
  B951:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 955;
    D.Enter(15,D.Frame^);
    Exit;
  B955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 963;
    D.Invoke(D.Target(4),1);
    Exit;
  B963:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1099); goto B1099 end else begin D.Step(976); goto B976 end;
  B976:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 979;
    D.Enter(15,D.Frame^);
    Exit;
  B979:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 985;
    D.Invoke(D.Target(4),1);
    Exit;
  B985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 999;
    D.Enter(12,D.Frame^);
    Exit;
  B999:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 1002;
    D.Enter(15,D.Frame^);
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 1007;
    D.Enter(19,D.Frame^);
    Exit;
  B1007:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    PC := 1013;
    D.Enter(15,D.Frame^);
    Exit;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1017;
    D.Enter(15,D.Frame^);
    Exit;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 1021;
    D.Enter(15,D.Frame^);
    Exit;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 1025;
    D.Enter(15,D.Frame^);
    Exit;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) * (3));
    v4 := LongInt(Int64(v3) + (9));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1037); goto B1037 end else begin D.Step(1035); goto B1035 end;
  B1035:
    PC := 1037;
    D.Enter(17,D.Frame^);
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (9));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1054); goto B1054 end;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+15);
    D.ResultWord(v5);
    PC := 1063;
    D.Enter(15,D.Frame^);
    Exit;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 1068;
    D.Enter(18,D.Frame^);
    Exit;
  B1068:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (1));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (3));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1054); goto B1054 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(976); goto B976 end else begin D.Step(1099); goto B1099 end;
  B1099:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1103;
    D.Invoke(D.Target(1),2);
    Exit;
  B1103:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1107;
    D.Enter(11,D.Frame^);
    Exit;
  B1107:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1160); goto B1160 end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    if (v7<0) or (v7>65535) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 1140;
    D.Invoke(D.Target(4),1);
    Exit;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1120); goto B1120 end else begin D.Step(1160); goto B1160 end;
  B1160:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+13)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if (v8<0) or (v8>65535) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v9) + (9));
    v11 := D.Words[D.Check(D.Frame^+13)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*3);
    D.Words[D.Check(Int64(v6)+(v8))] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v13) + (1));
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(1195); goto B1195 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1250, B1268, B1273, B1277, B1286, B1291, B1295, B1299, B1303, B1307, B1311, B1323, B1340, B1345, B1348, B1352, B1356, B1360, B1364, B1368, B1385, B1389, B1393, B1397, B1401, B1408, B1422, B1431, B1436, B1440, B1452, B1466, B1470, B1473, B1477, B1481, B1485, B1492, B1501, B1506, B1510, B1522, B1539, B1544, B1548, B1552, B1556, B1560, B1564, B1581, B1585, B1599, B1608, B1613, B1622, B1626, B1637, B1640, B1647, B1651, B1655, B1659;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1250: goto B1250;
      1268: goto B1268;
      1273: goto B1273;
      1277: goto B1277;
      1286: goto B1286;
      1291: goto B1291;
      1295: goto B1295;
      1299: goto B1299;
      1303: goto B1303;
      1307: goto B1307;
      1311: goto B1311;
      1323: goto B1323;
      1340: goto B1340;
      1345: goto B1345;
      1348: goto B1348;
      1352: goto B1352;
      1356: goto B1356;
      1360: goto B1360;
      1364: goto B1364;
      1368: goto B1368;
      1385: goto B1385;
      1389: goto B1389;
      1393: goto B1393;
      1397: goto B1397;
      1401: goto B1401;
      1408: goto B1408;
      1422: goto B1422;
      1431: goto B1431;
      1436: goto B1436;
      1440: goto B1440;
      1452: goto B1452;
      1466: goto B1466;
      1470: goto B1470;
      1473: goto B1473;
      1477: goto B1477;
      1481: goto B1481;
      1485: goto B1485;
      1492: goto B1492;
      1501: goto B1501;
      1506: goto B1506;
      1510: goto B1510;
      1522: goto B1522;
      1539: goto B1539;
      1544: goto B1544;
      1548: goto B1548;
      1552: goto B1552;
      1556: goto B1556;
      1560: goto B1560;
      1564: goto B1564;
      1581: goto B1581;
      1585: goto B1585;
      1599: goto B1599;
      1608: goto B1608;
      1613: goto B1613;
      1622: goto B1622;
      1626: goto B1626;
      1637: goto B1637;
      1640: goto B1640;
      1647: goto B1647;
      1651: goto B1651;
      1655: goto B1655;
      1659: goto B1659;
    else D.Trap('invalid continuation') end;
  B1250:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1268;
    D.Enter(10,D.Frame^);
    Exit;
  B1268:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1273;
    D.Invoke(D.Target(1),3);
    Exit;
  B1273:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1277;
    D.Enter(11,D.Frame^);
    Exit;
  B1277:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    D.ResultWord(334);
    PC := 1286;
    D.Enter(16,D.Frame^);
    Exit;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1291;
    D.Enter(14,D.Frame^);
    Exit;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 1295;
    D.Enter(16,D.Frame^);
    Exit;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 1299;
    D.Enter(16,D.Frame^);
    Exit;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(v2);
    PC := 1303;
    D.Enter(16,D.Frame^);
    Exit;
  B1303:
    D.ResultWord(145);
    PC := 1307;
    D.Enter(16,D.Frame^);
    Exit;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1311;
    D.Enter(16,D.Frame^);
    Exit;
  B1311:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1431); goto B1431 end else begin D.Step(1323); goto B1323 end;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) * (5));
    v7 := LongInt(Int64(v6) + (10));
    D.ResultWord(v7);
    PC := 1340;
    D.Enter(16,D.Frame^);
    Exit;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1345;
    D.Enter(14,D.Frame^);
    Exit;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1348;
    D.Enter(16,D.Frame^);
    Exit;
  B1348:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1352;
    D.Enter(16,D.Frame^);
    Exit;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1356;
    D.Enter(16,D.Frame^);
    Exit;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 1360;
    D.Enter(16,D.Frame^);
    Exit;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 1364;
    D.Enter(16,D.Frame^);
    Exit;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 1368;
    D.Enter(16,D.Frame^);
    Exit;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1422); goto B1422 end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1389;
    D.Enter(16,D.Frame^);
    Exit;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1393;
    D.Enter(16,D.Frame^);
    Exit;
  B1393:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1397;
    D.Enter(16,D.Frame^);
    Exit;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1401;
    D.Enter(16,D.Frame^);
    Exit;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1408;
    D.Enter(14,D.Frame^);
    Exit;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1385); goto B1385 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1323); goto B1323 end else begin D.Step(1431); goto B1431 end;
  B1431:
    D.ResultWord(789);
    PC := 1436;
    D.Enter(16,D.Frame^);
    Exit;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1440;
    D.Enter(16,D.Frame^);
    Exit;
  B1440:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := LongInt(Int64(v4) + (7));
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1466;
    D.Enter(14,D.Frame^);
    Exit;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1470;
    D.Enter(16,D.Frame^);
    Exit;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1473;
    D.Enter(16,D.Frame^);
    Exit;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1477;
    D.Enter(16,D.Frame^);
    Exit;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1481;
    D.Enter(16,D.Frame^);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1485;
    D.Enter(16,D.Frame^);
    Exit;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1492;
    D.Enter(14,D.Frame^);
    Exit;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1501); goto B1501 end;
  B1501:
    D.ResultWord(666);
    PC := 1506;
    D.Enter(16,D.Frame^);
    Exit;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1510;
    D.Enter(16,D.Frame^);
    Exit;
  B1510:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1608); goto B1608 end else begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v5) * (3));
    v7 := LongInt(Int64(v6) + (9));
    D.ResultWord(v7);
    PC := 1539;
    D.Enter(16,D.Frame^);
    Exit;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1544;
    D.Enter(14,D.Frame^);
    Exit;
  B1544:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1548;
    D.Enter(16,D.Frame^);
    Exit;
  B1548:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1552;
    D.Enter(16,D.Frame^);
    Exit;
  B1552:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1556;
    D.Enter(16,D.Frame^);
    Exit;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1560;
    D.Enter(16,D.Frame^);
    Exit;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 1564;
    D.Enter(16,D.Frame^);
    Exit;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (9));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1599); goto B1599 end else begin D.Step(1581); goto B1581 end;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1585;
    D.Enter(16,D.Frame^);
    Exit;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1581); goto B1581 end else begin D.Step(1599); goto B1599 end;
  B1599:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1522); goto B1522 end else begin D.Step(1608); goto B1608 end;
  B1608:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1613); goto B1613 end;
  B1613:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 1622;
    D.Invoke(D.Target(1),12);
    Exit;
  B1622:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1626;
    D.Enter(11,D.Frame^);
    Exit;
  B1626:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    v4 := D.Words[D.Global(5)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 1637;
    D.Invoke(D.Target(1),10);
    Exit;
  B1637:
    PC := 1640;
    D.Invoke(D.Target(1),1);
    Exit;
  B1640:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 1647;
    D.Invoke(D.Target(1),6);
    Exit;
  B1647:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1651;
    D.Enter(11,D.Frame^);
    Exit;
  B1651:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1655;
    D.Invoke(D.Target(1),2);
    Exit;
  B1655:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1659;
    D.Enter(11,D.Frame^);
    Exit;
  B1659:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1660, B1696, B1704, B1708, B1718, B1725, B1727, B1729, B1732, B1738, B1740, B1743, B1755, B1758, B1764, B1769, B1771, B1775, B1779, B1783, B1787, B1795, B1799, B1809, B1811, B1828, B1830, B1834, B1838, B1842, B1852, B1859, B1873, B1877, B1881, B1890, B1898, B1915, B1924, B1928, B1938, B1940, B1957, B1959, B1963, B1967, B1971, B1976, B1990, B1996, B2006, B2010, B2014;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1660: goto B1660;
      1696: goto B1696;
      1704: goto B1704;
      1708: goto B1708;
      1718: goto B1718;
      1725: goto B1725;
      1727: goto B1727;
      1729: goto B1729;
      1732: goto B1732;
      1738: goto B1738;
      1740: goto B1740;
      1743: goto B1743;
      1755: goto B1755;
      1758: goto B1758;
      1764: goto B1764;
      1769: goto B1769;
      1771: goto B1771;
      1775: goto B1775;
      1779: goto B1779;
      1783: goto B1783;
      1787: goto B1787;
      1795: goto B1795;
      1799: goto B1799;
      1809: goto B1809;
      1811: goto B1811;
      1828: goto B1828;
      1830: goto B1830;
      1834: goto B1834;
      1838: goto B1838;
      1842: goto B1842;
      1852: goto B1852;
      1859: goto B1859;
      1873: goto B1873;
      1877: goto B1877;
      1881: goto B1881;
      1890: goto B1890;
      1898: goto B1898;
      1915: goto B1915;
      1924: goto B1924;
      1928: goto B1928;
      1938: goto B1938;
      1940: goto B1940;
      1957: goto B1957;
      1959: goto B1959;
      1963: goto B1963;
      1967: goto B1967;
      1971: goto B1971;
      1976: goto B1976;
      1990: goto B1990;
      1996: goto B1996;
      2006: goto B2006;
      2010: goto B2010;
      2014: goto B2014;
    else D.Trap('invalid continuation') end;
  B1660:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := 3+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v5,v6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v9,v12);
    v13 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v13,31)] := Byte(0);
    PC := 1696;
    D.Invoke(D.Target(1),1);
    Exit;
  B1696:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1704;
    D.Invoke(D.Target(1),4);
    Exit;
  B1704:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1708;
    D.Enter(11,D.Frame^);
    Exit;
  B1708:
    D.Words[D.Global(5)] := 1024;
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 1718;
    D.Enter(15,D.Frame^);
    Exit;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 334);
    if v2=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1725); goto B1725 end;
  B1725:
    PC := 1727;
    D.Enter(17,D.Frame^);
    Exit;
  B1727:
    D.ResultWord(7);
    PC := 1729;
    D.Enter(13,D.Frame^);
    Exit;
  B1729:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 1732;
    D.Enter(15,D.Frame^);
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 145);
    if v2=0 then begin D.Step(1740); goto B1740 end else begin D.Step(1738); goto B1738 end;
  B1738:
    PC := 1740;
    D.Enter(17,D.Frame^);
    Exit;
  B1740:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 1743;
    D.Enter(15,D.Frame^);
    Exit;
  B1743:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2006); goto B2006 end else begin D.Step(1755); goto B1755 end;
  B1755:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 1758;
    D.Enter(15,D.Frame^);
    Exit;
  B1758:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1764;
    D.Invoke(D.Target(4),1);
    Exit;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1769;
    D.Enter(12,D.Frame^);
    Exit;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1771;
    D.Enter(15,D.Frame^);
    Exit;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1775;
    D.Enter(15,D.Frame^);
    Exit;
  B1775:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1779;
    D.Enter(15,D.Frame^);
    Exit;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1783;
    D.Enter(15,D.Frame^);
    Exit;
  B1783:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 1787;
    D.Enter(15,D.Frame^);
    Exit;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1924); goto B1924 end else begin D.Step(1795); goto B1795 end;
  B1795:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 1799;
    D.Enter(15,D.Frame^);
    Exit;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) * (5));
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1811); goto B1811 end else begin D.Step(1809); goto B1809 end;
  B1809:
    PC := 1811;
    D.Enter(17,D.Frame^);
    Exit;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1828); goto B1828 end;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1830;
    D.Enter(15,D.Frame^);
    Exit;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1834;
    D.Enter(15,D.Frame^);
    Exit;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1838;
    D.Enter(15,D.Frame^);
    Exit;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 1842;
    D.Enter(15,D.Frame^);
    Exit;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1852;
    D.Invoke(D.Target(4),1);
    Exit;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) * (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1859;
    D.Enter(12,D.Frame^);
    Exit;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1828); goto B1828 end else begin D.Step(1873); goto B1873 end;
  B1873:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1877;
    D.Invoke(D.Target(1),2);
    Exit;
  B1877:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1881;
    D.Enter(11,D.Frame^);
    Exit;
  B1881:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1890;
    D.Invoke(D.Target(4),1);
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1898;
    D.Invoke(D.Target(3),1);
    Exit;
  B1898:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1915;
    D.Invoke(D.Target(4),3);
    Exit;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (5));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 1928;
    D.Enter(15,D.Frame^);
    Exit;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) * (5));
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1938); goto B1938 end;
  B1938:
    PC := 1940;
    D.Enter(17,D.Frame^);
    Exit;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1990); goto B1990 end else begin D.Step(1957); goto B1957 end;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1959;
    D.Enter(15,D.Frame^);
    Exit;
  B1959:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1963;
    D.Enter(15,D.Frame^);
    Exit;
  B1963:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1967;
    D.Enter(15,D.Frame^);
    Exit;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 1971;
    D.Enter(15,D.Frame^);
    Exit;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) * (3));
    D.ResultWord(v3);
    PC := 1976;
    D.Enter(13,D.Frame^);
    Exit;
  B1976:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1957); goto B1957 end else begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1996;
    D.Invoke(D.Target(4),3);
    Exit;
  B1996:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1755); goto B1755 end else begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 2010;
    D.Invoke(D.Target(1),2);
    Exit;
  B2010:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2014;
    D.Enter(11,D.Frame^);
    Exit;
  B2014:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2016, B2022;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2016: goto B2016;
      2022: goto B2022;
    else D.Trap('invalid continuation') end;
  B2016:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 2022;
    D.Invoke(D.Target(4),1);
    Exit;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v8)+2)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v12)+4)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v14)+10)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v16)+11)] := 0;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v18)+12)] := 0;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := LongInt(Int64(v20) + (6));
    v22 := D.Pool()+3;
    D.ForwardWords(v21,v22,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2068, B2079, B2125, B2133, B2149;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2068: goto B2068;
      2079: goto B2079;
      2125: goto B2125;
      2133: goto B2133;
      2149: goto B2149;
    else D.Trap('invalid continuation') end;
  B2068:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 2079;
    D.Invoke(D.Target(4),1);
    Exit;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v8)+2)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v12)+5)] := 0;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v14)+6)] := 0;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) + (7));
    v18 := D.Pool()+3;
    D.ForwardWords(v17,v18,2);
    v19 := D.Check(D.Frame^+6);
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (1));
    D.ResultWord(v19);
    D.ResultWord(v22);
    PC := 2125;
    D.Invoke(D.Target(4),1);
    Exit;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2133;
    D.Invoke(D.Target(3),1);
    Exit;
  B2133:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2149;
    D.Invoke(D.Target(4),3);
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2157, B2174, B2186, B2203, B2220, B2223, B2228, B2234, B2252, B2260, B2278, B2291, B2299, B2302, B2320, B2329, B2334, B2342, B2345, B2351;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2157: goto B2157;
      2174: goto B2174;
      2186: goto B2186;
      2203: goto B2203;
      2220: goto B2220;
      2223: goto B2223;
      2228: goto B2228;
      2234: goto B2234;
      2252: goto B2252;
      2260: goto B2260;
      2278: goto B2278;
      2291: goto B2291;
      2299: goto B2299;
      2302: goto B2302;
      2320: goto B2320;
      2329: goto B2329;
      2334: goto B2334;
      2342: goto B2342;
      2345: goto B2345;
      2351: goto B2351;
    else D.Trap('invalid continuation') end;
  B2157:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2174;
    D.Invoke(D.Target(4),1);
    Exit;
  B2174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) * (3));
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 2186;
    D.Invoke(D.Target(4),3);
    Exit;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2252); goto B2252 end else begin D.Step(2203); goto B2203 end;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v7 <> v9);
    if v10=0 then begin D.Step(2223); goto B2223 end else begin D.Step(2220); goto B2220 end;
  B2220:
    D.Trap('TRAP 72');
    Exit;
  B2223:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2228;
    D.Enter(2,D.Frame^);
    Exit;
  B2228:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2234;
    D.Invoke(D.Target(4),1);
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2203); goto B2203 end else begin D.Step(2252); goto B2252 end;
  B2252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2260;
    D.Invoke(D.Target(4),3);
    Exit;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(2320); goto B2320 end else begin D.Step(2291); goto B2291 end;
  B2291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(2302); goto B2302 end else begin D.Step(2299); goto B2299 end;
  B2299:
    D.Trap('TRAP 72');
    Exit;
  B2302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>65535) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(2320); goto B2320 end;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2278); goto B2278 end else begin D.Step(2329); goto B2329 end;
  B2329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2334;
    D.Invoke(D.Target(4),3);
    Exit;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(2345); goto B2345 end else begin D.Step(2342); goto B2342 end;
  B2342:
    D.Trap('TRAP 72');
    Exit;
  B2345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2351;
    D.Invoke(D.Target(4),3);
    Exit;
  B2351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    Dec(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2359, B2380, B2423, B2464, B2470, B2479, B2488, B2496, B2514;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2359: goto B2359;
      2380: goto B2380;
      2423: goto B2423;
      2464: goto B2464;
      2470: goto B2470;
      2479: goto B2479;
      2488: goto B2488;
      2496: goto B2496;
      2514: goto B2514;
    else D.Trap('invalid continuation') end;
  B2359:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(3) * (v5));
    v7 := LongInt(Int64(9) + (v6));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2380;
    D.Invoke(D.Target(4),1);
    Exit;
  B2380:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v11) + (4));
    v13 := D.Pool()+3;
    D.ForwardWords(v12,v13,2);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+9)];
    D.Words[D.Check(Int64(v15)+8)] := v17;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(Int64(v19)+8)];
    v21 := LongInt(Int64(v20) - (1));
    D.Words[D.Check(D.Frame^+11)] := v21;
    v22 := Ord(v21 >= 0);
    if v22=0 then begin D.Step(2479); goto B2479 end else begin D.Step(2423); goto B2423 end;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (9));
    v10 := D.Words[D.Check(D.Frame^+9)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Check(Int64(v9)+Int64(v10)*3);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) + (9));
    v17 := D.Words[D.Check(D.Frame^+9)];
    if (v17<0) or (v17>255) then D.Trap('range');
    v18 := D.Check(Int64(v16)+Int64(v17)*3);
    D.Words[D.Check(Int64(v18)+1)] := 2147483520;
    v19 := D.Check(D.Frame^+8);
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 2464;
    D.Enter(2,D.Frame^);
    Exit;
  B2464:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2470;
    D.Enter(6,D.Frame^);
    Exit;
  B2470:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2423); goto B2423 end else begin D.Step(2479); goto B2479 end;
  B2479:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2488;
    D.Invoke(D.Target(4),1);
    Exit;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2496;
    D.Invoke(D.Target(3),1);
    Exit;
  B2496:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2514;
    D.Invoke(D.Target(4),3);
    Exit;
  B2514:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (3));
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2522, B2538, B2547, B2584, B2602, B2620, B2689;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      2522: goto B2522;
      2538: goto B2538;
      2547: goto B2547;
      2584: goto B2584;
      2602: goto B2602;
      2620: goto B2620;
      2689: goto B2689;
    else D.Trap('invalid continuation') end;
  B2522:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) * (5));
    v7 := LongInt(Int64(10) + (v6));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 2538;
    D.Invoke(D.Target(4),1);
    Exit;
  B2538:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2547;
    D.Invoke(D.Target(4),1);
    Exit;
  B2547:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Pool()+3;
    D.ForwardWords(v7,v8,2);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+7)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v12)+8)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v20);
    PC := 2584;
    D.Invoke(D.Target(3),1);
    Exit;
  B2584:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2602;
    D.Invoke(D.Target(4),3);
    Exit;
  B2602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (5));
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2620); goto B2620 end;
  B2620:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*5);
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^+8)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*5);
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) + (10));
    v14 := D.Words[D.Check(D.Frame^+8)];
    if (v14<0) or (v14>255) then D.Trap('range');
    v15 := D.Check(Int64(v13)+Int64(v14)*5);
    D.Words[D.Check(Int64(v15)+2)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v17) + (10));
    v19 := D.Words[D.Check(D.Frame^+8)];
    if (v19<0) or (v19>255) then D.Trap('range');
    v20 := D.Check(Int64(v18)+Int64(v19)*5);
    D.Words[D.Check(Int64(v20)+3)] := 0;
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(Int64(v22) + (10));
    v24 := D.Words[D.Check(D.Frame^+8)];
    if (v24<0) or (v24>255) then D.Trap('range');
    v25 := D.Check(Int64(v23)+Int64(v24)*5);
    D.Words[D.Check(Int64(v25)+4)] := 0;
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := LongInt(Int64(v26) + (1));
    D.Words[D.Check(D.Frame^+8)] := v27;
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := Ord(v27 > v28);
    if v29=0 then begin D.Step(2620); goto B2620 end else begin D.Step(2689); goto B2689 end;
  B2689:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2690, B2706, B2709, B2715, B2718, B2734, B2737, B2743, B2746, B2755, B2763, B2768, B2769, B2775, B2778, B2787, B2801, B2813, B2821, B2824, B2842, B2851, B2857, B2869, B2879, B2883, B2894, B2909;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2690: goto B2690;
      2706: goto B2706;
      2709: goto B2709;
      2715: goto B2715;
      2718: goto B2718;
      2734: goto B2734;
      2737: goto B2737;
      2743: goto B2743;
      2746: goto B2746;
      2755: goto B2755;
      2763: goto B2763;
      2768: goto B2768;
      2769: goto B2769;
      2775: goto B2775;
      2778: goto B2778;
      2787: goto B2787;
      2801: goto B2801;
      2813: goto B2813;
      2821: goto B2821;
      2824: goto B2824;
      2842: goto B2842;
      2851: goto B2851;
      2857: goto B2857;
      2869: goto B2869;
      2879: goto B2879;
      2883: goto B2883;
      2894: goto B2894;
      2909: goto B2909;
    else D.Trap('invalid continuation') end;
  B2690:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2709); goto B2709 end else begin D.Step(2706); goto B2706 end;
  B2706:
    D.Trap('TRAP 72');
    Exit;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(2718); goto B2718 end else begin D.Step(2715); goto B2715 end;
  B2715:
    D.Trap('TRAP 72');
    Exit;
  B2718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(2737); goto B2737 end else begin D.Step(2734); goto B2734 end;
  B2734:
    D.Trap('TRAP 72');
    Exit;
  B2737:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2746); goto B2746 end else begin D.Step(2743); goto B2743 end;
  B2743:
    D.Trap('TRAP 72');
    Exit;
  B2746:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2755;
    D.Invoke(D.Target(4),1);
    Exit;
  B2755:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2763); goto B2763 end;
  B2763:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2769); goto B2769 end else begin D.Step(2768); goto B2768 end;
  B2768:
    D.ReturnFrame();
    Exit;
  B2769:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(2778); goto B2778 end else begin D.Step(2775); goto B2775 end;
  B2775:
    D.Trap('TRAP 72');
    Exit;
  B2778:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2787;
    D.Invoke(D.Target(4),1);
    Exit;
  B2787:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2851); goto B2851 end else begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2842); goto B2842 end else begin D.Step(2813); goto B2813 end;
  B2813:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(2824); goto B2824 end else begin D.Step(2821); goto B2821 end;
  B2821:
    D.Trap('TRAP 72');
    Exit;
  B2824:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    if (v5<0) or (v5>65535) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(2842); goto B2842 end;
  B2842:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2801); goto B2801 end else begin D.Step(2851); goto B2851 end;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2857;
    D.Invoke(D.Target(4),3);
    Exit;
  B2857:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2869); goto B2869 end;
  B2869:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Pool()+3;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2879); goto B2879 end;
  B2879:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2883;
    D.Enter(3,D.Frame^);
    Exit;
  B2883:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2894;
    D.Invoke(D.Target(3),1);
    Exit;
  B2894:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2909;
    D.Invoke(D.Target(4),3);
    Exit;
  B2909:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2917;
  begin
    case PC of
      2917: goto B2917;
    else D.Trap('invalid continuation') end;
  B2917:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    80..207: Routine10;
    208..224: Routine11;
    225..289: Routine12;
    290..338: Routine13;
    339..403: Routine14;
    404..430: Routine15;
    443..469: Routine16;
    481..485: Routine17;
    486..540: Routine18;
    541..595: Routine19;
    596..1248: Routine7;
    1250..1659: Routine9;
    1660..2014: Routine8;
    2016..2022: Routine1;
    2068..2149: Routine2;
    2157..2351: Routine3;
    2359..2514: Routine4;
    2522..2689: Routine5;
    2690..2909: Routine6;
    2917..2917: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
