unit ExAot3_Shell;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/Shell.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init3(var Image: TCodeModule);
procedure Run3(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init3(var Image: TCodeModule);
  const DataBytes: array[0..1955] of Byte = (
    83,104,101,108,108,0,0,0,110,111,116,32,112,97,114,101,100,32,100,101,108,105,109,101,116,101,114,92,110,0,0,0,
    35,110,111,32,109,101,109,111,114,121,92,110,0,0,0,0,37,115,92,110,0,0,0,0,35,37,115,40,37,115,41,58,
    32,37,37,115,92,110,0,0,114,117,110,0,103,111,32,116,111,0,0,0,101,110,118,0,0,0,0,0,0,0,0,0,
    35,37,115,32,37,115,58,32,37,37,115,92,110,0,0,0,35,37,115,58,32,37,37,115,92,110,0,0,50,5,0,0,
    58,5,0,0,66,5,0,0,72,73,83,84,79,82,89,0,37,115,92,110,0,0,0,0,35,110,111,32,104,105,115,116,
    111,114,121,92,110,0,0,0,35,65,87,65,75,69,32,37,100,92,110,0,92,110,35,66,82,69,65,75,92,110,0,0,
    92,110,35,84,65,83,75,32,37,100,58,32,32,72,65,76,84,40,37,104,104,41,32,37,37,115,92,110,0,0,0,0,
    92,110,35,84,65,83,75,32,37,100,58,32,32,84,82,65,80,40,37,104,104,41,32,37,37,115,92,110,0,0,0,0,
    37,48,52,100,32,32,0,0,43,32,0,0,32,32,0,0,37,45,52,115,32,0,0,0,110,101,119,0,37,45,52,115,
    32,0,0,0,108,111,97,100,0,0,0,0,37,45,52,115,32,0,0,0,32,32,32,32,0,0,0,0,37,45,52,115,
    32,0,0,0,114,117,110,0,37,45,52,115,32,0,0,0,115,116,111,112,0,0,0,0,37,45,52,115,32,0,0,0,
    107,105,108,108,0,0,0,0,42,42,37,100,42,42,32,0,37,45,53,115,0,0,0,0,32,37,48,51,100,32,0,0,
    32,37,45,53,115,32,32,0,32,32,37,48,51,100,32,32,32,0,0,0,37,51,100,75,43,37,48,52,100,32,32,0,
    37,45,49,48,115,32,32,0,37,45,49,48,115,32,32,0,0,0,0,0,37,45,49,50,115,32,32,0,37,45,49,50,
    115,32,32,0,0,0,0,0,37,115,0,0,37,115,0,0,77,7,0,0,112,7,0,0,147,7,0,0,147,7,0,0,
    182,7,0,0,217,7,0,0,252,7,0,0,92,110,0,0,46,46,46,84,65,83,75,83,46,46,46,92,110,0,0,0,
    92,110,0,0,45,117,115,114,0,0,0,0,45,116,116,121,0,0,0,0,45,109,101,109,0,0,0,0,45,97,108,108,
    0,0,0,0,45,108,0,0,92,110,0,0,35,99,117,114,114,101,110,116,32,100,105,114,101,99,116,111,114,121,58,32,
    0,0,0,0,37,115,92,110,0,0,0,0,47,92,110,0,37,46,46,42,115,0,0,0,35,84,65,83,75,32,37,100,
    58,32,99,97,117,115,101,32,37,100,92,110,37,115,92,110,0,0,0,0,35,104,105,115,116,111,114,121,58,32,37,37,
    115,92,110,0,35,91,37,100,93,58,32,37,37,115,92,110,0,0,0,0,112,97,115,115,119,111,114,100,58,0,0,0,
    92,110,0,0,105,108,108,101,103,97,108,32,112,97,115,115,119,111,114,100,92,110,0,0,32,32,32,37,115,32,32,37,
    52,100,75,43,37,48,52,100,92,110,0,0,92,110,0,0,46,46,46,77,69,77,79,82,89,32,84,79,84,65,76,46,
    46,46,92,110,0,0,0,0,97,118,97,105,108,97,98,108,101,0,0,0,99,111,114,101,32,32,32,32,32,0,0,0,
    102,114,101,101,32,32,32,32,32,0,0,0,98,117,115,121,32,32,32,32,32,0,0,0,92,110,0,0,37,99,37,45,
    49,54,46,49,54,115,32,32,34,37,115,34,92,110,0,0,0,0,0,0,85,83,69,82,0,0,0,0,0,0,0,0,
    72,79,77,69,0,0,0,0,0,0,0,0,78,65,77,69,0,0,0,0,0,0,0,0,83,72,69,76,76,0,0,0,
    0,0,0,0,84,65,83,75,0,0,0,0,0,0,0,0,70,65,84,72,69,82,0,0,0,0,0,0,66,65,83,69,
    0,0,0,0,0,0,0,0,83,79,78,0,0,0,0,0,83,84,75,0,52,0,0,0,67,69,77,69,84,82,89,0,
    49,0,0,0,65,76,73,65,83,0,0,0,0,0,0,0,67,68,0,0,0,0,0,0,66,73,78,0,0,0,0,0,
    83,89,77,0,0,0,0,0,69,84,67,0,0,0,0,0,82,69,70,0,0,0,0,0,84,84,89,0,0,0,0,0,
    75,69,89,0,0,0,0,0,80,82,79,77,80,84,0,0,0,0,0,0,73,78,83,69,82,84,0,0,49,0,0,0,
    69,67,72,79,0,0,0,0,48,0,0,0,66,69,76,76,0,0,0,0,49,0,0,0,35,37,37,115,92,110,0,0,
    35,34,37,115,34,92,110,35,37,46,42,99,42,94,42,92,110,0,0,0,45,114,111,0,0,0,0,0,35,34,37,115,
    34,32,91,37,115,93,32,109,111,117,110,116,101,100,32,97,116,32,34,37,115,34,92,110,0,0,0,0,35,99,97,110,
    39,116,32,109,111,117,110,116,32,34,37,115,34,32,97,116,32,34,37,115,34,58,0,0,37,37,115,92,110,0,0,0,
    99,97,110,39,116,32,117,110,109,111,117,110,116,32,34,37,115,34,58,0,37,37,115,92,110,0,0,0,112,115,0,0,
    99,100,0,0,104,105,115,0,115,117,0,0,117,115,0,0,109,101,109,0,115,101,116,0,100,101,108,97,121,0,0,0,
    109,111,117,110,116,0,0,0,117,110,109,111,117,110,116,0,115,116,111,112,0,0,0,0,107,105,108,108,0,0,0,0,
    119,97,105,116,0,0,0,0,118,101,114,115,105,111,110,0,69,120,99,101,108,115,105,111,114,32,105,86,32,32,118,37,
    100,46,37,48,51,100,32,32,40,99,41,32,49,57,57,48,32,75,82,79,78,79,83,0,0,0,0,0,114,0,0,0,
    99,104,109,111,100,101,0,0,46,64,0,0,120,0,0,0,108,111,111,107,117,112,0,0,35,34,37,115,34,58,32,110,
    111,110,32,101,120,101,99,117,116,97,98,108,101,92,110,0,108,111,111,107,117,112,0,0,114,101,97,100,0,0,0,0,
    114,101,119,105,110,100,0,0,37,115,92,110,0,0,0,0,37,115,32,63,32,0,0,0,94,85,92,110,0,0,0,0,
    37,99,92,110,0,0,0,0,98,114,97,99,107,101,116,32,34,125,34,32,109,105,115,115,101,100,92,110,0,0,0,0,
    101,109,112,116,121,32,110,97,109,101,92,110,0,0,0,0,101,109,112,116,121,32,110,97,109,101,92,110,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,120,0,0,0,35,34,37,115,34,58,32,37,37,115,92,110,0,0,0,0,
    35,34,37,115,34,58,32,110,111,110,32,101,120,101,99,117,116,97,98,108,101,92,110,0,111,112,101,110,0,0,0,0,
    0,0,0,0,37,48,50,100,58,37,48,50,100,46,37,48,50,100,0,0,37,48,50,100,58,37,48,50,100,0,0,0,
    85,83,69,82,0,0,0,0,47,0,0,0,0,0,0,0,80,82,79,77,80,84,0,0,73,78,83,69,82,84,0,0,
    48,0,0,0,66,69,76,76,0,0,0,0,48,0,0,0,0,0,0,0,41,37,0,0,243,35,0,0,250,36,0,0,
    172,33,0,0,193,33,0,0,149,34,0,0,72,1,0,0,149,1,0,0,180,1,0,0,215,1,0,0,49,3,0,0,
    165,3,0,0,177,3,0,0,188,3,0,0,198,3,0,0,12,4,0,0,75,4,0,0,148,4,0,0,242,4,0,0,
    24,5,0,0,140,5,0,0,187,5,0,0,161,6,0,0,148,10,0,0,44,10,0,0,29,18,0,0,202,10,0,0,
    238,11,0,0,132,12,0,0,31,13,0,0,128,13,0,0,100,13,0,0,237,13,0,0,202,13,0,0,195,15,0,0,
    71,14,0,0,230,14,0,0,136,14,0,0,197,16,0,0,247,16,0,0,42,17,0,0,166,17,0,0,219,17,0,0,
    251,18,0,0,18,19,0,0,38,19,0,0,95,20,0,0,55,19,0,0,113,19,0,0,195,21,0,0,53,22,0,0,
    124,22,0,0,170,22,0,0,201,22,0,0,109,23,0,0,134,23,0,0,188,23,0,0,173,23,0,0,188,26,0,0,
    62,25,0,0,161,25,0,0,209,25,0,0,22,26,0,0,146,27,0,0,25,27,0,0,54,27,0,0,30,28,0,0,
    221,27,0,0,249,27,0,0,239,29,0,0,72,29,0,0,179,30,0,0,14,31,0,0,109,31,0,0,15,33,0,0,
    161,31,0,0,171,31,0,0,0,33,0,0,155,34,0,0,205,34,0,0,58,35,0,0,92,35,0,0,13,0,0,0,
    8,0,0,0);

  begin with Image do begin
    Name := 'Shell'; Path := Name+'.pas';
    Pool := 405; Procs := 82; Code := Procs;
    Multi := 1; Extra := 8;
    Globals := 34; SetLength(Imports,19);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 7;
    Imports[2].Target := 37;
    Imports[3].Target := 43;
    Imports[4].Target := 32;
    Imports[5].Target := 64;
    Imports[6].Target := 40;
    Imports[7].Target := 34;
    Imports[8].Target := 33;
    Imports[9].Target := 38;
    Imports[10].Target := 46;
    Imports[11].Target := 48;
    Imports[12].Target := 39;
    Imports[13].Target := 59;
    Imports[14].Target := 42;
    Imports[15].Target := 36;
    Imports[16].Target := 4;
    Imports[17].Target := 0;
    Imports[18].Target := 56;
  end end;

procedure Run3(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B328, B334, B336, B338, B344, B353, B358, B373, B375, B385, B390, B396, B404;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      328: goto B328;
      334: goto B334;
      336: goto B336;
      338: goto B338;
      344: goto B344;
      353: goto B353;
      358: goto B358;
      373: goto B373;
      375: goto B375;
      385: goto B385;
      390: goto B390;
      396: goto B396;
      404: goto B404;
    else D.Trap('invalid continuation') end;
  B328:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(336); goto B336 end else begin D.Step(334); goto B334 end;
  B334:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B336:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(385); goto B385 end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(385); goto B385 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(385); goto B385 end else begin D.Step(358); goto B358 end;
  B358:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    v9 := Ord(v4 <> v8);
    if v9=0 then begin D.Step(375); goto B375 end else begin D.Step(373); goto B373 end;
  B373:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(338); goto B338 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(404); goto B404 end end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(404); goto B404 end end else begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(404); goto B404 end;
  B404:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B405, B410, B416, B427, B435;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      405: goto B405;
      410: goto B410;
      416: goto B416;
      427: goto B427;
      435: goto B435;
    else D.Trap('invalid continuation') end;
  B405:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(435); goto B435 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(435); goto B435 end else begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(410); goto B410 end;
  B435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B436, B441, B446, B456, B463, B469;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      436: goto B436;
      441: goto B441;
      446: goto B446;
      456: goto B456;
      463: goto B463;
      469: goto B469;
    else D.Trap('invalid continuation') end;
  B436:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(469); goto B469 end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(469); goto B469 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(469); goto B469 end else begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(441); goto B441 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B471, B479, B483, B490, B498, B508, B510, B512, B517, B524, B534, B547, B560, B573, B581, B591, B593, B600, B611, B613, B615, B621, B636, B638, B655, B664, B666, B668, B681, B692, B694, B724, B731, B742, B744, B755, B760, B767, B777, B790, B803, B811, B815;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      471: goto B471;
      479: goto B479;
      483: goto B483;
      490: goto B490;
      498: goto B498;
      508: goto B508;
      510: goto B510;
      512: goto B512;
      517: goto B517;
      524: goto B524;
      534: goto B534;
      547: goto B547;
      560: goto B560;
      573: goto B573;
      581: goto B581;
      591: goto B591;
      593: goto B593;
      600: goto B600;
      611: goto B611;
      613: goto B613;
      615: goto B615;
      621: goto B621;
      636: goto B636;
      638: goto B638;
      655: goto B655;
      664: goto B664;
      666: goto B666;
      668: goto B668;
      681: goto B681;
      692: goto B692;
      694: goto B694;
      724: goto B724;
      731: goto B731;
      742: goto B742;
      744: goto B744;
      755: goto B755;
      760: goto B760;
      767: goto B767;
      777: goto B777;
      790: goto B790;
      803: goto B803;
      811: goto B811;
      815: goto B815;
    else D.Trap('invalid continuation') end;
  B471:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(483); goto B483 end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 490;
    D.Enter(7,D.Frame^);
    Exit;
  B490:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := Ord(v2 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(508); goto B508 end end else begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5=0);
    D.ResultWord(v6);
    begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Argument();
    if v1=0 then begin D.Step(512); goto B512 end else begin D.Step(510); goto B510 end;
  B510:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B512:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(581); goto B581 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(581); goto B581 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 125);
    if v6=0 then begin D.Step(581); goto B581 end else begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 61);
    if v6=0 then begin D.Step(581); goto B581 end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(581); goto B581 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(517); goto B517 end;
  B581:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(593); goto B593 end else begin D.Step(591); goto B591 end;
  B591:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(611); goto B611 end end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 61);
    D.ResultWord(v6);
    begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Argument();
    if v1=0 then begin D.Step(615); goto B615 end else begin D.Step(613); goto B613 end;
  B613:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B615:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(638); goto B638 end else begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^-3)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    v7 := Ord(v6 = 92);
    if v7=0 then begin D.Step(638); goto B638 end else begin D.Step(636); goto B636 end;
  B636:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^-3)];
    v11 := Ord(v9 > v10);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(664); goto B664 end end else begin D.Step(655); goto B655 end;
  B655:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5=0);
    D.ResultWord(v6);
    begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Argument();
    if v1=0 then begin D.Step(668); goto B668 end else begin D.Step(666); goto B666 end;
  B666:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 39);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(692); goto B692 end end else begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 34);
    D.ResultWord(v6);
    begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Argument();
    if v1=0 then begin D.Step(760); goto B760 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^-2)];
    v14 := D.Words[D.Check(D.Frame^-3)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 724;
    D.Invoke(D.Target(12),13);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(742); goto B742 end end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 <> v7);
    D.ResultWord(v8);
    begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Argument();
    if v1=0 then begin D.Step(815); goto B815 end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Pool()+2;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 755;
    D.IndirectCall();
    Exit;
  B755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(811); goto B811 end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(811); goto B811 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 125);
    if v6=0 then begin D.Step(811); goto B811 end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(811); goto B811 end else begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(760); goto B760 end;
  B811:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(815); goto B815 end;
  B815:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B817, B825, B830, B837, B845, B852, B856, B862, B867, B873, B879, B885, B891, B897, B903, B909, B915, B921, B926, B931;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      817: goto B817;
      825: goto B825;
      830: goto B830;
      837: goto B837;
      845: goto B845;
      852: goto B852;
      856: goto B856;
      862: goto B862;
      867: goto B867;
      873: goto B873;
      879: goto B879;
      885: goto B885;
      891: goto B891;
      897: goto B897;
      903: goto B903;
      909: goto B909;
      915: goto B915;
      921: goto B921;
      926: goto B926;
      931: goto B931;
    else D.Trap('invalid continuation') end;
  B817:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(931); goto B931 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(931); goto B931 end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 845;
    D.Invoke(D.Target(15),3);
    Exit;
  B845:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 48);
    if v2=0 then begin D.Step(856); goto B856 end else begin D.Step(852); goto B852 end;
  B852:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(926); goto B926 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 49);
    if v2=0 then begin D.Step(867); goto B867 end else begin D.Step(862); goto B862 end;
  B862:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(926); goto B926 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 84);
    if v2=0 then begin D.Step(879); goto B879 end else begin D.Step(873); goto B873 end;
  B873:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(926); goto B926 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 66);
    if v2=0 then begin D.Step(891); goto B891 end else begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (2);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(926); goto B926 end;
  B891:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(903); goto B903 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(926); goto B926 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(915); goto B915 end else begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(926); goto B926 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 64);
    if v2=0 then begin D.Step(926); goto B926 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (16);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(825); goto B825 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B933, B941, B944;
  var v1: LongInt;
  begin
    case PC of
      933: goto B933;
      941: goto B941;
      944: goto B944;
    else D.Trap('invalid continuation') end;
  B933:
    D.Reserve(1);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 941;
    D.Enter(2,D.Frame^);
    Exit;
  B941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 944;
    D.Enter(10,D.Frame^);
    Exit;
  B944:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B945, B955;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      945: goto B945;
      955: goto B955;
    else D.Trap('invalid continuation') end;
  B945:
    v1 := D.Pool()+8;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 955;
    D.IndirectCall();
    Exit;
  B955:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B956, B961, B963, B964;
  var v1: LongInt;
  begin
    case PC of
      956: goto B956;
      961: goto B961;
      963: goto B963;
      964: goto B964;
    else D.Trap('invalid continuation') end;
  B956:
    v1 := D.ExternalWord(D.Target(17),2);
    if v1=0 then begin D.Step(963); goto B963 end else begin D.Step(961); goto B961 end;
  B961:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B963:
    PC := 964;
    D.Enter(12,D.Frame^);
    Exit;
  B964:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B966, B973, B974, B983, B997, B1007, B1008, B1013, B1035;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      966: goto B966;
      973: goto B973;
      974: goto B974;
      983: goto B983;
      997: goto B997;
      1007: goto B1007;
      1008: goto B1008;
      1013: goto B1013;
      1035: goto B1035;
    else D.Trap('invalid continuation') end;
  B966:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(974); goto B974 end else begin D.Step(973); goto B973 end;
  B973:
    D.ReturnFrame();
    Exit;
  B974:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v4 >= v6);
    if v7=0 then begin D.Step(1008); goto B1008 end else begin D.Step(983); goto B983 end;
  B983:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 997;
    D.Invoke(D.Target(17),6);
    Exit;
  B997:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(17),2);
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    if v5=0 then begin D.Step(1008); goto B1008 end else begin D.Step(1007); goto B1007 end;
  B1007:
    D.ReturnFrame();
    Exit;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v4,v2)] := Byte(v8);
    v9 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) + (2));
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v12)],1);
    begin D.Step(1008); goto B1008 end;
  B1035:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1036, B1067, B1083, B1090, B1098;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1036: goto B1036;
      1067: goto B1067;
      1083: goto B1083;
      1090: goto B1090;
      1098: goto B1098;
    else D.Trap('invalid continuation') end;
  B1036:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v5);
    v6 := D.Token(0,14);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1067;
    D.Invoke(D.Target(11),1);
    Exit;
  B1067:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5=0);
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1090); goto B1090 end;
  B1090:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    begin D.Step(1098); goto B1098 end;
  B1098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1099, B1134, B1156, B1163, B1171;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1099: goto B1099;
      1134: goto B1134;
      1156: goto B1156;
      1163: goto B1163;
      1171: goto B1171;
    else D.Trap('invalid continuation') end;
  B1099:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    D.Words[D.Check(Int64(v3)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v10);
    v11 := D.Token(0,14);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 1134;
    D.Invoke(D.Target(11),1);
    Exit;
  B1134:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5=0);
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=0 then begin D.Step(1171); goto B1171 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1171); goto B1171 end else begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    begin D.Step(1171); goto B1171 end;
  B1171:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1172, B1194, B1200, B1212, B1215, B1236, B1242, B1243, B1244, B1254, B1265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1172: goto B1172;
      1194: goto B1194;
      1200: goto B1200;
      1212: goto B1212;
      1215: goto B1215;
      1236: goto B1236;
      1242: goto B1242;
      1243: goto B1243;
      1244: goto B1244;
      1254: goto B1254;
      1265: goto B1265;
    else D.Trap('invalid continuation') end;
  B1172:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1194;
    D.Invoke(D.Target(10),2);
    Exit;
  B1194:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Pool()+12;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1212;
    D.IndirectCall();
    Exit;
  B1212:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1215:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Check(D.Frame^+11);
    D.Store(v4);
    v5 := D.Check(D.Frame^+13);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1236;
    D.Enter(15,D.Frame^);
    Exit;
  B1236:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1242); goto B1242 end;
  B1242:
    PC := 1243;
    D.Enter(12,D.Frame^);
    Exit;
  B1243:
    D.ReturnFrame();
    Exit;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1254;
    D.IndirectCall();
    Exit;
  B1254:
    D.Release(1);
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1265;
    D.Invoke(D.Target(17),6);
    Exit;
  B1265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1266, B1275, B1277, B1300;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1266: goto B1266;
      1275: goto B1275;
      1277: goto B1277;
      1300: goto B1300;
    else D.Trap('invalid continuation') end;
  B1266:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),8);
    if v3=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1275); goto B1275 end;
  B1275:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1277:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+14;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(4),10);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1300;
    D.Enter(17,D.Frame^);
    Exit;
  B1300:
    D.Release(2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1304, B1319, B1321, B1327, B1330, B1338, B1346, B1354, B1361, B1371, B1394, B1398, B1416, B1418;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1304: goto B1304;
      1319: goto B1319;
      1321: goto B1321;
      1327: goto B1327;
      1330: goto B1330;
      1338: goto B1338;
      1346: goto B1346;
      1354: goto B1354;
      1361: goto B1361;
      1371: goto B1371;
      1394: goto B1394;
      1398: goto B1398;
      1416: goto B1416;
      1418: goto B1418;
    else D.Trap('invalid continuation') end;
  B1304:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+31;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(3),2);
    if v4=0 then begin D.Step(1321); goto B1321 end else begin D.Step(1319); goto B1319 end;
  B1319:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1354); goto B1354 end else begin D.Step(1327); goto B1327 end;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+18;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1361); goto B1361 end;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+19;
    D.ForwardWords(v1,v2,2);
    begin D.Step(1361); goto B1361 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+21;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1361); goto B1361 end;
  B1354:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+22;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := D.Pool()+23;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1398); goto B1398 end else begin D.Step(1371); goto B1371 end;
  B1371:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Pool()+24;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1394;
    D.Enter(17,D.Frame^);
    Exit;
  B1394:
    D.Release(2);
    begin D.Step(1418); goto B1418 end;
  B1398:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Pool()+28;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 1416;
    D.Enter(17,D.Frame^);
    Exit;
  B1416:
    D.Release(1);
    begin D.Step(1418); goto B1418 end;
  B1418:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1420, B1436, B1441, B1453, B1456, B1466;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1420: goto B1420;
      1436: goto B1436;
      1441: goto B1441;
      1453: goto B1453;
      1456: goto B1456;
      1466: goto B1466;
    else D.Trap('invalid continuation') end;
  B1420:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+34;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 1436;
    D.Invoke(D.Target(9),1);
    Exit;
  B1436:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.Step(1456); goto B1456 end else begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Pool()+36;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1453;
    D.IndirectCall();
    Exit;
  B1453:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1456:
    v1 := D.Pool()+38;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1466;
    D.IndirectCall();
    Exit;
  B1466:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1467, B1498, B1503, B1505, B1509, B1518, B1523, B1533, B1538, B1541, B1544, B1558, B1562, B1569, B1574, B1582, B1592, B1603, B1629, B1631, B1636, B1638, B1644, B1651, B1656, B1682, B1684, B1689, B1691, B1695;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1467: goto B1467;
      1498: goto B1498;
      1503: goto B1503;
      1505: goto B1505;
      1509: goto B1509;
      1518: goto B1518;
      1523: goto B1523;
      1533: goto B1533;
      1538: goto B1538;
      1541: goto B1541;
      1544: goto B1544;
      1558: goto B1558;
      1562: goto B1562;
      1569: goto B1569;
      1574: goto B1574;
      1582: goto B1582;
      1592: goto B1592;
      1603: goto B1603;
      1629: goto B1629;
      1631: goto B1631;
      1636: goto B1636;
      1638: goto B1638;
      1644: goto B1644;
      1651: goto B1651;
      1656: goto B1656;
      1682: goto B1682;
      1684: goto B1684;
      1689: goto B1689;
      1691: goto B1691;
      1695: goto B1695;
    else D.Trap('invalid continuation') end;
  B1467:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(D.Frame^-3)];
    v9 := D.Words[D.Check(D.Frame^-4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 1498;
    D.Invoke(D.Target(3),3);
    Exit;
  B1498:
    D.Release(3);
    D.ResultWord(0);
    PC := 1503;
    D.Enter(19,D.Frame^);
    Exit;
  B1503:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.ExternalWord(D.Target(3),3);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1509:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1518); goto B1518 end;
  B1518:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.ExternalWord(D.Target(3),8);
    v3 := v2 and (1);
    if v3=0 then begin D.Step(1562); goto B1562 end else begin D.Step(1533); goto B1533 end;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1538); goto B1538 end;
  B1538:
    PC := 1541;
    D.Invoke(D.Target(9),7);
    Exit;
  B1541:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1544); goto B1544 end;
  B1544:
    v1 := D.Pool()+42;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(3),7);
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1558;
    D.IndirectCall();
    Exit;
  B1558:
    D.Release(1);
    begin D.Step(1695); goto B1695 end;
  B1562:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := v1 and (2);
    if v2=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1569); goto B1569 end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(1631); goto B1631 end else begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := Ord(v1 = 80);
    if v2=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1582); goto B1582 end;
  B1582:
    v1 := D.Pool()+45;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1592;
    D.IndirectCall();
    Exit;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(3),8);
    v3 := v2 and (8);
    v4 := Ord(v3 <> 0);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(1631); goto B1631 end;
  B1603:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Pool()+48;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(3),7);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1629;
    D.Enter(17,D.Frame^);
    Exit;
  B1629:
    D.Release(2);
    begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1638); goto B1638 end else begin D.Step(1636); goto B1636 end;
  B1636:
    PC := 1638;
    D.Enter(20,D.Frame^);
    Exit;
  B1638:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1695); goto B1695 end;
  B1644:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := v1 and (4);
    if v2=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1651); goto B1651 end;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1684); goto B1684 end else begin D.Step(1656); goto B1656 end;
  B1656:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Pool()+56;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(3),7);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1682;
    D.Enter(17,D.Frame^);
    Exit;
  B1682:
    D.Release(2);
    begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1689); goto B1689 end;
  B1689:
    PC := 1691;
    D.Enter(20,D.Frame^);
    Exit;
  B1691:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1695); goto B1695 end;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1697, B1748, B1778, B1787, B1799, B1803, B1823, B1827, B1847, B1849, B1856, B1865, B1869, B1900, B1904, B1935, B1939, B1970, B1974, B2005, B2009, B2040, B2044, B2075, B2079, B2110, B2112, B2115, B2119, B2123, B2154, B2158, B2188, B2190, B2194, B2203, B2204, B2205, B2209, B2213, B2244, B2248, B2278, B2280, B2283, B2290, B2332, B2334, B2337, B2353, B2360, B2389, B2393, B2424, B2426, B2442, B2449, B2478, B2482, B2513, B2515, B2531, B2538, B2567, B2569, B2572, B2584, B2588, B2589, B2594, B2603;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1697: goto B1697;
      1748: goto B1748;
      1778: goto B1778;
      1787: goto B1787;
      1799: goto B1799;
      1803: goto B1803;
      1823: goto B1823;
      1827: goto B1827;
      1847: goto B1847;
      1849: goto B1849;
      1856: goto B1856;
      1865: goto B1865;
      1869: goto B1869;
      1900: goto B1900;
      1904: goto B1904;
      1935: goto B1935;
      1939: goto B1939;
      1970: goto B1970;
      1974: goto B1974;
      2005: goto B2005;
      2009: goto B2009;
      2040: goto B2040;
      2044: goto B2044;
      2075: goto B2075;
      2079: goto B2079;
      2110: goto B2110;
      2112: goto B2112;
      2115: goto B2115;
      2119: goto B2119;
      2123: goto B2123;
      2154: goto B2154;
      2158: goto B2158;
      2188: goto B2188;
      2190: goto B2190;
      2194: goto B2194;
      2203: goto B2203;
      2204: goto B2204;
      2205: goto B2205;
      2209: goto B2209;
      2213: goto B2213;
      2244: goto B2244;
      2248: goto B2248;
      2278: goto B2278;
      2280: goto B2280;
      2283: goto B2283;
      2290: goto B2290;
      2332: goto B2332;
      2334: goto B2334;
      2337: goto B2337;
      2353: goto B2353;
      2360: goto B2360;
      2389: goto B2389;
      2393: goto B2393;
      2424: goto B2424;
      2426: goto B2426;
      2442: goto B2442;
      2449: goto B2449;
      2478: goto B2478;
      2482: goto B2482;
      2513: goto B2513;
      2515: goto B2515;
      2531: goto B2531;
      2538: goto B2538;
      2567: goto B2567;
      2569: goto B2569;
      2572: goto B2572;
      2584: goto B2584;
      2588: goto B2588;
      2589: goto B2589;
      2594: goto B2594;
      2603: goto B2603;
    else D.Trap('invalid continuation') end;
  B1697:
    D.SaveValues();
    D.Reserve(14);
    v1 := D.Pool()+116;
    D.Words[D.Check(D.Frame^+21)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+18)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v7 := D.Check(D.Frame^+8);
    v8 := D.Check(D.Frame^+9);
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 1;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(D.Frame^+16);
    D.ResultWord(v10);
    D.ResultWord(3);
    D.ResultWord(v11);
    PC := 1748;
    D.Invoke(D.Target(5),14);
    Exit;
  B1748:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+64;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1778;
    D.Enter(16,D.Frame^);
    Exit;
  B1778:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 1787;
    D.Invoke(D.Target(5),14);
    Exit;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1799;
    D.Invoke(D.Target(8),8);
    Exit;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1827); goto B1827 end else begin D.Step(1803); goto B1803 end;
  B1803:
    v1 := D.Reserve(2);
    v2 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Check(D.Frame^+10);
    v5 := D.Pool()+66;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 1823;
    D.Enter(16,D.Frame^);
    Exit;
  B1823:
    D.Release(2);
    begin D.Step(1849); goto B1849 end;
  B1827:
    v1 := D.Reserve(2);
    v2 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Check(D.Frame^+10);
    v5 := D.Pool()+67;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 1847;
    D.Enter(16,D.Frame^);
    Exit;
  B1847:
    D.Release(2);
    begin D.Step(1849); goto B1849 end;
  B1849:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1856;
    D.Invoke(D.Target(5),14);
    Exit;
  B1856:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2079); goto B2079 end else begin D.Step(1865); goto B1865 end;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1869:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+68;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Pool()+70;
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1900;
    D.Enter(16,D.Frame^);
    Exit;
  B1900:
    D.Release(3);
    begin D.Step(2112); goto B2112 end;
  B1904:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+71;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Pool()+73;
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1935;
    D.Enter(16,D.Frame^);
    Exit;
  B1935:
    D.Release(3);
    begin D.Step(2112); goto B2112 end;
  B1939:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+75;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Pool()+77;
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1970;
    D.Enter(16,D.Frame^);
    Exit;
  B1970:
    D.Release(3);
    begin D.Step(2112); goto B2112 end;
  B1974:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+79;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Pool()+81;
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2005;
    D.Enter(16,D.Frame^);
    Exit;
  B2005:
    D.Release(3);
    begin D.Step(2112); goto B2112 end;
  B2009:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+82;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Pool()+84;
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2040;
    D.Enter(16,D.Frame^);
    Exit;
  B2040:
    D.Release(3);
    begin D.Step(2112); goto B2112 end;
  B2044:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+86;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Pool()+88;
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2075;
    D.Enter(16,D.Frame^);
    Exit;
  B2075:
    D.Release(3);
    begin D.Step(2112); goto B2112 end;
  B2079:
    v1 := D.Argument();
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Check(D.Frame^+10);
    v7 := D.Pool()+90;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+22)];
    v9 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 2110;
    D.Enter(16,D.Frame^);
    Exit;
  B2110:
    D.Release(3);
    begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2280); goto B2280 end else begin D.Step(2115); goto B2115 end;
  B2115:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2119;
    D.Invoke(D.Target(8),1);
    Exit;
  B2119:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(2158); goto B2158 end else begin D.Step(2123); goto B2123 end;
  B2123:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+92;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2154;
    D.Enter(16,D.Frame^);
    Exit;
  B2154:
    D.Release(3);
    begin D.Step(2190); goto B2190 end;
  B2158:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+94;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2188;
    D.Enter(16,D.Frame^);
    Exit;
  B2188:
    D.Release(3);
    begin D.Step(2190); goto B2190 end;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2205); goto B2205 end else begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2203;
    D.Invoke(D.Target(17),6);
    Exit;
  B2203:
    PC := 2204;
    D.Enter(12,D.Frame^);
    Exit;
  B2204:
    D.ReturnFrame();
    Exit;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2209;
    D.Invoke(D.Target(8),3);
    Exit;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(2248); goto B2248 end else begin D.Step(2213); goto B2213 end;
  B2213:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+96;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(7);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2244;
    D.Enter(16,D.Frame^);
    Exit;
  B2244:
    D.Release(3);
    begin D.Step(2280); goto B2280 end;
  B2248:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+98;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(9);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2278;
    D.Enter(16,D.Frame^);
    Exit;
  B2278:
    D.Release(3);
    begin D.Step(2280); goto B2280 end;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(2334); goto B2334 end else begin D.Step(2283); goto B2283 end;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 2290;
    D.Invoke(D.Target(5),14);
    Exit;
  B2290:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+101;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(11);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := SarLongInt(v8,8 and 31);
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    v12 := v11 and (1023);
    D.Words[D.Check(Int64(v7)+1)] := v12;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 2332;
    D.Enter(16,D.Frame^);
    Exit;
  B2332:
    D.Release(4);
    begin D.Step(2334); goto B2334 end;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2426); goto B2426 end else begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(9),1);
    v3 := LongInt(Int64(v2) + (14));
    v4 := D.Check(D.Frame^+13);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2353;
    D.Invoke(D.Target(5),22);
    Exit;
  B2353:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(2393); goto B2393 end else begin D.Step(2360); goto B2360 end;
  B2360:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+104;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(7);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2389;
    D.Enter(16,D.Frame^);
    Exit;
  B2389:
    D.Release(3);
    begin D.Step(2426); goto B2426 end;
  B2393:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+106;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(7);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Pool()+108;
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2424;
    D.Enter(16,D.Frame^);
    Exit;
  B2424:
    D.Release(3);
    begin D.Step(2426); goto B2426 end;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(9),1);
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Check(D.Frame^+13);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2442;
    D.Invoke(D.Target(5),22);
    Exit;
  B2442:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(2482); goto B2482 end else begin D.Step(2449); goto B2449 end;
  B2449:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+109;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(7);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2478;
    D.Enter(16,D.Frame^);
    Exit;
  B2478:
    D.Release(3);
    begin D.Step(2515); goto B2515 end;
  B2482:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+111;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(7);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Pool()+113;
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2513;
    D.Enter(16,D.Frame^);
    Exit;
  B2513:
    D.Release(3);
    begin D.Step(2515); goto B2515 end;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(9),1);
    v3 := D.Check(Int64(v2)+22);
    v4 := D.Check(D.Frame^+13);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2531;
    D.Invoke(D.Target(5),22);
    Exit;
  B2531:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(2569); goto B2569 end else begin D.Step(2538); goto B2538 end;
  B2538:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Pool()+114;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2567;
    D.Enter(16,D.Frame^);
    Exit;
  B2567:
    D.Release(3);
    begin D.Step(2569); goto B2569 end;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2588); goto B2588 end else begin D.Step(2572); goto B2572 end;
  B2572:
    v1 := D.Pool()+115;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2584;
    D.IndirectCall();
    Exit;
  B2584:
    D.Release(1);
    begin D.Step(2589); goto B2589 end;
  B2588:
    PC := 2589;
    D.Enter(12,D.Frame^);
    Exit;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2603); goto B2603 end else begin D.Step(2594); goto B2594 end;
  B2594:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2603;
    D.Invoke(D.Target(17),6);
    Exit;
  B2603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2604, B2610, B2615, B2622, B2628, B2629, B2635, B2640, B2645, B2651, B2657, B2660, B2667, B2671, B2679, B2681, B2690, B2700, B2705, B2707;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2604: goto B2604;
      2610: goto B2610;
      2615: goto B2615;
      2622: goto B2622;
      2628: goto B2628;
      2629: goto B2629;
      2635: goto B2635;
      2640: goto B2640;
      2645: goto B2645;
      2651: goto B2651;
      2657: goto B2657;
      2660: goto B2660;
      2667: goto B2667;
      2671: goto B2671;
      2679: goto B2679;
      2681: goto B2681;
      2690: goto B2690;
      2700: goto B2700;
      2705: goto B2705;
      2707: goto B2707;
    else D.Trap('invalid continuation') end;
  B2604:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(2610); goto B2610 end;
  B2610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2707); goto B2707 end else begin D.Step(2615); goto B2615 end;
  B2615:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2622;
    D.Invoke(D.Target(5),5);
    Exit;
  B2622:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2628); goto B2628 end;
  B2628:
    D.ReturnFrame();
    Exit;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2635;
    D.Invoke(D.Target(5),11);
    Exit;
  B2635:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(2645); goto B2645 end else begin D.Step(2640); goto B2640 end;
  B2640:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2645;
    D.Enter(24,v3);
    Exit;
  B2645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2651;
    D.Invoke(D.Target(5),12);
    Exit;
  B2651:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2660); goto B2660 end else begin D.Step(2657); goto B2657 end;
  B2657:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2660); goto B2660 end;
  B2660:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 2667;
    D.Invoke(D.Target(5),14);
    Exit;
  B2667:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2679); goto B2679 end end else begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := SarLongInt(v2,8 and 31);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := SarLongInt(v4,8 and 31);
    v6 := Ord(v3 = v5);
    D.ResultWord(v6);
    begin D.Step(2679); goto B2679 end;
  B2679:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2700); goto B2700 end else begin D.Step(2681); goto B2681 end;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2690;
    D.Enter(22,D.Frame^);
    Exit;
  B2690:
    v1 := D.Pool()+123;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2700;
    D.IndirectCall();
    Exit;
  B2700:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 2705;
    D.Invoke(D.Target(5),6);
    Exit;
  B2705:
    begin D.Step(2610); goto B2610 end;
  B2707:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2708, B2716, B2726, B2735, B2742, B2748, B2751, B2761;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2708: goto B2708;
      2716: goto B2716;
      2726: goto B2726;
      2735: goto B2735;
      2742: goto B2742;
      2748: goto B2748;
      2751: goto B2751;
      2761: goto B2761;
    else D.Trap('invalid continuation') end;
  B2708:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2726); goto B2726 end else begin D.Step(2716); goto B2716 end;
  B2716:
    v1 := D.Pool()+124;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2726;
    D.IndirectCall();
    Exit;
  B2726:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 2735;
    D.Invoke(D.Target(5),14);
    Exit;
  B2735:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(2748); goto B2748 end else begin D.Step(2742); goto B2742 end;
  B2742:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2748;
    D.Enter(24,D.Frame^);
    Exit;
  B2748:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2761); goto B2761 end else begin D.Step(2751); goto B2751 end;
  B2751:
    v1 := D.Pool()+128;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2761;
    D.IndirectCall();
    Exit;
  B2761:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2762, B2774, B2781, B2794, B2803, B2825, B2829, B2833, B2853, B2857, B2861, B2881, B2885, B2889, B2909, B2913, B2917, B2937, B2941, B2951, B2963, B2965, B2972, B2976, B2990, B2993, B3002, B3007, B3013, B3023, B3028, B3042, B3046, B3047, B3053;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2762: goto B2762;
      2774: goto B2774;
      2781: goto B2781;
      2794: goto B2794;
      2803: goto B2803;
      2825: goto B2825;
      2829: goto B2829;
      2833: goto B2833;
      2853: goto B2853;
      2857: goto B2857;
      2861: goto B2861;
      2881: goto B2881;
      2885: goto B2885;
      2889: goto B2889;
      2909: goto B2909;
      2913: goto B2913;
      2917: goto B2917;
      2937: goto B2937;
      2941: goto B2941;
      2951: goto B2951;
      2963: goto B2963;
      2965: goto B2965;
      2972: goto B2972;
      2976: goto B2976;
      2990: goto B2990;
      2993: goto B2993;
      3002: goto B3002;
      3007: goto B3007;
      3013: goto B3013;
      3023: goto B3023;
      3028: goto B3028;
      3042: goto B3042;
      3046: goto B3046;
      3047: goto B3047;
      3053: goto B3053;
    else D.Trap('invalid continuation') end;
  B2762:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2774); goto B2774 end;
  B2774:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(2965); goto B2965 end else begin D.Step(2781); goto B2781 end;
  B2781:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := Ord(v7 = 45);
    if v8=0 then begin D.Step(2965); goto B2965 end else begin D.Step(2794); goto B2794 end;
  B2794:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2803;
    D.Enter(8,D.Frame^);
    Exit;
  B2803:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    v4 := D.Reserve(2);
    v5 := D.Pool()+129;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 4;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+9)];
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v14);
    PC := 2825;
    D.Enter(6,D.Frame^);
    Exit;
  B2825:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2833); goto B2833 end else begin D.Step(2829); goto B2829 end;
  B2829:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2951); goto B2951 end;
  B2833:
    v1 := D.Reserve(2);
    v2 := D.Pool()+131;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2853;
    D.Enter(6,D.Frame^);
    Exit;
  B2853:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2861); goto B2861 end else begin D.Step(2857); goto B2857 end;
  B2857:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(2951); goto B2951 end;
  B2861:
    v1 := D.Reserve(2);
    v2 := D.Pool()+133;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2881;
    D.Enter(6,D.Frame^);
    Exit;
  B2881:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2889); goto B2889 end else begin D.Step(2885); goto B2885 end;
  B2885:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(2951); goto B2951 end;
  B2889:
    v1 := D.Reserve(2);
    v2 := D.Pool()+135;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2909;
    D.Enter(6,D.Frame^);
    Exit;
  B2909:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2917); goto B2917 end else begin D.Step(2913); goto B2913 end;
  B2913:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2951); goto B2951 end;
  B2917:
    v1 := D.Reserve(2);
    v2 := D.Pool()+137;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2937;
    D.Enter(6,D.Frame^);
    Exit;
  B2937:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2951); goto B2951 end else begin D.Step(2941); goto B2941 end;
  B2941:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(2951); goto B2951 end;
  B2951:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (8));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2963;
    D.Enter(7,D.Frame^);
    Exit;
  B2963:
    begin D.Step(2774); goto B2774 end;
  B2965:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(3047); goto B3047 end else begin D.Step(2972); goto B2972 end;
  B2972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3047); goto B3047 end else begin D.Step(2976); goto B2976 end;
  B2976:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2990;
    D.Invoke(D.Target(12),15);
    Exit;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3047); goto B3047 end else begin D.Step(2993); goto B2993 end;
  B2993:
    v1 := D.Check(D.Frame^+9);
    v2 := D.ExternalWord(D.Target(5),7);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3002;
    D.Invoke(D.Target(5),5);
    Exit;
  B3002:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(3028); goto B3028 end else begin D.Step(3007); goto B3007 end;
  B3007:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3013;
    D.Enter(22,D.Frame^);
    Exit;
  B3013:
    v1 := D.Pool()+138;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3023;
    D.IndirectCall();
    Exit;
  B3023:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3028;
    D.Invoke(D.Target(5),6);
    Exit;
  B3028:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3042;
    D.Invoke(D.Target(12),15);
    Exit;
  B3042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2993); goto B2993 end else begin D.Step(3046); goto B3046 end;
  B3046:
    D.ReturnFrame();
    Exit;
  B3047:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3053;
    D.Enter(23,D.Frame^);
    Exit;
  B3053:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3054, B3068, B3077, B3079, B3090, B3101, B3106, B3118, B3121, B3131, B3132, B3168, B3173, B3188, B3199, B3202, B3203;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3054: goto B3054;
      3068: goto B3068;
      3077: goto B3077;
      3079: goto B3079;
      3090: goto B3090;
      3101: goto B3101;
      3106: goto B3106;
      3118: goto B3118;
      3121: goto B3121;
      3131: goto B3131;
      3132: goto B3132;
      3168: goto B3168;
      3173: goto B3173;
      3188: goto B3188;
      3199: goto B3199;
      3202: goto B3202;
      3203: goto B3203;
    else D.Trap('invalid continuation') end;
  B3054:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 > v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3077); goto B3077 end end else begin D.Step(3068); goto B3068 end;
  B3068:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := Ord(v7=0);
    D.ResultWord(v8);
    begin D.Step(3077); goto B3077 end;
  B3077:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3132); goto B3132 end else begin D.Step(3079); goto B3079 end;
  B3079:
    v1 := D.Pool()+139;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3090;
    D.IndirectCall();
    Exit;
  B3090:
    v1 := D.ExternalWord(D.Target(9),1);
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 3101;
    D.Invoke(D.Target(9),1);
    Exit;
  B3101:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.Step(3121); goto B3121 end else begin D.Step(3106); goto B3106 end;
  B3106:
    v1 := D.Pool()+145;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3118;
    D.IndirectCall();
    Exit;
  B3118:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3121:
    v1 := D.Pool()+147;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3131;
    D.IndirectCall();
    Exit;
  B3131:
    D.ReturnFrame();
    Exit;
  B3132:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Check(D.Frame^+4);
    D.Store(v5);
    v6 := D.Check(D.Frame^+6);
    v7 := D.Pool()+148;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(5);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v8)+1)] := v12;
    D.RestoreValues(v8);
    D.ResultWord(1);
    PC := 3168;
    D.Enter(15,D.Frame^);
    Exit;
  B3168:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3203); goto B3203 end else begin D.Step(3173); goto B3173 end;
  B3173:
    v1 := -(1);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(9),1);
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 3188;
    D.Invoke(D.Target(3),1);
    Exit;
  B3188:
    D.Release(1);
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3199;
    D.Invoke(D.Target(17),6);
    Exit;
  B3199:
    D.ResultWord(1);
    PC := 3202;
    D.Enter(19,D.Frame^);
    Exit;
  B3202:
    v1 := D.Argument();
    begin D.Step(3203); goto B3203 end;
  B3203:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3204, B3220, B3230, B3244, B3247, B3256, B3261, B3276, B3277, B3279, B3280, B3288, B3293, B3310, B3314, B3326, B3335, B3336, B3354, B3356, B3358;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3204: goto B3204;
      3220: goto B3220;
      3230: goto B3230;
      3244: goto B3244;
      3247: goto B3247;
      3256: goto B3256;
      3261: goto B3261;
      3276: goto B3276;
      3277: goto B3277;
      3279: goto B3279;
      3280: goto B3280;
      3288: goto B3288;
      3293: goto B3293;
      3310: goto B3310;
      3314: goto B3314;
      3326: goto B3326;
      3335: goto B3335;
      3336: goto B3336;
      3354: goto B3354;
      3356: goto B3356;
      3358: goto B3358;
    else D.Trap('invalid continuation') end;
  B3204:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(3356); goto B3356 end else begin D.Step(3220); goto B3220 end;
  B3220:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    if v7=0 then begin D.Step(3356); goto B3356 end else begin D.Step(3230); goto B3230 end;
  B3230:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3244;
    D.Invoke(D.Target(12),15);
    Exit;
  B3244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3356); goto B3356 end else begin D.Step(3247); goto B3247 end;
  B3247:
    v1 := D.Check(D.Frame^+7);
    v2 := D.ExternalWord(D.Target(5),7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3256;
    D.Invoke(D.Target(5),5);
    Exit;
  B3256:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(3336); goto B3336 end else begin D.Step(3261); goto B3261 end;
  B3261:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    D.ResultWord(1);
    PC := 3276;
    D.Invoke(D.Target(17),6);
    Exit;
  B3276:
    PC := 3277;
    D.Enter(13,D.Frame^);
    Exit;
  B3277:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3280); goto B3280 end else begin D.Step(3279); goto B3279 end;
  B3279:
    D.ReturnFrame();
    Exit;
  B3280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3288;
    D.Invoke(D.Target(5),16);
    Exit;
  B3288:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(3314); goto B3314 end else begin D.Step(3293); goto B3293 end;
  B3293:
    v1 := D.Pool()+150;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v5);
    v6 := D.Words[D.Global(2)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3310;
    D.IndirectCall();
    Exit;
  B3310:
    D.Release(3);
    begin D.Step(3326); goto B3326 end;
  B3314:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Pool()+157;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3326;
    D.Enter(17,D.Frame^);
    Exit;
  B3326:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3335;
    D.Invoke(D.Target(17),6);
    Exit;
  B3335:
    D.ReturnFrame();
    Exit;
  B3336:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Pool()+161;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3354;
    D.Enter(17,D.Frame^);
    Exit;
  B3354:
    D.Release(1);
    begin D.Step(3356); goto B3356 end;
  B3356:
    PC := 3358;
    D.Enter(20,D.Frame^);
    Exit;
  B3358:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3359, B3373, B3375, B3380, B3386, B3392, B3401, B3406, B3409, B3411, B3427;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3359: goto B3359;
      3373: goto B3373;
      3375: goto B3375;
      3380: goto B3380;
      3386: goto B3386;
      3392: goto B3392;
      3401: goto B3401;
      3406: goto B3406;
      3409: goto B3409;
      3411: goto B3411;
      3427: goto B3427;
    else D.Trap('invalid continuation') end;
  B3359:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+165;
    v4 := -(1);
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3373;
    D.IndirectCall();
    Exit;
  B3373:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3375); goto B3375 end;
  B3375:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    PC := 3380;
    D.IndirectCall();
    Exit;
  B3380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(3401); goto B3401 end else begin D.Step(3386); goto B3386 end;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 127);
    if v2=0 then begin D.Step(3401); goto B3401 end else begin D.Step(3392); goto B3392 end;
  B3392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(3401); goto B3401 end;
  B3401:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3409); goto B3409 end end else begin D.Step(3406); goto B3406 end;
  B3406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(3409); goto B3409 end;
  B3409:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3375); goto B3375 end else begin D.Step(3411); goto B3411 end;
  B3411:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Pool()+168;
    v5 := -(1);
    v6 := D.Words[D.Global(2)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 3427;
    D.IndirectCall();
    Exit;
  B3427:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3428, B3442, B3448;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3428: goto B3428;
      3442: goto B3442;
      3448: goto B3448;
    else D.Trap('invalid continuation') end;
  B3428:
    D.Reserve(1);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v5);
    PC := 3442;
    D.Invoke(D.Target(8),1);
    Exit;
  B3442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 3448;
    D.Enter(29,v3);
    Exit;
  B3448:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3456, B3467, B3471, B3493, B3497, B3502, B3504, B3507, B3521, B3522, B3529;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3456: goto B3456;
      3467: goto B3467;
      3471: goto B3471;
      3493: goto B3493;
      3497: goto B3497;
      3502: goto B3502;
      3504: goto B3504;
      3507: goto B3507;
      3521: goto B3521;
      3522: goto B3522;
      3529: goto B3529;
    else D.Trap('invalid continuation') end;
  B3456:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    PC := 3467;
    D.Invoke(D.Target(2),33);
    Exit;
  B3467:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(3522); goto B3522 end else begin D.Step(3471); goto B3471 end;
  B3471:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := v4 or (128);
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (2));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 3493;
    D.Invoke(D.Target(8),8);
    Exit;
  B3493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3497;
    D.Invoke(D.Target(8),1);
    Exit;
  B3497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3529); goto B3529 end else begin D.Step(3502); goto B3502 end;
  B3502:
    PC := 3504;
    D.Enter(31,D.Frame^);
    Exit;
  B3504:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3529); goto B3529 end else begin D.Step(3507); goto B3507 end;
  B3507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Pool()+169;
    v4 := -(1);
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3521;
    D.IndirectCall();
    Exit;
  B3521:
    D.ReturnFrame();
    Exit;
  B3522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and not (128);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(3529); goto B3529 end;
  B3529:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3530, B3562;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3530: goto B3530;
      3562: goto B3562;
    else D.Trap('invalid continuation') end;
  B3530:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Pool()+174;
    v7 := D.Reserve(0);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := SarLongInt(v9,10 and 31);
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := v11 and (1023);
    D.Store(v12);
    v13 := D.Words[D.Global(2)];
    D.Store(v13);
    D.ResultWord(v6);
    D.ResultWord(18);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 3562;
    D.IndirectCall();
    Exit;
  B3562:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3565, B3577, B3588, B3596, B3604, B3612, B3621, B3628, B3635, B3644, B3654;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3565: goto B3565;
      3577: goto B3577;
      3588: goto B3588;
      3596: goto B3596;
      3604: goto B3604;
      3612: goto B3612;
      3621: goto B3621;
      3628: goto B3628;
      3635: goto B3635;
      3644: goto B3644;
      3654: goto B3654;
    else D.Trap('invalid continuation') end;
  B3565:
    D.Reserve(3);
    v1 := D.Pool()+179;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3577;
    D.IndirectCall();
    Exit;
  B3577:
    v1 := D.Pool()+180;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3588;
    D.IndirectCall();
    Exit;
  B3588:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(514);
    D.ResultWord(v1);
    PC := 3596;
    D.Invoke(D.Target(13),1);
    Exit;
  B3596:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(515);
    D.ResultWord(v1);
    PC := 3604;
    D.Invoke(D.Target(13),1);
    Exit;
  B3604:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(516);
    D.ResultWord(v1);
    PC := 3612;
    D.Invoke(D.Target(13),1);
    Exit;
  B3612:
    v1 := D.Pool()+186;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v4);
    PC := 3621;
    D.Enter(33,D.Frame^);
    Exit;
  B3621:
    v1 := D.Pool()+189;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    PC := 3628;
    D.Enter(33,D.Frame^);
    Exit;
  B3628:
    v1 := D.Pool()+192;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    PC := 3635;
    D.Enter(33,D.Frame^);
    Exit;
  B3635:
    v1 := D.Pool()+195;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v4);
    PC := 3644;
    D.Enter(33,D.Frame^);
    Exit;
  B3644:
    v1 := D.Pool()+198;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3654;
    D.IndirectCall();
    Exit;
  B3654:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3655, B3661, B3667, B3672, B3679, B3691, B3695, B3698, B3711;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3655: goto B3655;
      3661: goto B3661;
      3667: goto B3667;
      3672: goto B3672;
      3679: goto B3679;
      3691: goto B3691;
      3695: goto B3695;
      3698: goto B3698;
      3711: goto B3711;
    else D.Trap('invalid continuation') end;
  B3655:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3661); goto B3661 end;
  B3661:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 59);
    if v2=0 then begin D.Step(3711); goto B3711 end else begin D.Step(3667); goto B3667 end;
  B3667:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3711); goto B3711 end else begin D.Step(3672); goto B3672 end;
  B3672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3711); goto B3711 end else begin D.Step(3679); goto B3679 end;
  B3679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.ResultWord(1);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 3691;
    D.Invoke(D.Target(15),1);
    Exit;
  B3691:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    if v4=0 then begin D.Step(3698); goto B3698 end else begin D.Step(3695); goto B3695 end;
  B3695:
    D.Words[D.Check(D.Frame^+7)] := 63;
    begin D.Step(3698); goto B3698 end;
  B3698:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>59) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(3661); goto B3661 end;
  B3711:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>59) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3720, B3745, B3750, B3756, B3758, B3766, B3767, B3773, B3778, B3785, B3790, B3811;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3720: goto B3720;
      3745: goto B3745;
      3750: goto B3750;
      3756: goto B3756;
      3758: goto B3758;
      3766: goto B3766;
      3767: goto B3767;
      3773: goto B3773;
      3778: goto B3778;
      3785: goto B3785;
      3790: goto B3790;
      3811: goto B3811;
    else D.Trap('invalid continuation') end;
  B3720:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := -(1);
    v7 := D.Check(D.Frame^+8);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := LongInt(Int64(v9) + (5));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 3745;
    D.Invoke(D.Target(9),2);
    Exit;
  B3745:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.Step(3758); goto B3758 end else begin D.Step(3750); goto B3750 end;
  B3750:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3756;
    D.Enter(35,v4);
    Exit;
  B3756:
    begin D.Step(3773); goto B3773 end;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+204;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3767); goto B3767 end else begin D.Step(3766); goto B3766 end;
  B3766:
    D.ReturnFrame();
    Exit;
  B3767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3773;
    D.Enter(35,v4);
    Exit;
  B3773:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3778); goto B3778 end;
  B3778:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+6)] := 46;
    begin D.Step(3790); goto B3790 end;
  B3785:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+6)] := 32;
    begin D.Step(3790); goto B3790 end;
  B3790:
    v1 := D.Pool()+199;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Store(v9);
    v10 := D.Words[D.Global(2)];
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3811;
    D.IndirectCall();
    Exit;
  B3811:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3814, B3824, B3834, B3844, B3854, B3864, B3874, B3884, B3894, B3904, B3914, B3924, B3934, B3944, B3954, B3964, B3974, B3984, B3994, B4004, B4014, B4024, B4034;
  var v1, v2: LongInt;
  begin
    case PC of
      3814: goto B3814;
      3824: goto B3824;
      3834: goto B3834;
      3844: goto B3844;
      3854: goto B3854;
      3864: goto B3864;
      3874: goto B3874;
      3884: goto B3884;
      3894: goto B3894;
      3904: goto B3904;
      3914: goto B3914;
      3924: goto B3924;
      3934: goto B3934;
      3944: goto B3944;
      3954: goto B3954;
      3964: goto B3964;
      3974: goto B3974;
      3984: goto B3984;
      3994: goto B3994;
      4004: goto B4004;
      4014: goto B4014;
      4024: goto B4024;
      4034: goto B4034;
    else D.Trap('invalid continuation') end;
  B3814:
    v1 := D.Pool()+205;
    v2 := D.Pool()+207;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3824;
    D.Enter(37,D.Frame^);
    Exit;
  B3824:
    v1 := D.Pool()+208;
    v2 := D.Pool()+210;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3834;
    D.Enter(37,D.Frame^);
    Exit;
  B3834:
    v1 := D.Pool()+211;
    v2 := D.Pool()+213;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3844;
    D.Enter(37,D.Frame^);
    Exit;
  B3844:
    v1 := D.Pool()+214;
    v2 := D.Pool()+216;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3854;
    D.Enter(37,D.Frame^);
    Exit;
  B3854:
    v1 := D.Pool()+217;
    v2 := D.Pool()+219;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3864;
    D.Enter(37,D.Frame^);
    Exit;
  B3864:
    v1 := D.Pool()+220;
    v2 := D.Pool()+222;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3874;
    D.Enter(37,D.Frame^);
    Exit;
  B3874:
    v1 := D.Pool()+223;
    v2 := D.Pool()+225;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3884;
    D.Enter(37,D.Frame^);
    Exit;
  B3884:
    v1 := D.Pool()+226;
    v2 := D.Pool()+227;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3894;
    D.Enter(37,D.Frame^);
    Exit;
  B3894:
    v1 := D.Pool()+228;
    v2 := D.Pool()+229;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3904;
    D.Enter(37,D.Frame^);
    Exit;
  B3904:
    v1 := D.Pool()+230;
    v2 := D.Pool()+232;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3914;
    D.Enter(37,D.Frame^);
    Exit;
  B3914:
    v1 := D.Pool()+233;
    v2 := D.Pool()+235;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3924;
    D.Enter(37,D.Frame^);
    Exit;
  B3924:
    v1 := D.Pool()+236;
    v2 := D.Pool()+237;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3934;
    D.Enter(37,D.Frame^);
    Exit;
  B3934:
    v1 := D.Pool()+238;
    v2 := D.Pool()+239;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3944;
    D.Enter(37,D.Frame^);
    Exit;
  B3944:
    v1 := D.Pool()+240;
    v2 := D.Pool()+241;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3954;
    D.Enter(37,D.Frame^);
    Exit;
  B3954:
    v1 := D.Pool()+242;
    v2 := D.Pool()+243;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3964;
    D.Enter(37,D.Frame^);
    Exit;
  B3964:
    v1 := D.Pool()+244;
    v2 := D.Pool()+245;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3974;
    D.Enter(37,D.Frame^);
    Exit;
  B3974:
    v1 := D.Pool()+246;
    v2 := D.Pool()+247;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3984;
    D.Enter(37,D.Frame^);
    Exit;
  B3984:
    v1 := D.Pool()+248;
    v2 := D.Pool()+249;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3994;
    D.Enter(37,D.Frame^);
    Exit;
  B3994:
    v1 := D.Pool()+250;
    v2 := D.Pool()+252;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4004;
    D.Enter(37,D.Frame^);
    Exit;
  B4004:
    v1 := D.Pool()+253;
    v2 := D.Pool()+255;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4014;
    D.Enter(37,D.Frame^);
    Exit;
  B4014:
    v1 := D.Pool()+256;
    v2 := D.Pool()+258;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4024;
    D.Enter(37,D.Frame^);
    Exit;
  B4024:
    v1 := D.Pool()+259;
    v2 := D.Pool()+261;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4034;
    D.Enter(37,D.Frame^);
    Exit;
  B4034:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4035, B4066, B4074, B4076, B4078, B4079, B4085, B4103, B4104, B4106, B4107, B4125, B4134, B4140, B4152, B4161, B4165, B4171, B4174, B4192, B4203, B4204, B4213, B4227, B4232, B4239, B4241, B4245, B4248, B4253, B4256, B4273, B4275, B4290, B4292;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4035: goto B4035;
      4066: goto B4066;
      4074: goto B4074;
      4076: goto B4076;
      4078: goto B4078;
      4079: goto B4079;
      4085: goto B4085;
      4103: goto B4103;
      4104: goto B4104;
      4106: goto B4106;
      4107: goto B4107;
      4125: goto B4125;
      4134: goto B4134;
      4140: goto B4140;
      4152: goto B4152;
      4161: goto B4161;
      4165: goto B4165;
      4171: goto B4171;
      4174: goto B4174;
      4192: goto B4192;
      4203: goto B4203;
      4204: goto B4204;
      4213: goto B4213;
      4227: goto B4227;
      4232: goto B4232;
      4239: goto B4239;
      4241: goto B4241;
      4245: goto B4245;
      4248: goto B4248;
      4253: goto B4253;
      4256: goto B4256;
      4273: goto B4273;
      4275: goto B4275;
      4290: goto B4290;
      4292: goto B4292;
    else D.Trap('invalid continuation') end;
  B4035:
    D.Reserve(12);
    v1 := D.Reserve(15);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := Ord(v6 >= v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(4074); goto B4074 end end else begin D.Step(4066); goto B4066 end;
  B4066:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v3)];
    v7 := Ord(v6=0);
    D.ResultWord(v7);
    begin D.Step(4074); goto B4074 end;
  B4074:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4079); goto B4079 end else begin D.Step(4076); goto B4076 end;
  B4076:
    PC := 4078;
    D.Enter(36,D.Frame^);
    Exit;
  B4078:
    D.ReturnFrame();
    Exit;
  B4079:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4085;
    D.Enter(8,D.Frame^);
    Exit;
  B4085:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 4103;
    D.Invoke(D.Target(17),6);
    Exit;
  B4103:
    PC := 4104;
    D.Enter(13,D.Frame^);
    Exit;
  B4104:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4107); goto B4107 end else begin D.Step(4106); goto B4106 end;
  B4106:
    D.ReturnFrame();
    Exit;
  B4107:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v9) - (v10));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 4125;
    D.Invoke(D.Target(12),9);
    Exit;
  B4125:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4134;
    D.Invoke(D.Target(14),1);
    Exit;
  B4134:
    v1 := D.ExternalWord(D.Target(14),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4204); goto B4204 end else begin D.Step(4140); goto B4140 end;
  B4140:
    v1 := D.ExternalWord(D.Target(14),5);
    v2 := D.Pool()+262;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4152;
    D.Enter(17,D.Frame^);
    Exit;
  B4152:
    v1 := D.ExternalWord(D.Target(14),4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4165); goto B4165 end else begin D.Step(4161); goto B4161 end;
  B4161:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4174); goto B4174 end;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 80);
    if v2=0 then begin D.Step(4174); goto B4174 end else begin D.Step(4171); goto B4171 end;
  B4171:
    D.Words[D.Check(D.Frame^+7)] := 80;
    begin D.Step(4174); goto B4174 end;
  B4174:
    v1 := D.Pool()+264;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    D.Store(32);
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 4192;
    D.IndirectCall();
    Exit;
  B4192:
    D.Release(3);
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4203;
    D.Invoke(D.Target(17),6);
    Exit;
  B4203:
    D.ReturnFrame();
    Exit;
  B4204:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4213;
    D.Invoke(D.Target(17),6);
    Exit;
  B4213:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := -(1);
    v2 := D.Check(D.Frame^+12);
    v3 := D.Check(D.Frame^+14);
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4227;
    D.Invoke(D.Target(9),3);
    Exit;
  B4227:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.Step(4292); goto B4292 end else begin D.Step(4232); goto B4232 end;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4239;
    D.Invoke(D.Target(14),3);
    Exit;
  B4239:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4275); goto B4275 end else begin D.Step(4241); goto B4241 end;
  B4241:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4245;
    D.Enter(35,D.Frame^);
    Exit;
  B4245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4253); goto B4253 end else begin D.Step(4248); goto B4248 end;
  B4248:
    D.Words[D.Check(D.Frame^+6)] := 46;
    begin D.Step(4256); goto B4256 end;
  B4253:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(4256); goto B4256 end;
  B4256:
    v1 := D.Pool()+199;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v5);
    v6 := D.Words[D.Global(2)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 4273;
    D.IndirectCall();
    Exit;
  B4273:
    D.Release(3);
    begin D.Step(4275); goto B4275 end;
  B4275:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(1);
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+14);
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4290;
    D.Invoke(D.Target(9),3);
    Exit;
  B4290:
    begin D.Step(4227); goto B4227 end;
  B4292:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4293, B4302, B4311, B4313, B4317, B4331, B4335, B4337, B4342;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4293: goto B4293;
      4302: goto B4302;
      4311: goto B4311;
      4313: goto B4313;
      4317: goto B4317;
      4331: goto B4331;
      4335: goto B4335;
      4337: goto B4337;
      4342: goto B4342;
    else D.Trap('invalid continuation') end;
  B4293:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4311); goto B4311 end end else begin D.Step(4302); goto B4302 end;
  B4302:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := Ord(v7=0);
    D.ResultWord(v8);
    begin D.Step(4311); goto B4311 end;
  B4311:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4317); goto B4317 end else begin D.Step(4313); goto B4313 end;
  B4313:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(4337); goto B4337 end;
  B4317:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (9));
    v8 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4331;
    D.Invoke(D.Target(12),15);
    Exit;
  B4331:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4337); goto B4337 end else begin D.Step(4335); goto B4335 end;
  B4335:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(4337); goto B4337 end;
  B4337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 4342;
    D.Invoke(D.Target(16),7);
    Exit;
  B4342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4343, B4356, B4379, B4389;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      4343: goto B4343;
      4356: goto B4356;
      4379: goto B4379;
      4389: goto B4389;
    else D.Trap('invalid continuation') end;
  B4343:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 4356;
    D.Enter(8,D.Frame^);
    Exit;
  B4356:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := LongInt(Int64(v14) - (v16));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v17);
    PC := 4379;
    D.Invoke(D.Target(12),9);
    Exit;
  B4379:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (9));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4389;
    D.Enter(7,D.Frame^);
    Exit;
  B4389:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4394, B4417, B4423, B4428, B4461, B4468, B4485, B4488, B4503, B4517;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4394: goto B4394;
      4417: goto B4417;
      4423: goto B4423;
      4428: goto B4428;
      4461: goto B4461;
      4468: goto B4468;
      4485: goto B4485;
      4488: goto B4488;
      4503: goto B4503;
      4517: goto B4517;
    else D.Trap('invalid continuation') end;
  B4394:
    D.Reserve(5);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 4417;
    D.Enter(39,v5);
    Exit;
  B4417:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 4423;
    D.Enter(39,v2);
    Exit;
  B4423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 4428;
    D.Enter(39,v2);
    Exit;
  B4428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+269;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Reserve(4);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 79;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    D.Words[D.Check(Int64(v6)+2)] := 79;
    v9 := D.Pool()+270;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(79);
    D.ResultWord(v11);
    PC := 4461;
    D.Invoke(D.Target(4),14);
    Exit;
  B4461:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(4488); goto B4488 end else begin D.Step(4468); goto B4468 end;
  B4468:
    v1 := D.Pool()+271;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v5);
    v6 := D.Words[D.Global(2)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 4485;
    D.IndirectCall();
    Exit;
  B4485:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B4488:
    v1 := D.Pool()+279;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4503;
    D.IndirectCall();
    Exit;
  B4503:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+286;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4517;
    D.Enter(17,D.Frame^);
    Exit;
  B4517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4518, B4530, B4537, B4543, B4556, B4570;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4518: goto B4518;
      4530: goto B4530;
      4537: goto B4537;
      4543: goto B4543;
      4556: goto B4556;
      4570: goto B4570;
    else D.Trap('invalid continuation') end;
  B4518:
    D.Reserve(1);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 4530;
    D.Enter(39,v2);
    Exit;
  B4530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 4537;
    D.Invoke(D.Target(4),15);
    Exit;
  B4537:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4570); goto B4570 end else begin D.Step(4543); goto B4543 end;
  B4543:
    v1 := D.Pool()+288;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4556;
    D.IndirectCall();
    Exit;
  B4556:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+293;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4570;
    D.Enter(17,D.Frame^);
    Exit;
  B4570:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4571, B4581, B4597, B4602, B4618, B4626, B4628, B4630, B4636;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4571: goto B4571;
      4581: goto B4581;
      4597: goto B4597;
      4602: goto B4602;
      4618: goto B4618;
      4626: goto B4626;
      4628: goto B4628;
      4630: goto B4630;
      4636: goto B4636;
    else D.Trap('invalid continuation') end;
  B4571:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(4581); goto B4581 end;
  B4581:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(4581); goto B4581 end else begin D.Step(4597); goto B4597 end;
  B4597:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4602); goto B4602 end;
  B4602:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Check(D.Frame^+6);
    v9 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4618;
    D.Invoke(D.Target(12),15);
    Exit;
  B4618:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 > 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4628); goto B4628 end end else begin D.Step(4626); goto B4626 end;
  B4626:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(4628); goto B4628 end;
  B4628:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4602); goto B4602 end else begin D.Step(4630); goto B4630 end;
  B4630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 4636;
    D.Invoke(D.Target(3),2);
    Exit;
  B4636:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B4637, B4651, B4659, B4661, B4663, B4671, B4673, B4675, B4683, B4685, B4687, B4695, B4698, B4700, B4708, B4711, B4713, B4721, B4723, B4725, B4733, B4735, B4737, B4745, B4747, B4749, B4757, B4759, B4761, B4769, B4771, B4773, B4781, B4784, B4786, B4794, B4797, B4799, B4807, B4810, B4812, B4820, B4828, B4851, B4855, B4857;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4637: goto B4637;
      4651: goto B4651;
      4659: goto B4659;
      4661: goto B4661;
      4663: goto B4663;
      4671: goto B4671;
      4673: goto B4673;
      4675: goto B4675;
      4683: goto B4683;
      4685: goto B4685;
      4687: goto B4687;
      4695: goto B4695;
      4698: goto B4698;
      4700: goto B4700;
      4708: goto B4708;
      4711: goto B4711;
      4713: goto B4713;
      4721: goto B4721;
      4723: goto B4723;
      4725: goto B4725;
      4733: goto B4733;
      4735: goto B4735;
      4737: goto B4737;
      4745: goto B4745;
      4747: goto B4747;
      4749: goto B4749;
      4757: goto B4757;
      4759: goto B4759;
      4761: goto B4761;
      4769: goto B4769;
      4771: goto B4771;
      4773: goto B4773;
      4781: goto B4781;
      4784: goto B4784;
      4786: goto B4786;
      4794: goto B4794;
      4797: goto B4797;
      4799: goto B4799;
      4807: goto B4807;
      4810: goto B4810;
      4812: goto B4812;
      4820: goto B4820;
      4828: goto B4828;
      4851: goto B4851;
      4855: goto B4855;
      4857: goto B4857;
    else D.Trap('invalid continuation') end;
  B4637:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 4651;
    D.Invoke(D.Target(12),12);
    Exit;
  B4651:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+295;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4663); goto B4663 end else begin D.Step(4659); goto B4659 end;
  B4659:
    PC := 4661;
    D.Enter(26,D.Frame^);
    Exit;
  B4661:
    begin D.Step(4857); goto B4857 end;
  B4663:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+296;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4675); goto B4675 end else begin D.Step(4671); goto B4671 end;
  B4671:
    PC := 4673;
    D.Enter(27,D.Frame^);
    Exit;
  B4673:
    begin D.Step(4857); goto B4857 end;
  B4675:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+297;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4687); goto B4687 end else begin D.Step(4683); goto B4683 end;
  B4683:
    PC := 4685;
    D.Enter(28,D.Frame^);
    Exit;
  B4685:
    begin D.Step(4857); goto B4857 end;
  B4687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+298;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4700); goto B4700 end else begin D.Step(4695); goto B4695 end;
  B4695:
    D.ResultWord(1);
    PC := 4698;
    D.Enter(30,D.Frame^);
    Exit;
  B4698:
    begin D.Step(4857); goto B4857 end;
  B4700:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+299;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4713); goto B4713 end else begin D.Step(4708); goto B4708 end;
  B4708:
    D.ResultWord(0);
    PC := 4711;
    D.Enter(30,D.Frame^);
    Exit;
  B4711:
    begin D.Step(4857); goto B4857 end;
  B4713:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+300;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4725); goto B4725 end else begin D.Step(4721); goto B4721 end;
  B4721:
    PC := 4723;
    D.Enter(32,D.Frame^);
    Exit;
  B4723:
    begin D.Step(4857); goto B4857 end;
  B4725:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+301;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4737); goto B4737 end else begin D.Step(4733); goto B4733 end;
  B4733:
    PC := 4735;
    D.Enter(34,D.Frame^);
    Exit;
  B4735:
    begin D.Step(4857); goto B4857 end;
  B4737:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+302;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4749); goto B4749 end else begin D.Step(4745); goto B4745 end;
  B4745:
    PC := 4747;
    D.Enter(38,D.Frame^);
    Exit;
  B4747:
    begin D.Step(4857); goto B4857 end;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+304;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4761); goto B4761 end else begin D.Step(4757); goto B4757 end;
  B4757:
    PC := 4759;
    D.Enter(40,D.Frame^);
    Exit;
  B4759:
    begin D.Step(4857); goto B4857 end;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+306;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4773); goto B4773 end else begin D.Step(4769); goto B4769 end;
  B4769:
    PC := 4771;
    D.Enter(41,D.Frame^);
    Exit;
  B4771:
    begin D.Step(4857); goto B4857 end;
  B4773:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+308;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4786); goto B4786 end else begin D.Step(4781); goto B4781 end;
  B4781:
    D.ResultWord(0);
    PC := 4784;
    D.Enter(42,D.Frame^);
    Exit;
  B4784:
    begin D.Step(4857); goto B4857 end;
  B4786:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+310;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4799); goto B4799 end else begin D.Step(4794); goto B4794 end;
  B4794:
    D.ResultWord(1);
    PC := 4797;
    D.Enter(42,D.Frame^);
    Exit;
  B4797:
    begin D.Step(4857); goto B4857 end;
  B4799:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+312;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4812); goto B4812 end else begin D.Step(4807); goto B4807 end;
  B4807:
    D.ResultWord(2);
    PC := 4810;
    D.Enter(42,D.Frame^);
    Exit;
  B4810:
    begin D.Step(4857); goto B4857 end;
  B4812:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+314;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4855); goto B4855 end else begin D.Step(4820); goto B4820 end;
  B4820:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(257);
    D.ResultWord(v1);
    PC := 4828;
    D.Invoke(D.Target(13),1);
    Exit;
  B4828:
    v1 := D.Pool()+316;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := KronosDivide(v3,1000,kdDiv);
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := KronosDivide(v5,1000,kdMod);
    D.Store(v6);
    v7 := D.Words[D.Global(2)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4851;
    D.IndirectCall();
    Exit;
  B4851:
    D.Release(2);
    begin D.Step(4857); goto B4857 end;
  B4855:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4857:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4859, B4866, B4881;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4859: goto B4859;
      4866: goto B4866;
      4881: goto B4881;
    else D.Trap('invalid continuation') end;
  B4859:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(4866); goto B4866 end;
  B4866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4866); goto B4866 end else begin D.Step(4881); goto B4881 end;
  B4881:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4882;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4882: goto B4882;
    else D.Trap('invalid continuation') end;
  B4882:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := v7 and (31);
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := D.Check(v6);
    if Cardinal(v8)>31 then D.Trap('set element');
    D.Words[v9] := D.Words[v9] or (1 shl v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4902;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4902: goto B4902;
    else D.Trap('invalid continuation') end;
  B4902:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (31);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v6,5 and 31);
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v8) shr (v4 and 31)));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4919, B4931, B4951, B4955, B4957, B4962, B4963;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4919: goto B4919;
      4931: goto B4931;
      4951: goto B4951;
      4955: goto B4955;
      4957: goto B4957;
      4962: goto B4962;
      4963: goto B4963;
    else D.Trap('invalid continuation') end;
  B4919:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v4 > v8);
    if v9=0 then begin D.Step(4957); goto B4957 end else begin D.Step(4931); goto B4931 end;
  B4931:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Check(Int64(v9)+16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 4951;
    D.Invoke(D.Target(17),6);
    Exit;
  B4951:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 4955;
    D.Enter(13,D.Frame^);
    Exit;
  B4955:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(4957); goto B4957 end;
  B4957:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(4963); goto B4963 end else begin D.Step(4962); goto B4962 end;
  B4962:
    D.ReturnFrame();
    Exit;
  B4963:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v8,v6)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    Inc(D.Words[D.Check(v11)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4977, B5035, B5040, B5068, B5073, B5078, B5082, B5084, B5096, B5112, B5114, B5119, B5124, B5128, B5141, B5157, B5161, B5163, B5168, B5169, B5171, B5176, B5183, B5205;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4977: goto B4977;
      5035: goto B5035;
      5040: goto B5040;
      5068: goto B5068;
      5073: goto B5073;
      5078: goto B5078;
      5082: goto B5082;
      5084: goto B5084;
      5096: goto B5096;
      5112: goto B5112;
      5114: goto B5114;
      5119: goto B5119;
      5124: goto B5124;
      5128: goto B5128;
      5141: goto B5141;
      5157: goto B5157;
      5161: goto B5161;
      5163: goto B5163;
      5168: goto B5168;
      5169: goto B5169;
      5171: goto B5171;
      5176: goto B5176;
      5183: goto B5183;
      5205: goto B5205;
    else D.Trap('invalid continuation') end;
  B4977:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v3;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Check(D.Frame^+11);
    v6 := D.Check(D.Frame^+12);
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Check(D.Frame^+13);
    v9 := D.Check(D.Frame^+14);
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v8)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v11 := -(1);
    v12 := D.Check(D.Frame^+7);
    v13 := D.Check(D.Frame^+9);
    v14 := D.Check(D.Frame^+6);
    D.ResultWord(0);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 5035;
    D.Invoke(D.Target(9),3);
    Exit;
  B5035:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.Step(5114); goto B5114 end else begin D.Step(5040); goto B5040 end;
  B5040:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v11;
    v12 := D.Check(D.Frame^+4);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Check(D.Frame^+6);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 5068;
    D.Invoke(D.Target(12),14);
    Exit;
  B5068:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(5096); goto B5096 end else begin D.Step(5073); goto B5073 end;
  B5073:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5082); goto B5082 end end else begin D.Step(5078); goto B5078 end;
  B5078:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    begin D.Step(5082); goto B5082 end;
  B5082:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5096); goto B5096 end else begin D.Step(5084); goto B5084 end;
  B5084:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+7);
    D.ForwardWords(v1,v2,2);
    v3 := D.Check(D.Frame^+13);
    v4 := D.Check(D.Frame^+9);
    D.ForwardWords(v3,v4,2);
    begin D.Step(5096); goto B5096 end;
  B5096:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := -(1);
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5112;
    D.Invoke(D.Target(9),3);
    Exit;
  B5112:
    begin D.Step(5035); goto B5035 end;
  B5114:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5128); goto B5128 end else begin D.Step(5119); goto B5119 end;
  B5119:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(36);
    PC := 5124;
    D.Enter(47,v1);
    Exit;
  B5124:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B5128:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := Ord(v4 < v9);
    if v10=0 then begin D.Step(5163); goto B5163 end else begin D.Step(5141); goto B5141 end;
  B5141:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 5157;
    D.Invoke(D.Target(17),6);
    Exit;
  B5157:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 5161;
    D.Enter(13,D.Frame^);
    Exit;
  B5161:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(5163); goto B5163 end;
  B5163:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(5169); goto B5169 end else begin D.Step(5168); goto B5168 end;
  B5168:
    D.ReturnFrame();
    Exit;
  B5169:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(5171); goto B5171 end;
  B5171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5205); goto B5205 end else begin D.Step(5176); goto B5176 end;
  B5176:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(5205); goto B5205 end else begin D.Step(5183); goto B5183 end;
  B5183:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+14)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v9,v10)];
    D.Bytes[D.ByteIndex(v8,v6)] := Byte(v12);
    v13 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    Inc(D.Words[D.Check(v15)],1);
    begin D.Step(5171); goto B5171 end;
  B5205:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v2)+0)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5215, B5229, B5233, B5238, B5242, B5255, B5262, B5275, B5279, B5283, B5291, B5302, B5304, B5311, B5326, B5337, B5339, B5353, B5366, B5373, B5386, B5388, B5397, B5412, B5423, B5425, B5437, B5441, B5455, B5461, B5468, B5483, B5487, B5493, B5495, B5500, B5502, B5505, B5510, B5515, B5518, B5522, B5523, B5525, B5540, B5549, B5551, B5560, B5570;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5215: goto B5215;
      5229: goto B5229;
      5233: goto B5233;
      5238: goto B5238;
      5242: goto B5242;
      5255: goto B5255;
      5262: goto B5262;
      5275: goto B5275;
      5279: goto B5279;
      5283: goto B5283;
      5291: goto B5291;
      5302: goto B5302;
      5304: goto B5304;
      5311: goto B5311;
      5326: goto B5326;
      5337: goto B5337;
      5339: goto B5339;
      5353: goto B5353;
      5366: goto B5366;
      5373: goto B5373;
      5386: goto B5386;
      5388: goto B5388;
      5397: goto B5397;
      5412: goto B5412;
      5423: goto B5423;
      5425: goto B5425;
      5437: goto B5437;
      5441: goto B5441;
      5455: goto B5455;
      5461: goto B5461;
      5468: goto B5468;
      5483: goto B5483;
      5487: goto B5487;
      5493: goto B5493;
      5495: goto B5495;
      5500: goto B5500;
      5502: goto B5502;
      5505: goto B5505;
      5510: goto B5510;
      5515: goto B5515;
      5518: goto B5518;
      5522: goto B5522;
      5523: goto B5523;
      5525: goto B5525;
      5540: goto B5540;
      5549: goto B5549;
      5551: goto B5551;
      5560: goto B5560;
      5570: goto B5570;
    else D.Trap('invalid continuation') end;
  B5215:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := 7+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    begin D.Step(5229); goto B5229 end;
  B5229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5238); goto B5238 end end else begin D.Step(5233); goto B5233 end;
  B5233:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(5238); goto B5238 end;
  B5238:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5510); goto B5510 end else begin D.Step(5242); goto B5242 end;
  B5242:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(5441); goto B5441 end else begin D.Step(5255); goto B5255 end;
  B5255:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(5283); goto B5283 end else begin D.Step(5262); goto B5262 end;
  B5262:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(5283); goto B5283 end else begin D.Step(5275); goto B5275 end;
  B5275:
    D.ResultWord(32);
    PC := 5279;
    D.Enter(47,D.Frame^);
    Exit;
  B5279:
    v1 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5255); goto B5255 end;
  B5283:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 > v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5510); goto B5510 end else begin D.Step(5291); goto B5291 end;
  B5291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 5302;
    D.Enter(45,D.Frame^);
    Exit;
  B5302:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5353); goto B5353 end else begin D.Step(5304); goto B5304 end;
  B5304:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5337); goto B5337 end end else begin D.Step(5311); goto B5311 end;
  B5311:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    v7 := Ord(v6 = 32);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5337); goto B5337 end end else begin D.Step(5326); goto B5326 end;
  B5326:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    v7 := Ord(v6=0);
    D.ResultWord(v7);
    begin D.Step(5337); goto B5337 end;
  B5337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5229); goto B5229 end else begin D.Step(5339); goto B5339 end;
  B5339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(5510); goto B5510 end;
  B5353:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 92);
    if v6=0 then begin D.Step(5229); goto B5229 end else begin D.Step(5366); goto B5366 end;
  B5366:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5229); goto B5229 end else begin D.Step(5373); goto B5373 end;
  B5373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^-2)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v5)];
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 5386;
    D.Enter(45,D.Frame^);
    Exit;
  B5386:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5229); goto B5229 end else begin D.Step(5388); goto B5388 end;
  B5388:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v2 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5423); goto B5423 end end else begin D.Step(5397); goto B5397 end;
  B5397:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    v7 := Ord(v6 = 32);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5423); goto B5423 end end else begin D.Step(5412); goto B5412 end;
  B5412:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    v7 := Ord(v6=0);
    D.ResultWord(v7);
    begin D.Step(5423); goto B5423 end;
  B5423:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5229); goto B5229 end else begin D.Step(5425); goto B5425 end;
  B5425:
    v1 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v6);
    PC := 5437;
    D.Enter(47,D.Frame^);
    Exit;
  B5437:
    v1 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5229); goto B5229 end;
  B5441:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5=0);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(5510); goto B5510 end else begin D.Step(5455); goto B5455 end;
  B5455:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(5502); goto B5502 end else begin D.Step(5461); goto B5461 end;
  B5461:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5493); goto B5493 end else begin D.Step(5468); goto B5468 end;
  B5468:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    v7 := Ord(v6 = 36);
    if v7=0 then begin D.Step(5493); goto B5493 end else begin D.Step(5483); goto B5483 end;
  B5483:
    D.ResultWord(36);
    PC := 5487;
    D.Enter(47,D.Frame^);
    Exit;
  B5487:
    v1 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(5229); goto B5229 end;
  B5493:
    PC := 5495;
    D.Enter(48,D.Frame^);
    Exit;
  B5495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(5229); goto B5229 end else begin D.Step(5500); goto B5500 end;
  B5500:
    begin D.Step(5510); goto B5510 end;
  B5502:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5505;
    D.Enter(47,D.Frame^);
    Exit;
  B5505:
    v1 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5229); goto B5229 end;
  B5510:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5570); goto B5570 end else begin D.Step(5515); goto B5515 end;
  B5515:
    D.ResultWord(0);
    PC := 5518;
    D.Enter(47,D.Frame^);
    Exit;
  B5518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(5523); goto B5523 end else begin D.Step(5522); goto B5522 end;
  B5522:
    D.ReturnFrame();
    Exit;
  B5523:
    v1 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(5525); goto B5525 end;
  B5525:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 < 0);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(5549); goto B5549 end end else begin D.Step(5540); goto B5540 end;
  B5540:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Bytes[D.ByteIndex(v5,v3)];
    v7 := Ord(v6 <> 32);
    D.ResultWord(v7);
    begin D.Step(5549); goto B5549 end;
  B5549:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5525); goto B5525 end else begin D.Step(5551); goto B5551 end;
  B5551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(5570); goto B5570 end else begin D.Step(5560); goto B5560 end;
  B5560:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 5570;
    D.Invoke(D.Target(12),12);
    Exit;
  B5570:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B5571, B5591, B5597, B5604, B5606, B5607, B5619, B5624, B5628, B5646, B5649, B5656, B5679, B5684;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5571: goto B5571;
      5591: goto B5591;
      5597: goto B5597;
      5604: goto B5604;
      5606: goto B5606;
      5607: goto B5607;
      5619: goto B5619;
      5624: goto B5624;
      5628: goto B5628;
      5646: goto B5646;
      5649: goto B5649;
      5656: goto B5656;
      5679: goto B5679;
      5684: goto B5684;
    else D.Trap('invalid continuation') end;
  B5571:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(32);
    PC := 5591;
    D.Invoke(D.Target(12),12);
    Exit;
  B5591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5604); goto B5604 end end else begin D.Step(5597); goto B5597 end;
  B5597:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5=0);
    D.ResultWord(v6);
    begin D.Step(5604); goto B5604 end;
  B5604:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5607); goto B5607 end else begin D.Step(5606); goto B5606 end;
  B5606:
    D.ReturnFrame();
    Exit;
  B5607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 5619;
    D.Invoke(D.Target(12),13);
    Exit;
  B5619:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5628); goto B5628 end else begin D.Step(5624); goto B5624 end;
  B5624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(5628); goto B5628 end;
  B5628:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 5646;
    D.Invoke(D.Target(17),6);
    Exit;
  B5646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 5649;
    D.Enter(13,D.Frame^);
    Exit;
  B5649:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(5684); goto B5684 end else begin D.Step(5656); goto B5656 end;
  B5656:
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
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) - (v12));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 5679;
    D.Invoke(D.Target(12),9);
    Exit;
  B5679:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(5684); goto B5684 end;
  B5684:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B5685, B5701, B5715, B5724, B5733, B5741, B5747, B5752;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5685: goto B5685;
      5701: goto B5701;
      5715: goto B5715;
      5724: goto B5724;
      5733: goto B5733;
      5741: goto B5741;
      5747: goto B5747;
      5752: goto B5752;
    else D.Trap('invalid continuation') end;
  B5685:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5701); goto B5701 end;
  B5701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5715;
    D.Invoke(D.Target(17),6);
    Exit;
  B5715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5701); goto B5701 end else begin D.Step(5724); goto B5724 end;
  B5724:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 5733;
    D.Invoke(D.Target(17),6);
    Exit;
  B5733:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(5747); goto B5747 end else begin D.Step(5741); goto B5741 end;
  B5741:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 5747;
    D.Invoke(D.Target(4),3);
    Exit;
  B5747:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 5752;
    D.Invoke(D.Target(17),5);
    Exit;
  B5752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B5756, B5765, B5768, B5774, B5775;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5756: goto B5756;
      5765: goto B5765;
      5768: goto B5768;
      5774: goto B5774;
      5775: goto B5775;
    else D.Trap('invalid continuation') end;
  B5756:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 5765;
    D.Invoke(D.Target(17),4);
    Exit;
  B5765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 5768;
    D.Enter(13,D.Frame^);
    Exit;
  B5768:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(5775); goto B5775 end else begin D.Step(5774); goto B5774 end;
  B5774:
    D.ReturnFrame();
    Exit;
  B5775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B5802, B5811, B5814, B5823, B5828, B5832;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5802: goto B5802;
      5811: goto B5811;
      5814: goto B5814;
      5823: goto B5823;
      5828: goto B5828;
      5832: goto B5832;
    else D.Trap('invalid continuation') end;
  B5802:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5814); goto B5814 end else begin D.Step(5811); goto B5811 end;
  B5811:
    D.Trap('TRAP 72');
    Exit;
  B5814:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(9)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    PC := 5823;
    D.Enter(50,D.Frame^);
    Exit;
  B5823:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5832); goto B5832 end else begin D.Step(5828); goto B5828 end;
  B5828:
    D.ResultWord(5);
    PC := 5832;
    D.Invoke(D.Target(3),9);
    Exit;
  B5832:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5833, B5851, B5865, B5868, B5874, B5875, B5880, B5902, B5905, B5911, B5912, B5928, B5930, B5932, B5941, B5945, B5948, B5950, B5951, B5958, B5970, B5973, B5979, B5980;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5833: goto B5833;
      5851: goto B5851;
      5865: goto B5865;
      5868: goto B5868;
      5874: goto B5874;
      5875: goto B5875;
      5880: goto B5880;
      5902: goto B5902;
      5905: goto B5905;
      5911: goto B5911;
      5912: goto B5912;
      5928: goto B5928;
      5930: goto B5930;
      5932: goto B5932;
      5941: goto B5941;
      5945: goto B5945;
      5948: goto B5948;
      5950: goto B5950;
      5951: goto B5951;
      5958: goto B5958;
      5970: goto B5970;
      5973: goto B5973;
      5979: goto B5979;
      5980: goto B5980;
    else D.Trap('invalid continuation') end;
  B5833:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Pool()+326;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5930); goto B5930 end else begin D.Step(5851); goto B5851 end;
  B5851:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 5865;
    D.Invoke(D.Target(17),6);
    Exit;
  B5865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 5868;
    D.Enter(13,D.Frame^);
    Exit;
  B5868:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(5875); goto B5875 end else begin D.Step(5874); goto B5874 end;
  B5874:
    D.ReturnFrame();
    Exit;
  B5875:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5880;
    D.Invoke(D.Target(12),1);
    Exit;
  B5880:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (2));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 5902;
    D.Invoke(D.Target(17),6);
    Exit;
  B5902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 5905;
    D.Enter(13,D.Frame^);
    Exit;
  B5905:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(5912); goto B5912 end else begin D.Step(5911); goto B5911 end;
  B5911:
    D.ReturnFrame();
    Exit;
  B5912:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Check(v1);
    if (0<0) or (0>D.Words[D.Check(v2+1)]) then D.Trap('dynamic array range');
    v3 := D.Words[v2];
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5928;
    D.Invoke(D.Target(12),3);
    Exit;
  B5928:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(5930); goto B5930 end;
  B5930:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(5932); goto B5932 end;
  B5932:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5941;
    D.Enter(49,D.Frame^);
    Exit;
  B5941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5948); goto B5948 end end else begin D.Step(5945); goto B5945 end;
  B5945:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(5948); goto B5948 end;
  B5948:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5951); goto B5951 end else begin D.Step(5950); goto B5950 end;
  B5950:
    D.ReturnFrame();
    Exit;
  B5951:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(5980); goto B5980 end else begin D.Step(5958); goto B5958 end;
  B5958:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 5970;
    D.Invoke(D.Target(17),6);
    Exit;
  B5970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 5973;
    D.Enter(13,D.Frame^);
    Exit;
  B5973:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(5980); goto B5980 end else begin D.Step(5979); goto B5979 end;
  B5979:
    D.ReturnFrame();
    Exit;
  B5980:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Check(D.Frame^+11);
    D.ForwardWords(v6,v7,2);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+10)] := v9;
    begin D.Step(5932); goto B5932 end;
  end;
  procedure Routine54;
  label B5997, B6001, B6006, B6015, B6017, B6021;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5997: goto B5997;
      6001: goto B6001;
      6006: goto B6006;
      6015: goto B6015;
      6017: goto B6017;
      6021: goto B6021;
    else D.Trap('invalid continuation') end;
  B5997:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(6001); goto B6001 end;
  B6001:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6017); goto B6017 end else begin D.Step(6006); goto B6006 end;
  B6006:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(9)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    PC := 6015;
    D.Enter(50,D.Frame^);
    Exit;
  B6015:
    begin D.Step(6001); goto B6001 end;
  B6017:
    D.ResultWord(5);
    PC := 6021;
    D.Invoke(D.Target(3),9);
    Exit;
  B6021:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B6022, B6030, B6049, B6055;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6022: goto B6022;
      6030: goto B6030;
      6049: goto B6049;
      6055: goto B6055;
    else D.Trap('invalid continuation') end;
  B6022:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    PC := 6030;
    D.Invoke(D.Target(2),33);
    Exit;
  B6030:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 or (128);
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Pool()+327;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 6049;
    D.Invoke(D.Target(4),10);
    Exit;
  B6049:
    v1 := D.Pool()+328;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6055;
    D.Enter(18,D.Frame^);
    Exit;
  B6055:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B6061, B6069, B6075;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6061: goto B6061;
      6069: goto B6069;
      6075: goto B6075;
    else D.Trap('invalid continuation') end;
  B6061:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6075); goto B6075 end else begin D.Step(6069); goto B6069 end;
  B6069:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 6075;
    D.Invoke(D.Target(4),3);
    Exit;
  B6075:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B6076, B6100, B6121, B6124, B6130, B6132, B6139, B6147, B6157, B6165, B6167, B6174, B6184, B6199, B6204, B6206, B6210, B6222, B6225, B6231, B6233, B6262, B6277, B6285, B6295, B6298, B6306, B6310, B6318, B6331, B6338, B6346, B6348, B6357, B6359, B6365, B6368, B6373, B6376, B6381, B6383, B6392, B6394, B6399, B6403, B6405, B6414, B6416, B6425, B6436, B6440, B6442, B6446, B6448, B6460;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      6076: goto B6076;
      6100: goto B6100;
      6121: goto B6121;
      6124: goto B6124;
      6130: goto B6130;
      6132: goto B6132;
      6139: goto B6139;
      6147: goto B6147;
      6157: goto B6157;
      6165: goto B6165;
      6167: goto B6167;
      6174: goto B6174;
      6184: goto B6184;
      6199: goto B6199;
      6204: goto B6204;
      6206: goto B6206;
      6210: goto B6210;
      6222: goto B6222;
      6225: goto B6225;
      6231: goto B6231;
      6233: goto B6233;
      6262: goto B6262;
      6277: goto B6277;
      6285: goto B6285;
      6295: goto B6295;
      6298: goto B6298;
      6306: goto B6306;
      6310: goto B6310;
      6318: goto B6318;
      6331: goto B6331;
      6338: goto B6338;
      6346: goto B6346;
      6348: goto B6348;
      6357: goto B6357;
      6359: goto B6359;
      6365: goto B6365;
      6368: goto B6368;
      6373: goto B6373;
      6376: goto B6376;
      6381: goto B6381;
      6383: goto B6383;
      6392: goto B6392;
      6394: goto B6394;
      6399: goto B6399;
      6403: goto B6403;
      6405: goto B6405;
      6414: goto B6414;
      6416: goto B6416;
      6425: goto B6425;
      6436: goto B6436;
      6440: goto B6440;
      6442: goto B6442;
      6446: goto B6446;
      6448: goto B6448;
      6460: goto B6460;
    else D.Trap('invalid continuation') end;
  B6076:
    D.SaveValues();
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6100;
    D.Invoke(D.Target(12),1);
    Exit;
  B6100:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 6121;
    D.Invoke(D.Target(17),6);
    Exit;
  B6121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 6124;
    D.Enter(13,D.Frame^);
    Exit;
  B6124:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(6132); goto B6132 end else begin D.Step(6130); goto B6130 end;
  B6130:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6132:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6139;
    D.Invoke(D.Target(12),3);
    Exit;
  B6139:
    v1 := D.Check(D.Frame^+15);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6165); goto B6165 end end else begin D.Step(6147); goto B6147 end;
  B6147:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(6165); goto B6165 end end else begin D.Step(6157); goto B6157 end;
  B6157:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    D.ResultWord(v5);
    begin D.Step(6165); goto B6165 end;
  B6165:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6139); goto B6139 end else begin D.Step(6167); goto B6167 end;
  B6167:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6174); goto B6174 end;
  B6174:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    if v5=0 then begin D.Step(6210); goto B6210 end else begin D.Step(6184); goto B6184 end;
  B6184:
    v1 := D.Reserve(2);
    v2 := D.Pool()+330;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6199;
    D.Enter(6,D.Frame^);
    Exit;
  B6199:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6206); goto B6206 end else begin D.Step(6204); goto B6204 end;
  B6204:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6206:
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(6262); goto B6262 end;
  B6210:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 6222;
    D.Invoke(D.Target(17),6);
    Exit;
  B6222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 6225;
    D.Enter(13,D.Frame^);
    Exit;
  B6225:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(6233); goto B6233 end else begin D.Step(6231); goto B6231 end;
  B6231:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6233:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(46);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+12)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(64);
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := LongInt(Int64(v10) + (3));
    v12 := D.Words[D.Check(D.Frame^+12)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    D.Bytes[D.ByteIndex(v9,v11)] := Byte(0);
    begin D.Step(6262); goto B6262 end;
  B6262:
    v1 := D.ExternalWord(D.Target(3),10);
    D.Store(v1);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Pool()+331;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 6277;
    D.Invoke(D.Target(4),63);
    Exit;
  B6277:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6359); goto B6359 end else begin D.Step(6285); goto B6285 end;
  B6285:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.ExternalWord(D.Target(4),9);
    v3 := Ord(v2 = 143);
    if v3=0 then begin D.Step(6310); goto B6310 end else begin D.Step(6295); goto B6295 end;
  B6295:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(6348); goto B6348 end else begin D.Step(6298); goto B6298 end;
  B6298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+332;
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 6306;
    D.Enter(18,D.Frame^);
    Exit;
  B6306:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(6348); goto B6348 end;
  B6310:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := Ord(v1 = 137);
    if v2=0 then begin D.Step(6338); goto B6338 end else begin D.Step(6318); goto B6318 end;
  B6318:
    v1 := D.Pool()+334;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6331;
    D.IndirectCall();
    Exit;
  B6331:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(6348); goto B6348 end;
  B6338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+340;
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 6346;
    D.Enter(18,D.Frame^);
    Exit;
  B6346:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(6348); goto B6348 end;
  B6348:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6357;
    D.Invoke(D.Target(17),6);
    Exit;
  B6357:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B6359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    PC := 6365;
    D.Enter(55,D.Frame^);
    Exit;
  B6365:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6376); goto B6376 end end else begin D.Step(6368); goto B6368 end;
  B6368:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6373;
    D.Invoke(D.Target(4),18);
    Exit;
  B6373:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(6376); goto B6376 end;
  B6376:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(6394); goto B6394 end else begin D.Step(6381); goto B6381 end;
  B6381:
    PC := 6383;
    D.Enter(57,D.Frame^);
    Exit;
  B6383:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6392;
    D.Invoke(D.Target(17),6);
    Exit;
  B6392:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6394:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6399;
    D.Enter(51,D.Frame^);
    Exit;
  B6399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(6416); goto B6416 end else begin D.Step(6403); goto B6403 end;
  B6403:
    PC := 6405;
    D.Enter(57,D.Frame^);
    Exit;
  B6405:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6414;
    D.Invoke(D.Target(17),6);
    Exit;
  B6414:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6416:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6425;
    D.Enter(53,D.Frame^);
    Exit;
  B6425:
    D.Release(1);
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6436;
    D.Invoke(D.Target(17),6);
    Exit;
  B6436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(6448); goto B6448 end else begin D.Step(6440); goto B6440 end;
  B6440:
    PC := 6442;
    D.Enter(57,D.Frame^);
    Exit;
  B6442:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 6446;
    D.Enter(50,D.Frame^);
    Exit;
  B6446:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6448:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(9)] := v5;
    D.ResultWord(7);
    PC := 6460;
    D.Invoke(D.Target(3),9);
    Exit;
  B6460:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B6462, B6469, B6470, B6478, B6491, B6498, B6500, B6508, B6521, B6525, B6532, B6534, B6541, B6550, B6557, B6559;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6462: goto B6462;
      6469: goto B6469;
      6470: goto B6470;
      6478: goto B6478;
      6491: goto B6491;
      6498: goto B6498;
      6500: goto B6500;
      6508: goto B6508;
      6521: goto B6521;
      6525: goto B6525;
      6532: goto B6532;
      6534: goto B6534;
      6541: goto B6541;
      6550: goto B6550;
      6557: goto B6557;
      6559: goto B6559;
    else D.Trap('invalid continuation') end;
  B6462:
    D.Reserve(2);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6469;
    D.Invoke(D.Target(4),17);
    Exit;
  B6469:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(6470); goto B6470 end;
  B6470:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 6478;
    D.Invoke(D.Target(4),38);
    Exit;
  B6478:
    v1 := D.ExternalWord(D.Target(4),7);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Pool()+342;
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 6491;
    D.Enter(18,D.Frame^);
    Exit;
  B6491:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(6500); goto B6500 end else begin D.Step(6498); goto B6498 end;
  B6498:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 < v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6559); goto B6559 end else begin D.Step(6508); goto B6508 end;
  B6508:
    v1 := D.Global(10);
    v2 := D.Global(11);
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 6521;
    D.Invoke(D.Target(17),6);
    Exit;
  B6521:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 6525;
    D.Enter(13,D.Frame^);
    Exit;
  B6525:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(6534); goto B6534 end else begin D.Step(6532); goto B6532 end;
  B6532:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6534:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 6541;
    D.Invoke(D.Target(4),16);
    Exit;
  B6541:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Pool()+344;
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 6550;
    D.Enter(18,D.Frame^);
    Exit;
  B6550:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(6470); goto B6470 end else begin D.Step(6557); goto B6557 end;
  B6557:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6559:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B6561, B6570, B6585, B6589, B6596, B6597;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6561: goto B6561;
      6570: goto B6570;
      6585: goto B6585;
      6589: goto B6589;
      6596: goto B6596;
      6597: goto B6597;
    else D.Trap('invalid continuation') end;
  B6561:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(6597); goto B6597 end else begin D.Step(6570); goto B6570 end;
  B6570:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Check(Int64(v6)+16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 6585;
    D.Invoke(D.Target(17),6);
    Exit;
  B6585:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 6589;
    D.Enter(13,D.Frame^);
    Exit;
  B6589:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(6597); goto B6597 end else begin D.Step(6596); goto B6596 end;
  B6596:
    D.ReturnFrame();
    Exit;
  B6597:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (6));
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B6609, B6623, B6638, B6642, B6649, B6650, B6652, B6657, B6677;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6609: goto B6609;
      6623: goto B6623;
      6638: goto B6638;
      6642: goto B6642;
      6649: goto B6649;
      6650: goto B6650;
      6652: goto B6652;
      6657: goto B6657;
      6677: goto B6677;
    else D.Trap('invalid continuation') end;
  B6609:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := Ord(v5 < v9);
    if v10=0 then begin D.Step(6650); goto B6650 end else begin D.Step(6623); goto B6623 end;
  B6623:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 6638;
    D.Invoke(D.Target(17),6);
    Exit;
  B6638:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 6642;
    D.Enter(13,D.Frame^);
    Exit;
  B6642:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(6650); goto B6650 end else begin D.Step(6649); goto B6649 end;
  B6649:
    D.ReturnFrame();
    Exit;
  B6650:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6652); goto B6652 end;
  B6652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(6677); goto B6677 end else begin D.Step(6657); goto B6657 end;
  B6657:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(v10);
    v11 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) + (6));
    Inc(D.Words[D.Check(v13)],1);
    begin D.Step(6652); goto B6652 end;
  B6677:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B6678, B6687, B6693, B6698, B6705, B6719, B6724, B6742, B6748, B6761, B6766, B6771, B6773, B6780, B6785, B6797, B6807, B6809, B6820, B6822, B6827, B6829, B6834, B6839, B6843;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6678: goto B6678;
      6687: goto B6687;
      6693: goto B6693;
      6698: goto B6698;
      6705: goto B6705;
      6719: goto B6719;
      6724: goto B6724;
      6742: goto B6742;
      6748: goto B6748;
      6761: goto B6761;
      6766: goto B6766;
      6771: goto B6771;
      6773: goto B6773;
      6780: goto B6780;
      6785: goto B6785;
      6797: goto B6797;
      6807: goto B6807;
      6809: goto B6809;
      6820: goto B6820;
      6822: goto B6822;
      6827: goto B6827;
      6829: goto B6829;
      6834: goto B6834;
      6839: goto B6839;
      6843: goto B6843;
    else D.Trap('invalid continuation') end;
  B6678:
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(6687); goto B6687 end;
  B6687:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6839); goto B6839 end else begin D.Step(6693); goto B6693 end;
  B6693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6839); goto B6839 end else begin D.Step(6698); goto B6698 end;
  B6698:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(6839); goto B6839 end else begin D.Step(6705); goto B6705 end;
  B6705:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(11)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(Int64(v1)+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := Ord(v7 = 36);
    if v8=0 then begin D.Step(6773); goto B6773 end else begin D.Step(6719); goto B6719 end;
  B6719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(6773); goto B6773 end else begin D.Step(6724); goto B6724 end;
  B6724:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(11)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := LongInt(Int64(v5) - (48));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := Ord((Cardinal(v6)<32) and Odd(Cardinal(1022) shr (v6 and 31)));
    if v7=0 then begin D.Step(6766); goto B6766 end else begin D.Step(6742); goto B6742 end;
  B6742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(6761); goto B6761 end else begin D.Step(6748); goto B6748 end;
  B6748:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6761;
    D.Enter(61,v9);
    Exit;
  B6761:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6834); goto B6834 end;
  B6766:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(36);
    PC := 6771;
    D.Enter(60,v1);
    Exit;
  B6771:
    begin D.Step(6834); goto B6834 end;
  B6773:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 92);
    if v3=0 then begin D.Step(6829); goto B6829 end else begin D.Step(6780); goto B6780 end;
  B6780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(6822); goto B6822 end else begin D.Step(6785); goto B6785 end;
  B6785:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(11)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 36);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(6807); goto B6807 end end else begin D.Step(6797); goto B6797 end;
  B6797:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(11)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 92);
    D.ResultWord(v6);
    begin D.Step(6807); goto B6807 end;
  B6807:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6822); goto B6822 end else begin D.Step(6809); goto B6809 end;
  B6809:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(11)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    PC := 6820;
    D.Enter(60,v6);
    Exit;
  B6820:
    begin D.Step(6834); goto B6834 end;
  B6822:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(92);
    PC := 6827;
    D.Enter(60,v1);
    Exit;
  B6827:
    begin D.Step(6834); goto B6834 end;
  B6829:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 6834;
    D.Enter(60,v3);
    Exit;
  B6834:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6687); goto B6687 end;
  B6839:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 6843;
    D.Enter(60,v1);
    Exit;
  B6843:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B6844, B6858, B6861, B6867, B6872, B6877, B6883, B6887, B6889, B6894, B6895, B6900, B6914, B6917, B6923, B6924, B6926, B6929, B6930, B6936;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6844: goto B6844;
      6858: goto B6858;
      6861: goto B6861;
      6867: goto B6867;
      6872: goto B6872;
      6877: goto B6877;
      6883: goto B6883;
      6887: goto B6887;
      6889: goto B6889;
      6894: goto B6894;
      6895: goto B6895;
      6900: goto B6900;
      6914: goto B6914;
      6917: goto B6917;
      6923: goto B6923;
      6924: goto B6924;
      6926: goto B6926;
      6929: goto B6929;
      6930: goto B6930;
      6936: goto B6936;
    else D.Trap('invalid continuation') end;
  B6844:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(9)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(6861); goto B6861 end else begin D.Step(6858); goto B6858 end;
  B6858:
    D.Trap('TRAP 72');
    Exit;
  B6861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6872); goto B6872 end else begin D.Step(6867); goto B6867 end;
  B6867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(v1);
    if (0<0) or (0>D.Words[D.Check(v2+1)]) then D.Trap('dynamic array range');
    v3 := D.Words[v2];
    D.Bytes[D.ByteIndex(v3,0)] := Byte(0);
    begin D.Step(6872); goto B6872 end;
  B6872:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6877;
    D.Invoke(D.Target(4),17);
    Exit;
  B6877:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6883;
    D.Invoke(D.Target(4),18);
    Exit;
  B6883:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 >= v2);
    if v4=0 then begin D.Step(6889); goto B6889 end else begin D.Step(6887); goto B6887 end;
  B6887:
    PC := 6889;
    D.Enter(52,D.Frame^);
    Exit;
  B6889:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(6895); goto B6895 end else begin D.Step(6894); goto B6894 end;
  B6894:
    D.ReturnFrame();
    Exit;
  B6895:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6924); goto B6924 end else begin D.Step(6900); goto B6900 end;
  B6900:
    v1 := D.Global(10);
    v2 := D.Global(11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(1);
    PC := 6914;
    D.Invoke(D.Target(17),6);
    Exit;
  B6914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 6917;
    D.Enter(13,D.Frame^);
    Exit;
  B6917:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(6924); goto B6924 end else begin D.Step(6923); goto B6923 end;
  B6923:
    D.ReturnFrame();
    Exit;
  B6924:
    PC := 6926;
    D.Enter(59,D.Frame^);
    Exit;
  B6926:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6930); goto B6930 end else begin D.Step(6929); goto B6929 end;
  B6929:
    D.ReturnFrame();
    Exit;
  B6930:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (3));
    Inc(D.Words[D.Check(v2)],1);
    PC := 6936;
    D.Enter(62,D.Frame^);
    Exit;
  B6936:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B6937, B6944, B6947, B6950, B6963, B6965;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6937: goto B6937;
      6944: goto B6944;
      6947: goto B6947;
      6950: goto B6950;
      6963: goto B6963;
      6965: goto B6965;
    else D.Trap('invalid continuation') end;
  B6937:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (16);
    if v3=0 then begin D.Step(6965); goto B6965 end else begin D.Step(6944); goto B6944 end;
  B6944:
    PC := 6947;
    D.Invoke(D.Target(9),7);
    Exit;
  B6947:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6965); goto B6965 end else begin D.Step(6950); goto B6950 end;
  B6950:
    v1 := D.Pool()+346;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6963;
    D.IndirectCall();
    Exit;
  B6963:
    D.Release(1);
    begin D.Step(6965); goto B6965 end;
  B6965:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B6966, B6971, B6973, B6974, B6987, B6989, B6994, B6998, B7005, B7011, B7015, B7017, B7030, B7032, B7042, B7043, B7055;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6966: goto B6966;
      6971: goto B6971;
      6973: goto B6973;
      6974: goto B6974;
      6987: goto B6987;
      6989: goto B6989;
      6994: goto B6994;
      6998: goto B6998;
      7005: goto B7005;
      7011: goto B7011;
      7015: goto B7015;
      7017: goto B7017;
      7030: goto B7030;
      7032: goto B7032;
      7042: goto B7042;
      7043: goto B7043;
      7055: goto B7055;
    else D.Trap('invalid continuation') end;
  B6966:
    D.Reserve(1);
    PC := 6971;
    D.Invoke(D.Target(9),7);
    Exit;
  B6971:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6974); goto B6974 end else begin D.Step(6973); goto B6973 end;
  B6973:
    D.ReturnFrame();
    Exit;
  B6974:
    v1 := D.Pool()+348;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6987;
    D.IndirectCall();
    Exit;
  B6987:
    D.Release(1);
    begin D.Step(6989); goto B6989 end;
  B6989:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    PC := 6994;
    D.IndirectCall();
    Exit;
  B6994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6998;
    D.Invoke(D.Target(15),3);
    Exit;
  B6998:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7015); goto B7015 end end else begin D.Step(7005); goto B7005 end;
  B7005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7015); goto B7015 end end else begin D.Step(7011); goto B7011 end;
  B7011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 21);
    D.ResultWord(v2);
    begin D.Step(7015); goto B7015 end;
  B7015:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6989); goto B6989 end else begin D.Step(7017); goto B7017 end;
  B7017:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 89);
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 21);
    if v6=0 then begin D.Step(7043); goto B7043 end else begin D.Step(7030); goto B7030 end;
  B7030:
    PC := 7032;
    D.Enter(54,D.Frame^);
    Exit;
  B7032:
    v1 := D.Pool()+350;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7042;
    D.IndirectCall();
    Exit;
  B7042:
    D.ReturnFrame();
    Exit;
  B7043:
    v1 := D.Pool()+352;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7055;
    D.IndirectCall();
    Exit;
  B7055:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B7058, B7073, B7083, B7092, B7093, B7103, B7117, B7127, B7130, B7132;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7058: goto B7058;
      7073: goto B7073;
      7083: goto B7083;
      7092: goto B7092;
      7093: goto B7093;
      7103: goto B7103;
      7117: goto B7117;
      7127: goto B7127;
      7130: goto B7130;
      7132: goto B7132;
    else D.Trap('invalid continuation') end;
  B7058:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(32);
    PC := 7073;
    D.Invoke(D.Target(12),12);
    Exit;
  B7073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 63);
    if v5=0 then begin D.Step(7093); goto B7093 end else begin D.Step(7083); goto B7083 end;
  B7083:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    PC := 7092;
    D.Enter(65,D.Frame^);
    Exit;
  B7092:
    D.ReturnFrame();
    Exit;
  B7093:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 94);
    if v5=0 then begin D.Step(7117); goto B7117 end else begin D.Step(7103); goto B7103 end;
  B7103:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and not (16);
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(7130); goto B7130 end;
  B7117:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 37);
    if v5=0 then begin D.Step(7130); goto B7130 end else begin D.Step(7127); goto B7127 end;
  B7127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(7130); goto B7130 end;
  B7130:
    PC := 7132;
    D.Enter(64,D.Frame^);
    Exit;
  B7132:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B7133, B7160;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7133: goto B7133;
      7160: goto B7160;
    else D.Trap('invalid continuation') end;
  B7133:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+16);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Check(Int64(v6)+17);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Check(Int64(v8)+18);
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    PC := 7160;
    D.Enter(13,D.Frame^);
    Exit;
  B7160:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B7161, B7168, B7179, B7186, B7197;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7161: goto B7161;
      7168: goto B7168;
      7179: goto B7179;
      7186: goto B7186;
      7197: goto B7197;
    else D.Trap('invalid continuation') end;
  B7161:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7179); goto B7179 end else begin D.Step(7168); goto B7168 end;
  B7168:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+16);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7179;
    D.Invoke(D.Target(17),6);
    Exit;
  B7179:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7197); goto B7197 end else begin D.Step(7186); goto B7186 end;
  B7186:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+18);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7197;
    D.Invoke(D.Target(17),6);
    Exit;
  B7197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B7198, B7220, B7222, B7224, B7238, B7243, B7249, B7251, B7253, B7263, B7265, B7287, B7291, B7295, B7297, B7302, B7310, B7314, B7324, B7329, B7339, B7341, B7344, B7359, B7362, B7367, B7377, B7383, B7386, B7403, B7404, B7406, B7408, B7425, B7426, B7428, B7430, B7432, B7449, B7469, B7484, B7488, B7491, B7494;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7198: goto B7198;
      7220: goto B7220;
      7222: goto B7222;
      7224: goto B7224;
      7238: goto B7238;
      7243: goto B7243;
      7249: goto B7249;
      7251: goto B7251;
      7253: goto B7253;
      7263: goto B7263;
      7265: goto B7265;
      7287: goto B7287;
      7291: goto B7291;
      7295: goto B7295;
      7297: goto B7297;
      7302: goto B7302;
      7310: goto B7310;
      7314: goto B7314;
      7324: goto B7324;
      7329: goto B7329;
      7339: goto B7339;
      7341: goto B7341;
      7344: goto B7344;
      7359: goto B7359;
      7362: goto B7362;
      7367: goto B7367;
      7377: goto B7377;
      7383: goto B7383;
      7386: goto B7386;
      7403: goto B7403;
      7404: goto B7404;
      7406: goto B7406;
      7408: goto B7408;
      7425: goto B7425;
      7426: goto B7426;
      7428: goto B7428;
      7430: goto B7430;
      7432: goto B7432;
      7449: goto B7449;
      7469: goto B7469;
      7484: goto B7484;
      7488: goto B7488;
      7491: goto B7491;
      7494: goto B7494;
    else D.Trap('invalid continuation') end;
  B7198:
    D.Reserve(18);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v3;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+18)] := v4;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    PC := 7220;
    D.Enter(67,D.Frame^);
    Exit;
  B7220:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7224); goto B7224 end else begin D.Step(7222); goto B7222 end;
  B7222:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7224:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+21)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 7238;
    D.Invoke(D.Target(12),12);
    Exit;
  B7238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7249); goto B7249 end end else begin D.Step(7243); goto B7243 end;
  B7243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(7249); goto B7249 end;
  B7249:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7253); goto B7253 end else begin D.Step(7251); goto B7251 end;
  B7251:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 123);
    if v5=0 then begin D.Step(7265); goto B7265 end else begin D.Step(7263); goto B7263 end;
  B7263:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7265:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Check(D.Frame^+7);
    v6 := D.Check(D.Frame^+8);
    v7 := D.Check(D.Frame^+9);
    v8 := D.Check(D.Frame^+20);
    v9 := D.Check(D.Frame^+21);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 7287;
    D.Enter(9,D.Frame^);
    Exit;
  B7287:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(7494); goto B7494 end else begin D.Step(7291); goto B7291 end;
  B7291:
    v1 := D.Words[D.Check(D.Frame^+21)];
    if v1=0 then begin D.Step(7297); goto B7297 end else begin D.Step(7295); goto B7295 end;
  B7295:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7297:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(7310); goto B7310 end end else begin D.Step(7302); goto B7302 end;
  B7302:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    D.ResultWord(v5);
    begin D.Step(7310); goto B7310 end;
  B7310:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7339); goto B7339 end end else begin D.Step(7314); goto B7314 end;
  B7314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 92);
    if v5=0 then begin D.Step(7344); goto B7344 end else begin D.Step(7324); goto B7324 end;
  B7324:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7344); goto B7344 end else begin D.Step(7329); goto B7329 end;
  B7329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 46);
    D.ResultWord(v6);
    begin D.Step(7339); goto B7339 end;
  B7339:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7344); goto B7344 end else begin D.Step(7341); goto B7341 end;
  B7341:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7344); goto B7344 end;
  B7344:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Check(D.Frame^+12);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+13);
    v6 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7359;
    D.Invoke(D.Target(12),15);
    Exit;
  B7359:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(7383); goto B7383 end else begin D.Step(7362); goto B7362 end;
  B7362:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7383); goto B7383 end else begin D.Step(7367); goto B7367 end;
  B7367:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(7383); goto B7383 end else begin D.Step(7377); goto B7377 end;
  B7377:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(7386); goto B7386 end;
  B7383:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(7386); goto B7386 end;
  B7386:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 7403;
    D.Invoke(D.Target(17),6);
    Exit;
  B7403:
    PC := 7404;
    D.Enter(13,D.Frame^);
    Exit;
  B7404:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7408); goto B7408 end else begin D.Step(7406); goto B7406 end;
  B7406:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7408:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Check(D.Frame^+18);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 7425;
    D.Invoke(D.Target(17),6);
    Exit;
  B7425:
    PC := 7426;
    D.Enter(13,D.Frame^);
    Exit;
  B7426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7432); goto B7432 end else begin D.Step(7428); goto B7428 end;
  B7428:
    PC := 7430;
    D.Enter(68,D.Frame^);
    Exit;
  B7430:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7432:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 7449;
    D.Invoke(D.Target(12),10);
    Exit;
  B7449:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 7469;
    D.Invoke(D.Target(12),10);
    Exit;
  B7469:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7484;
    D.Invoke(D.Target(3),1);
    Exit;
  B7484:
    D.Release(1);
    PC := 7488;
    D.Enter(68,D.Frame^);
    Exit;
  B7488:
    D.ResultWord(2);
    PC := 7491;
    D.Enter(19,D.Frame^);
    Exit;
  B7491:
    v1 := D.Argument();
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7494:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B7496, B7504, B7510, B7538, B7542, B7547, B7549, B7577, B7591, B7593, B7596, B7621, B7629, B7636, B7638, B7644, B7648, B7654, B7657, B7661;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      7496: goto B7496;
      7504: goto B7504;
      7510: goto B7510;
      7538: goto B7538;
      7542: goto B7542;
      7547: goto B7547;
      7549: goto B7549;
      7577: goto B7577;
      7591: goto B7591;
      7593: goto B7593;
      7596: goto B7596;
      7621: goto B7621;
      7629: goto B7629;
      7636: goto B7636;
      7638: goto B7638;
      7644: goto B7644;
      7648: goto B7648;
      7654: goto B7654;
      7657: goto B7657;
      7661: goto B7661;
    else D.Trap('invalid continuation') end;
  B7496:
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7504); goto B7504 end;
  B7504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(7661); goto B7661 end else begin D.Step(7510); goto B7510 end;
  B7510:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Check(D.Frame^+4);
    D.Words[D.Check(Int64(v1)+2)] := v8;
    v9 := D.Check(D.Frame^+5);
    v10 := D.Check(D.Frame^+6);
    v11 := D.Check(D.Frame^+7);
    v12 := D.Check(D.Frame^+9);
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 7538;
    D.Enter(9,D.Frame^);
    Exit;
  B7538:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(7661); goto B7661 end else begin D.Step(7542); goto B7542 end;
  B7542:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(7549); goto B7549 end else begin D.Step(7547); goto B7547 end;
  B7547:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) - (2));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if (v11<0) or (v11>v14) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v10,v11)];
    v16 := Ord(v15 = 46);
    D.Words[D.Check(D.Frame^+10)] := v16;
    if v16<>0 then begin D.ResultWord(1); begin D.Step(7591); goto B7591 end end else begin D.Step(7577); goto B7577 end;
  B7577:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v4<0) or (v4>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v4)];
    v9 := Ord(v8 = 92);
    D.ResultWord(v9);
    begin D.Step(7591); goto B7591 end;
  B7591:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7596); goto B7596 end else begin D.Step(7593); goto B7593 end;
  B7593:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7596); goto B7596 end;
  B7596:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 7621;
    D.Invoke(D.Target(3),7);
    Exit;
  B7621:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    D.ResultWord(2);
    PC := 7629;
    D.Enter(19,D.Frame^);
    Exit;
  B7629:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(7638); goto B7638 end else begin D.Step(7636); goto B7636 end;
  B7636:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7638:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(1);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(7648); goto B7648 end else begin D.Step(7644); goto B7644 end;
  B7644:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(7648); goto B7648 end;
  B7648:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(7657); goto B7657 end else begin D.Step(7654); goto B7654 end;
  B7654:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(7657); goto B7657 end;
  B7657:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(7504); goto B7504 end;
  B7661:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B7663, B7683, B7686, B7702, B7716, B7722, B7732, B7734, B7745, B7749, B7753, B7769, B7779, B7783, B7789, B7790, B7796, B7814, B7817, B7823, B7824, B7846, B7848, B7855;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7663: goto B7663;
      7683: goto B7683;
      7686: goto B7686;
      7702: goto B7702;
      7716: goto B7716;
      7722: goto B7722;
      7732: goto B7732;
      7734: goto B7734;
      7745: goto B7745;
      7749: goto B7749;
      7753: goto B7753;
      7769: goto B7769;
      7779: goto B7779;
      7783: goto B7783;
      7789: goto B7789;
      7790: goto B7790;
      7796: goto B7796;
      7814: goto B7814;
      7817: goto B7817;
      7823: goto B7823;
      7824: goto B7824;
      7846: goto B7846;
      7848: goto B7848;
      7855: goto B7855;
    else D.Trap('invalid continuation') end;
  B7663:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,0)];
    v5 := Ord(v4 <> 123);
    if v5=0 then begin D.Step(7686); goto B7686 end else begin D.Step(7683); goto B7683 end;
  B7683:
    D.Trap('TRAP 72');
    Exit;
  B7686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(32);
    PC := 7702;
    D.Invoke(D.Target(12),12);
    Exit;
  B7702:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(125);
    PC := 7716;
    D.Invoke(D.Target(12),13);
    Exit;
  B7716:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7732); goto B7732 end end else begin D.Step(7722); goto B7722 end;
  B7722:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 125);
    D.ResultWord(v5);
    begin D.Step(7732); goto B7732 end;
  B7732:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7749); goto B7749 end else begin D.Step(7734); goto B7734 end;
  B7734:
    v1 := D.Pool()+354;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7745;
    D.IndirectCall();
    Exit;
  B7745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B7749:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(7753); goto B7753 end;
  B7753:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    v7 := Ord(v6 <> 32);
    if v7=0 then begin D.Step(7753); goto B7753 end else begin D.Step(7769); goto B7769 end;
  B7769:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(7848); goto B7848 end else begin D.Step(7779); goto B7779 end;
  B7779:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7783;
    D.Enter(70,D.Frame^);
    Exit;
  B7783:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(7790); goto B7790 end else begin D.Step(7789); goto B7789 end;
  B7789:
    D.ReturnFrame();
    Exit;
  B7790:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7848); goto B7848 end else begin D.Step(7796); goto B7796 end;
  B7796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 7814;
    D.Invoke(D.Target(17),6);
    Exit;
  B7814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7817;
    D.Enter(13,D.Frame^);
    Exit;
  B7817:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(7824); goto B7824 end else begin D.Step(7823); goto B7823 end;
  B7823:
    D.ReturnFrame();
    Exit;
  B7824:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    D.Store(v4);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v5 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 7846;
    D.Invoke(D.Target(12),9);
    Exit;
  B7846:
    D.Release(2);
    begin D.Step(7848); goto B7848 end;
  B7848:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7855;
    D.Enter(7,D.Frame^);
    Exit;
  B7855:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B7859, B7865, B7872, B7885, B7886, B7897, B7911, B7914, B7920, B7921, B7944;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7859: goto B7859;
      7865: goto B7865;
      7872: goto B7872;
      7885: goto B7885;
      7886: goto B7886;
      7897: goto B7897;
      7911: goto B7911;
      7914: goto B7914;
      7920: goto B7920;
      7921: goto B7921;
      7944: goto B7944;
    else D.Trap('invalid continuation') end;
  B7859:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7865;
    D.Enter(8,D.Frame^);
    Exit;
  B7865:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(7886); goto B7886 end else begin D.Step(7872); goto B7872 end;
  B7872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Pool()+360;
    v3 := -(1);
    v4 := D.Words[D.Global(2)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7885;
    D.IndirectCall();
    Exit;
  B7885:
    D.ReturnFrame();
    Exit;
  B7886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v2 < v7);
    if v8=0 then begin D.Step(7921); goto B7921 end else begin D.Step(7897); goto B7897 end;
  B7897:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 7911;
    D.Invoke(D.Target(17),6);
    Exit;
  B7911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7914;
    D.Enter(13,D.Frame^);
    Exit;
  B7914:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(7921); goto B7921 end else begin D.Step(7920); goto B7920 end;
  B7920:
    D.ReturnFrame();
    Exit;
  B7921:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    D.Store(v4);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v5 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) - (v12));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 7944;
    D.Invoke(D.Target(12),10);
    Exit;
  B7944:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B7950, B7962, B7969, B7972, B7978, B7979, B7994, B7997, B8003, B8004, B8014, B8026;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7950: goto B7950;
      7962: goto B7962;
      7969: goto B7969;
      7972: goto B7972;
      7978: goto B7978;
      7979: goto B7979;
      7994: goto B7994;
      7997: goto B7997;
      8003: goto B8003;
      8004: goto B8004;
      8014: goto B8014;
      8026: goto B8026;
    else D.Trap('invalid continuation') end;
  B7950:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7962;
    D.Invoke(D.Target(12),1);
    Exit;
  B7962:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 7969;
    D.Invoke(D.Target(17),4);
    Exit;
  B7969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7972;
    D.Enter(13,D.Frame^);
    Exit;
  B7972:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(7979); goto B7979 end else begin D.Step(7978); goto B7978 end;
  B7978:
    D.ReturnFrame();
    Exit;
  B7979:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 7994;
    D.Invoke(D.Target(17),6);
    Exit;
  B7994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 7997;
    D.Enter(13,D.Frame^);
    Exit;
  B7997:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(8004); goto B8004 end else begin D.Step(8003); goto B8003 end;
  B8003:
    D.ReturnFrame();
    Exit;
  B8004:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8014;
    D.Invoke(D.Target(12),3);
    Exit;
  B8014:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v5);
    PC := 8026;
    D.Invoke(D.Target(3),4);
    Exit;
  B8026:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v5)+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(12)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B8045, B8054, B8057, B8073, B8084, B8090, B8096;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8045: goto B8045;
      8054: goto B8054;
      8057: goto B8057;
      8073: goto B8073;
      8084: goto B8084;
      8090: goto B8090;
      8096: goto B8096;
    else D.Trap('invalid continuation') end;
  B8045:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8057); goto B8057 end else begin D.Step(8054); goto B8054 end;
  B8054:
    D.Trap('TRAP 72');
    Exit;
  B8057:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Global(12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8073;
    D.Invoke(D.Target(17),6);
    Exit;
  B8073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8084;
    D.Invoke(D.Target(17),6);
    Exit;
  B8084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 8090;
    D.Invoke(D.Target(3),5);
    Exit;
  B8090:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 8096;
    D.Invoke(D.Target(17),5);
    Exit;
  B8096:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B8097, B8102, B8104, B8106;
  var v1, v2: LongInt;
  begin
    case PC of
      8097: goto B8097;
      8102: goto B8102;
      8104: goto B8104;
      8106: goto B8106;
    else D.Trap('invalid continuation') end;
  B8097:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8106); goto B8106 end else begin D.Step(8102); goto B8102 end;
  B8102:
    PC := 8104;
    D.Enter(73,D.Frame^);
    Exit;
  B8104:
    begin D.Step(8097); goto B8097 end;
  B8106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B8107, B8115, B8118, B8122, B8124, B8125, B8134, B8140, B8141, B8149, B8163, B8174, B8193, B8199, B8220, B8224, B8226, B8227, B8233, B8243, B8247, B8260, B8264, B8265, B8273, B8285, B8293, B8295, B8296, B8308, B8317, B8327, B8329, B8333, B8340, B8345, B8346, B8355, B8359, B8366, B8367, B8376, B8377, B8418, B8425, B8428, B8439, B8440, B8443, B8445, B8447;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      8107: goto B8107;
      8115: goto B8115;
      8118: goto B8118;
      8122: goto B8122;
      8124: goto B8124;
      8125: goto B8125;
      8134: goto B8134;
      8140: goto B8140;
      8141: goto B8141;
      8149: goto B8149;
      8163: goto B8163;
      8174: goto B8174;
      8193: goto B8193;
      8199: goto B8199;
      8220: goto B8220;
      8224: goto B8224;
      8226: goto B8226;
      8227: goto B8227;
      8233: goto B8233;
      8243: goto B8243;
      8247: goto B8247;
      8260: goto B8260;
      8264: goto B8264;
      8265: goto B8265;
      8273: goto B8273;
      8285: goto B8285;
      8293: goto B8293;
      8295: goto B8295;
      8296: goto B8296;
      8308: goto B8308;
      8317: goto B8317;
      8327: goto B8327;
      8329: goto B8329;
      8333: goto B8333;
      8340: goto B8340;
      8345: goto B8345;
      8346: goto B8346;
      8355: goto B8355;
      8359: goto B8359;
      8366: goto B8366;
      8367: goto B8367;
      8376: goto B8376;
      8377: goto B8377;
      8418: goto B8418;
      8425: goto B8425;
      8428: goto B8428;
      8439: goto B8439;
      8440: goto B8440;
      8443: goto B8443;
      8445: goto B8445;
      8447: goto B8447;
    else D.Trap('invalid continuation') end;
  B8107:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8118); goto B8118 end else begin D.Step(8115); goto B8115 end;
  B8115:
    D.Trap('TRAP 72');
    Exit;
  B8118:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8122;
    D.Enter(66,D.Frame^);
    Exit;
  B8122:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8125); goto B8125 end else begin D.Step(8124); goto B8124 end;
  B8124:
    D.ReturnFrame();
    Exit;
  B8125:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (7));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8134;
    D.Enter(7,D.Frame^);
    Exit;
  B8134:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(8141); goto B8141 end else begin D.Step(8140); goto B8140 end;
  B8140:
    D.ReturnFrame();
    Exit;
  B8141:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 8149;
    D.Invoke(D.Target(12),7);
    Exit;
  B8149:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    v7 := Ord(v6 = 123);
    if v7=0 then begin D.Step(8227); goto B8227 end else begin D.Step(8163); goto B8163 end;
  B8163:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8174;
    D.Invoke(D.Target(17),6);
    Exit;
  B8174:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Global(12)];
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v6);
    PC := 8193;
    D.Invoke(D.Target(3),5);
    Exit;
  B8193:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 8199;
    D.Invoke(D.Target(3),4);
    Exit;
  B8199:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Global(12)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Global(12)];
    v9 := LongInt(Int64(v8) + (5));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (5));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 8220;
    D.Enter(69,D.Frame^);
    Exit;
  B8220:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    begin D.Step(8224); goto B8224 end;
  B8224:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8227); goto B8227 end else begin D.Step(8226); goto B8226 end;
  B8226:
    D.ReturnFrame();
    Exit;
  B8227:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(8247); goto B8247 end else begin D.Step(8233); goto B8233 end;
  B8233:
    v1 := D.Pool()+364;
    v2 := -(1);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8243;
    D.IndirectCall();
    Exit;
  B8243:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B8247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 8260;
    D.Enter(71,D.Frame^);
    Exit;
  B8260:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(8265); goto B8265 end else begin D.Step(8264); goto B8264 end;
  B8264:
    D.ReturnFrame();
    Exit;
  B8265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 8273;
    D.Invoke(D.Target(12),7);
    Exit;
  B8273:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,0)];
    v6 := Ord(v5 <> 92);
    if v6=0 then begin D.Step(8296); goto B8296 end else begin D.Step(8285); goto B8285 end;
  B8285:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8293;
    D.Enter(25,D.Frame^);
    Exit;
  B8293:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8296); goto B8296 end else begin D.Step(8295); goto B8295 end;
  B8295:
    D.ReturnFrame();
    Exit;
  B8296:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,0)];
    v6 := Ord(v5 = 92);
    if v6=0 then begin D.Step(8317); goto B8317 end else begin D.Step(8308); goto B8308 end;
  B8308:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8317;
    D.Invoke(D.Target(12),7);
    Exit;
  B8317:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 8327;
    D.Enter(56,D.Frame^);
    Exit;
  B8327:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8377); goto B8377 end else begin D.Step(8329); goto B8329 end;
  B8329:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8447); goto B8447 end else begin D.Step(8333); goto B8333 end;
  B8333:
    v1 := D.Global(7);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 8340;
    D.Enter(58,D.Frame^);
    Exit;
  B8340:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8447); goto B8447 end else begin D.Step(8345); goto B8345 end;
  B8345:
    PC := 8346;
    D.Enter(11,D.Frame^);
    Exit;
  B8346:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8355;
    D.Enter(63,D.Frame^);
    Exit;
  B8355:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(8367); goto B8367 end else begin D.Step(8359); goto B8359 end;
  B8359:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8366;
    D.Enter(72,D.Frame^);
    Exit;
  B8366:
    D.ReturnFrame();
    Exit;
  B8367:
    v1 := D.Pool()+368;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 8376;
    D.Enter(72,D.Frame^);
    Exit;
  B8376:
    D.ReturnFrame();
    Exit;
  B8377:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 <> 38);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(6);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    D.Words[D.Check(Int64(v4)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+2)] := v10;
    v11 := D.Words[D.Global(12)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(Int64(v11)+6)];
    D.Store(v13);
    D.Words[D.Check(Int64(v4)+5)] := v12;
    v14 := D.Take();
    D.Words[D.Check(Int64(v4)+4)] := v14;
    v15 := D.Words[D.Global(12)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    v17 := D.Check(D.Frame^+9);
    v18 := D.Check(D.Frame^+8);
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 8418;
    D.Enter(21,D.Frame^);
    Exit;
  B8418:
    D.Release(6);
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8440); goto B8440 end else begin D.Step(8425); goto B8425 end;
  B8425:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(8440); goto B8440 end else begin D.Step(8428); goto B8428 end;
  B8428:
    v1 := D.ExternalWord(D.Target(3),5);
    v2 := D.ExternalWord(D.Target(3),6);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8439;
    D.Enter(72,D.Frame^);
    Exit;
  B8439:
    D.ReturnFrame();
    Exit;
  B8440:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(8447); goto B8447 end else begin D.Step(8443); goto B8443 end;
  B8443:
    PC := 8445;
    D.Enter(54,D.Frame^);
    Exit;
  B8445:
    PC := 8447;
    D.Enter(73,D.Frame^);
    Exit;
  B8447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B8448, B8451, B8462;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8448: goto B8448;
      8451: goto B8451;
      8462: goto B8462;
    else D.Trap('invalid continuation') end;
  B8448:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 8451;
    D.Enter(75,v1);
    Exit;
  B8451:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8462;
    D.Invoke(D.Target(17),6);
    Exit;
  B8462:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B8463, B8484, B8488, B8493, B8500, B8528, B8534, B8539, B8545, B8547, B8549, B8554, B8559, B8565, B8569, B8575, B8579, B8580, B8588, B8591, B8597, B8599, B8607, B8609, B8611, B8613, B8615, B8617, B8619;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      8463: goto B8463;
      8484: goto B8484;
      8488: goto B8488;
      8493: goto B8493;
      8500: goto B8500;
      8528: goto B8528;
      8534: goto B8534;
      8539: goto B8539;
      8545: goto B8545;
      8547: goto B8547;
      8549: goto B8549;
      8554: goto B8554;
      8559: goto B8559;
      8565: goto B8565;
      8569: goto B8569;
      8575: goto B8575;
      8579: goto B8579;
      8580: goto B8580;
      8588: goto B8588;
      8591: goto B8591;
      8597: goto B8597;
      8599: goto B8599;
      8607: goto B8607;
      8609: goto B8609;
      8611: goto B8611;
      8613: goto B8613;
      8615: goto B8615;
      8617: goto B8617;
      8619: goto B8619;
    else D.Trap('invalid continuation') end;
  B8463:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(8484); goto B8484 end;
  B8484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8617); goto B8617 end else begin D.Step(8488); goto B8488 end;
  B8488:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8617); goto B8617 end else begin D.Step(8493); goto B8493 end;
  B8493:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(8547); goto B8547 end else begin D.Step(8500); goto B8500 end;
  B8500:
    v1 := D.Reserve(3);
    v2 := D.Global(5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v5);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v6 := D.Take();
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v7 := D.Words[D.Global(12)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Check(D.Frame^+8);
    v10 := D.Check(D.Frame^+10);
    v11 := D.Words[D.Global(13)];
    v12 := D.Check(D.Frame^+5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 8528;
    D.Enter(46,D.Frame^);
    Exit;
  B8528:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8484); goto B8484 end else begin D.Step(8534); goto B8534 end;
  B8534:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8484); goto B8484 end else begin D.Step(8539); goto B8539 end;
  B8539:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8545;
    D.Enter(76,D.Frame^);
    Exit;
  B8545:
    begin D.Step(8484); goto B8484 end;
  B8547:
    PC := 8549;
    D.Enter(73,D.Frame^);
    Exit;
  B8549:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8484); goto B8484 end else begin D.Step(8554); goto B8554 end;
  B8554:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 8559;
    D.Invoke(D.Target(4),17);
    Exit;
  B8559:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 8565;
    D.Invoke(D.Target(4),18);
    Exit;
  B8565:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(8613); goto B8613 end else begin D.Step(8569); goto B8569 end;
  B8569:
    v1 := D.Global(7);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8575;
    D.Enter(58,D.Frame^);
    Exit;
  B8575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8609); goto B8609 end else begin D.Step(8579); goto B8579 end;
  B8579:
    PC := 8580;
    D.Enter(11,D.Frame^);
    Exit;
  B8580:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8588;
    D.Enter(63,D.Frame^);
    Exit;
  B8588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(8599); goto B8599 end else begin D.Step(8591); goto B8591 end;
  B8591:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8597;
    D.Enter(72,D.Frame^);
    Exit;
  B8597:
    begin D.Step(8484); goto B8484 end;
  B8599:
    v1 := D.Pool()+369;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 8607;
    D.Enter(72,D.Frame^);
    Exit;
  B8607:
    begin D.Step(8484); goto B8484 end;
  B8609:
    PC := 8611;
    D.Enter(52,D.Frame^);
    Exit;
  B8611:
    begin D.Step(8484); goto B8484 end;
  B8613:
    PC := 8615;
    D.Enter(52,D.Frame^);
    Exit;
  B8615:
    begin D.Step(8484); goto B8484 end;
  B8617:
    PC := 8619;
    D.Enter(77,D.Frame^);
    Exit;
  B8619:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B8620, B8626, B8633, B8636, B8637, B8640;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8620: goto B8620;
      8626: goto B8626;
      8633: goto B8633;
      8636: goto B8636;
      8637: goto B8637;
      8640: goto B8640;
    else D.Trap('invalid continuation') end;
  B8620:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8626;
    D.Enter(10,D.Frame^);
    Exit;
  B8626:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8633;
    D.Enter(72,D.Frame^);
    Exit;
  B8633:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(8637); goto B8637 end else begin D.Step(8636); goto B8636 end;
  B8636:
    D.ReturnFrame();
    Exit;
  B8637:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 8640;
    D.Enter(74,D.Frame^);
    Exit;
  B8640:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B8641, B8656, B8659, B8660, B8672, B8677, B8681, B8682, B8688, B8692, B8693, B8716, B8724, B8732, B8736, B8760, B8764, B8772, B8776, B8795, B8799, B8805, B8806, B8810, B8811, B8815, B8817, B8822, B8826, B8827, B8843, B8846, B8847, B8848, B8852;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8641: goto B8641;
      8656: goto B8656;
      8659: goto B8659;
      8660: goto B8660;
      8672: goto B8672;
      8677: goto B8677;
      8681: goto B8681;
      8682: goto B8682;
      8688: goto B8688;
      8692: goto B8692;
      8693: goto B8693;
      8716: goto B8716;
      8724: goto B8724;
      8732: goto B8732;
      8736: goto B8736;
      8760: goto B8760;
      8764: goto B8764;
      8772: goto B8772;
      8776: goto B8776;
      8795: goto B8795;
      8799: goto B8799;
      8805: goto B8805;
      8806: goto B8806;
      8810: goto B8810;
      8811: goto B8811;
      8815: goto B8815;
      8817: goto B8817;
      8822: goto B8822;
      8826: goto B8826;
      8827: goto B8827;
      8843: goto B8843;
      8846: goto B8846;
      8847: goto B8847;
      8848: goto B8848;
      8852: goto B8852;
    else D.Trap('invalid continuation') end;
  B8641:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8656;
    D.Enter(51,D.Frame^);
    Exit;
  B8656:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(8660); goto B8660 end else begin D.Step(8659); goto B8659 end;
  B8659:
    D.ReturnFrame();
    Exit;
  B8660:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Pool()+370;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8672;
    D.Enter(53,D.Frame^);
    Exit;
  B8672:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(8682); goto B8682 end else begin D.Step(8677); goto B8677 end;
  B8677:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 8681;
    D.Enter(50,D.Frame^);
    Exit;
  B8681:
    D.ReturnFrame();
    Exit;
  B8682:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8693); goto B8693 end else begin D.Step(8688); goto B8688 end;
  B8688:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 8692;
    D.Enter(50,D.Frame^);
    Exit;
  B8692:
    D.ReturnFrame();
    Exit;
  B8693:
    v1 := D.ExternalWord(D.Target(3),10);
    D.Store(v1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(0) + (0));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.Pool()+371;
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 8716;
    D.Invoke(D.Target(4),63);
    Exit;
  B8716:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8811); goto B8811 end else begin D.Step(8724); goto B8724 end;
  B8724:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := Ord(v1 = 143);
    if v2=0 then begin D.Step(8764); goto B8764 end else begin D.Step(8732); goto B8732 end;
  B8732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8806); goto B8806 end else begin D.Step(8736); goto B8736 end;
  B8736:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+372;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(v5);
    if (0<0) or (0>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Int64(0) + (0));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v10;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 8760;
    D.Enter(17,D.Frame^);
    Exit;
  B8760:
    D.Release(1);
    begin D.Step(8806); goto B8806 end;
  B8764:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := Ord(v1 = 137);
    if v2=0 then begin D.Step(8799); goto B8799 end else begin D.Step(8772); goto B8772 end;
  B8772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8806); goto B8806 end else begin D.Step(8776); goto B8776 end;
  B8776:
    v1 := D.Pool()+376;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(0) + (0));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Store(v8);
    v9 := D.Words[D.Global(2)];
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 8795;
    D.IndirectCall();
    Exit;
  B8795:
    D.Release(1);
    begin D.Step(8806); goto B8806 end;
  B8799:
    v1 := D.Pool()+382;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 8805;
    D.Enter(18,D.Frame^);
    Exit;
  B8805:
    v1 := D.Argument();
    begin D.Step(8806); goto B8806 end;
  B8806:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 8810;
    D.Enter(50,D.Frame^);
    Exit;
  B8810:
    D.ReturnFrame();
    Exit;
  B8811:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 8815;
    D.Enter(55,D.Frame^);
    Exit;
  B8815:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8827); goto B8827 end else begin D.Step(8817); goto B8817 end;
  B8817:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 8822;
    D.Invoke(D.Target(4),4);
    Exit;
  B8822:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 8826;
    D.Enter(50,D.Frame^);
    Exit;
  B8826:
    D.ReturnFrame();
    Exit;
  B8827:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(9)] := v5;
    v6 := D.Pool()+384;
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 8843;
    D.Enter(72,D.Frame^);
    Exit;
  B8843:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(8847); goto B8847 end else begin D.Step(8846); goto B8846 end;
  B8846:
    D.ReturnFrame();
    Exit;
  B8847:
    PC := 8848;
    D.Enter(11,D.Frame^);
    Exit;
  B8848:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    PC := 8852;
    D.Enter(74,D.Frame^);
    Exit;
  B8852:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B8853, B8858;
  var v1, v2: LongInt;
  begin
    case PC of
      8853: goto B8853;
      8858: goto B8858;
    else D.Trap('invalid continuation') end;
  B8853:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 8858;
    D.Invoke(D.Target(3),8);
    Exit;
  B8858:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B8859, B8875, B8881, B8886, B8908;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8859: goto B8859;
      8875: goto B8875;
      8881: goto B8881;
      8886: goto B8886;
      8908: goto B8908;
    else D.Trap('invalid continuation') end;
  B8859:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := Ord(v7 > v9);
    if v10=0 then begin D.Step(8881); goto B8881 end else begin D.Step(8875); goto B8875 end;
  B8875:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(8881); goto B8881 end;
  B8881:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(8908); goto B8908 end else begin D.Step(8886); goto B8886 end;
  B8886:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v10);
    v11 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) + (8));
    Inc(D.Words[D.Check(v13)],1);
    begin D.Step(8881); goto B8881 end;
  B8908:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B8909, B8918, B8939, B8944, B8974, B8980, B9007, B9011, B9017;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8909: goto B8909;
      8918: goto B8918;
      8939: goto B8939;
      8944: goto B8944;
      8974: goto B8974;
      8980: goto B8980;
      9007: goto B9007;
      9011: goto B9011;
      9017: goto B9017;
    else D.Trap('invalid continuation') end;
  B8909:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 8918;
    D.Invoke(D.Target(16),1);
    Exit;
  B8918:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 8939;
    D.Invoke(D.Target(16),9);
    Exit;
  B8939:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8980); goto B8980 end else begin D.Step(8944); goto B8944 end;
  B8944:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 9;
    v4 := D.Pool()+385;
    D.ResultWord(v4);
    D.ResultWord(14);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 8974;
    D.Invoke(D.Target(12),4);
    Exit;
  B8974:
    D.Release(5);
    D.Words[D.Check(D.Frame^+10)] := 8;
    begin D.Step(9011); goto B9011 end;
  B8980:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 9;
    v4 := D.Pool()+389;
    D.ResultWord(v4);
    D.ResultWord(9);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 9007;
    D.Invoke(D.Target(12),4);
    Exit;
  B9007:
    D.Release(4);
    D.Words[D.Check(D.Frame^+10)] := 5;
    begin D.Step(9011); goto B9011 end;
  B9011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    PC := 9017;
    D.Enter(78,v3);
    Exit;
  B9017:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B9018, B9034, B9039, B9047, B9051;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9018: goto B9018;
      9034: goto B9034;
      9039: goto B9039;
      9047: goto B9047;
      9051: goto B9051;
    else D.Trap('invalid continuation') end;
  B9018:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+392;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 9034;
    D.Invoke(D.Target(9),1);
    Exit;
  B9034:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.Step(9051); goto B9051 end else begin D.Step(9039); goto B9039 end;
  B9039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9047;
    D.Invoke(D.Target(12),1);
    Exit;
  B9047:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 9051;
    D.Enter(78,v2);
    Exit;
  B9051:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B9052, B9074, B9079, B9082, B9090, B9094, B9095, B9103, B9113, B9117, B9122, B9129, B9139, B9141, B9147, B9157, B9161, B9169, B9174, B9191, B9193, B9202;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9052: goto B9052;
      9074: goto B9074;
      9079: goto B9079;
      9082: goto B9082;
      9090: goto B9090;
      9094: goto B9094;
      9095: goto B9095;
      9103: goto B9103;
      9113: goto B9113;
      9117: goto B9117;
      9122: goto B9122;
      9129: goto B9129;
      9139: goto B9139;
      9141: goto B9141;
      9147: goto B9147;
      9157: goto B9157;
      9161: goto B9161;
      9169: goto B9169;
      9174: goto B9174;
      9191: goto B9191;
      9193: goto B9193;
      9202: goto B9202;
    else D.Trap('invalid continuation') end;
  B9052:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(9),1);
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 9074;
    D.Invoke(D.Target(9),1);
    Exit;
  B9074:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.Step(9202); goto B9202 end else begin D.Step(9079); goto B9079 end;
  B9079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(9095); goto B9095 end else begin D.Step(9082); goto B9082 end;
  B9082:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9090;
    D.Invoke(D.Target(12),1);
    Exit;
  B9090:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 9094;
    D.Enter(78,v2);
    Exit;
  B9094:
    D.ReturnFrame();
    Exit;
  B9095:
    v1 := D.Pool()+394;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(9113); goto B9113 end else begin D.Step(9103); goto B9103 end;
  B9103:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 47;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(9193); goto B9193 end;
  B9113:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(9117); goto B9117 end;
  B9117:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(9147); goto B9147 end else begin D.Step(9122); goto B9122 end;
  B9122:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(9147); goto B9147 end else begin D.Step(9129); goto B9129 end;
  B9129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    if v5=0 then begin D.Step(9141); goto B9141 end else begin D.Step(9139); goto B9139 end;
  B9139:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(9141); goto B9141 end;
  B9141:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(9117); goto B9117 end;
  B9147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    if v5=0 then begin D.Step(9161); goto B9161 end else begin D.Step(9157); goto B9157 end;
  B9157:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(9161); goto B9161 end;
  B9161:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 31);
    if v4=0 then begin D.Step(9174); goto B9174 end else begin D.Step(9169); goto B9169 end;
  B9169:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (31));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(9174); goto B9174 end;
  B9174:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v6) - (v7));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 9191;
    D.Invoke(D.Target(12),9);
    Exit;
  B9191:
    D.Release(2);
    begin D.Step(9193); goto B9193 end;
  B9193:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 9202;
    D.Enter(78,v5);
    Exit;
  B9202:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B9203, B9232, B9237, B9241, B9246, B9251, B9258, B9268, B9273, B9286, B9292, B9294, B9304, B9310, B9312, B9322, B9328, B9330, B9340, B9346, B9348, B9358, B9363, B9365, B9385, B9390, B9408, B9413, B9419, B9428, B9435, B9441, B9451, B9458, B9464;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9203: goto B9203;
      9232: goto B9232;
      9237: goto B9237;
      9241: goto B9241;
      9246: goto B9246;
      9251: goto B9251;
      9258: goto B9258;
      9268: goto B9268;
      9273: goto B9273;
      9286: goto B9286;
      9292: goto B9292;
      9294: goto B9294;
      9304: goto B9304;
      9310: goto B9310;
      9312: goto B9312;
      9322: goto B9322;
      9328: goto B9328;
      9330: goto B9330;
      9340: goto B9340;
      9346: goto B9346;
      9348: goto B9348;
      9358: goto B9358;
      9363: goto B9363;
      9365: goto B9365;
      9385: goto B9385;
      9390: goto B9390;
      9408: goto B9408;
      9413: goto B9413;
      9419: goto B9419;
      9428: goto B9428;
      9435: goto B9435;
      9441: goto B9441;
      9451: goto B9451;
      9458: goto B9458;
      9464: goto B9464;
    else D.Trap('invalid continuation') end;
  B9203:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Pool()+395;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v3,v6);
    v7 := D.Pool()+396;
    v8 := D.Check(D.Frame^+10);
    D.ResultWord(v7);
    D.ResultWord(6);
    D.ResultWord(v8);
    PC := 9232;
    D.Invoke(D.Target(9),1);
    Exit;
  B9232:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.Step(9419); goto B9419 end else begin D.Step(9237); goto B9237 end;
  B9237:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(9241); goto B9241 end;
  B9241:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(9408); goto B9408 end else begin D.Step(9246); goto B9246 end;
  B9246:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(9408); goto B9408 end else begin D.Step(9251); goto B9251 end;
  B9251:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(9408); goto B9408 end else begin D.Step(9258); goto B9258 end;
  B9258:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 37);
    if v5=0 then begin D.Step(9390); goto B9390 end else begin D.Step(9268); goto B9268 end;
  B9268:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(9390); goto B9390 end else begin D.Step(9273); goto B9273 end;
  B9273:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := Ord(v5 = 116);
    if v6=0 then begin D.Step(9294); goto B9294 end else begin D.Step(9286); goto B9286 end;
  B9286:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    PC := 9292;
    D.Enter(79,D.Frame^);
    Exit;
  B9292:
    begin D.Step(9241); goto B9241 end;
  B9294:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 84);
    if v5=0 then begin D.Step(9312); goto B9312 end else begin D.Step(9304); goto B9304 end;
  B9304:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    PC := 9310;
    D.Enter(79,D.Frame^);
    Exit;
  B9310:
    begin D.Step(9241); goto B9241 end;
  B9312:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    if v5=0 then begin D.Step(9330); goto B9330 end else begin D.Step(9322); goto B9322 end;
  B9322:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    PC := 9328;
    D.Enter(81,D.Frame^);
    Exit;
  B9328:
    begin D.Step(9241); goto B9241 end;
  B9330:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 112);
    if v5=0 then begin D.Step(9348); goto B9348 end else begin D.Step(9340); goto B9340 end;
  B9340:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    PC := 9346;
    D.Enter(81,D.Frame^);
    Exit;
  B9346:
    begin D.Step(9241); goto B9241 end;
  B9348:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 63);
    if v5=0 then begin D.Step(9365); goto B9365 end else begin D.Step(9358); goto B9358 end;
  B9358:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    PC := 9363;
    D.Enter(80,D.Frame^);
    Exit;
  B9363:
    begin D.Step(9241); goto B9241 end;
  B9365:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(37);
    v4 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    v9 := Ord(v8 = 37);
    if v9=0 then begin D.Step(9241); goto B9241 end else begin D.Step(9385); goto B9385 end;
  B9385:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(9241); goto B9241 end;
  B9390:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(9241); goto B9241 end;
  B9408:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(9419); goto B9419 end else begin D.Step(9413); goto B9413 end;
  B9413:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(9419); goto B9419 end;
  B9419:
    v1 := D.Pool()+398;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 9428;
    D.Invoke(D.Target(9),1);
    Exit;
  B9428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(9),3);
    v3 := Ord(v2=0);
    D.ResultWord(v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9441); goto B9441 end end else begin D.Step(9435); goto B9435 end;
  B9435:
    v1 := D.Pool()+400;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(9441); goto B9441 end;
  B9441:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Pool()+401;
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 9451;
    D.Invoke(D.Target(9),1);
    Exit;
  B9451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),3);
    v3 := Ord(v2=0);
    D.ResultWord(v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9464); goto B9464 end end else begin D.Step(9458); goto B9458 end;
  B9458:
    v1 := D.Pool()+403;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(9464); goto B9464 end;
  B9464:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B9466, B9498, B9504, B9505, B9512;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      9466: goto B9466;
      9498: goto B9498;
      9504: goto B9504;
      9505: goto B9505;
      9512: goto B9512;
    else D.Trap('invalid continuation') end;
  B9466:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+404;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := LongInt(Int64(0) + (4));
    v8 := SarLongInt(v7,2 and 31);
    D.ForwardWords(v4,v5,v8);
    v9 := D.ExternalWord(D.Target(9),1);
    v10 := D.Check(Int64(v9)+28);
    v11 := D.Check(D.Frame^+6);
    D.ResultWord(v10);
    D.ResultWord(4);
    D.ResultWord(v11);
    PC := 9498;
    D.Invoke(D.Target(9),1);
    Exit;
  B9498:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9505); goto B9505 end else begin D.Step(9504); goto B9504 end;
  B9504:
    D.ReturnFrame();
    Exit;
  B9505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9512;
    D.Invoke(D.Target(12),3);
    Exit;
  B9512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B9513, B9548, B9585, B9590, B9595;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9513: goto B9513;
      9548: goto B9548;
      9585: goto B9585;
      9590: goto B9590;
      9595: goto B9595;
    else D.Trap('invalid continuation') end;
  B9513:
    D.Words[D.Global(5)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    D.Words[D.Global(7)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(8)] := v2;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(11)] := v3;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(4)] := 0;
    v4 := D.Global(10);
    v5 := D.Global(11);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(16);
    D.ResultWord(1);
    PC := 9548;
    D.Invoke(D.Target(17),6);
    Exit;
  B9548:
    v1 := D.Global(5);
    v2 := D.Global(6);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Global(7);
    v5 := D.Global(8);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v7 := D.Token(18,5);
    D.Words[D.Global(2)] := v7;
    v8 := D.Token(19,1);
    D.Words[D.Global(3)] := v8;
    v9 := D.Words[D.Global(13)];
    D.ResultWord(v9);
    PC := 9585;
    D.Enter(43,D.Frame^);
    Exit;
  B9585:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 9590;
    D.Enter(44,D.Frame^);
    Exit;
  B9590:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(59);
    PC := 9595;
    D.Enter(44,D.Frame^);
    Exit;
  B9595:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    328..404: Routine6;
    405..435: Routine7;
    436..469: Routine8;
    471..815: Routine9;
    817..931: Routine10;
    933..944: Routine11;
    945..955: Routine12;
    956..964: Routine13;
    966..1035: Routine14;
    1036..1098: Routine15;
    1099..1171: Routine16;
    1172..1265: Routine17;
    1266..1300: Routine18;
    1304..1418: Routine19;
    1420..1466: Routine20;
    1467..1695: Routine21;
    1697..2603: Routine22;
    2604..2707: Routine24;
    2708..2761: Routine23;
    2762..3053: Routine26;
    3054..3203: Routine27;
    3204..3358: Routine28;
    3359..3427: Routine29;
    3428..3448: Routine31;
    3456..3529: Routine30;
    3530..3562: Routine33;
    3565..3654: Routine32;
    3655..3711: Routine35;
    3720..3811: Routine37;
    3814..4034: Routine36;
    4035..4292: Routine34;
    4293..4342: Routine38;
    4343..4389: Routine39;
    4394..4517: Routine40;
    4518..4570: Routine41;
    4571..4636: Routine42;
    4637..4857: Routine25;
    4859..4881: Routine43;
    4882..4882: Routine44;
    4902..4902: Routine45;
    4919..4963: Routine47;
    4977..5205: Routine48;
    5215..5570: Routine46;
    5571..5684: Routine49;
    5685..5752: Routine50;
    5756..5775: Routine51;
    5802..5832: Routine52;
    5833..5980: Routine53;
    5997..6021: Routine54;
    6022..6055: Routine55;
    6061..6075: Routine57;
    6076..6460: Routine56;
    6462..6559: Routine59;
    6561..6597: Routine60;
    6609..6677: Routine61;
    6678..6843: Routine62;
    6844..6936: Routine58;
    6937..6965: Routine64;
    6966..7055: Routine65;
    7058..7132: Routine63;
    7133..7160: Routine67;
    7161..7197: Routine68;
    7198..7494: Routine66;
    7496..7661: Routine70;
    7663..7855: Routine69;
    7859..7944: Routine71;
    7950..8026: Routine72;
    8045..8096: Routine73;
    8097..8106: Routine75;
    8107..8447: Routine76;
    8448..8462: Routine77;
    8463..8619: Routine74;
    8620..8640: Routine3;
    8641..8852: Routine4;
    8853..8858: Routine5;
    8859..8908: Routine78;
    8909..9017: Routine79;
    9018..9051: Routine80;
    9052..9202: Routine81;
    9203..9464: Routine1;
    9466..9512: Routine2;
    9513..9595: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
