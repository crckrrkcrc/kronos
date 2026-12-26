unit ExAot782_WMFiles;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wordmaker/WMFiles.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init782(var Image: TCodeModule);
procedure Run782(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init782(var Image: TCodeModule);
  const DataBytes: array[0..127] of Byte = (
    87,77,70,105,108,101,115,0,70,105,108,101,32,110,97,109,101,32,116,111,111,32,108,111,110,103,0,0,16,4,0,0,
    18,4,0,0,26,4,0,0,109,0,0,0,76,0,0,0,124,1,0,0,196,1,0,0,213,1,0,0,22,2,0,0,
    29,2,0,0,204,2,0,0,12,1,0,0,74,1,0,0,75,3,0,0,108,3,0,0,237,3,0,0,187,0,0,0,
    196,0,0,0,1,1,0,0,26,1,0,0,145,3,0,0,3,0,0,0,13,4,0,0,2,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'WMFiles'; Path := Name+'.pas';
    Pool := 9; Procs := 19; Code := Procs;
    Multi := 2; Extra := 1058;
    Globals := 15; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 847;
    Imports[1].Target := 845;
    Imports[2].Target := 852;
    Imports[3].Target := 843;
    Imports[4].Target := 872;
    Imports[5].Target := 844;
    Imports[6].Target := 781;
    Imports[7].Target := 783;
  end end;

procedure Run782(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B76, B86, B108;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      76: goto B76;
      86: goto B86;
      108: goto B108;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(86); goto B86 end else begin D.Step(108); goto B108 end;
  B108:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B109, B123, B128, B134, B136, B146, B152, B160, B164, B186;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      109: goto B109;
      123: goto B123;
      128: goto B128;
      134: goto B134;
      136: goto B136;
      146: goto B146;
      152: goto B152;
      160: goto B160;
      164: goto B164;
      186: goto B186;
    else D.Trap('invalid continuation') end;
  B109:
    D.Reserve(5);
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
    D.Words[D.Check(D.Frame^+8)] := 31;
    begin D.Step(123); goto B123 end;
  B123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(134); goto B134 end end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Argument();
    if v1=0 then begin D.Step(146); goto B146 end else begin D.Step(136); goto B136 end;
  B136:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B146:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 31);
    if v2=0 then begin D.Step(164); goto B164 end else begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 160;
    D.Invoke(D.Target(8),5);
    Exit;
  B160:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B164:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(123); goto B123 end else begin D.Step(186); goto B186 end;
  B186:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B187;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      187: goto B187;
    else D.Trap('invalid continuation') end;
  B187:
    D.Reserve(2);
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
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B196, B210, B223, B225, B227, B244, B246, B248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      196: goto B196;
      210: goto B210;
      223: goto B223;
      225: goto B225;
      227: goto B227;
      244: goto B244;
      246: goto B246;
      248: goto B248;
    else D.Trap('invalid continuation') end;
  B196:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Cardinal(v5) shl (12 and 31));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := Ord(v7 > 4096);
    if v8=0 then begin D.Step(227); goto B227 end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(4096);
    PC := 223;
    D.Invoke(D.Target(5),11);
    Exit;
  B223:
    v1 := D.Argument();
    if v1=0 then begin D.Step(248); goto B248 end else begin D.Step(225); goto B225 end;
  B225:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B227:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (12));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Cardinal(v10) shl (12 and 31));
    v12 := LongInt(Int64(v8) - (v11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v12);
    PC := 244;
    D.Invoke(D.Target(5),11);
    Exit;
  B244:
    v1 := D.Argument();
    if v1=0 then begin D.Step(248); goto B248 end else begin D.Step(246); goto B246 end;
  B246:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B248:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B257, B262, B264, B266;
  var v1, v2: LongInt;
  begin
    case PC of
      257: goto B257;
      262: goto B262;
      264: goto B264;
      266: goto B266;
    else D.Trap('invalid continuation') end;
  B257:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    PC := 262;
    D.Invoke(D.Target(5),3);
    Exit;
  B262:
    v1 := D.Argument();
    if v1=0 then begin D.Step(266); goto B266 end else begin D.Step(264); goto B264 end;
  B264:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B266:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B268;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      268: goto B268;
    else D.Trap('invalid continuation') end;
  B268:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) + (4));
    D.Bytes[D.ByteIndex(v3,0)] := Byte(0);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B282, B291, B299, B302, B304, B306, B317, B319, B321;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      282: goto B282;
      291: goto B291;
      299: goto B299;
      302: goto B302;
      304: goto B304;
      306: goto B306;
      317: goto B317;
      319: goto B319;
      321: goto B321;
    else D.Trap('invalid continuation') end;
  B282:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(306); goto B306 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(306); goto B306 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 302;
    D.Enter(16,D.Frame^);
    Exit;
  B302:
    v1 := D.Argument();
    if v1=0 then begin D.Step(306); goto B306 end else begin D.Step(304); goto B304 end;
  B304:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B306:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (12));
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 317;
    D.Invoke(D.Target(5),12);
    Exit;
  B317:
    v1 := D.Argument();
    if v1=0 then begin D.Step(321); goto B321 end else begin D.Step(319); goto B319 end;
  B319:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B321:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B330, B346, B351, B353, B355, B360, B362, B364, B367;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      330: goto B330;
      346: goto B346;
      351: goto B351;
      353: goto B353;
      355: goto B355;
      360: goto B360;
      362: goto B362;
      364: goto B364;
      367: goto B367;
    else D.Trap('invalid continuation') end;
  B330:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Cardinal(v3) shl (12 and 31));
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v2)+3)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v9 > 0);
    if v10=0 then begin D.Step(364); goto B364 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 351;
    D.Enter(17,D.Frame^);
    Exit;
  B351:
    v1 := D.Argument();
    if v1=0 then begin D.Step(355); goto B355 end else begin D.Step(353); goto B353 end;
  B353:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B355:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 360;
    D.Enter(15,D.Frame^);
    Exit;
  B360:
    v1 := D.Argument();
    if v1=0 then begin D.Step(367); goto B367 end else begin D.Step(362); goto B362 end;
  B362:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B364:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) + (12));
    D.Bytes[D.ByteIndex(v3,4096)] := Byte(0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B380, B402, B404, B406, B424, B432, B434, B436, B438, B450;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      380: goto B380;
      402: goto B402;
      404: goto B404;
      406: goto B406;
      424: goto B424;
      432: goto B432;
      434: goto B434;
      436: goto B436;
      438: goto B438;
      450: goto B450;
    else D.Trap('invalid continuation') end;
  B380:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (4));
    D.ForwardWords(v2,v4,8);
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Token(0,14);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    PC := 402;
    D.Invoke(D.Target(5),5);
    Exit;
  B402:
    v1 := D.Argument();
    if v1=0 then begin D.Step(406); goto B406 end else begin D.Step(404); goto B404 end;
  B404:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B406:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) + (12));
    D.Bytes[D.ByteIndex(v3,4096)] := Byte(0);
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 424;
    D.Invoke(D.Target(5),9);
    Exit;
  B424:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(438); goto B438 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 434;
    D.Enter(15,D.Frame^);
    Exit;
  B434:
    v1 := D.Argument();
    if v1=0 then begin D.Step(450); goto B450 end else begin D.Step(436); goto B436 end;
  B436:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B438:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (12));
    D.Bytes[D.ByteIndex(v4,0)] := Byte(0);
    begin D.Step(450); goto B450 end;
  B450:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B452, B457, B459, B461;
  var v1, v2: LongInt;
  begin
    case PC of
      452: goto B452;
      457: goto B457;
      459: goto B459;
      461: goto B461;
    else D.Trap('invalid continuation') end;
  B452:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    PC := 457;
    D.Invoke(D.Target(5),3);
    Exit;
  B457:
    v1 := D.Argument();
    if v1=0 then begin D.Step(461); goto B461 end else begin D.Step(459); goto B459 end;
  B459:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B461:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B469, B482, B487, B489, B494, B497, B499, B512, B516, B518, B523, B526, B528, B533;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      469: goto B469;
      482: goto B482;
      487: goto B487;
      489: goto B489;
      494: goto B494;
      497: goto B497;
      499: goto B499;
      512: goto B512;
      516: goto B516;
      518: goto B518;
      523: goto B523;
      526: goto B526;
      528: goto B528;
      533: goto B533;
    else D.Trap('invalid continuation') end;
  B469:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Cardinal(v5) shl (12 and 31));
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) + (v8));
    D.ResultWord(v3);
    D.ResultWord(v9);
    PC := 482;
    D.Invoke(D.Target(5),10);
    Exit;
  B482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 487;
    D.Enter(17,D.Frame^);
    Exit;
  B487:
    v1 := D.Argument();
    if v1=0 then begin D.Step(499); goto B499 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 494;
    D.Invoke(D.Target(5),2);
    Exit;
  B494:
    PC := 497;
    D.Invoke(D.Target(1),22);
    Exit;
  B497:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B499:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(31);
    D.SaveValues();
    D.ResultWord(98);
    PC := 512;
    D.Invoke(D.Target(7),4);
    Exit;
  B512:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 516;
    D.Invoke(D.Target(4),6);
    Exit;
  B516:
    v1 := D.Argument();
    if v1=0 then begin D.Step(528); goto B528 end else begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 523;
    D.Invoke(D.Target(5),2);
    Exit;
  B523:
    PC := 526;
    D.Invoke(D.Target(1),22);
    Exit;
  B526:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B528:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 533;
    D.Invoke(D.Target(5),2);
    Exit;
  B533:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B534, B540;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      534: goto B534;
      540: goto B540;
    else D.Trap('invalid continuation') end;
  B534:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 540;
    D.Invoke(D.Target(5),2);
    Exit;
  B540:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B541, B578, B583, B605, B617, B619, B627, B646, B668, B694, B700, B702, B710, B714;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      541: goto B541;
      578: goto B578;
      583: goto B583;
      605: goto B605;
      617: goto B617;
      619: goto B619;
      627: goto B627;
      646: goto B646;
      668: goto B668;
      694: goto B694;
      700: goto B700;
      702: goto B702;
      710: goto B710;
      714: goto B714;
    else D.Trap('invalid continuation') end;
  B541:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if (v5<0) or (v5>4097) then D.Trap('range');
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(4096) - (v9));
    if (v10<0) or (v10>4096) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v12) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v11,0)];
    if (v13<0) or (v13>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v13;
    begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(646); goto B646 end else begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (12));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.ResultWord(v6);
    D.ResultWord(4096);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 605;
    D.Invoke(D.Target(2),16);
    Exit;
  B605:
    D.Release(3);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 617;
    D.Enter(17,D.Frame^);
    Exit;
  B617:
    v1 := D.Argument();
    if v1=0 then begin D.Step(627); goto B627 end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B627:
    D.Words[D.Check(D.Frame^+9)] := 4096;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(578); goto B578 end;
  B646:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (12));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.ResultWord(v6);
    D.ResultWord(4096);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 668;
    D.Invoke(D.Target(2),16);
    Exit;
  B668:
    D.Release(3);
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (12));
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if (v7<0) or (v7>4096) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(0);
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v9 = 4095);
    if v10=0 then begin D.Step(710); goto B710 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 700;
    D.Enter(17,D.Frame^);
    Exit;
  B700:
    v1 := D.Argument();
    if v1=0 then begin D.Step(714); goto B714 end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B710:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (2));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(714); goto B714 end;
  B714:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B716, B723, B737, B741, B743, B751, B753, B755, B762, B766, B785, B790, B794, B797, B802, B808, B811, B813, B820, B824, B835;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      716: goto B716;
      723: goto B723;
      737: goto B737;
      741: goto B741;
      743: goto B743;
      751: goto B751;
      753: goto B753;
      755: goto B755;
      762: goto B762;
      766: goto B766;
      785: goto B785;
      790: goto B790;
      794: goto B794;
      797: goto B797;
      802: goto B802;
      808: goto B808;
      811: goto B811;
      813: goto B813;
      820: goto B820;
      824: goto B824;
      835: goto B835;
    else D.Trap('invalid continuation') end;
  B716:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := LongInt(Cardinal(v3) shl (12 and 31));
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := Ord(v7 >= v9);
    if v10=0 then begin D.Step(743); goto B743 end else begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(835); goto B835 end else begin D.Step(741); goto B741 end;
  B741:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B743:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4096);
    if v3=0 then begin D.Step(766); goto B766 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 753;
    D.Enter(15,D.Frame^);
    Exit;
  B753:
    v1 := D.Argument();
    if v1=0 then begin D.Step(766); goto B766 end else begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(29);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 762;
    D.Invoke(D.Target(1),11);
    Exit;
  B762:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B766:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if (v4<0) or (v4>4096) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := LongInt(Int64(v6) + (2));
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := Ord(v8=0);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(794); goto B794 end end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(794); goto B794 end end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 30);
    D.ResultWord(v2);
    begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(835); goto B835 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(723); goto B723 end else begin D.Step(802); goto B802 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 255);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(811); goto B811 end end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Argument();
    if v1=0 then begin D.Step(824); goto B824 end else begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 820;
    D.Invoke(D.Target(1),11);
    Exit;
  B820:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B824:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v5);
    begin D.Step(723); goto B723 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B843, B857, B863, B865, B867, B875;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      843: goto B843;
      857: goto B857;
      863: goto B863;
      865: goto B865;
      867: goto B867;
      875: goto B875;
    else D.Trap('invalid continuation') end;
  B843:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(867); goto B867 end else begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(865); goto B865 end else begin D.Step(863); goto B863 end;
  B863:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B865:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B867:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 875;
    D.Invoke(D.Target(4),7);
    Exit;
  B875:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B876, B885, B888, B890, B902;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      876: goto B876;
      885: goto B885;
      888: goto B888;
      890: goto B890;
      902: goto B902;
    else D.Trap('invalid continuation') end;
  B876:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 885;
    D.Invoke(D.Target(6),1);
    Exit;
  B885:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(890); goto B890 end else begin D.Step(888); goto B888 end;
  B888:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B890:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 902;
    D.Invoke(D.Target(6),1);
    Exit;
  B902:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Argument();
    v5 := D.Bytes[D.ByteIndex(v4,v3)];
    v6 := Ord(v5 = 47);
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B913, B922, B923, B930, B938, B940, B945, B951, B953, B955, B963, B972, B977, B987, B992, B1001;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      913: goto B913;
      922: goto B922;
      923: goto B923;
      930: goto B930;
      938: goto B938;
      940: goto B940;
      945: goto B945;
      951: goto B951;
      953: goto B953;
      955: goto B955;
      963: goto B963;
      972: goto B972;
      977: goto B977;
      987: goto B987;
      992: goto B992;
      1001: goto B1001;
    else D.Trap('invalid continuation') end;
  B913:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(923); goto B923 end else begin D.Step(922); goto B922 end;
  B922:
    D.ReturnFrame();
    Exit;
  B923:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(2) * (v2));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(940); goto B940 end else begin D.Step(930); goto B930 end;
  B930:
    v1 := -(1);
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 938;
    D.Invoke(D.Target(1),11);
    Exit;
  B938:
    D.Words[D.Global(4)] := 0;
    begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Global(4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(953); goto B953 end else begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 951;
    D.Invoke(D.Target(8),5);
    Exit;
  B951:
    begin D.Step(1001); goto B1001 end;
  B953:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(977); goto B977 end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 972;
    D.Invoke(D.Target(8),2);
    Exit;
  B972:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(955); goto B955 end;
  B977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 31;
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(1001); goto B1001 end else begin D.Step(987); goto B987 end;
  B987:
    D.ResultWord(32);
    PC := 992;
    D.Invoke(D.Target(8),2);
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(987); goto B987 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1005, B1020, B1032, B1037, B1040, B1042, B1045, B1047;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1005: goto B1005;
      1020: goto B1020;
      1032: goto B1032;
      1037: goto B1037;
      1040: goto B1040;
      1042: goto B1042;
      1045: goto B1045;
      1047: goto B1047;
    else D.Trap('invalid continuation') end;
  B1005:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+7;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.Words[D.Global(4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v5;
    begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 1032;
    D.Invoke(D.Target(4),8);
    Exit;
  B1032:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1047); goto B1047 end else begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1040:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1045;
    D.Enter(18,D.Frame^);
    Exit;
  B1045:
    begin D.Step(1020); goto B1020 end;
  B1047:
    v1 := D.Argument();
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1050;
  var v1, v2: LongInt;
  begin
    case PC of
      1050: goto B1050;
    else D.Trap('invalid continuation') end;
  B1050:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (4));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..108: Routine2;
    109..186: Routine1;
    187..187: Routine14;
    196..248: Routine15;
    257..266: Routine16;
    268..268: Routine9;
    282..321: Routine17;
    330..367: Routine10;
    380..450: Routine3;
    452..461: Routine4;
    469..533: Routine5;
    534..540: Routine6;
    541..714: Routine7;
    716..835: Routine8;
    843..875: Routine11;
    876..902: Routine12;
    913..1001: Routine18;
    1005..1047: Routine13;
    1050..1050: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
