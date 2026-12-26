unit ExAot510_mcPars;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pc/mcPars.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init510(var Image: TCodeModule);
procedure Run510(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init510(var Image: TCodeModule);
  const DataBytes: array[0..3003] of Byte = (
    109,99,80,97,114,115,0,0,30,5,0,0,38,5,0,0,38,5,0,0,38,5,0,0,38,5,0,0,16,5,0,0,
    38,5,0,0,38,5,0,0,38,5,0,0,38,5,0,0,38,5,0,0,38,5,0,0,38,5,0,0,23,5,0,0,
    65,68,82,0,72,73,71,72,0,0,0,0,65,68,82,0,72,73,71,72,0,0,0,0,165,7,0,0,165,7,0,0,
    122,7,0,0,165,7,0,0,151,7,0,0,165,7,0,0,127,7,0,0,139,7,0,0,146,7,0,0,162,7,0,0,
    156,7,0,0,82,69,83,73,90,69,0,0,211,9,0,0,6,10,0,0,131,9,0,0,86,9,0,0,79,9,0,0,
    65,9,0,0,66,10,0,0,72,9,0,0,57,9,0,0,180,15,0,0,69,16,0,0,89,16,0,0,93,15,0,0,
    169,16,0,0,129,16,0,0,93,15,0,0,149,16,0,0,109,16,0,0,5,16,0,0,19,16,0,0,12,16,0,0,
    26,16,0,0,47,16,0,0,201,15,0,0,40,16,0,0,33,16,0,0,142,19,0,0,84,19,0,0,106,19,0,0,
    95,19,0,0,117,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,
    201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,
    201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,133,19,0,0,201,19,0,0,147,19,0,0,
    201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,179,19,0,0,201,19,0,0,201,19,0,0,
    201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,
    201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,
    201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,201,19,0,0,155,19,0,0,183,20,0,0,
    155,20,0,0,31,21,0,0,31,21,0,0,116,20,0,0,116,20,0,0,31,21,0,0,31,21,0,0,31,21,0,0,
    31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,
    31,21,0,0,31,21,0,0,31,21,0,0,99,20,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,
    31,21,0,0,31,21,0,0,31,21,0,0,211,20,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,
    31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,
    31,21,0,0,31,21,0,0,31,21,0,0,236,20,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,
    31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,31,21,0,0,5,21,0,0,78,21,0,0,78,21,0,0,
    77,21,0,0,77,21,0,0,78,21,0,0,78,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,
    77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,
    77,21,0,0,77,21,0,0,78,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,
    77,21,0,0,77,21,0,0,78,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,
    77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,
    77,21,0,0,77,21,0,0,78,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,
    77,21,0,0,77,21,0,0,77,21,0,0,77,21,0,0,78,21,0,0,36,23,0,0,41,23,0,0,46,23,0,0,
    51,23,0,0,56,23,0,0,61,23,0,0,120,23,0,0,120,23,0,0,120,23,0,0,120,23,0,0,120,23,0,0,
    120,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,
    119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,
    119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,
    119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,
    119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,119,23,0,0,
    119,23,0,0,119,23,0,0,119,23,0,0,120,23,0,0,36,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,
    31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,
    31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,
    31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,36,28,0,0,36,28,0,0,36,28,0,0,
    31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,
    31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,
    31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,31,28,0,0,
    31,28,0,0,31,28,0,0,36,28,0,0,100,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,
    238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,
    238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,36,28,0,0,13,28,0,0,238,27,0,0,238,27,0,0,
    238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,
    238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,229,27,0,0,238,27,0,0,
    238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,36,28,0,0,36,28,0,0,36,28,0,0,
    196,27,0,0,238,27,0,0,225,27,0,0,238,27,0,0,238,27,0,0,104,27,0,0,238,27,0,0,238,27,0,0,
    238,27,0,0,174,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,
    238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,238,27,0,0,146,27,0,0,221,27,0,0,238,27,0,0,
    238,27,0,0,238,27,0,0,36,28,0,0,238,27,0,0,238,27,0,0,115,27,0,0,233,27,0,0,120,33,0,0,
    204,33,0,0,136,33,0,0,204,33,0,0,128,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,
    204,33,0,0,171,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,
    204,33,0,0,204,33,0,0,175,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,
    204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,
    204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,199,33,0,0,163,33,0,0,
    204,33,0,0,167,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,204,33,0,0,140,33,0,0,
    78,69,87,0,68,73,83,80,79,83,69,0,82,69,83,73,90,69,0,0,78,69,87,0,65,76,76,79,67,65,84,69,
    0,0,0,0,68,73,83,80,79,83,69,0,68,69,65,76,76,79,67,65,84,69,0,0,82,69,83,73,90,69,0,0,
    82,69,65,76,76,79,67,65,84,69,0,0,83,84,79,82,65,71,69,0,0,0,0,0,188,44,0,0,193,44,0,0,
    193,44,0,0,193,44,0,0,103,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,
    193,44,0,0,188,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,
    193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,137,44,0,0,193,44,0,0,193,44,0,0,
    193,44,0,0,193,44,0,0,193,44,0,0,150,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,
    193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,193,44,0,0,116,44,0,0,109,44,0,0,193,44,0,0,
    163,44,0,0,193,44,0,0,131,44,0,0,0,0,0,0,0,0,0,0,83,89,83,84,69,77,0,0,87,79,82,68,
    0,0,0,0,65,68,68,82,69,83,83,0,65,68,82,0,73,78,84,69,71,69,82,0,46,73,78,84,69,71,69,82,
    0,0,0,0,67,72,65,82,0,0,0,0,80,82,79,67,0,0,0,0,82,69,65,76,0,0,0,0,66,79,79,76,
    69,65,78,0,70,65,76,83,69,0,0,0,84,82,85,69,0,0,0,0,66,73,84,83,69,84,0,0,83,84,82,73,
    78,71,0,0,78,73,76,0,65,66,83,0,79,68,68,0,79,82,68,0,83,73,90,69,0,0,0,0,66,89,84,69,
    83,0,0,0,66,73,84,83,0,0,0,0,70,76,79,65,84,0,0,0,84,82,85,78,67,0,0,0,67,65,80,0,
    67,72,82,0,77,73,78,0,77,65,88,0,72,73,71,72,0,0,0,0,82,69,70,0,76,79,87,0,76,69,78,0,
    73,78,67,0,68,69,67,0,73,78,67,76,0,0,0,0,69,88,67,76,0,0,0,0,72,65,76,84,0,0,0,0,
    65,83,83,69,82,84,0,0,0,0,0,0,0,0,0,0,0,0,0,0,42,42,42,42,42,42,42,42,42,42,42,42,
    42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,92,110,0,116,101,120,116,112,111,115,61,37,100,46,37,
    100,32,32,32,32,0,0,0,115,121,61,34,37,115,34,0,115,121,61,37,115,32,91,37,100,93,0,0,92,110,42,42,
    42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,92,110,0,0,0,
    77,111,100,117,108,97,32,88,80,32,118,49,46,49,32,47,48,49,45,77,97,114,45,57,49,47,0,0,15,51,0,0,
    24,49,0,0,108,49,0,0,149,50,0,0,208,1,0,0,224,1,0,0,15,2,0,0,33,2,0,0,51,2,0,0,
    149,2,0,0,172,2,0,0,45,3,0,0,235,2,0,0,196,3,0,0,215,3,0,0,82,23,0,0,75,4,0,0,
    91,4,0,0,119,4,0,0,17,7,0,0,195,4,0,0,250,4,0,0,66,5,0,0,242,5,0,0,255,7,0,0,
    242,8,0,0,12,8,0,0,72,8,0,0,164,8,0,0,200,8,0,0,73,10,0,0,144,10,0,0,209,12,0,0,
    196,10,0,0,223,10,0,0,135,11,0,0,193,11,0,0,182,12,0,0,136,13,0,0,181,13,0,0,29,14,0,0,
    69,15,0,0,131,14,0,0,183,14,0,0,254,14,0,0,197,16,0,0,115,17,0,0,224,17,0,0,249,17,0,0,
    40,18,0,0,195,18,0,0,222,18,0,0,52,19,0,0,234,19,0,0,32,20,0,0,78,20,0,0,41,21,0,0,
    93,21,0,0,52,22,0,0,133,23,0,0,73,27,0,0,148,23,0,0,185,23,0,0,25,24,0,0,64,24,0,0,
    133,24,0,0,190,24,0,0,96,25,0,0,194,26,0,0,61,26,0,0,41,28,0,0,111,28,0,0,192,28,0,0,
    242,28,0,0,63,33,0,0,28,29,0,0,106,29,0,0,254,29,0,0,52,30,0,0,45,32,0,0,187,31,0,0,
    137,30,0,0,62,31,0,0,197,30,0,0,104,32,0,0,209,33,0,0,139,34,0,0,22,35,0,0,243,34,0,0,
    132,35,0,0,1,36,0,0,204,35,0,0,45,36,0,0,65,44,0,0,223,36,0,0,170,37,0,0,85,37,0,0,
    191,37,0,0,172,38,0,0,109,39,0,0,21,41,0,0,26,42,0,0,129,42,0,0,30,43,0,0,101,43,0,0,
    21,44,0,0,54,45,0,0,101,45,0,0,156,47,0,0,154,46,0,0,208,46,0,0,232,46,0,0,16,47,0,0,
    65,47,0,0,251,48,0,0,159,50,0,0,5,0,0,0,16,0,0,0,3,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'mcPars'; Path := Name+'.pas';
    Pool := 631; Procs := 116; Code := Procs;
    Multi := 2; Extra := 32;
    Globals := 25; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 513;
    Imports[1].Target := 508;
    Imports[2].Target := 512;
    Imports[3].Target := 515;
    Imports[4].Target := 509;
    Imports[5].Target := 511;
    Imports[6].Target := 514;
    Imports[7].Target := 516;
    Imports[8].Target := 52;
  end end;

procedure Run510(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B464, B472, B476, B479;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      464: goto B464;
      472: goto B472;
      476: goto B476;
      479: goto B479;
    else D.Trap('invalid continuation') end;
  B464:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(476); goto B476 end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 476;
    D.Invoke(D.Target(4),6);
    Exit;
  B476:
    PC := 479;
    D.Invoke(D.Target(4),3);
    Exit;
  B479:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B480, B484, B492, B493, B495, B500, B511, B516, B521, B522, B525;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      480: goto B480;
      484: goto B484;
      492: goto B492;
      493: goto B493;
      495: goto B495;
      500: goto B500;
      511: goto B511;
      516: goto B516;
      521: goto B521;
      522: goto B522;
      525: goto B525;
    else D.Trap('invalid continuation') end;
  B480:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(484); goto B484 end;
  B484:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(493); goto B493 end else begin D.Step(492); goto B492 end;
  B492:
    D.ReturnFrame();
    Exit;
  B493:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(516); goto B516 end else begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(516); goto B516 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(495); goto B495 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(522); goto B522 end else begin D.Step(521); goto B521 end;
  B521:
    D.ReturnFrame();
    Exit;
  B522:
    PC := 525;
    D.Invoke(D.Target(4),3);
    Exit;
  B525:
    begin D.Step(484); goto B484 end;
  end;
  procedure Routine6;
  label B527, B539, B544;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      527: goto B527;
      539: goto B539;
      544: goto B544;
    else D.Trap('invalid continuation') end;
  B527:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(2228223) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(544); goto B544 end else begin D.Step(539); goto B539 end;
  B539:
    D.ResultWord(22);
    PC := 544;
    D.Invoke(D.Target(4),5);
    Exit;
  B544:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B545, B552, B558;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      545: goto B545;
      552: goto B552;
      558: goto B558;
    else D.Trap('invalid continuation') end;
  B545:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(558); goto B558 end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 4);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B563, B573, B577, B580, B583, B590, B595, B602, B607, B628, B632, B634, B636, B638, B643, B648, B650, B655, B660;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      563: goto B563;
      573: goto B573;
      577: goto B577;
      580: goto B580;
      583: goto B583;
      590: goto B590;
      595: goto B595;
      602: goto B602;
      607: goto B607;
      628: goto B628;
      632: goto B632;
      634: goto B634;
      636: goto B636;
      638: goto B638;
      643: goto B643;
      648: goto B648;
      650: goto B650;
      655: goto B655;
      660: goto B660;
    else D.Trap('invalid continuation') end;
  B563:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(577); goto B577 end end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(577); goto B577 end;
  B577:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(583); goto B583 end else begin D.Step(580); goto B580 end;
  B580:
    D.Trap('TRAP 72');
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(595); goto B595 end else begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(607); goto B607 end else begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>21) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if (v6<0) or (v6>21) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v8 = v10);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(634); goto B634 end end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(634); goto B634 end end else begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Argument();
    if v1=0 then begin D.Step(638); goto B638 end else begin D.Step(636); goto B636 end;
  B636:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B638:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.ResultWord(0); begin D.Step(648); goto B648 end end else begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(4098) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(660); goto B660 end end else begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.ResultWord(0); begin D.Step(660); goto B660 end end else begin D.Step(655); goto B655 end;
  B655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(4098) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(660); goto B660 end;
  B660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B661, B670, B675, B677, B678, B683;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      661: goto B661;
      670: goto B670;
      675: goto B675;
      677: goto B677;
      678: goto B678;
      683: goto B683;
    else D.Trap('invalid continuation') end;
  B661:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(675); goto B675 end end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 675;
    D.Enter(8,D.Frame^);
    Exit;
  B675:
    v1 := D.Argument();
    if v1=0 then begin D.Step(678); goto B678 end else begin D.Step(677); goto B677 end;
  B677:
    D.ReturnFrame();
    Exit;
  B678:
    D.ResultWord(19);
    PC := 683;
    D.Invoke(D.Target(4),5);
    Exit;
  B683:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B684, B697, B705, B712, B716, B718, B725, B732, B743, B746;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      684: goto B684;
      697: goto B697;
      705: goto B705;
      712: goto B712;
      716: goto B716;
      718: goto B718;
      725: goto B725;
      732: goto B732;
      743: goto B743;
      746: goto B746;
    else D.Trap('invalid continuation') end;
  B684:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(746); goto B746 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(3090) shr (v2 and 31)));
    if v3=0 then begin D.Step(746); goto B746 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(716); goto B716 end end else begin D.Step(712); goto B712 end;
  B712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Argument();
    if v1=0 then begin D.Step(725); goto B725 end else begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(743); goto B743 end;
  B725:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 732;
    D.Invoke(D.Target(8),1);
    Exit;
  B732:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(746); goto B746 end;
  B746:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B747, B760, B761, B769, B774, B780, B787, B789, B790, B797, B799, B800, B805, B808, B812;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      747: goto B747;
      760: goto B760;
      761: goto B761;
      769: goto B769;
      774: goto B774;
      780: goto B780;
      787: goto B787;
      789: goto B789;
      790: goto B790;
      797: goto B797;
      799: goto B799;
      800: goto B800;
      805: goto B805;
      808: goto B808;
      812: goto B812;
    else D.Trap('invalid continuation') end;
  B747:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(761); goto B761 end else begin D.Step(760); goto B760 end;
  B760:
    D.ReturnFrame();
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(49152) shr (v2 and 31)));
    if v3=0 then begin D.Step(780); goto B780 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 774;
    D.Enter(11,D.Frame^);
    Exit;
  B774:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>64) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B780:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),16);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(790); goto B790 end else begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 789;
    D.Enter(6,D.Frame^);
    Exit;
  B789:
    D.ReturnFrame();
    Exit;
  B790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),16);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(800); goto B800 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 799;
    D.Enter(6,D.Frame^);
    Exit;
  B799:
    D.ReturnFrame();
    Exit;
  B800:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 805;
    D.Enter(8,D.Frame^);
    Exit;
  B805:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(812); goto B812 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 19;
    begin D.Step(812); goto B812 end;
  B812:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B813, B828, B835, B837, B840, B846, B853, B856, B861, B867, B872, B877, B888, B891, B904, B911, B922, B925, B930, B933, B938, B941, B946, B954, B959, B962;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      813: goto B813;
      828: goto B828;
      835: goto B835;
      837: goto B837;
      840: goto B840;
      846: goto B846;
      853: goto B853;
      856: goto B856;
      861: goto B861;
      867: goto B867;
      872: goto B872;
      877: goto B877;
      888: goto B888;
      891: goto B891;
      904: goto B904;
      911: goto B911;
      922: goto B922;
      925: goto B925;
      930: goto B930;
      933: goto B933;
      938: goto B938;
      941: goto B941;
      946: goto B946;
      954: goto B954;
      959: goto B959;
      962: goto B962;
    else D.Trap('invalid continuation') end;
  B813:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v4 <> v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(835); goto B835 end end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(49152) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Argument();
    if v1=0 then begin D.Step(840); goto B840 end else begin D.Step(837); goto B837 end;
  B837:
    D.ResultWord(19);
    D.ReturnFrame();
    Exit;
  B840:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(861); goto B861 end else begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 853;
    D.Enter(12,D.Frame^);
    Exit;
  B853:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(861); goto B861 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>64) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(954); goto B954 end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(954); goto B954 end else begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := v5 and (3);
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(891); goto B891 end else begin D.Step(888); goto B888 end;
  B888:
    D.ResultWord(28);
    D.ReturnFrame();
    Exit;
  B891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 18);
    if v7=0 then begin D.Step(933); goto B933 end else begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 18);
    if v3=0 then begin D.Step(930); goto B930 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 922;
    D.Enter(12,D.Frame^);
    Exit;
  B922:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(946); goto B946 end else begin D.Step(925); goto B925 end;
  B925:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>64) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B930:
    D.ResultWord(19);
    D.ReturnFrame();
    Exit;
  B933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 938;
    D.Enter(12,D.Frame^);
    Exit;
  B938:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(946); goto B946 end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>64) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(867); goto B867 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(962); goto B962 end else begin D.Step(959); goto B959 end;
  B959:
    D.ResultWord(27);
    D.ReturnFrame();
    Exit;
  B962:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B964, B971, B978, B982;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      964: goto B964;
      971: goto B971;
      978: goto B978;
      982: goto B982;
    else D.Trap('invalid continuation') end;
  B964:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 971;
    D.Enter(11,D.Frame^);
    Exit;
  B971:
    v1 := D.Argument();
    if (v1<0) or (v1>64) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(982); goto B982 end else begin D.Step(978); goto B978 end;
  B978:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 982;
    D.Invoke(D.Target(4),5);
    Exit;
  B982:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B983, B992, B997, B999, B1000, B1006, B1008, B1009, B1015, B1017, B1018, B1026, B1029, B1030, B1040, B1050, B1060, B1068, B1070, B1075, B1076, B1079, B1081, B1084, B1086, B1087, B1092, B1093, B1098;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      983: goto B983;
      992: goto B992;
      997: goto B997;
      999: goto B999;
      1000: goto B1000;
      1006: goto B1006;
      1008: goto B1008;
      1009: goto B1009;
      1015: goto B1015;
      1017: goto B1017;
      1018: goto B1018;
      1026: goto B1026;
      1029: goto B1029;
      1030: goto B1030;
      1040: goto B1040;
      1050: goto B1050;
      1060: goto B1060;
      1068: goto B1068;
      1070: goto B1070;
      1075: goto B1075;
      1076: goto B1076;
      1079: goto B1079;
      1081: goto B1081;
      1084: goto B1084;
      1086: goto B1086;
      1087: goto B1087;
      1092: goto B1092;
      1093: goto B1093;
      1098: goto B1098;
    else D.Trap('invalid continuation') end;
  B983:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(997); goto B997 end end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 997;
    D.Enter(8,D.Frame^);
    Exit;
  B997:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1000); goto B1000 end else begin D.Step(999); goto B999 end;
  B999:
    D.ReturnFrame();
    Exit;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(1009); goto B1009 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1008;
    D.Enter(6,D.Frame^);
    Exit;
  B1008:
    D.ReturnFrame();
    Exit;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1015); goto B1015 end;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1017;
    D.Enter(6,D.Frame^);
    Exit;
  B1017:
    D.ReturnFrame();
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(49152) shr (v2 and 31)));
    if v3=0 then begin D.Step(1030); goto B1030 end else begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1029;
    D.Enter(13,D.Frame^);
    Exit;
  B1029:
    D.ReturnFrame();
    Exit;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1441792) shr (v2 and 31)));
    if v3=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1441792) shr (v2 and 31)));
    if v3=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1310720) shr (v2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1068); goto B1068 end end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1310720) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(1068); goto B1068 end;
  B1068:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1076); goto B1076 end else begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1075;
    D.Enter(9,D.Frame^);
    Exit;
  B1075:
    D.ReturnFrame();
    Exit;
  B1076:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1079;
    D.Enter(7,D.Frame^);
    Exit;
  B1079:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1084;
    D.Enter(7,D.Frame^);
    Exit;
  B1084:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1086); goto B1086 end;
  B1086:
    D.ReturnFrame();
    Exit;
  B1087:
    D.ResultWord(19);
    PC := 1092;
    D.Invoke(D.Target(4),5);
    Exit;
  B1092:
    D.ReturnFrame();
    Exit;
  B1093:
    D.ResultWord(19);
    PC := 1098;
    D.Invoke(D.Target(4),5);
    Exit;
  B1098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1099, B1107, B1111;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1099: goto B1099;
      1107: goto B1107;
      1111: goto B1111;
    else D.Trap('invalid continuation') end;
  B1099:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1111;
    D.Invoke(D.Target(4),5);
    Exit;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1115, B1127;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1115: goto B1115;
      1127: goto B1127;
    else D.Trap('invalid continuation') end;
  B1115:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1127;
    D.Invoke(D.Target(8),1);
    Exit;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1143, B1149, B1153, B1159, B1167, B1172, B1180, B1187, B1190, B1195, B1199, B1200, B1211, B1216, B1218;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1143: goto B1143;
      1149: goto B1149;
      1153: goto B1153;
      1159: goto B1159;
      1167: goto B1167;
      1172: goto B1172;
      1180: goto B1180;
      1187: goto B1187;
      1190: goto B1190;
      1195: goto B1195;
      1199: goto B1199;
      1200: goto B1200;
      1211: goto B1211;
      1216: goto B1216;
      1218: goto B1218;
    else D.Trap('invalid continuation') end;
  B1143:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),2);
    if v2=0 then begin D.Step(1159); goto B1159 end else begin D.Step(1149); goto B1149 end;
  B1149:
    D.ResultWord(0);
    PC := 1153;
    D.Invoke(D.Target(4),6);
    Exit;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    PC := 1167;
    D.Invoke(D.Target(5),10);
    Exit;
  B1167:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    PC := 1172;
    D.Invoke(D.Target(4),3);
    Exit;
  B1172:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(1218); goto B1218 end else begin D.Step(1180); goto B1180 end;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 = 7);
    if v4=0 then begin D.Step(1218); goto B1218 end else begin D.Step(1187); goto B1187 end;
  B1187:
    PC := 1190;
    D.Invoke(D.Target(4),3);
    Exit;
  B1190:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(1200); goto B1200 end else begin D.Step(1195); goto B1195 end;
  B1195:
    D.ResultWord(0);
    PC := 1199;
    D.Invoke(D.Target(4),6);
    Exit;
  B1199:
    D.ReturnFrame();
    Exit;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1211;
    D.Invoke(D.Target(5),12);
    Exit;
  B1211:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    PC := 1216;
    D.Invoke(D.Target(4),3);
    Exit;
  B1216:
    begin D.Step(1172); goto B1172 end;
  B1218:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1219, B1228, B1233, B1242, B1250, B1260, B1262, B1267, B1272;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1219: goto B1219;
      1228: goto B1228;
      1233: goto B1233;
      1242: goto B1242;
      1250: goto B1250;
      1260: goto B1260;
      1262: goto B1262;
      1267: goto B1267;
      1272: goto B1272;
    else D.Trap('invalid continuation') end;
  B1219:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1242); goto B1242 end;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 19);
    if v4=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1260;
    D.Invoke(D.Target(5),11);
    Exit;
  B1260:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1228); goto B1228 end;
  B1272:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1274, B1293, B1296, B1303, B1310, B1317, B1318, B1323, B1326, B1333;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1274: goto B1274;
      1293: goto B1293;
      1296: goto B1296;
      1303: goto B1303;
      1310: goto B1310;
      1317: goto B1317;
      1318: goto B1318;
      1323: goto B1323;
      1326: goto B1326;
      1333: goto B1333;
    else D.Trap('invalid continuation') end;
  B1274:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) - (7));
    v7 := Ord((v6>=0) and (v6<=13));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(1326); goto B1326 end;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(1326); goto B1326 end;
  B1310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),16);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(1326); goto B1326 end;
  B1317:
    v1 := D.Argument();
    begin D.Step(1318); goto B1318 end;
  B1318:
    D.ResultWord(19);
    PC := 1323;
    D.Invoke(D.Target(4),5);
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(66);
    PC := 1333;
    D.Invoke(D.Target(8),1);
    Exit;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v4)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1346, B1358, B1366, B1373, B1377, B1383, B1389, B1392, B1400, B1405, B1412, B1423, B1430, B1434, B1436, B1441, B1453, B1459, B1465, B1487, B1499, B1515;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1346: goto B1346;
      1358: goto B1358;
      1366: goto B1366;
      1373: goto B1373;
      1377: goto B1377;
      1383: goto B1383;
      1389: goto B1389;
      1392: goto B1392;
      1400: goto B1400;
      1405: goto B1405;
      1412: goto B1412;
      1423: goto B1423;
      1430: goto B1430;
      1434: goto B1434;
      1436: goto B1436;
      1441: goto B1441;
      1453: goto B1453;
      1459: goto B1459;
      1465: goto B1465;
      1487: goto B1487;
      1499: goto B1499;
      1515: goto B1515;
    else D.Trap('invalid continuation') end;
  B1346:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1358;
    D.Enter(15,D.Frame^);
    Exit;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(1412); goto B1412 end else begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1373;
    D.Enter(10,D.Frame^);
    Exit;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1377;
    D.Enter(9,D.Frame^);
    Exit;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(19)<32) and Odd(Cardinal(v1) shr (19 and 31)));
    if v2=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1400); goto B1400 end;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1405;
    D.Enter(17,D.Frame^);
    Exit;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(1441); goto B1441 end;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1310720) shr (v3 and 31)));
    if v4=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1430;
    D.Enter(10,D.Frame^);
    Exit;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1434;
    D.Enter(9,D.Frame^);
    Exit;
  B1434:
    begin D.Step(1441); goto B1441 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1441;
    D.Enter(16,D.Frame^);
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(61);
    PC := 1453;
    D.Invoke(D.Target(8),1);
    Exit;
  B1453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1459); goto B1459 end;
  B1459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(5),15);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v7)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (5));
    D.ResultWord(v11);
    D.ResultWord(66);
    PC := 1487;
    D.Invoke(D.Target(8),1);
    Exit;
  B1487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+3)] := v8;
    begin D.Step(1515); goto B1515 end;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and not (3);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1522, B1538, B1547, B1551, B1558, B1577, B1586, B1590, B1597, B1616, B1621, B1625, B1633, B1642, B1646, B1654, B1657, B1685, B1694, B1698, B1706, B1709, B1737, B1742, B1746, B1754, B1759, B1763, B1770, B1777, B1781, B1792;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1522: goto B1522;
      1538: goto B1538;
      1547: goto B1547;
      1551: goto B1551;
      1558: goto B1558;
      1577: goto B1577;
      1586: goto B1586;
      1590: goto B1590;
      1597: goto B1597;
      1616: goto B1616;
      1621: goto B1621;
      1625: goto B1625;
      1633: goto B1633;
      1642: goto B1642;
      1646: goto B1646;
      1654: goto B1654;
      1657: goto B1657;
      1685: goto B1685;
      1694: goto B1694;
      1698: goto B1698;
      1706: goto B1706;
      1709: goto B1709;
      1737: goto B1737;
      1742: goto B1742;
      1746: goto B1746;
      1754: goto B1754;
      1759: goto B1759;
      1763: goto B1763;
      1770: goto B1770;
      1777: goto B1777;
      1781: goto B1781;
      1792: goto B1792;
    else D.Trap('invalid continuation') end;
  B1522:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 20);
    if v6=0 then begin D.Step(1625); goto B1625 end else begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+16;
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1547;
    D.Invoke(D.Target(4),1);
    Exit;
  B1547:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(1577); goto B1577 end else begin D.Step(1551); goto B1551 end;
  B1551:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 1558;
    D.Invoke(D.Target(8),1);
    Exit;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),15);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(5),15);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v6)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    D.ReturnFrame();
    Exit;
  B1577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+17;
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1586;
    D.Invoke(D.Target(4),1);
    Exit;
  B1586:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(1616); goto B1616 end else begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 1597;
    D.Invoke(D.Target(8),1);
    Exit;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(5),7);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v6)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    D.ReturnFrame();
    Exit;
  B1616:
    D.ResultWord(49);
    PC := 1621;
    D.Invoke(D.Target(4),5);
    Exit;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 21);
    if v4=0 then begin D.Step(1746); goto B1746 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+19;
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1642;
    D.Invoke(D.Target(4),1);
    Exit;
  B1642:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(1685); goto B1685 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 66);
    if v4=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1654); goto B1654 end;
  B1654:
    D.Trap('TRAP 72');
    Exit;
  B1657:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),15);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.ExternalWord(D.Target(5),15);
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v8)+1)] := 38;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Words[D.Check(Int64(v10)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    D.Words[D.Check(Int64(v15)+4)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+20;
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1694;
    D.Invoke(D.Target(4),1);
    Exit;
  B1694:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(1737); goto B1737 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 66);
    if v4=0 then begin D.Step(1709); goto B1709 end else begin D.Step(1706); goto B1706 end;
  B1706:
    D.Trap('TRAP 72');
    Exit;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.ExternalWord(D.Target(5),7);
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v8)+1)] := 32;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Words[D.Check(Int64(v10)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    D.Words[D.Check(Int64(v15)+4)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1737:
    D.ResultWord(49);
    PC := 1742;
    D.Invoke(D.Target(4),5);
    Exit;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 19);
    if v4=0 then begin D.Step(1763); goto B1763 end else begin D.Step(1754); goto B1754 end;
  B1754:
    D.ResultWord(49);
    PC := 1759;
    D.Invoke(D.Target(4),5);
    Exit;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1763:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1770;
    D.Invoke(D.Target(5),12);
    Exit;
  B1770:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1777); goto B1777 end;
  B1777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(62);
    PC := 1792;
    D.Invoke(D.Target(8),1);
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1809, B1823, B1827, B1829, B1830, B1835, B1839, B1841, B1863, B1866, B1872, B1875, B1877, B1881, B1909, B1912, B1914, B1919, B1930, B1931, B1936, B1938, B1943, B1946, B1948, B1951, B1953, B1954, B1957, B1964, B1972, B1975, B1978, B1980, B1988, B1991, B1996, B2000, B2001, B2007, B2010, B2012, B2020, B2023, B2026, B2034, B2041, B2044, B2046;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1809: goto B1809;
      1823: goto B1823;
      1827: goto B1827;
      1829: goto B1829;
      1830: goto B1830;
      1835: goto B1835;
      1839: goto B1839;
      1841: goto B1841;
      1863: goto B1863;
      1866: goto B1866;
      1872: goto B1872;
      1875: goto B1875;
      1877: goto B1877;
      1881: goto B1881;
      1909: goto B1909;
      1912: goto B1912;
      1914: goto B1914;
      1919: goto B1919;
      1930: goto B1930;
      1931: goto B1931;
      1936: goto B1936;
      1938: goto B1938;
      1943: goto B1943;
      1946: goto B1946;
      1948: goto B1948;
      1951: goto B1951;
      1953: goto B1953;
      1954: goto B1954;
      1957: goto B1957;
      1964: goto B1964;
      1972: goto B1972;
      1975: goto B1975;
      1978: goto B1978;
      1980: goto B1980;
      1988: goto B1988;
      1991: goto B1991;
      1996: goto B1996;
      2000: goto B2000;
      2001: goto B2001;
      2007: goto B2007;
      2010: goto B2010;
      2012: goto B2012;
      2020: goto B2020;
      2023: goto B2023;
      2026: goto B2026;
      2034: goto B2034;
      2041: goto B2041;
      2044: goto B2044;
      2046: goto B2046;
    else D.Trap('invalid continuation') end;
  B1809:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+22;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.ExternalWord(D.Target(4),2);
    if v3=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1823); goto B1823 end;
  B1823:
    D.ResultWord(10);
    PC := 1827;
    D.Invoke(D.Target(4),5);
    Exit;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1829;
    D.Enter(15,D.Frame^);
    Exit;
  B1829:
    D.ReturnFrame();
    Exit;
  B1830:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1839;
    D.Enter(20,D.Frame^);
    Exit;
  B1839:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1841); goto B1841 end;
  B1841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Words[D.Check(Int64(v8)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (5));
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 1863;
    D.Invoke(D.Target(8),20);
    Exit;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1866;
    D.Enter(21,D.Frame^);
    Exit;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1872;
    D.Enter(23,D.Frame^);
    Exit;
  B1872:
    PC := 1875;
    D.Invoke(D.Target(4),3);
    Exit;
  B1875:
    begin D.Step(1964); goto B1964 end;
  B1877:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1881;
    D.Enter(18,D.Frame^);
    Exit;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if (v3<0) or (v3>10) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v7)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+5)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    D.Words[D.Check(Int64(v11)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := Ord((v15>=0) and (v15<=10));
    D.ResultWord(v15);
    if v16=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1909); goto B1909 end;
  B1909:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1912:
    begin D.Step(1957); goto B1957 end;
  B1914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1957); goto B1957 end;
  B1919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1930;
    D.Invoke(D.Target(8),20);
    Exit;
  B1930:
    D.ReturnFrame();
    Exit;
  B1931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 1936;
    D.Enter(16,D.Frame^);
    Exit;
  B1936:
    begin D.Step(1957); goto B1957 end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    D.ReturnFrame();
    Exit;
  B1943:
    D.Trap('TRAP 72');
    Exit;
  B1946:
    begin D.Step(1957); goto B1957 end;
  B1948:
    D.Trap('TRAP 72');
    Exit;
  B1951:
    begin D.Step(1957); goto B1957 end;
  B1953:
    v1 := D.Argument();
    begin D.Step(1954); goto B1954 end;
  B1954:
    D.Trap('TRAP 72');
    Exit;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1964;
    D.Invoke(D.Target(8),20);
    Exit;
  B1964:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 19);
    if v2=0 then begin D.Step(1980); goto B1980 end else begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1975;
    D.Enter(21,D.Frame^);
    Exit;
  B1975:
    PC := 1978;
    D.Invoke(D.Target(4),3);
    Exit;
  B1978:
    begin D.Step(1964); goto B1964 end;
  B1980:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(2012); goto B2012 end else begin D.Step(1988); goto B1988 end;
  B1988:
    PC := 1991;
    D.Invoke(D.Target(4),3);
    Exit;
  B1991:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(2001); goto B2001 end else begin D.Step(1996); goto B1996 end;
  B1996:
    D.ResultWord(0);
    PC := 2000;
    D.Invoke(D.Target(4),6);
    Exit;
  B2000:
    D.ReturnFrame();
    Exit;
  B2001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2007;
    D.Enter(23,D.Frame^);
    Exit;
  B2007:
    PC := 2010;
    D.Invoke(D.Target(4),3);
    Exit;
  B2010:
    begin D.Step(1964); goto B1964 end;
  B2012:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 22);
    if v2=0 then begin D.Step(2046); goto B2046 end else begin D.Step(2020); goto B2020 end;
  B2020:
    PC := 2023;
    D.Invoke(D.Target(4),3);
    Exit;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2026;
    D.Enter(22,D.Frame^);
    Exit;
  B2026:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(2041); goto B2041 end else begin D.Step(2034); goto B2034 end;
  B2034:
    D.Words[D.ExternalAddress(D.Target(4),2)] := 22;
    begin D.Step(1964); goto B1964 end;
  B2041:
    D.ResultWord(23);
    PC := 2044;
    D.Enter(4,D.Frame^);
    Exit;
  B2044:
    begin D.Step(1964); goto B1964 end;
  B2046:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2047, B2054, B2059;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2047: goto B2047;
      2054: goto B2054;
      2059: goto B2059;
    else D.Trap('invalid continuation') end;
  B2047:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 3);
    if v4=0 then begin D.Step(2059); goto B2059 end else begin D.Step(2054); goto B2054 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(52);
    PC := 2059;
    D.Enter(16,D.Frame^);
    Exit;
  B2059:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2060, B2070, B2073, B2079, B2091, B2099, B2102, B2104, B2108, B2113, B2119;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2060: goto B2060;
      2070: goto B2070;
      2073: goto B2073;
      2079: goto B2079;
      2091: goto B2091;
      2099: goto B2099;
      2102: goto B2102;
      2104: goto B2104;
      2108: goto B2108;
      2113: goto B2113;
      2119: goto B2119;
    else D.Trap('invalid continuation') end;
  B2060:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2070;
    D.Enter(19,D.Frame^);
    Exit;
  B2070:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2073;
    D.Enter(24,D.Frame^);
    Exit;
  B2073:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2079;
    D.Invoke(D.Target(8),2);
    Exit;
  B2079:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v7);
    PC := 2091;
    D.Invoke(D.Target(5),19);
    Exit;
  B2091:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(2119); goto B2119 end else begin D.Step(2099); goto B2099 end;
  B2099:
    PC := 2102;
    D.Invoke(D.Target(4),3);
    Exit;
  B2102:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2104;
    D.Enter(15,D.Frame^);
    Exit;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2108;
    D.Enter(10,D.Frame^);
    Exit;
  B2108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2113;
    D.Enter(9,D.Frame^);
    Exit;
  B2113:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    begin D.Step(2119); goto B2119 end;
  B2119:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2120, B2130, B2133, B2139, B2148, B2150, B2168, B2173, B2174, B2179, B2185, B2193, B2197, B2199, B2204, B2211;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2120: goto B2120;
      2130: goto B2130;
      2133: goto B2133;
      2139: goto B2139;
      2148: goto B2148;
      2150: goto B2150;
      2168: goto B2168;
      2173: goto B2173;
      2174: goto B2174;
      2179: goto B2179;
      2185: goto B2185;
      2193: goto B2193;
      2197: goto B2197;
      2199: goto B2199;
      2204: goto B2204;
      2211: goto B2211;
    else D.Trap('invalid continuation') end;
  B2120:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2130;
    D.Enter(19,D.Frame^);
    Exit;
  B2130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2133;
    D.Enter(24,D.Frame^);
    Exit;
  B2133:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2139;
    D.Invoke(D.Target(8),2);
    Exit;
  B2139:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    D.ResultWord(28);
    PC := 2148;
    D.Enter(4,D.Frame^);
    Exit;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2150;
    D.Enter(15,D.Frame^);
    Exit;
  B2150:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord((Cardinal(v8)<32) and Odd(Cardinal(65568) shr (v8 and 31)));
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(2174); goto B2174 end else begin D.Step(2168); goto B2168 end;
  B2168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 2173;
    D.Enter(16,D.Frame^);
    Exit;
  B2173:
    D.ReturnFrame();
    Exit;
  B2174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2179;
    D.Enter(10,D.Frame^);
    Exit;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2185;
    D.Enter(9,D.Frame^);
    Exit;
  B2185:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2197); goto B2197 end end else begin D.Step(2193); goto B2193 end;
  B2193:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(2197); goto B2197 end;
  B2197:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2211); goto B2211 end else begin D.Step(2199); goto B2199 end;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2204;
    D.Enter(17,D.Frame^);
    Exit;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v6;
    begin D.Step(2211); goto B2211 end;
  B2211:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2212, B2221, B2225, B2227, B2233, B2239, B2242;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2212: goto B2212;
      2221: goto B2221;
      2225: goto B2225;
      2227: goto B2227;
      2233: goto B2233;
      2239: goto B2239;
      2242: goto B2242;
    else D.Trap('invalid continuation') end;
  B2212:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2225); goto B2225 end end else begin D.Step(2221); goto B2221 end;
  B2221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(2225); goto B2225 end;
  B2225:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2233); goto B2233 end else begin D.Step(2227); goto B2227 end;
  B2227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(62);
    D.ResultWord(v1);
    PC := 2233;
    D.Invoke(D.Target(4),7);
    Exit;
  B2233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2239); goto B2239 end;
  B2239:
    D.Trap('TRAP 72');
    Exit;
  B2242:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2248, B2261, B2272, B2275, B2278, B2284, B2289;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2248: goto B2248;
      2261: goto B2261;
      2272: goto B2272;
      2275: goto B2275;
      2278: goto B2278;
      2284: goto B2284;
      2289: goto B2289;
    else D.Trap('invalid continuation') end;
  B2248:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2261;
    D.Invoke(D.Target(4),1);
    Exit;
  B2261:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2272;
    D.Invoke(D.Target(5),11);
    Exit;
  B2272:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2278); goto B2278 end else begin D.Step(2275); goto B2275 end;
  B2275:
    D.Trap('TRAP 72');
    Exit;
  B2278:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2284;
    D.Invoke(D.Target(8),20);
    Exit;
  B2284:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2289;
    D.Enter(28,v3);
    Exit;
  B2289:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2290, B2308, B2314, B2323, B2326, B2334, B2336, B2341, B2344, B2345, B2348, B2358, B2361, B2366, B2369, B2374, B2376, B2381, B2383, B2388, B2390, B2392, B2398, B2404, B2417, B2420, B2422, B2428, B2435, B2438, B2441, B2447, B2459, B2465, B2467, B2475, B2483, B2486, B2488, B2493, B2499, B2504, B2506, B2508, B2513, B2515, B2518, B2521, B2527, B2539, B2545, B2547, B2555, B2557, B2559, B2564, B2566, B2569, B2572, B2578, B2591, B2596, B2599, B2601, B2606, B2612, B2623, B2625, B2626, B2629, B2632;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2290: goto B2290;
      2308: goto B2308;
      2314: goto B2314;
      2323: goto B2323;
      2326: goto B2326;
      2334: goto B2334;
      2336: goto B2336;
      2341: goto B2341;
      2344: goto B2344;
      2345: goto B2345;
      2348: goto B2348;
      2358: goto B2358;
      2361: goto B2361;
      2366: goto B2366;
      2369: goto B2369;
      2374: goto B2374;
      2376: goto B2376;
      2381: goto B2381;
      2383: goto B2383;
      2388: goto B2388;
      2390: goto B2390;
      2392: goto B2392;
      2398: goto B2398;
      2404: goto B2404;
      2417: goto B2417;
      2420: goto B2420;
      2422: goto B2422;
      2428: goto B2428;
      2435: goto B2435;
      2438: goto B2438;
      2441: goto B2441;
      2447: goto B2447;
      2459: goto B2459;
      2465: goto B2465;
      2467: goto B2467;
      2475: goto B2475;
      2483: goto B2483;
      2486: goto B2486;
      2488: goto B2488;
      2493: goto B2493;
      2499: goto B2499;
      2504: goto B2504;
      2506: goto B2506;
      2508: goto B2508;
      2513: goto B2513;
      2515: goto B2515;
      2518: goto B2518;
      2521: goto B2521;
      2527: goto B2527;
      2539: goto B2539;
      2545: goto B2545;
      2547: goto B2547;
      2555: goto B2555;
      2557: goto B2557;
      2559: goto B2559;
      2564: goto B2564;
      2566: goto B2566;
      2569: goto B2569;
      2572: goto B2572;
      2578: goto B2578;
      2591: goto B2591;
      2596: goto B2596;
      2599: goto B2599;
      2601: goto B2601;
      2606: goto B2606;
      2612: goto B2612;
      2623: goto B2623;
      2625: goto B2625;
      2626: goto B2626;
      2629: goto B2629;
      2632: goto B2632;
    else D.Trap('invalid continuation') end;
  B2290:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+35;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := -(3);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(2345); goto B2345 end else begin D.Step(2308); goto B2308 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(88);
    PC := 2314;
    D.Invoke(D.Target(8),2);
    Exit;
  B2314:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(2632); goto B2632 end else begin D.Step(2323); goto B2323 end;
  B2323:
    PC := 2326;
    D.Invoke(D.Target(4),3);
    Exit;
  B2326:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(2341); goto B2341 end else begin D.Step(2334); goto B2334 end;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2336;
    D.Enter(15,D.Frame^);
    Exit;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    begin D.Step(2341); goto B2341 end;
  B2341:
    D.ResultWord(25);
    PC := 2344;
    D.Enter(4,D.Frame^);
    Exit;
  B2344:
    D.ReturnFrame();
    Exit;
  B2345:
    D.ResultWord(24);
    PC := 2348;
    D.Enter(4,D.Frame^);
    Exit;
  B2348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2625); goto B2625 end else begin D.Step(2358); goto B2358 end;
  B2358:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2361:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(84);
    PC := 2366;
    D.Enter(26,D.Frame^);
    Exit;
  B2366:
    begin D.Step(2629); goto B2629 end;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(85);
    PC := 2374;
    D.Enter(26,D.Frame^);
    Exit;
  B2374:
    begin D.Step(2629); goto B2629 end;
  B2376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 2381;
    D.Enter(27,D.Frame^);
    Exit;
  B2381:
    begin D.Step(2629); goto B2629 end;
  B2383:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 2388;
    D.Enter(27,D.Frame^);
    Exit;
  B2388:
    begin D.Step(2629); goto B2629 end;
  B2390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2392;
    D.Enter(15,D.Frame^);
    Exit;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2398;
    D.Enter(9,D.Frame^);
    Exit;
  B2398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(87);
    PC := 2404;
    D.Invoke(D.Target(8),2);
    Exit;
  B2404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := Ord(v5 = 28);
    if v6=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2417); goto B2417 end;
  B2417:
    PC := 2420;
    D.Invoke(D.Target(4),3);
    Exit;
  B2420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2422;
    D.Enter(15,D.Frame^);
    Exit;
  B2422:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2428;
    D.Invoke(D.Target(5),19);
    Exit;
  B2428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    begin D.Step(2629); goto B2629 end;
  B2435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2438;
    D.Enter(19,D.Frame^);
    Exit;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2441;
    D.Enter(24,D.Frame^);
    Exit;
  B2441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(89);
    PC := 2447;
    D.Invoke(D.Target(8),2);
    Exit;
  B2447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 = 12);
    if v8=0 then begin D.Step(2467); goto B2467 end else begin D.Step(2459); goto B2459 end;
  B2459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2465;
    D.Enter(28,D.Frame^);
    Exit;
  B2465:
    begin D.Step(2629); goto B2629 end;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 20);
    if v4=0 then begin D.Step(2508); goto B2508 end else begin D.Step(2475); goto B2475 end;
  B2475:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(2504); goto B2504 end else begin D.Step(2483); goto B2483 end;
  B2483:
    PC := 2486;
    D.Invoke(D.Target(4),3);
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2488;
    D.Enter(15,D.Frame^);
    Exit;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2493;
    D.Enter(10,D.Frame^);
    Exit;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2499;
    D.Enter(9,D.Frame^);
    Exit;
  B2499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    begin D.Step(2504); goto B2504 end;
  B2504:
    PC := 2506;
    D.Enter(29,D.Frame^);
    Exit;
  B2506:
    begin D.Step(2629); goto B2629 end;
  B2508:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 2513;
    D.Enter(16,D.Frame^);
    Exit;
  B2513:
    begin D.Step(2629); goto B2629 end;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2518;
    D.Enter(19,D.Frame^);
    Exit;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2521;
    D.Enter(24,D.Frame^);
    Exit;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(90);
    PC := 2527;
    D.Invoke(D.Target(8),2);
    Exit;
  B2527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 = 12);
    if v8=0 then begin D.Step(2547); goto B2547 end else begin D.Step(2539); goto B2539 end;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2545;
    D.Enter(28,D.Frame^);
    Exit;
  B2545:
    begin D.Step(2629); goto B2629 end;
  B2547:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 20);
    if v4=0 then begin D.Step(2559); goto B2559 end else begin D.Step(2555); goto B2555 end;
  B2555:
    PC := 2557;
    D.Enter(29,D.Frame^);
    Exit;
  B2557:
    begin D.Step(2629); goto B2629 end;
  B2559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 2564;
    D.Enter(16,D.Frame^);
    Exit;
  B2564:
    begin D.Step(2629); goto B2629 end;
  B2566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2569;
    D.Enter(19,D.Frame^);
    Exit;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2572;
    D.Enter(24,D.Frame^);
    Exit;
  B2572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(91);
    PC := 2578;
    D.Invoke(D.Target(8),2);
    Exit;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 <> 20);
    if v8=0 then begin D.Step(2596); goto B2596 end else begin D.Step(2591); goto B2591 end;
  B2591:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 2596;
    D.Enter(16,D.Frame^);
    Exit;
  B2596:
    D.ResultWord(28);
    PC := 2599;
    D.Enter(4,D.Frame^);
    Exit;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2601;
    D.Enter(15,D.Frame^);
    Exit;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2606;
    D.Enter(10,D.Frame^);
    Exit;
  B2606:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2612;
    D.Enter(9,D.Frame^);
    Exit;
  B2612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2623;
    D.Enter(28,D.Frame^);
    Exit;
  B2623:
    begin D.Step(2629); goto B2629 end;
  B2625:
    v1 := D.Argument();
    begin D.Step(2626); goto B2626 end;
  B2626:
    D.Trap('TRAP 72');
    Exit;
  B2629:
    D.ResultWord(25);
    PC := 2632;
    D.Enter(4,D.Frame^);
    Exit;
  B2632:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2633, B2651, B2662, B2674, B2686, B2694, B2703;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2633: goto B2633;
      2651: goto B2651;
      2662: goto B2662;
      2674: goto B2674;
      2686: goto B2686;
      2694: goto B2694;
      2703: goto B2703;
    else D.Trap('invalid continuation') end;
  B2633:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v5);
    D.ResultWord(10);
    PC := 2651;
    D.Invoke(D.Target(5),27);
    Exit;
  B2651:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Global(12);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(2147483520);
    D.ResultWord(2147483520);
    PC := 2662;
    D.Invoke(D.Target(8),12);
    Exit;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 2674;
    D.Invoke(D.Target(8),19);
    Exit;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2686;
    D.Invoke(D.Target(8),19);
    Exit;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2694;
    D.Invoke(D.Target(5),21);
    Exit;
  B2694:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Global(12);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 2703;
    D.Invoke(D.Target(8),8);
    Exit;
  B2703:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2704, B2716, B2724, B2743;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2704: goto B2704;
      2716: goto B2716;
      2724: goto B2724;
      2743: goto B2743;
    else D.Trap('invalid continuation') end;
  B2704:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(67);
    PC := 2716;
    D.Invoke(D.Target(8),1);
    Exit;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 2724;
    D.Enter(30,D.Frame^);
    Exit;
  B2724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (5));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v11);
    PC := 2743;
    D.Invoke(D.Target(8),19);
    Exit;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2756, B2767, B2770, B2772, B2779, B2782;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2756: goto B2756;
      2767: goto B2767;
      2770: goto B2770;
      2772: goto B2772;
      2779: goto B2779;
      2782: goto B2782;
    else D.Trap('invalid continuation') end;
  B2756:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 17);
    if v5=0 then begin D.ResultWord(0); begin D.Step(2782); goto B2782 end end else begin D.Step(2767); goto B2767 end;
  B2767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 2770;
    D.Enter(7,D.Frame^);
    Exit;
  B2770:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2782); goto B2782 end end else begin D.Step(2772); goto B2772 end;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 17);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2782); goto B2782 end end else begin D.Step(2779); goto B2779 end;
  B2779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 2782;
    D.Enter(7,D.Frame^);
    Exit;
  B2782:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2783, B2795, B2804, B2815, B2820, B2821, B2833, B2838, B2839, B2846, B2847, B2855, B2858, B2859, B2867, B2870, B2871, B2879, B2888, B2897, B2898, B2907, B2912, B2913, B2919, B2924, B2925, B2931, B2938, B2940, B2941, B2945, B2950;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2783: goto B2783;
      2795: goto B2795;
      2804: goto B2804;
      2815: goto B2815;
      2820: goto B2820;
      2821: goto B2821;
      2833: goto B2833;
      2838: goto B2838;
      2839: goto B2839;
      2846: goto B2846;
      2847: goto B2847;
      2855: goto B2855;
      2858: goto B2858;
      2859: goto B2859;
      2867: goto B2867;
      2870: goto B2870;
      2871: goto B2871;
      2879: goto B2879;
      2888: goto B2888;
      2897: goto B2897;
      2898: goto B2898;
      2907: goto B2907;
      2912: goto B2912;
      2913: goto B2913;
      2919: goto B2919;
      2924: goto B2924;
      2925: goto B2925;
      2931: goto B2931;
      2938: goto B2938;
      2940: goto B2940;
      2941: goto B2941;
      2945: goto B2945;
      2950: goto B2950;
    else D.Trap('invalid continuation') end;
  B2783:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 18);
    if v6=0 then begin D.Step(2847); goto B2847 end else begin D.Step(2795); goto B2795 end;
  B2795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),16);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2821); goto B2821 end else begin D.Step(2804); goto B2804 end;
  B2804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(2228223) shr (v3 and 31)));
    if v4=0 then begin D.Step(2950); goto B2950 end else begin D.Step(2815); goto B2815 end;
  B2815:
    D.ResultWord(19);
    PC := 2820;
    D.Invoke(D.Target(4),5);
    Exit;
  B2820:
    D.ReturnFrame();
    Exit;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2839); goto B2839 end else begin D.Step(2833); goto B2833 end;
  B2833:
    D.ResultWord(19);
    PC := 2838;
    D.Invoke(D.Target(4),5);
    Exit;
  B2838:
    D.ReturnFrame();
    Exit;
  B2839:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2846;
    D.Enter(9,D.Frame^);
    Exit;
  B2846:
    D.ReturnFrame();
    Exit;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.ExternalWord(D.Target(5),16);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2859); goto B2859 end else begin D.Step(2855); goto B2855 end;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2858;
    D.Enter(6,D.Frame^);
    Exit;
  B2858:
    D.ReturnFrame();
    Exit;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),16);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2871); goto B2871 end else begin D.Step(2867); goto B2867 end;
  B2867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2870;
    D.Enter(6,D.Frame^);
    Exit;
  B2870:
    D.ReturnFrame();
    Exit;
  B2871:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(2898); goto B2898 end else begin D.Step(2879); goto B2879 end;
  B2879:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),16);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2898); goto B2898 end else begin D.Step(2888); goto B2888 end;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(30);
    PC := 2897;
    D.Enter(17,D.Frame^);
    Exit;
  B2897:
    D.ReturnFrame();
    Exit;
  B2898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(49152) shr (v3 and 31)));
    if v4=0 then begin D.Step(2913); goto B2913 end else begin D.Step(2907); goto B2907 end;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2912;
    D.Enter(13,D.Frame^);
    Exit;
  B2912:
    D.ReturnFrame();
    Exit;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(2925); goto B2925 end else begin D.Step(2919); goto B2919 end;
  B2919:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2924;
    D.Enter(9,D.Frame^);
    Exit;
  B2924:
    D.ReturnFrame();
    Exit;
  B2925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2941); goto B2941 end else begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2938;
    D.Enter(33,v5);
    Exit;
  B2938:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2941); goto B2941 end else begin D.Step(2940); goto B2940 end;
  B2940:
    D.ReturnFrame();
    Exit;
  B2941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2945;
    D.Enter(10,D.Frame^);
    Exit;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2950;
    D.Enter(9,D.Frame^);
    Exit;
  B2950:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2951, B2965, B2968, B2980, B2985, B2987, B2992, B3003, B3008;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2951: goto B2951;
      2965: goto B2965;
      2968: goto B2968;
      2980: goto B2980;
      2985: goto B2985;
      2987: goto B2987;
      2992: goto B2992;
      3003: goto B3003;
      3008: goto B3008;
    else D.Trap('invalid continuation') end;
  B2951:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 18);
    if v6=0 then begin D.Step(2968); goto B2968 end else begin D.Step(2965); goto B2965 end;
  B2965:
    D.Trap('TRAP 72');
    Exit;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(49152) shr (v4 and 31)));
    if v5=0 then begin D.Step(2987); goto B2987 end else begin D.Step(2980); goto B2980 end;
  B2980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2985;
    D.Enter(13,D.Frame^);
    Exit;
  B2985:
    begin D.Step(2992); goto B2992 end;
  B2987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2992;
    D.Enter(9,D.Frame^);
    Exit;
  B2992:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord((Cardinal(0)<32) and Odd(Cardinal(v5) shr (0 and 31)));
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(3008); goto B3008 end else begin D.Step(3003); goto B3003 end;
  B3003:
    D.ResultWord(28);
    PC := 3008;
    D.Invoke(D.Target(4),5);
    Exit;
  B3008:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3009, B3033, B3047, B3056, B3062, B3065, B3068, B3074, B3079, B3081, B3083, B3089, B3093, B3098, B3107, B3108, B3116, B3124, B3128, B3130, B3136, B3142, B3145, B3148, B3152, B3158, B3163, B3165, B3172, B3182, B3200, B3203, B3205, B3208, B3213, B3223, B3233;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3009: goto B3009;
      3033: goto B3033;
      3047: goto B3047;
      3056: goto B3056;
      3062: goto B3062;
      3065: goto B3065;
      3068: goto B3068;
      3074: goto B3074;
      3079: goto B3079;
      3081: goto B3081;
      3083: goto B3083;
      3089: goto B3089;
      3093: goto B3093;
      3098: goto B3098;
      3107: goto B3107;
      3108: goto B3108;
      3116: goto B3116;
      3124: goto B3124;
      3128: goto B3128;
      3130: goto B3130;
      3136: goto B3136;
      3142: goto B3142;
      3145: goto B3145;
      3148: goto B3148;
      3152: goto B3152;
      3158: goto B3158;
      3163: goto B3163;
      3165: goto B3165;
      3172: goto B3172;
      3182: goto B3182;
      3200: goto B3200;
      3203: goto B3203;
      3205: goto B3205;
      3208: goto B3208;
      3213: goto B3213;
      3223: goto B3223;
      3233: goto B3233;
    else D.Trap('invalid continuation') end;
  B3009:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v8);
    D.ResultWord(72);
    PC := 3033;
    D.Invoke(D.Target(8),2);
    Exit;
  B3033:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(3213); goto B3213 end else begin D.Step(3047); goto B3047 end;
  B3047:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3205); goto B3205 end else begin D.Step(3056); goto B3056 end;
  B3056:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(3081); goto B3081 end else begin D.Step(3062); goto B3062 end;
  B3062:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3065;
    D.Enter(19,D.Frame^);
    Exit;
  B3065:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3068;
    D.Enter(24,D.Frame^);
    Exit;
  B3068:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(3083); goto B3083 end else begin D.Step(3074); goto B3074 end;
  B3074:
    D.ResultWord(56);
    PC := 3079;
    D.Invoke(D.Target(4),5);
    Exit;
  B3079:
    begin D.Step(3083); goto B3083 end;
  B3081:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3083;
    D.Enter(15,D.Frame^);
    Exit;
  B3083:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(3108); goto B3108 end else begin D.Step(3089); goto B3089 end;
  B3089:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3108); goto B3108 end else begin D.Step(3093); goto B3093 end;
  B3093:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3098;
    D.Enter(35,v3);
    Exit;
  B3098:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    D.ResultWord(25);
    PC := 3107;
    D.Enter(4,D.Frame^);
    Exit;
  B3107:
    D.ReturnFrame();
    Exit;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(5),16);
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3152); goto B3152 end else begin D.Step(3116); goto B3116 end;
  B3116:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(49152) shr (v2 and 31)));
    if v3=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3124); goto B3124 end;
  B3124:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3128;
    D.Enter(13,D.Frame^);
    Exit;
  B3128:
    begin D.Step(3152); goto B3152 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3145); goto B3145 end else begin D.Step(3136); goto B3136 end;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3142;
    D.Enter(33,v4);
    Exit;
  B3142:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3152); goto B3152 end else begin D.Step(3145); goto B3145 end;
  B3145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3148;
    D.Enter(10,D.Frame^);
    Exit;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3152;
    D.Enter(9,D.Frame^);
    Exit;
  B3152:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(3165); goto B3165 end else begin D.Step(3158); goto B3158 end;
  B3158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 3163;
    D.Enter(17,D.Frame^);
    Exit;
  B3163:
    begin D.Step(3182); goto B3182 end;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(5),16);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3182); goto B3182 end else begin D.Step(3172); goto B3172 end;
  B3172:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(65);
    PC := 3182;
    D.Enter(17,D.Frame^);
    Exit;
  B3182:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.ExternalWord(D.Target(4),2);
    v8 := Ord(v7 = 28);
    if v8=0 then begin D.Step(3205); goto B3205 end else begin D.Step(3200); goto B3200 end;
  B3200:
    PC := 3203;
    D.Invoke(D.Target(4),3);
    Exit;
  B3203:
    begin D.Step(3047); goto B3047 end;
  B3205:
    D.ResultWord(25);
    PC := 3208;
    D.Enter(4,D.Frame^);
    Exit;
  B3208:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3213;
    D.Invoke(D.Target(8),18);
    Exit;
  B3213:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (5));
    D.ResultWord(v4);
    D.ResultWord(67);
    PC := 3223;
    D.Invoke(D.Target(8),1);
    Exit;
  B3223:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3233;
    D.Enter(30,D.Frame^);
    Exit;
  B3233:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v9)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    D.Words[D.Check(Int64(v15)+3)] := v17;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3254, B3260, B3261, B3268, B3274, B3275, B3280;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3254: goto B3254;
      3260: goto B3260;
      3261: goto B3261;
      3268: goto B3268;
      3274: goto B3274;
      3275: goto B3275;
      3280: goto B3280;
    else D.Trap('invalid continuation') end;
  B3254:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3261); goto B3261 end else begin D.Step(3260); goto B3260 end;
  B3260:
    D.ReturnFrame();
    Exit;
  B3261:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord((Cardinal(1)<32) and Odd(Cardinal(v3) shr (1 and 31)));
    if v4=0 then begin D.Step(3275); goto B3275 end else begin D.Step(3268); goto B3268 end;
  B3268:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3274;
    D.Enter(36,v3);
    Exit;
  B3274:
    D.ReturnFrame();
    Exit;
  B3275:
    D.ResultWord(27);
    PC := 3280;
    D.Invoke(D.Target(4),5);
    Exit;
  B3280:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3281, B3296, B3298, B3299, B3302, B3310, B3312, B3315, B3316, B3318, B3321, B3326, B3331, B3333, B3337, B3339, B3341, B3347, B3351, B3352, B3358, B3361, B3364, B3370, B3375, B3379, B3381, B3383, B3389, B3392, B3394, B3405, B3411, B3414, B3416, B3420, B3423, B3429, B3442, B3450, B3453, B3455, B3458, B3460, B3463;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3281: goto B3281;
      3296: goto B3296;
      3298: goto B3298;
      3299: goto B3299;
      3302: goto B3302;
      3310: goto B3310;
      3312: goto B3312;
      3315: goto B3315;
      3316: goto B3316;
      3318: goto B3318;
      3321: goto B3321;
      3326: goto B3326;
      3331: goto B3331;
      3333: goto B3333;
      3337: goto B3337;
      3339: goto B3339;
      3341: goto B3341;
      3347: goto B3347;
      3351: goto B3351;
      3352: goto B3352;
      3358: goto B3358;
      3361: goto B3361;
      3364: goto B3364;
      3370: goto B3370;
      3375: goto B3375;
      3379: goto B3379;
      3381: goto B3381;
      3383: goto B3383;
      3389: goto B3389;
      3392: goto B3392;
      3394: goto B3394;
      3405: goto B3405;
      3411: goto B3411;
      3414: goto B3414;
      3416: goto B3416;
      3420: goto B3420;
      3423: goto B3423;
      3429: goto B3429;
      3442: goto B3442;
      3450: goto B3450;
      3453: goto B3453;
      3455: goto B3455;
      3458: goto B3458;
      3460: goto B3460;
      3463: goto B3463;
    else D.Trap('invalid continuation') end;
  B3281:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(4),2);
    v5 := Ord(v4 <> 24);
    if v5=0 then begin D.Step(3299); goto B3299 end else begin D.Step(3296); goto B3296 end;
  B3296:
    PC := 3298;
    D.Enter(37,D.Frame^);
    Exit;
  B3298:
    D.ReturnFrame();
    Exit;
  B3299:
    PC := 3302;
    D.Invoke(D.Target(4),3);
    Exit;
  B3302:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    if v2=0 then begin D.Step(3316); goto B3316 end else begin D.Step(3310); goto B3310 end;
  B3310:
    PC := 3312;
    D.Enter(37,D.Frame^);
    Exit;
  B3312:
    PC := 3315;
    D.Invoke(D.Target(4),3);
    Exit;
  B3315:
    D.ReturnFrame();
    Exit;
  B3316:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(3318); goto B3318 end;
  B3318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3333); goto B3333 end else begin D.Step(3321); goto B3321 end;
  B3321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3333); goto B3333 end else begin D.Step(3326); goto B3326 end;
  B3326:
    D.ResultWord(27);
    PC := 3331;
    D.Invoke(D.Target(4),5);
    Exit;
  B3331:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3333); goto B3333 end;
  B3333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3341); goto B3341 end else begin D.Step(3337); goto B3337 end;
  B3337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3339;
    D.Enter(15,D.Frame^);
    Exit;
  B3339:
    begin D.Step(3420); goto B3420 end;
  B3341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(3352); goto B3352 end else begin D.Step(3347); goto B3347 end;
  B3347:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3351;
    D.Enter(36,D.Frame^);
    Exit;
  B3351:
    D.ReturnFrame();
    Exit;
  B3352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(3381); goto B3381 end else begin D.Step(3358); goto B3358 end;
  B3358:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3361;
    D.Enter(19,D.Frame^);
    Exit;
  B3361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3364;
    D.Enter(24,D.Frame^);
    Exit;
  B3364:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(3375); goto B3375 end else begin D.Step(3370); goto B3370 end;
  B3370:
    D.ResultWord(56);
    PC := 3375;
    D.Invoke(D.Target(4),5);
    Exit;
  B3375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3379;
    D.Enter(34,D.Frame^);
    Exit;
  B3379:
    begin D.Step(3420); goto B3420 end;
  B3381:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3383;
    D.Enter(15,D.Frame^);
    Exit;
  B3383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3416); goto B3416 end else begin D.Step(3389); goto B3389 end;
  B3389:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3392;
    D.Enter(7,D.Frame^);
    Exit;
  B3392:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3416); goto B3416 end else begin D.Step(3394); goto B3394 end;
  B3394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(393216) shr (v3 and 31)));
    if v4=0 then begin D.Step(3416); goto B3416 end else begin D.Step(3405); goto B3405 end;
  B3405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 3411;
    D.Enter(9,D.Frame^);
    Exit;
  B3411:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3414;
    D.Enter(31,D.Frame^);
    Exit;
  B3414:
    begin D.Step(3420); goto B3420 end;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3420;
    D.Enter(34,D.Frame^);
    Exit;
  B3420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3442); goto B3442 end else begin D.Step(3423); goto B3423 end;
  B3423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(72);
    PC := 3429;
    D.Invoke(D.Target(8),2);
    Exit;
  B3429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v6)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(3442); goto B3442 end;
  B3442:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(3455); goto B3455 end else begin D.Step(3450); goto B3450 end;
  B3450:
    PC := 3453;
    D.Invoke(D.Target(4),3);
    Exit;
  B3453:
    begin D.Step(3318); goto B3318 end;
  B3455:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3460); goto B3460 end else begin D.Step(3458); goto B3458 end;
  B3458:
    PC := 3460;
    D.Enter(37,D.Frame^);
    Exit;
  B3460:
    D.ResultWord(25);
    PC := 3463;
    D.Enter(4,D.Frame^);
    Exit;
  B3463:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3464, B3477, B3478, B3481, B3490, B3492, B3500, B3503, B3505, B3508;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3464: goto B3464;
      3477: goto B3477;
      3478: goto B3478;
      3481: goto B3481;
      3490: goto B3490;
      3492: goto B3492;
      3500: goto B3500;
      3503: goto B3503;
      3505: goto B3505;
      3508: goto B3508;
    else D.Trap('invalid continuation') end;
  B3464:
    D.Reserve(1);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 <> 24);
    if v3=0 then begin D.Step(3478); goto B3478 end else begin D.Step(3477); goto B3477 end;
  B3477:
    D.ReturnFrame();
    Exit;
  B3478:
    PC := 3481;
    D.Invoke(D.Target(4),3);
    Exit;
  B3481:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3505); goto B3505 end else begin D.Step(3490); goto B3490 end;
  B3490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3492;
    D.Enter(15,D.Frame^);
    Exit;
  B3492:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(3505); goto B3505 end else begin D.Step(3500); goto B3500 end;
  B3500:
    PC := 3503;
    D.Invoke(D.Target(4),3);
    Exit;
  B3503:
    begin D.Step(3481); goto B3481 end;
  B3505:
    PC := 3508;
    D.Invoke(D.Target(4),3);
    Exit;
  B3508:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3509, B3519, B3525, B3529, B3530, B3535, B3537, B3538, B3546, B3551, B3558, B3565, B3570, B3572, B3577, B3582, B3584, B3585, B3591, B3605, B3612;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3509: goto B3509;
      3519: goto B3519;
      3525: goto B3525;
      3529: goto B3529;
      3530: goto B3530;
      3535: goto B3535;
      3537: goto B3537;
      3538: goto B3538;
      3546: goto B3546;
      3551: goto B3551;
      3558: goto B3558;
      3565: goto B3565;
      3570: goto B3570;
      3572: goto B3572;
      3577: goto B3577;
      3582: goto B3582;
      3584: goto B3584;
      3585: goto B3585;
      3591: goto B3591;
      3605: goto B3605;
      3612: goto B3612;
    else D.Trap('invalid continuation') end;
  B3509:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 6);
    if v5=0 then begin D.Step(3538); goto B3538 end else begin D.Step(3519); goto B3519 end;
  B3519:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3525); goto B3525 end;
  B3525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3529;
    D.Enter(25,D.Frame^);
    Exit;
  B3529:
    D.ReturnFrame();
    Exit;
  B3530:
    D.ResultWord(39);
    PC := 3535;
    D.Invoke(D.Target(4),5);
    Exit;
  B3535:
    PC := 3537;
    D.Enter(38,D.Frame^);
    Exit;
  B3537:
    D.ReturnFrame();
    Exit;
  B3538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(40) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3551); goto B3551 end else begin D.Step(3546); goto B3546 end;
  B3546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(53);
    PC := 3551;
    D.Enter(16,D.Frame^);
    Exit;
  B3551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 14);
    if v4=0 then begin D.Step(3585); goto B3585 end else begin D.Step(3558); goto B3558 end;
  B3558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(3572); goto B3572 end else begin D.Step(3565); goto B3565 end;
  B3565:
    D.ResultWord(39);
    PC := 3570;
    D.Invoke(D.Target(4),5);
    Exit;
  B3570:
    begin D.Step(3582); goto B3582 end;
  B3572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=0 then begin D.Step(3582); goto B3582 end else begin D.Step(3577); goto B3577 end;
  B3577:
    D.ResultWord(53);
    PC := 3582;
    D.Invoke(D.Target(4),5);
    Exit;
  B3582:
    PC := 3584;
    D.Enter(38,D.Frame^);
    Exit;
  B3584:
    D.ReturnFrame();
    Exit;
  B3585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(73);
    PC := 3591;
    D.Invoke(D.Target(8),2);
    Exit;
  B3591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (5));
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 3605;
    D.Enter(32,D.Frame^);
    Exit;
  B3605:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 3612;
    D.Invoke(D.Target(8),18);
    Exit;
  B3612:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3613, B3626, B3631, B3638, B3645, B3650, B3652, B3657, B3662, B3664, B3673, B3680, B3688, B3694;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3613: goto B3613;
      3626: goto B3626;
      3631: goto B3631;
      3638: goto B3638;
      3645: goto B3645;
      3650: goto B3650;
      3652: goto B3652;
      3657: goto B3657;
      3662: goto B3662;
      3664: goto B3664;
      3673: goto B3673;
      3680: goto B3680;
      3688: goto B3688;
      3694: goto B3694;
    else D.Trap('invalid continuation') end;
  B3613:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(40) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3631); goto B3631 end else begin D.Step(3626); goto B3626 end;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(53);
    PC := 3631;
    D.Enter(16,D.Frame^);
    Exit;
  B3631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 15);
    if v4=0 then begin D.Step(3673); goto B3673 end else begin D.Step(3638); goto B3638 end;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 14);
    if v4=0 then begin D.Step(3652); goto B3652 end else begin D.Step(3645); goto B3645 end;
  B3645:
    D.ResultWord(40);
    PC := 3650;
    D.Invoke(D.Target(4),5);
    Exit;
  B3650:
    begin D.Step(3662); goto B3662 end;
  B3652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=0 then begin D.Step(3662); goto B3662 end else begin D.Step(3657); goto B3657 end;
  B3657:
    D.ResultWord(53);
    PC := 3662;
    D.Invoke(D.Target(4),5);
    Exit;
  B3662:
    PC := 3664;
    D.Enter(38,D.Frame^);
    Exit;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B3673:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(73);
    PC := 3680;
    D.Invoke(D.Target(8),1);
    Exit;
  B3680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (5));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3688;
    D.Enter(32,D.Frame^);
    Exit;
  B3688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 3694;
    D.Invoke(D.Target(8),18);
    Exit;
  B3694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 10;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Words[D.Check(Int64(v10)+3)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3715, B3722, B3731, B3736, B3738, B3749, B3754, B3757, B3766;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3715: goto B3715;
      3722: goto B3722;
      3731: goto B3731;
      3736: goto B3736;
      3738: goto B3738;
      3749: goto B3749;
      3754: goto B3754;
      3757: goto B3757;
      3766: goto B3766;
    else D.Trap('invalid continuation') end;
  B3715:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3722;
    D.Enter(19,D.Frame^);
    Exit;
  B3722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(298) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3738); goto B3738 end else begin D.Step(3731); goto B3731 end;
  B3731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 3736;
    D.Enter(16,D.Frame^);
    Exit;
  B3736:
    begin D.Step(3757); goto B3757 end;
  B3738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1310720) shr (v3 and 31)));
    if v4=0 then begin D.Step(3754); goto B3754 end else begin D.Step(3749); goto B3749 end;
  B3749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(3757); goto B3757 end;
  B3754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3766;
    D.Enter(17,D.Frame^);
    Exit;
  B3766:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3767, B3774, B3781, B3786, B3788, B3800, B3805, B3807, B3815, B3825, B3833, B3837;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3767: goto B3767;
      3774: goto B3774;
      3781: goto B3781;
      3786: goto B3786;
      3788: goto B3788;
      3800: goto B3800;
      3805: goto B3805;
      3807: goto B3807;
      3815: goto B3815;
      3825: goto B3825;
      3833: goto B3833;
      3837: goto B3837;
    else D.Trap('invalid continuation') end;
  B3767:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3774;
    D.Enter(19,D.Frame^);
    Exit;
  B3774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(10) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3788); goto B3788 end else begin D.Step(3781); goto B3781 end;
  B3781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 3786;
    D.Enter(16,D.Frame^);
    Exit;
  B3786:
    begin D.Step(3833); goto B3833 end;
  B3788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3807); goto B3807 end else begin D.Step(3800); goto B3800 end;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 3805;
    D.Enter(16,D.Frame^);
    Exit;
  B3805:
    begin D.Step(3833); goto B3833 end;
  B3807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(3825); goto B3825 end else begin D.Step(3815); goto B3815 end;
  B3815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    begin D.Step(3833); goto B3833 end;
  B3825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(3833); goto B3833 end;
  B3833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3837;
    D.Enter(17,D.Frame^);
    Exit;
  B3837:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3838, B3845, B3852, B3857, B3859, B3871, B3876, B3878, B3886, B3896, B3904, B3908;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3838: goto B3838;
      3845: goto B3845;
      3852: goto B3852;
      3857: goto B3857;
      3859: goto B3859;
      3871: goto B3871;
      3876: goto B3876;
      3878: goto B3878;
      3886: goto B3886;
      3896: goto B3896;
      3904: goto B3904;
      3908: goto B3908;
    else D.Trap('invalid continuation') end;
  B3838:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3845;
    D.Enter(19,D.Frame^);
    Exit;
  B3845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(10) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3859); goto B3859 end else begin D.Step(3852); goto B3852 end;
  B3852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 3857;
    D.Enter(16,D.Frame^);
    Exit;
  B3857:
    begin D.Step(3904); goto B3904 end;
  B3859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3878); goto B3878 end else begin D.Step(3871); goto B3871 end;
  B3871:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 3876;
    D.Enter(16,D.Frame^);
    Exit;
  B3876:
    begin D.Step(3904); goto B3904 end;
  B3878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(3896); goto B3896 end else begin D.Step(3886); goto B3886 end;
  B3886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(3904); goto B3904 end;
  B3896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(3904); goto B3904 end;
  B3904:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3908;
    D.Enter(17,D.Frame^);
    Exit;
  B3908:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3909, B3922, B3930, B3933, B3937, B3943, B3948, B3969, B3976, B3984, B3991, B3997, B4002, B4007, B4009, B4014, B4020, B4023, B4026, B4039, B4041, B4044, B4047, B4050, B4054, B4060, B4065, B4067, B4074, B4079, B4081, B4087, B4094, B4099, B4101, B4106, B4108, B4113, B4115, B4120, B4122, B4127, B4129, B4134, B4136, B4141, B4143, B4145, B4152, B4158, B4163, B4165, B4167, B4173, B4183, B4185, B4187, B4193, B4203, B4205, B4207, B4213, B4223, B4225, B4227, B4233, B4243, B4245, B4247, B4253, B4263, B4265, B4267, B4273, B4283, B4285, B4289, B4292;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3909: goto B3909;
      3922: goto B3922;
      3930: goto B3930;
      3933: goto B3933;
      3937: goto B3937;
      3943: goto B3943;
      3948: goto B3948;
      3969: goto B3969;
      3976: goto B3976;
      3984: goto B3984;
      3991: goto B3991;
      3997: goto B3997;
      4002: goto B4002;
      4007: goto B4007;
      4009: goto B4009;
      4014: goto B4014;
      4020: goto B4020;
      4023: goto B4023;
      4026: goto B4026;
      4039: goto B4039;
      4041: goto B4041;
      4044: goto B4044;
      4047: goto B4047;
      4050: goto B4050;
      4054: goto B4054;
      4060: goto B4060;
      4065: goto B4065;
      4067: goto B4067;
      4074: goto B4074;
      4079: goto B4079;
      4081: goto B4081;
      4087: goto B4087;
      4094: goto B4094;
      4099: goto B4099;
      4101: goto B4101;
      4106: goto B4106;
      4108: goto B4108;
      4113: goto B4113;
      4115: goto B4115;
      4120: goto B4120;
      4122: goto B4122;
      4127: goto B4127;
      4129: goto B4129;
      4134: goto B4134;
      4136: goto B4136;
      4141: goto B4141;
      4143: goto B4143;
      4145: goto B4145;
      4152: goto B4152;
      4158: goto B4158;
      4163: goto B4163;
      4165: goto B4165;
      4167: goto B4167;
      4173: goto B4173;
      4183: goto B4183;
      4185: goto B4185;
      4187: goto B4187;
      4193: goto B4193;
      4203: goto B4203;
      4205: goto B4205;
      4207: goto B4207;
      4213: goto B4213;
      4223: goto B4223;
      4225: goto B4225;
      4227: goto B4227;
      4233: goto B4233;
      4243: goto B4243;
      4245: goto B4245;
      4247: goto B4247;
      4253: goto B4253;
      4263: goto B4263;
      4265: goto B4265;
      4267: goto B4267;
      4273: goto B4273;
      4283: goto B4283;
      4285: goto B4285;
      4289: goto B4289;
      4292: goto B4292;
    else D.Trap('invalid continuation') end;
  B3909:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+44;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.ResultWord(24);
    PC := 3922;
    D.Enter(4,D.Frame^);
    Exit;
  B3922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=16));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4285); goto B4285 end else begin D.Step(3930); goto B3930 end;
  B3930:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3933:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 3937;
    D.Enter(18,D.Frame^);
    Exit;
  B3937:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(3948); goto B3948 end else begin D.Step(3943); goto B3943 end;
  B3943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 3948;
    D.Enter(16,D.Frame^);
    Exit;
  B3948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if (v3<0) or (v3>10) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.Words[D.Check(Int64(v7)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := Ord(v12 = 5);
    if v13=0 then begin D.Step(3976); goto B3976 end else begin D.Step(3969); goto B3969 end;
  B3969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(3997); goto B3997 end;
  B3976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(3991); goto B3991 end else begin D.Step(3984); goto B3984 end;
  B3984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(3997); goto B3997 end;
  B3991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 3997;
    D.Invoke(D.Target(5),19);
    Exit;
  B3997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(4009); goto B4009 end else begin D.Step(4002); goto B4002 end;
  B4002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(37);
    PC := 4007;
    D.Enter(17,D.Frame^);
    Exit;
  B4007:
    begin D.Step(4014); goto B4014 end;
  B4009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(36);
    PC := 4014;
    D.Enter(17,D.Frame^);
    Exit;
  B4014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(4289); goto B4289 end;
  B4020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4023;
    D.Enter(19,D.Frame^);
    Exit;
  B4023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4026;
    D.Enter(24,D.Frame^);
    Exit;
  B4026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),15);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 10;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(38);
    PC := 4039;
    D.Enter(17,D.Frame^);
    Exit;
  B4039:
    begin D.Step(4289); goto B4289 end;
  B4041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4044;
    D.Enter(19,D.Frame^);
    Exit;
  B4044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4047;
    D.Enter(24,D.Frame^);
    Exit;
  B4047:
    D.ResultWord(28);
    PC := 4050;
    D.Enter(4,D.Frame^);
    Exit;
  B4050:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4054;
    D.Enter(18,D.Frame^);
    Exit;
  B4054:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(4067); goto B4067 end else begin D.Step(4060); goto B4060 end;
  B4060:
    D.ResultWord(20);
    PC := 4065;
    D.Invoke(D.Target(4),5);
    Exit;
  B4065:
    begin D.Step(4094); goto B4094 end;
  B4067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 12);
    if v4=0 then begin D.Step(4081); goto B4081 end else begin D.Step(4074); goto B4074 end;
  B4074:
    D.ResultWord(50);
    PC := 4079;
    D.Invoke(D.Target(4),5);
    Exit;
  B4079:
    begin D.Step(4094); goto B4094 end;
  B4081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 4087;
    D.Enter(9,D.Frame^);
    Exit;
  B4087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 10;
    begin D.Step(4094); goto B4094 end;
  B4094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 4099;
    D.Enter(17,D.Frame^);
    Exit;
  B4099:
    begin D.Step(4289); goto B4289 end;
  B4101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 4106;
    D.Enter(42,D.Frame^);
    Exit;
  B4106:
    begin D.Step(4289); goto B4289 end;
  B4108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(40);
    PC := 4113;
    D.Enter(42,D.Frame^);
    Exit;
  B4113:
    begin D.Step(4289); goto B4289 end;
  B4115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 4120;
    D.Enter(42,D.Frame^);
    Exit;
  B4120:
    begin D.Step(4289); goto B4289 end;
  B4122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 4127;
    D.Enter(43,D.Frame^);
    Exit;
  B4127:
    begin D.Step(4289); goto B4289 end;
  B4129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 4134;
    D.Enter(43,D.Frame^);
    Exit;
  B4134:
    begin D.Step(4289); goto B4289 end;
  B4136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 4141;
    D.Enter(44,D.Frame^);
    Exit;
  B4141:
    begin D.Step(4289); goto B4289 end;
  B4143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4145;
    D.Enter(15,D.Frame^);
    Exit;
  B4145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 6);
    if v4=0 then begin D.Step(4158); goto B4158 end else begin D.Step(4152); goto B4152 end;
  B4152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4158;
    D.Invoke(D.Target(5),19);
    Exit;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(41);
    PC := 4163;
    D.Enter(17,D.Frame^);
    Exit;
  B4163:
    begin D.Step(4289); goto B4289 end;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4167;
    D.Enter(15,D.Frame^);
    Exit;
  B4167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4173;
    D.Invoke(D.Target(5),19);
    Exit;
  B4173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),10);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(42);
    PC := 4183;
    D.Enter(17,D.Frame^);
    Exit;
  B4183:
    begin D.Step(4289); goto B4289 end;
  B4185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4187;
    D.Enter(15,D.Frame^);
    Exit;
  B4187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4193;
    D.Invoke(D.Target(5),19);
    Exit;
  B4193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(30);
    PC := 4203;
    D.Enter(17,D.Frame^);
    Exit;
  B4203:
    begin D.Step(4289); goto B4289 end;
  B4205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4207;
    D.Enter(15,D.Frame^);
    Exit;
  B4207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4213;
    D.Invoke(D.Target(5),19);
    Exit;
  B4213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4223;
    D.Enter(17,D.Frame^);
    Exit;
  B4223:
    begin D.Step(4289); goto B4289 end;
  B4225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4227;
    D.Enter(15,D.Frame^);
    Exit;
  B4227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4233;
    D.Enter(9,D.Frame^);
    Exit;
  B4233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(43);
    PC := 4243;
    D.Enter(17,D.Frame^);
    Exit;
  B4243:
    begin D.Step(4289); goto B4289 end;
  B4245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4247;
    D.Enter(15,D.Frame^);
    Exit;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4253;
    D.Invoke(D.Target(5),19);
    Exit;
  B4253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),12);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 4263;
    D.Enter(17,D.Frame^);
    Exit;
  B4263:
    begin D.Step(4289); goto B4289 end;
  B4265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4267;
    D.Enter(15,D.Frame^);
    Exit;
  B4267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4273;
    D.Enter(9,D.Frame^);
    Exit;
  B4273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 4283;
    D.Enter(17,D.Frame^);
    Exit;
  B4283:
    begin D.Step(4289); goto B4289 end;
  B4285:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B4289:
    D.ResultWord(25);
    PC := 4292;
    D.Enter(4,D.Frame^);
    Exit;
  B4292:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4293, B4316, B4324, B4326, B4330, B4335, B4341, B4344, B4352, B4355, B4357, B4361, B4366, B4372, B4375, B4381, B4396, B4403, B4411, B4414, B4416, B4424, B4427, B4429, B4434, B4436, B4439, B4447, B4462;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4293: goto B4293;
      4316: goto B4316;
      4324: goto B4324;
      4326: goto B4326;
      4330: goto B4330;
      4335: goto B4335;
      4341: goto B4341;
      4344: goto B4344;
      4352: goto B4352;
      4355: goto B4355;
      4357: goto B4357;
      4361: goto B4361;
      4366: goto B4366;
      4372: goto B4372;
      4375: goto B4375;
      4381: goto B4381;
      4396: goto B4396;
      4403: goto B4403;
      4411: goto B4411;
      4414: goto B4414;
      4416: goto B4416;
      4424: goto B4424;
      4427: goto B4427;
      4429: goto B4429;
      4434: goto B4434;
      4436: goto B4436;
      4439: goto B4439;
      4447: goto B4447;
      4462: goto B4462;
    else D.Trap('invalid continuation') end;
  B4293:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 1;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 4316;
    D.Invoke(D.Target(4),3);
    Exit;
  B4316:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 27);
    if v2=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4324); goto B4324 end;
  B4324:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4326;
    D.Enter(15,D.Frame^);
    Exit;
  B4326:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4330;
    D.Enter(10,D.Frame^);
    Exit;
  B4330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4335;
    D.Enter(9,D.Frame^);
    Exit;
  B4335:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4344); goto B4344 end else begin D.Step(4341); goto B4341 end;
  B4341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(4344); goto B4344 end;
  B4344:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(4396); goto B4396 end else begin D.Step(4352); goto B4352 end;
  B4352:
    PC := 4355;
    D.Invoke(D.Target(4),3);
    Exit;
  B4355:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4357;
    D.Enter(15,D.Frame^);
    Exit;
  B4357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4361;
    D.Enter(10,D.Frame^);
    Exit;
  B4361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4366;
    D.Enter(9,D.Frame^);
    Exit;
  B4366:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4375); goto B4375 end else begin D.Step(4372); goto B4372 end;
  B4372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(4375); goto B4375 end;
  B4375:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 4381;
    D.Invoke(D.Target(8),2);
    Exit;
  B4381:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+5)] := v10;
    begin D.Step(4403); goto B4403 end;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(4403); goto B4403 end;
  B4403:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(4416); goto B4416 end else begin D.Step(4411); goto B4411 end;
  B4411:
    PC := 4414;
    D.Invoke(D.Target(4),3);
    Exit;
  B4414:
    begin D.Step(4439); goto B4439 end;
  B4416:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(4429); goto B4429 end else begin D.Step(4424); goto B4424 end;
  B4424:
    PC := 4427;
    D.Invoke(D.Target(4),3);
    Exit;
  B4427:
    begin D.Step(4324); goto B4324 end;
  B4429:
    D.ResultWord(27);
    PC := 4434;
    D.Invoke(D.Target(4),6);
    Exit;
  B4434:
    begin D.Step(4439); goto B4439 end;
  B4436:
    PC := 4439;
    D.Invoke(D.Target(4),3);
    Exit;
  B4439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(67);
    PC := 4447;
    D.Invoke(D.Target(8),1);
    Exit;
  B4447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Check(D.Frame^+8);
    D.ResultWord(v9);
    PC := 4462;
    D.Invoke(D.Target(8),18);
    Exit;
  B4462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4467, B4488, B4490, B4493, B4497, B4503, B4506, B4523, B4526, B4528, B4536, B4539, B4541, B4546, B4554, B4559;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4467: goto B4467;
      4488: goto B4488;
      4490: goto B4490;
      4493: goto B4493;
      4497: goto B4497;
      4503: goto B4503;
      4506: goto B4506;
      4523: goto B4523;
      4526: goto B4526;
      4528: goto B4528;
      4536: goto B4536;
      4539: goto B4539;
      4541: goto B4541;
      4546: goto B4546;
      4554: goto B4554;
      4559: goto B4559;
    else D.Trap('invalid continuation') end;
  B4467:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    PC := 4488;
    D.Invoke(D.Target(4),3);
    Exit;
  B4488:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4490;
    D.Enter(15,D.Frame^);
    Exit;
  B4490:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4493;
    D.Enter(10,D.Frame^);
    Exit;
  B4493:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4497;
    D.Enter(9,D.Frame^);
    Exit;
  B4497:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4506); goto B4506 end else begin D.Step(4503); goto B4503 end;
  B4503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(4506); goto B4506 end;
  B4506:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.ExternalWord(D.Target(4),2);
    v8 := Ord(v7 = 27);
    if v8=0 then begin D.Step(4528); goto B4528 end else begin D.Step(4523); goto B4523 end;
  B4523:
    PC := 4526;
    D.Invoke(D.Target(4),3);
    Exit;
  B4526:
    begin D.Step(4546); goto B4546 end;
  B4528:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(4541); goto B4541 end else begin D.Step(4536); goto B4536 end;
  B4536:
    PC := 4539;
    D.Invoke(D.Target(4),3);
    Exit;
  B4539:
    begin D.Step(4488); goto B4488 end;
  B4541:
    D.ResultWord(27);
    PC := 4546;
    D.Invoke(D.Target(4),6);
    Exit;
  B4546:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(67);
    PC := 4554;
    D.Invoke(D.Target(8),1);
    Exit;
  B4554:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4559;
    D.Invoke(D.Target(8),18);
    Exit;
  B4559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Words[D.Check(Int64(v10)+3)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4576, B4588;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4576: goto B4576;
      4588: goto B4588;
    else D.Trap('invalid continuation') end;
  B4576:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4588;
    D.Enter(46,v7);
    Exit;
  B4588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+3)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4601, B4613, B4618, B4619, B4626, B4635;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4601: goto B4601;
      4613: goto B4613;
      4618: goto B4618;
      4619: goto B4619;
      4626: goto B4626;
      4635: goto B4635;
    else D.Trap('invalid continuation') end;
  B4601:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 <> 26);
    if v4=0 then begin D.Step(4619); goto B4619 end else begin D.Step(4613); goto B4613 end;
  B4613:
    D.ResultWord(26);
    PC := 4618;
    D.Invoke(D.Target(4),6);
    Exit;
  B4618:
    D.ReturnFrame();
    Exit;
  B4619:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4626;
    D.Enter(46,v4);
    Exit;
  B4626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4635;
    D.Enter(30,D.Frame^);
    Exit;
  B4635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+3)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4648, B4657, B4665, B4671, B4674, B4676, B4679, B4688, B4693, B4699, B4705, B4711, B4712, B4717, B4719, B4720, B4723, B4724, B4732, B4738, B4743, B4745, B4756, B4762, B4764, B4772, B4778, B4780, B4784, B4788, B4797, B4802;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4648: goto B4648;
      4657: goto B4657;
      4665: goto B4665;
      4671: goto B4671;
      4674: goto B4674;
      4676: goto B4676;
      4679: goto B4679;
      4688: goto B4688;
      4693: goto B4693;
      4699: goto B4699;
      4705: goto B4705;
      4711: goto B4711;
      4712: goto B4712;
      4717: goto B4717;
      4719: goto B4719;
      4720: goto B4720;
      4723: goto B4723;
      4724: goto B4724;
      4732: goto B4732;
      4738: goto B4738;
      4743: goto B4743;
      4745: goto B4745;
      4756: goto B4756;
      4762: goto B4762;
      4764: goto B4764;
      4772: goto B4772;
      4778: goto B4778;
      4780: goto B4780;
      4784: goto B4784;
      4788: goto B4788;
      4797: goto B4797;
      4802: goto B4802;
    else D.Trap('invalid continuation') end;
  B4648:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4657;
    D.Enter(19,D.Frame^);
    Exit;
  B4657:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(4724); goto B4724 end else begin D.Step(4665); goto B4665 end;
  B4665:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(4693); goto B4693 end else begin D.Step(4671); goto B4671 end;
  B4671:
    PC := 4674;
    D.Invoke(D.Target(4),3);
    Exit;
  B4674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4676;
    D.Enter(15,D.Frame^);
    Exit;
  B4676:
    D.ResultWord(25);
    PC := 4679;
    D.Enter(4,D.Frame^);
    Exit;
  B4679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(30);
    PC := 4688;
    D.Enter(17,D.Frame^);
    Exit;
  B4688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,6);
    D.ReturnFrame();
    Exit;
  B4693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(4720); goto B4720 end else begin D.Step(4699); goto B4699 end;
  B4699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4712); goto B4712 end else begin D.Step(4705); goto B4705 end;
  B4705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4711;
    D.Enter(41,v4);
    Exit;
  B4711:
    D.ReturnFrame();
    Exit;
  B4712:
    D.ResultWord(40);
    PC := 4717;
    D.Invoke(D.Target(4),5);
    Exit;
  B4717:
    PC := 4719;
    D.Enter(38,D.Frame^);
    Exit;
  B4719:
    D.ReturnFrame();
    Exit;
  B4720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4723;
    D.Enter(40,D.Frame^);
    Exit;
  B4723:
    D.ReturnFrame();
    Exit;
  B4724:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 26);
    if v2=0 then begin D.Step(4788); goto B4788 end else begin D.Step(4732); goto B4732 end;
  B4732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(4745); goto B4745 end else begin D.Step(4738); goto B4738 end;
  B4738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 4743;
    D.Enter(16,D.Frame^);
    Exit;
  B4743:
    begin D.Step(4784); goto B4784 end;
  B4745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(65568) shr (v3 and 31)));
    if v4=0 then begin D.Step(4764); goto B4764 end else begin D.Step(4756); goto B4756 end;
  B4756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4762;
    D.Enter(45,v3);
    Exit;
  B4762:
    begin D.Step(4784); goto B4784 end;
  B4764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(4780); goto B4780 end else begin D.Step(4772); goto B4772 end;
  B4772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4778;
    D.Enter(47,v3);
    Exit;
  B4778:
    begin D.Step(4784); goto B4784 end;
  B4780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4784;
    D.Enter(16,D.Frame^);
    Exit;
  B4784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B4788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1066) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4802); goto B4802 end else begin D.Step(4797); goto B4797 end;
  B4797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 4802;
    D.Enter(16,D.Frame^);
    Exit;
  B4802:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4803, B4829;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4803: goto B4803;
      4829: goto B4829;
    else D.Trap('invalid continuation') end;
  B4803:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 1;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (5));
    v10 := D.ExternalWord(D.Target(4),6);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 4829;
    D.Invoke(D.Target(8),19);
    Exit;
  B4829:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B4830, B4848, B4858, B4883, B4894, B4915;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      4830: goto B4830;
      4848: goto B4848;
      4858: goto B4858;
      4883: goto B4883;
      4894: goto B4894;
      4915: goto B4915;
    else D.Trap('invalid continuation') end;
  B4830:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.ExternalWord(D.Target(4),8);
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4848;
    D.Enter(30,D.Frame^);
    Exit;
  B4848:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 4858;
    D.Invoke(D.Target(8),1);
    Exit;
  B4858:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) + (7));
    v10 := LongInt(Int64(v9) + (1));
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 4883;
    D.Invoke(D.Target(3),10);
    Exit;
  B4883:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4915); goto B4915 end else begin D.Step(4894); goto B4894 end;
  B4894:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(4894); goto B4894 end else begin D.Step(4915); goto B4915 end;
  B4915:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B4916, B4945, B4948, B4955, B4958, B4959, B4966, B4969, B4970, B4977, B4980, B4981, B4993, B4996, B4997, B5000, B5002, B5005, B5006, B5010, B5011, B5018, B5019, B5022, B5026, B5032, B5042, B5043, B5046, B5049, B5053, B5057, B5063, B5064, B5065, B5069, B5081;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4916: goto B4916;
      4945: goto B4945;
      4948: goto B4948;
      4955: goto B4955;
      4958: goto B4958;
      4959: goto B4959;
      4966: goto B4966;
      4969: goto B4969;
      4970: goto B4970;
      4977: goto B4977;
      4980: goto B4980;
      4981: goto B4981;
      4993: goto B4993;
      4996: goto B4996;
      4997: goto B4997;
      5000: goto B5000;
      5002: goto B5002;
      5005: goto B5005;
      5006: goto B5006;
      5010: goto B5010;
      5011: goto B5011;
      5018: goto B5018;
      5019: goto B5019;
      5022: goto B5022;
      5026: goto B5026;
      5032: goto B5032;
      5042: goto B5042;
      5043: goto B5043;
      5046: goto B5046;
      5049: goto B5049;
      5053: goto B5053;
      5057: goto B5057;
      5063: goto B5063;
      5064: goto B5064;
      5065: goto B5065;
      5069: goto B5069;
      5081: goto B5081;
    else D.Trap('invalid continuation') end;
  B4916:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+61;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    v7 := D.ExternalWord(D.Target(4),2);
    v8 := Ord((v7>=0) and (v7<=57));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(5064); goto B5064 end else begin D.Step(4945); goto B4945 end;
  B4945:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),8);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4955;
    D.Enter(50,v3);
    Exit;
  B4955:
    PC := 4958;
    D.Invoke(D.Target(4),3);
    Exit;
  B4958:
    D.ReturnFrame();
    Exit;
  B4959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4966;
    D.Enter(50,v3);
    Exit;
  B4966:
    PC := 4969;
    D.Invoke(D.Target(4),3);
    Exit;
  B4969:
    D.ReturnFrame();
    Exit;
  B4970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),12);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4977;
    D.Enter(50,v3);
    Exit;
  B4977:
    PC := 4980;
    D.Invoke(D.Target(4),3);
    Exit;
  B4980:
    D.ReturnFrame();
    Exit;
  B4981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := D.ExternalWord(D.Target(4),8);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 4993;
    D.Enter(51,v4);
    Exit;
  B4993:
    PC := 4996;
    D.Invoke(D.Target(4),3);
    Exit;
  B4996:
    D.ReturnFrame();
    Exit;
  B4997:
    PC := 5000;
    D.Invoke(D.Target(4),3);
    Exit;
  B5000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5002;
    D.Enter(15,D.Frame^);
    Exit;
  B5002:
    D.ResultWord(25);
    PC := 5005;
    D.Enter(4,D.Frame^);
    Exit;
  B5005:
    D.ReturnFrame();
    Exit;
  B5006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5010;
    D.Enter(49,v2);
    Exit;
  B5010:
    D.ReturnFrame();
    Exit;
  B5011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),13);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5018;
    D.Enter(45,v3);
    Exit;
  B5018:
    D.ReturnFrame();
    Exit;
  B5019:
    PC := 5022;
    D.Invoke(D.Target(4),3);
    Exit;
  B5022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5026;
    D.Enter(52,v2);
    Exit;
  B5026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5032;
    D.Enter(9,D.Frame^);
    Exit;
  B5032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),10);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(60);
    PC := 5042;
    D.Enter(17,D.Frame^);
    Exit;
  B5042:
    D.ReturnFrame();
    Exit;
  B5043:
    PC := 5046;
    D.Invoke(D.Target(4),3);
    Exit;
  B5046:
    D.ResultWord(58);
    PC := 5049;
    D.Enter(4,D.Frame^);
    Exit;
  B5049:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5053;
    D.Enter(18,D.Frame^);
    Exit;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5057;
    D.Invoke(D.Target(5),18);
    Exit;
  B5057:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5063;
    D.Enter(48,v4);
    Exit;
  B5063:
    D.ReturnFrame();
    Exit;
  B5064:
    v1 := D.Argument();
    begin D.Step(5065); goto B5065 end;
  B5065:
    D.ResultWord(5);
    PC := 5069;
    D.Invoke(D.Target(4),5);
    Exit;
  B5069:
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 25;
    D.Words[D.Check(Int64(v1)+1)] := 18;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5081;
    D.Enter(5,D.Frame^);
    Exit;
  B5081:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5098, B5112, B5117, B5123, B5126, B5132;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5098: goto B5098;
      5112: goto B5112;
      5117: goto B5117;
      5123: goto B5123;
      5126: goto B5126;
      5132: goto B5132;
    else D.Trap('invalid continuation') end;
  B5098:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 10);
    if v7=0 then begin D.Step(5117); goto B5117 end else begin D.Step(5112); goto B5112 end;
  B5112:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5117); goto B5117 end;
  B5117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(5126); goto B5126 end else begin D.Step(5123); goto B5123 end;
  B5123:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(5126); goto B5126 end;
  B5126:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5132;
    D.Invoke(D.Target(8),1);
    Exit;
  B5132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5152, B5162, B5163, B5169, B5176, B5177, B5183, B5190, B5191, B5197;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5152: goto B5152;
      5162: goto B5162;
      5163: goto B5163;
      5169: goto B5169;
      5176: goto B5176;
      5177: goto B5177;
      5183: goto B5183;
      5190: goto B5190;
      5191: goto B5191;
      5197: goto B5197;
    else D.Trap('invalid continuation') end;
  B5152:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    if v6=0 then begin D.Step(5163); goto B5163 end else begin D.Step(5162); goto B5162 end;
  B5162:
    D.ReturnFrame();
    Exit;
  B5163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(5177); goto B5177 end else begin D.Step(5169); goto B5169 end;
  B5169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v4) shr (v3 and 31)));
    if v5=0 then begin D.Step(5177); goto B5177 end else begin D.Step(5176); goto B5176 end;
  B5176:
    D.ReturnFrame();
    Exit;
  B5177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(5191); goto B5191 end else begin D.Step(5183); goto B5183 end;
  B5183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v4) shr (v3 and 31)));
    if v5=0 then begin D.Step(5191); goto B5191 end else begin D.Step(5190); goto B5190 end;
  B5190:
    D.ReturnFrame();
    Exit;
  B5191:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 5197;
    D.Enter(16,D.Frame^);
    Exit;
  B5197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B5198, B5216, B5219, B5225, B5231, B5236, B5239, B5246, B5255, B5260, B5265, B5270, B5275, B5279, B5283, B5288, B5298, B5303, B5307, B5311, B5316, B5326, B5331, B5335, B5339, B5344, B5351, B5356, B5360, B5364, B5369, B5376, B5381, B5385, B5389, B5394, B5401, B5406, B5407, B5410, B5416;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5198: goto B5198;
      5216: goto B5216;
      5219: goto B5219;
      5225: goto B5225;
      5231: goto B5231;
      5236: goto B5236;
      5239: goto B5239;
      5246: goto B5246;
      5255: goto B5255;
      5260: goto B5260;
      5265: goto B5265;
      5270: goto B5270;
      5275: goto B5275;
      5279: goto B5279;
      5283: goto B5283;
      5288: goto B5288;
      5298: goto B5298;
      5303: goto B5303;
      5307: goto B5307;
      5311: goto B5311;
      5316: goto B5316;
      5326: goto B5326;
      5331: goto B5331;
      5335: goto B5335;
      5339: goto B5339;
      5344: goto B5344;
      5351: goto B5351;
      5356: goto B5356;
      5360: goto B5360;
      5364: goto B5364;
      5369: goto B5369;
      5376: goto B5376;
      5381: goto B5381;
      5385: goto B5385;
      5389: goto B5389;
      5394: goto B5394;
      5401: goto B5401;
      5406: goto B5406;
      5407: goto B5407;
      5410: goto B5410;
      5416: goto B5416;
    else D.Trap('invalid continuation') end;
  B5198:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+119;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (11));
    v7 := Ord((v6>=0) and (v6<=54));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(5406); goto B5406 end else begin D.Step(5216); goto B5216 end;
  B5216:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5225;
    D.Enter(9,D.Frame^);
    Exit;
  B5225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5231;
    D.Enter(9,D.Frame^);
    Exit;
  B5231:
    D.Words[D.Check(D.Frame^+7)] := 53;
    begin D.Step(5410); goto B5410 end;
  B5236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5239;
    D.Enter(6,D.Frame^);
    Exit;
  B5239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(134);
    PC := 5246;
    D.Enter(54,v3);
    Exit;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(34) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5260); goto B5260 end else begin D.Step(5255); goto B5255 end;
  B5255:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),16);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(5260); goto B5260 end;
  B5260:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 15);
    if v2=0 then begin D.Step(5270); goto B5270 end else begin D.Step(5265); goto B5265 end;
  B5265:
    D.Words[D.Check(D.Frame^+7)] := 58;
    begin D.Step(5410); goto B5410 end;
  B5270:
    D.Words[D.Check(D.Frame^+7)] := 59;
    begin D.Step(5410); goto B5410 end;
  B5275:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5279;
    D.Enter(10,D.Frame^);
    Exit;
  B5279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5283;
    D.Enter(10,D.Frame^);
    Exit;
  B5283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5288;
    D.Enter(9,D.Frame^);
    Exit;
  B5288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5298;
    D.Enter(54,v3);
    Exit;
  B5298:
    D.Words[D.Check(D.Frame^+7)] := 54;
    begin D.Step(5410); goto B5410 end;
  B5303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5307;
    D.Enter(10,D.Frame^);
    Exit;
  B5307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5311;
    D.Enter(10,D.Frame^);
    Exit;
  B5311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5316;
    D.Enter(9,D.Frame^);
    Exit;
  B5316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5326;
    D.Enter(54,v3);
    Exit;
  B5326:
    D.Words[D.Check(D.Frame^+7)] := 53;
    begin D.Step(5410); goto B5410 end;
  B5331:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5335;
    D.Enter(10,D.Frame^);
    Exit;
  B5335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5339;
    D.Enter(10,D.Frame^);
    Exit;
  B5339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5344;
    D.Enter(9,D.Frame^);
    Exit;
  B5344:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(134);
    PC := 5351;
    D.Enter(54,v3);
    Exit;
  B5351:
    D.Words[D.Check(D.Frame^+7)] := 55;
    begin D.Step(5410); goto B5410 end;
  B5356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5360;
    D.Enter(10,D.Frame^);
    Exit;
  B5360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5364;
    D.Enter(10,D.Frame^);
    Exit;
  B5364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5369;
    D.Enter(9,D.Frame^);
    Exit;
  B5369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(134);
    PC := 5376;
    D.Enter(54,v3);
    Exit;
  B5376:
    D.Words[D.Check(D.Frame^+7)] := 56;
    begin D.Step(5410); goto B5410 end;
  B5381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5385;
    D.Enter(10,D.Frame^);
    Exit;
  B5385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5389;
    D.Enter(10,D.Frame^);
    Exit;
  B5389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5394;
    D.Enter(9,D.Frame^);
    Exit;
  B5394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(134);
    PC := 5401;
    D.Enter(54,v3);
    Exit;
  B5401:
    D.Words[D.Check(D.Frame^+7)] := 57;
    begin D.Step(5410); goto B5410 end;
  B5406:
    v1 := D.Argument();
    begin D.Step(5407); goto B5407 end;
  B5407:
    D.Trap('TRAP 72');
    Exit;
  B5410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5416;
    D.Enter(53,v4);
    Exit;
  B5416:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B5417, B5431, B5447, B5450, B5452, B5453, B5454, B5457, B5461, B5467;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5417: goto B5417;
      5431: goto B5431;
      5447: goto B5447;
      5450: goto B5450;
      5452: goto B5452;
      5453: goto B5453;
      5454: goto B5454;
      5457: goto B5457;
      5461: goto B5461;
      5467: goto B5467;
    else D.Trap('invalid continuation') end;
  B5417:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+174;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 5431;
    D.Enter(52,v5);
    Exit;
  B5431:
    v1 := D.ExternalWord(D.Target(4),2);
    if (v1<0) or (v1>77) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(Int64(v1) - (11));
    v3 := Ord((v2>=0) and (v2<=54));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5452); goto B5452 end else begin D.Step(5447); goto B5447 end;
  B5447:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5450:
    begin D.Step(5454); goto B5454 end;
  B5452:
    v1 := D.Argument();
    begin D.Step(5453); goto B5453 end;
  B5453:
    D.ReturnFrame();
    Exit;
  B5454:
    PC := 5457;
    D.Invoke(D.Target(4),3);
    Exit;
  B5457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5461;
    D.Enter(52,v2);
    Exit;
  B5461:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5467;
    D.Enter(55,v4);
    Exit;
  B5467:
    begin D.Step(5431); goto B5431 end;
  end;
  procedure Routine57;
  label B5469, B5482, B5485, B5489, B5499, B5501, B5508, B5511, B5515, B5525, B5532, B5537, B5542, B5544, B5548, B5560, B5565, B5571, B5572, B5575, B5579, B5585, B5591, B5597, B5604, B5606, B5615, B5620, B5626, B5628, B5632, B5636, B5641, B5651, B5656, B5663, B5665, B5670, B5677, B5679, B5682;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5469: goto B5469;
      5482: goto B5482;
      5485: goto B5485;
      5489: goto B5489;
      5499: goto B5499;
      5501: goto B5501;
      5508: goto B5508;
      5511: goto B5511;
      5515: goto B5515;
      5525: goto B5525;
      5532: goto B5532;
      5537: goto B5537;
      5542: goto B5542;
      5544: goto B5544;
      5548: goto B5548;
      5560: goto B5560;
      5565: goto B5565;
      5571: goto B5571;
      5572: goto B5572;
      5575: goto B5575;
      5579: goto B5579;
      5585: goto B5585;
      5591: goto B5591;
      5597: goto B5597;
      5604: goto B5604;
      5606: goto B5606;
      5615: goto B5615;
      5620: goto B5620;
      5626: goto B5626;
      5628: goto B5628;
      5632: goto B5632;
      5636: goto B5636;
      5641: goto B5641;
      5651: goto B5651;
      5656: goto B5656;
      5663: goto B5663;
      5665: goto B5665;
      5670: goto B5670;
      5677: goto B5677;
      5679: goto B5679;
      5682: goto B5682;
    else D.Trap('invalid continuation') end;
  B5469:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 = 14);
    if v4=0 then begin D.Step(5501); goto B5501 end else begin D.Step(5482); goto B5482 end;
  B5482:
    PC := 5485;
    D.Invoke(D.Target(4),3);
    Exit;
  B5485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5489;
    D.Enter(56,v2);
    Exit;
  B5489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5499;
    D.Enter(54,v3);
    Exit;
  B5499:
    begin D.Step(5548); goto B5548 end;
  B5501:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(5544); goto B5544 end else begin D.Step(5508); goto B5508 end;
  B5508:
    PC := 5511;
    D.Invoke(D.Target(4),3);
    Exit;
  B5511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5515;
    D.Enter(56,v2);
    Exit;
  B5515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5525;
    D.Enter(54,v3);
    Exit;
  B5525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(5537); goto B5537 end else begin D.Step(5532); goto B5532 end;
  B5532:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5537); goto B5537 end;
  B5537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(52);
    PC := 5542;
    D.Enter(17,D.Frame^);
    Exit;
  B5542:
    begin D.Step(5548); goto B5548 end;
  B5544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5548;
    D.Enter(56,v2);
    Exit;
  B5548:
    v1 := D.ExternalWord(D.Target(4),2);
    if (v1<0) or (v1>77) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(5572); goto B5572 end else begin D.Step(5560); goto B5560 end;
  B5560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(5572); goto B5572 end else begin D.Step(5565); goto B5565 end;
  B5565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 59);
    if v2=0 then begin D.Step(5572); goto B5572 end else begin D.Step(5571); goto B5571 end;
  B5571:
    D.ReturnFrame();
    Exit;
  B5572:
    PC := 5575;
    D.Invoke(D.Target(4),3);
    Exit;
  B5575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5579;
    D.Enter(56,v2);
    Exit;
  B5579:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(5606); goto B5606 end else begin D.Step(5585); goto B5585 end;
  B5585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5591;
    D.Enter(9,D.Frame^);
    Exit;
  B5591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5597;
    D.Enter(9,D.Frame^);
    Exit;
  B5597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(51);
    PC := 5604;
    D.Enter(53,v3);
    Exit;
  B5604:
    begin D.Step(5548); goto B5548 end;
  B5606:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(4224) shr (v3 and 31)));
    if v4=0 then begin D.Step(5628); goto B5628 end else begin D.Step(5615); goto B5615 end;
  B5615:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5620;
    D.Enter(10,D.Frame^);
    Exit;
  B5620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5626;
    D.Enter(9,D.Frame^);
    Exit;
  B5626:
    begin D.Step(5641); goto B5641 end;
  B5628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5632;
    D.Enter(10,D.Frame^);
    Exit;
  B5632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5636;
    D.Enter(10,D.Frame^);
    Exit;
  B5636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5641;
    D.Enter(9,D.Frame^);
    Exit;
  B5641:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5651;
    D.Enter(54,v3);
    Exit;
  B5651:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(5665); goto B5665 end else begin D.Step(5656); goto B5656 end;
  B5656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(52);
    PC := 5663;
    D.Enter(53,v3);
    Exit;
  B5663:
    begin D.Step(5548); goto B5548 end;
  B5665:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 14);
    if v2=0 then begin D.Step(5679); goto B5679 end else begin D.Step(5670); goto B5670 end;
  B5670:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(51);
    PC := 5677;
    D.Enter(53,v3);
    Exit;
  B5677:
    begin D.Step(5548); goto B5548 end;
  B5679:
    D.Trap('TRAP 72');
    Exit;
  B5682:
    begin D.Step(5548); goto B5548 end;
  end;
  procedure Routine58;
  label B5684, B5699, B5711, B5716, B5718, B5723, B5729, B5734, B5745, B5754, B5756, B5767, B5774, B5776, B5782, B5788, B5791, B5793, B5798, B5809, B5816, B5818, B5824, B5830, B5833, B5835, B5840, B5842, B5853, B5857, B5862, B5869, B5874, B5877, B5879, B5888, B5893, B5896, B5898, B5906, B5908, B5913, B5921, B5924, B5929, B5934, B5939, B5944, B5949, B5954, B5958, B5969;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5684: goto B5684;
      5699: goto B5699;
      5711: goto B5711;
      5716: goto B5716;
      5718: goto B5718;
      5723: goto B5723;
      5729: goto B5729;
      5734: goto B5734;
      5745: goto B5745;
      5754: goto B5754;
      5756: goto B5756;
      5767: goto B5767;
      5774: goto B5774;
      5776: goto B5776;
      5782: goto B5782;
      5788: goto B5788;
      5791: goto B5791;
      5793: goto B5793;
      5798: goto B5798;
      5809: goto B5809;
      5816: goto B5816;
      5818: goto B5818;
      5824: goto B5824;
      5830: goto B5830;
      5833: goto B5833;
      5835: goto B5835;
      5840: goto B5840;
      5842: goto B5842;
      5853: goto B5853;
      5857: goto B5857;
      5862: goto B5862;
      5869: goto B5869;
      5874: goto B5874;
      5877: goto B5877;
      5879: goto B5879;
      5888: goto B5888;
      5893: goto B5893;
      5896: goto B5896;
      5898: goto B5898;
      5906: goto B5906;
      5908: goto B5908;
      5913: goto B5913;
      5921: goto B5921;
      5924: goto B5924;
      5929: goto B5929;
      5934: goto B5934;
      5939: goto B5939;
      5944: goto B5944;
      5949: goto B5949;
      5954: goto B5954;
      5958: goto B5958;
      5969: goto B5969;
    else D.Trap('invalid continuation') end;
  B5684:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+229;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 53);
    if v6=0 then begin D.Step(5734); goto B5734 end else begin D.Step(5699); goto B5699 end;
  B5699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(65568) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5718); goto B5718 end else begin D.Step(5711); goto B5711 end;
  B5711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 5716;
    D.Enter(16,D.Frame^);
    Exit;
  B5716:
    begin D.Step(5729); goto B5729 end;
  B5718:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 5723;
    D.Enter(10,D.Frame^);
    Exit;
  B5723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5729;
    D.Enter(9,D.Frame^);
    Exit;
  B5729:
    D.Words[D.Check(D.Frame^+8)] := 50;
    begin D.Step(5958); goto B5958 end;
  B5734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5754); goto B5754 end end else begin D.Step(5745); goto B5745 end;
  B5745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    D.ResultWord(v4);
    begin D.Step(5754); goto B5754 end;
  B5754:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5842); goto B5842 end else begin D.Step(5756); goto B5756 end;
  B5756:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    if v4=0 then begin D.Step(5776); goto B5776 end else begin D.Step(5767); goto B5767 end;
  B5767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5774;
    D.Enter(9,D.Frame^);
    Exit;
  B5774:
    begin D.Step(5798); goto B5798 end;
  B5776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5793); goto B5793 end else begin D.Step(5782); goto B5782 end;
  B5782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5788;
    D.Enter(9,D.Frame^);
    Exit;
  B5788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5791;
    D.Enter(31,D.Frame^);
    Exit;
  B5791:
    begin D.Step(5798); goto B5798 end;
  B5793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 5798;
    D.Enter(16,D.Frame^);
    Exit;
  B5798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    if v4=0 then begin D.Step(5818); goto B5818 end else begin D.Step(5809); goto B5809 end;
  B5809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5816;
    D.Enter(9,D.Frame^);
    Exit;
  B5816:
    begin D.Step(5913); goto B5913 end;
  B5818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5835); goto B5835 end else begin D.Step(5824); goto B5824 end;
  B5824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5830;
    D.Enter(9,D.Frame^);
    Exit;
  B5830:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5833;
    D.Enter(31,D.Frame^);
    Exit;
  B5833:
    begin D.Step(5913); goto B5913 end;
  B5835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 5840;
    D.Enter(16,D.Frame^);
    Exit;
  B5840:
    begin D.Step(5913); goto B5913 end;
  B5842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>21) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 5853;
    D.Enter(10,D.Frame^);
    Exit;
  B5853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5857;
    D.Enter(10,D.Frame^);
    Exit;
  B5857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5862;
    D.Enter(9,D.Frame^);
    Exit;
  B5862:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(53504) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(5877); goto B5877 end end else begin D.Step(5869); goto B5869 end;
  B5869:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.ResultWord(0); begin D.Step(5877); goto B5877 end end else begin D.Step(5874); goto B5874 end;
  B5874:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 6);
    D.ResultWord(v2);
    begin D.Step(5877); goto B5877 end;
  B5877:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5906); goto B5906 end end else begin D.Step(5879); goto B5879 end;
  B5879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(65568) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(5896); goto B5896 end end else begin D.Step(5888); goto B5888 end;
  B5888:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 9);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5896); goto B5896 end end else begin D.Step(5893); goto B5893 end;
  B5893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 10);
    D.ResultWord(v2);
    begin D.Step(5896); goto B5896 end;
  B5896:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5906); goto B5906 end end else begin D.Step(5898); goto B5898 end;
  B5898:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(122878) shr (v1 and 31)));
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(5906); goto B5906 end;
  B5906:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5913); goto B5913 end else begin D.Step(5908); goto B5908 end;
  B5908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 5913;
    D.Enter(16,D.Frame^);
    Exit;
  B5913:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5954); goto B5954 end else begin D.Step(5921); goto B5921 end;
  B5921:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5924:
    D.Words[D.Check(D.Frame^+8)] := 44;
    begin D.Step(5958); goto B5958 end;
  B5929:
    D.Words[D.Check(D.Frame^+8)] := 45;
    begin D.Step(5958); goto B5958 end;
  B5934:
    D.Words[D.Check(D.Frame^+8)] := 46;
    begin D.Step(5958); goto B5958 end;
  B5939:
    D.Words[D.Check(D.Frame^+8)] := 48;
    begin D.Step(5958); goto B5958 end;
  B5944:
    D.Words[D.Check(D.Frame^+8)] := 47;
    begin D.Step(5958); goto B5958 end;
  B5949:
    D.Words[D.Check(D.Frame^+8)] := 49;
    begin D.Step(5958); goto B5958 end;
  B5954:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B5958:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),10);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5969;
    D.Enter(53,v6);
    Exit;
  B5969:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B5970, B5983, B6001, B6004, B6006, B6007, B6008, B6011, B6014, B6019;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5970: goto B5970;
      5983: goto B5983;
      6001: goto B6001;
      6004: goto B6004;
      6006: goto B6006;
      6007: goto B6007;
      6008: goto B6008;
      6011: goto B6011;
      6014: goto B6014;
      6019: goto B6019;
    else D.Trap('invalid continuation') end;
  B5970:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+235;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 5983;
    D.Enter(57,D.Frame^);
    Exit;
  B5983:
    v1 := D.ExternalWord(D.Target(4),2);
    if (v1<0) or (v1>77) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := LongInt(Int64(v2) - (5));
    v4 := Ord((v3>=0) and (v3<=48));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(6006); goto B6006 end else begin D.Step(6001); goto B6001 end;
  B6001:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6004:
    begin D.Step(6008); goto B6008 end;
  B6006:
    v1 := D.Argument();
    begin D.Step(6007); goto B6007 end;
  B6007:
    D.ReturnFrame();
    Exit;
  B6008:
    PC := 6011;
    D.Invoke(D.Target(4),3);
    Exit;
  B6011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6014;
    D.Enter(57,D.Frame^);
    Exit;
  B6014:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6019;
    D.Enter(58,D.Frame^);
    Exit;
  B6019:
    begin D.Step(5983); goto B5983 end;
  end;
  procedure Routine59;
  label B6021, B6024, B6030, B6035;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6021: goto B6021;
      6024: goto B6024;
      6030: goto B6030;
      6035: goto B6035;
    else D.Trap('invalid continuation') end;
  B6021:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 6024;
    D.Enter(15,D.Frame^);
    Exit;
  B6024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(6035); goto B6035 end else begin D.Step(6030); goto B6030 end;
  B6030:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 6035;
    D.Enter(16,D.Frame^);
    Exit;
  B6035:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B6036, B6048, B6056, B6060, B6062, B6067, B6072;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6036: goto B6036;
      6048: goto B6048;
      6056: goto B6056;
      6060: goto B6060;
      6062: goto B6062;
      6067: goto B6067;
      6072: goto B6072;
    else D.Trap('invalid continuation') end;
  B6036:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(1536) shr (v4 and 31)));
    if v5=0 then begin D.Step(6072); goto B6072 end else begin D.Step(6048); goto B6048 end;
  B6048:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6060); goto B6060 end end else begin D.Step(6056); goto B6056 end;
  B6056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(6060); goto B6060 end;
  B6060:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6072); goto B6072 end else begin D.Step(6062); goto B6062 end;
  B6062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 6067;
    D.Enter(17,D.Frame^);
    Exit;
  B6067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(6072); goto B6072 end;
  B6072:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B6073, B6083, B6088, B6089, B6095, B6100, B6101, B6107, B6110, B6112, B6123, B6127, B6129, B6132, B6134, B6138, B6143, B6149, B6156;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6073: goto B6073;
      6083: goto B6083;
      6088: goto B6088;
      6089: goto B6089;
      6095: goto B6095;
      6100: goto B6100;
      6101: goto B6101;
      6107: goto B6107;
      6110: goto B6110;
      6112: goto B6112;
      6123: goto B6123;
      6127: goto B6127;
      6129: goto B6129;
      6132: goto B6132;
      6134: goto B6134;
      6138: goto B6138;
      6143: goto B6143;
      6149: goto B6149;
      6156: goto B6156;
    else D.Trap('invalid continuation') end;
  B6073:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(6089); goto B6089 end else begin D.Step(6083); goto B6083 end;
  B6083:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(52);
    PC := 6088;
    D.Enter(16,D.Frame^);
    Exit;
  B6088:
    D.ReturnFrame();
    Exit;
  B6089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(6101); goto B6101 end else begin D.Step(6095); goto B6095 end;
  B6095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(56);
    PC := 6100;
    D.Enter(16,D.Frame^);
    Exit;
  B6100:
    D.ReturnFrame();
    Exit;
  B6101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6134); goto B6134 end else begin D.Step(6107); goto B6107 end;
  B6107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 6110;
    D.Enter(7,D.Frame^);
    Exit;
  B6110:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6134); goto B6134 end else begin D.Step(6112); goto B6112 end;
  B6112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    if v4=0 then begin D.Step(6134); goto B6134 end else begin D.Step(6123); goto B6123 end;
  B6123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    PC := 6127;
    D.Enter(7,D.Frame^);
    Exit;
  B6127:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6134); goto B6134 end else begin D.Step(6129); goto B6129 end;
  B6129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6132;
    D.Enter(31,D.Frame^);
    Exit;
  B6132:
    begin D.Step(6149); goto B6149 end;
  B6134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6138;
    D.Enter(10,D.Frame^);
    Exit;
  B6138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6143;
    D.Enter(14,D.Frame^);
    Exit;
  B6143:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6149;
    D.Enter(61,v4);
    Exit;
  B6149:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(72);
    PC := 6156;
    D.Invoke(D.Target(8),2);
    Exit;
  B6156:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+5)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B6169, B6180, B6188, B6191, B6194, B6196, B6201, B6202, B6207;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6169: goto B6169;
      6180: goto B6180;
      6188: goto B6188;
      6191: goto B6191;
      6194: goto B6194;
      6196: goto B6196;
      6201: goto B6201;
      6202: goto B6202;
      6207: goto B6207;
    else D.Trap('invalid continuation') end;
  B6169:
    D.Reserve(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6180;
    D.Enter(19,D.Frame^);
    Exit;
  B6180:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 29);
    if v2=0 then begin D.Step(6202); goto B6202 end else begin D.Step(6188); goto B6188 end;
  B6188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6191;
    D.Enter(24,D.Frame^);
    Exit;
  B6191:
    PC := 6194;
    D.Invoke(D.Target(4),3);
    Exit;
  B6194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6196;
    D.Enter(15,D.Frame^);
    Exit;
  B6196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6201;
    D.Enter(62,v3);
    Exit;
  B6201:
    D.ReturnFrame();
    Exit;
  B6202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6207;
    D.Enter(39,D.Frame^);
    Exit;
  B6207:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B6208, B6220, B6222, B6230, B6238, B6246, B6249, B6257, B6258, B6266, B6269, B6276;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6208: goto B6208;
      6220: goto B6220;
      6222: goto B6222;
      6230: goto B6230;
      6238: goto B6238;
      6246: goto B6246;
      6249: goto B6249;
      6257: goto B6257;
      6258: goto B6258;
      6266: goto B6266;
      6269: goto B6269;
      6276: goto B6276;
    else D.Trap('invalid continuation') end;
  B6208:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(75);
    PC := 6220;
    D.Invoke(D.Target(8),2);
    Exit;
  B6220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6222;
    D.Enter(15,D.Frame^);
    Exit;
  B6222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    D.ResultWord(76);
    PC := 6230;
    D.Enter(4,D.Frame^);
    Exit;
  B6230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6238;
    D.Enter(60,D.Frame^);
    Exit;
  B6238:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(6258); goto B6258 end else begin D.Step(6246); goto B6246 end;
  B6246:
    PC := 6249;
    D.Invoke(D.Target(4),3);
    Exit;
  B6249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6257;
    D.Enter(60,D.Frame^);
    Exit;
  B6257:
    D.ReturnFrame();
    Exit;
  B6258:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(6276); goto B6276 end else begin D.Step(6266); goto B6266 end;
  B6266:
    PC := 6269;
    D.Invoke(D.Target(4),3);
    Exit;
  B6269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 6276;
    D.Enter(64,v4);
    Exit;
  B6276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B6277, B6289, B6292, B6301, B6303, B6310, B6318, B6327, B6333;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6277: goto B6277;
      6289: goto B6289;
      6292: goto B6292;
      6301: goto B6301;
      6303: goto B6303;
      6310: goto B6310;
      6318: goto B6318;
      6327: goto B6327;
      6333: goto B6333;
    else D.Trap('invalid continuation') end;
  B6277:
    D.Reserve(1);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 6289;
    D.Invoke(D.Target(8),2);
    Exit;
  B6289:
    PC := 6292;
    D.Invoke(D.Target(4),3);
    Exit;
  B6292:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(6333); goto B6333 end else begin D.Step(6301); goto B6301 end;
  B6301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6303;
    D.Enter(15,D.Frame^);
    Exit;
  B6303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 6310;
    D.Enter(10,D.Frame^);
    Exit;
  B6310:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6318;
    D.Enter(14,D.Frame^);
    Exit;
  B6318:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6327;
    D.Enter(61,v5);
    Exit;
  B6327:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    begin D.Step(6333); goto B6333 end;
  B6333:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B6334, B6344, B6351, B6354, B6357, B6362, B6368, B6379, B6384, B6392, B6397, B6403, B6408, B6415, B6427, B6436, B6446, B6456, B6472, B6481, B6484, B6489, B6492;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6334: goto B6334;
      6344: goto B6344;
      6351: goto B6351;
      6354: goto B6354;
      6357: goto B6357;
      6362: goto B6362;
      6368: goto B6368;
      6379: goto B6379;
      6384: goto B6384;
      6392: goto B6392;
      6397: goto B6397;
      6403: goto B6403;
      6408: goto B6408;
      6415: goto B6415;
      6427: goto B6427;
      6436: goto B6436;
      6446: goto B6446;
      6456: goto B6456;
      6472: goto B6472;
      6481: goto B6481;
      6484: goto B6484;
      6489: goto B6489;
      6492: goto B6492;
    else D.Trap('invalid continuation') end;
  B6334:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 6344;
    D.Invoke(D.Target(4),3);
    Exit;
  B6344:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(71);
    PC := 6351;
    D.Invoke(D.Target(8),2);
    Exit;
  B6351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6354;
    D.Enter(19,D.Frame^);
    Exit;
  B6354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6357;
    D.Enter(24,D.Frame^);
    Exit;
  B6357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 6362;
    D.Enter(17,D.Frame^);
    Exit;
  B6362:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 6368;
    D.Invoke(D.Target(5),1);
    Exit;
  B6368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 3);
    if v6=0 then begin D.Step(6384); goto B6384 end else begin D.Step(6379); goto B6379 end;
  B6379:
    D.ResultWord(47);
    PC := 6384;
    D.Invoke(D.Target(4),5);
    Exit;
  B6384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 19);
    if v4=0 then begin D.Step(6397); goto B6397 end else begin D.Step(6392); goto B6392 end;
  B6392:
    D.ResultWord(49);
    PC := 6397;
    D.Invoke(D.Target(4),5);
    Exit;
  B6397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(6408); goto B6408 end else begin D.Step(6403); goto B6403 end;
  B6403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    begin D.Step(6408); goto B6408 end;
  B6408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 6415;
    D.Invoke(D.Target(5),25);
    Exit;
  B6415:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 6427;
    D.Invoke(D.Target(8),14);
    Exit;
  B6427:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6436;
    D.Invoke(D.Target(8),4);
    Exit;
  B6436:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v4);
    D.ResultWord(72);
    PC := 6446;
    D.Invoke(D.Target(8),2);
    Exit;
  B6446:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6456;
    D.Invoke(D.Target(8),20);
    Exit;
  B6456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.Check(Int64(v9)+5)] := v11;
    D.ResultWord(40);
    PC := 6472;
    D.Enter(4,D.Frame^);
    Exit;
  B6472:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6481;
    D.Enter(60,D.Frame^);
    Exit;
  B6481:
    D.ResultWord(44);
    PC := 6484;
    D.Enter(4,D.Frame^);
    Exit;
  B6484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(6492); goto B6492 end else begin D.Step(6489); goto B6489 end;
  B6489:
    D.Trap('TRAP 72');
    Exit;
  B6492:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(11)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B6496, B6508, B6517, B6521, B6523, B6527, B6534, B6538, B6543, B6545, B6551, B6556, B6562, B6567, B6578, B6581, B6584, B6586, B6590, B6595, B6602, B6609, B6620, B6623, B6625, B6632, B6640, B6645, B6653, B6656, B6658, B6663, B6670, B6675, B6682, B6686, B6691, B6699, B6708, B6711;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6496: goto B6496;
      6508: goto B6508;
      6517: goto B6517;
      6521: goto B6521;
      6523: goto B6523;
      6527: goto B6527;
      6534: goto B6534;
      6538: goto B6538;
      6543: goto B6543;
      6545: goto B6545;
      6551: goto B6551;
      6556: goto B6556;
      6562: goto B6562;
      6567: goto B6567;
      6578: goto B6578;
      6581: goto B6581;
      6584: goto B6584;
      6586: goto B6586;
      6590: goto B6590;
      6595: goto B6595;
      6602: goto B6602;
      6609: goto B6609;
      6620: goto B6620;
      6623: goto B6623;
      6625: goto B6625;
      6632: goto B6632;
      6640: goto B6640;
      6645: goto B6645;
      6653: goto B6653;
      6656: goto B6656;
      6658: goto B6658;
      6663: goto B6663;
      6670: goto B6670;
      6675: goto B6675;
      6682: goto B6682;
      6686: goto B6686;
      6691: goto B6691;
      6699: goto B6699;
      6708: goto B6708;
      6711: goto B6711;
    else D.Trap('invalid continuation') end;
  B6496:
    D.Reserve(4);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    PC := 6508;
    D.Invoke(D.Target(4),3);
    Exit;
  B6508:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    if v2=0 then begin D.Step(6523); goto B6523 end else begin D.Step(6517); goto B6517 end;
  B6517:
    D.ResultWord(0);
    PC := 6521;
    D.Invoke(D.Target(4),6);
    Exit;
  B6521:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6523); goto B6523 end;
  B6523:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6527;
    D.Invoke(D.Target(5),10);
    Exit;
  B6527:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(6545); goto B6545 end else begin D.Step(6534); goto B6534 end;
  B6534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(6567); goto B6567 end else begin D.Step(6538); goto B6538 end;
  B6538:
    D.ResultWord(52);
    PC := 6543;
    D.Invoke(D.Target(4),5);
    Exit;
  B6543:
    begin D.Step(6567); goto B6567 end;
  B6545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(6556); goto B6556 end else begin D.Step(6551); goto B6551 end;
  B6551:
    D.ResultWord(56);
    PC := 6556;
    D.Invoke(D.Target(4),5);
    Exit;
  B6556:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(6567); goto B6567 end else begin D.Step(6562); goto B6562 end;
  B6562:
    D.ResultWord(61);
    PC := 6567;
    D.Invoke(D.Target(4),5);
    Exit;
  B6567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (5));
    D.ResultWord(v5);
    PC := 6578;
    D.Invoke(D.Target(5),19);
    Exit;
  B6578:
    PC := 6581;
    D.Invoke(D.Target(4),3);
    Exit;
  B6581:
    D.ResultWord(29);
    PC := 6584;
    D.Enter(4,D.Frame^);
    Exit;
  B6584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6586;
    D.Enter(15,D.Frame^);
    Exit;
  B6586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6590;
    D.Enter(10,D.Frame^);
    Exit;
  B6590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6595;
    D.Enter(9,D.Frame^);
    Exit;
  B6595:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(77);
    PC := 6602;
    D.Invoke(D.Target(8),2);
    Exit;
  B6602:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(72);
    PC := 6609;
    D.Invoke(D.Target(8),1);
    Exit;
  B6609:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6620;
    D.Invoke(D.Target(8),20);
    Exit;
  B6620:
    D.ResultWord(68);
    PC := 6623;
    D.Enter(4,D.Frame^);
    Exit;
  B6623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6625;
    D.Enter(15,D.Frame^);
    Exit;
  B6625:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(78);
    PC := 6632;
    D.Invoke(D.Target(8),2);
    Exit;
  B6632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6640;
    D.Enter(10,D.Frame^);
    Exit;
  B6640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6645;
    D.Enter(9,D.Frame^);
    Exit;
  B6645:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 34);
    if v2=0 then begin D.Step(6686); goto B6686 end else begin D.Step(6653); goto B6653 end;
  B6653:
    PC := 6656;
    D.Invoke(D.Target(4),3);
    Exit;
  B6656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6658;
    D.Enter(15,D.Frame^);
    Exit;
  B6658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6663;
    D.Enter(10,D.Frame^);
    Exit;
  B6663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(6675); goto B6675 end else begin D.Step(6670); goto B6670 end;
  B6670:
    D.ResultWord(19);
    PC := 6675;
    D.Invoke(D.Target(4),5);
    Exit;
  B6675:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(51);
    PC := 6682;
    D.Invoke(D.Target(8),2);
    Exit;
  B6682:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(6686); goto B6686 end;
  B6686:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 6691;
    D.Invoke(D.Target(8),18);
    Exit;
  B6691:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    D.ResultWord(40);
    PC := 6699;
    D.Enter(4,D.Frame^);
    Exit;
  B6699:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6708;
    D.Enter(60,D.Frame^);
    Exit;
  B6708:
    D.ResultWord(44);
    PC := 6711;
    D.Enter(4,D.Frame^);
    Exit;
  B6711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B6717, B6727, B6730, B6734, B6739, B6746, B6753, B6766, B6769, B6772, B6776, B6781, B6788, B6793, B6801, B6804, B6806, B6814, B6819, B6822, B6830, B6838, B6846, B6849;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6717: goto B6717;
      6727: goto B6727;
      6730: goto B6730;
      6734: goto B6734;
      6739: goto B6739;
      6746: goto B6746;
      6753: goto B6753;
      6766: goto B6766;
      6769: goto B6769;
      6772: goto B6772;
      6776: goto B6776;
      6781: goto B6781;
      6788: goto B6788;
      6793: goto B6793;
      6801: goto B6801;
      6804: goto B6804;
      6806: goto B6806;
      6814: goto B6814;
      6819: goto B6819;
      6822: goto B6822;
      6830: goto B6830;
      6838: goto B6838;
      6846: goto B6846;
      6849: goto B6849;
    else D.Trap('invalid continuation') end;
  B6717:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(6727); goto B6727 end;
  B6727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6730;
    D.Enter(59,D.Frame^);
    Exit;
  B6730:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6734;
    D.Enter(10,D.Frame^);
    Exit;
  B6734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6739;
    D.Enter(9,D.Frame^);
    Exit;
  B6739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6746;
    D.Enter(61,v5);
    Exit;
  B6746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 6753;
    D.Invoke(D.Target(8),2);
    Exit;
  B6753:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := Ord(v5 = 30);
    if v6=0 then begin D.Step(6793); goto B6793 end else begin D.Step(6766); goto B6766 end;
  B6766:
    PC := 6769;
    D.Invoke(D.Target(4),3);
    Exit;
  B6769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6772;
    D.Enter(59,D.Frame^);
    Exit;
  B6772:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6776;
    D.Enter(10,D.Frame^);
    Exit;
  B6776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6781;
    D.Enter(9,D.Frame^);
    Exit;
  B6781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6788;
    D.Enter(61,v5);
    Exit;
  B6788:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    begin D.Step(6793); goto B6793 end;
  B6793:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(6806); goto B6806 end else begin D.Step(6801); goto B6801 end;
  B6801:
    PC := 6804;
    D.Invoke(D.Target(4),3);
    Exit;
  B6804:
    begin D.Step(6727); goto B6727 end;
  B6806:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(6819); goto B6819 end else begin D.Step(6814); goto B6814 end;
  B6814:
    D.ResultWord(21);
    PC := 6819;
    D.Invoke(D.Target(4),6);
    Exit;
  B6819:
    PC := 6822;
    D.Invoke(D.Target(4),3);
    Exit;
  B6822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 6830;
    D.Enter(60,D.Frame^);
    Exit;
  B6830:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(6849); goto B6849 end else begin D.Step(6838); goto B6838 end;
  B6838:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(6849); goto B6849 end else begin D.Step(6846); goto B6846 end;
  B6846:
    D.ResultWord(17);
    PC := 6849;
    D.Enter(4,D.Frame^);
    Exit;
  B6849:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B6850, B6862, B6865, B6867, B6873, B6876, B6884, B6892, B6900, B6908, B6911, B6913, B6923, B6930, B6934, B6937, B6942, B6950, B6958, B6968, B6971, B6981, B6984;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6850: goto B6850;
      6862: goto B6862;
      6865: goto B6865;
      6867: goto B6867;
      6873: goto B6873;
      6876: goto B6876;
      6884: goto B6884;
      6892: goto B6892;
      6900: goto B6900;
      6908: goto B6908;
      6911: goto B6911;
      6913: goto B6913;
      6923: goto B6923;
      6930: goto B6930;
      6934: goto B6934;
      6937: goto B6937;
      6942: goto B6942;
      6950: goto B6950;
      6958: goto B6958;
      6968: goto B6968;
      6971: goto B6971;
      6981: goto B6981;
      6984: goto B6984;
    else D.Trap('invalid continuation') end;
  B6850:
    D.Reserve(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(76);
    PC := 6862;
    D.Invoke(D.Target(8),2);
    Exit;
  B6862:
    PC := 6865;
    D.Invoke(D.Target(4),3);
    Exit;
  B6865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6867;
    D.Enter(15,D.Frame^);
    Exit;
  B6867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6873;
    D.Invoke(D.Target(5),19);
    Exit;
  B6873:
    D.ResultWord(58);
    PC := 6876;
    D.Enter(4,D.Frame^);
    Exit;
  B6876:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(6884); goto B6884 end;
  B6884:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(6934); goto B6934 end else begin D.Step(6892); goto B6892 end;
  B6892:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(6934); goto B6934 end else begin D.Step(6900); goto B6900 end;
  B6900:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 17);
    if v2=0 then begin D.Step(6913); goto B6913 end else begin D.Step(6908); goto B6908 end;
  B6908:
    PC := 6911;
    D.Invoke(D.Target(4),3);
    Exit;
  B6911:
    begin D.Step(6884); goto B6884 end;
  B6913:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    D.ResultWord(74);
    PC := 6923;
    D.Invoke(D.Target(8),2);
    Exit;
  B6923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 6930;
    D.Enter(69,D.Frame^);
    Exit;
  B6930:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(6884); goto B6884 end;
  B6934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6942); goto B6942 end else begin D.Step(6937); goto B6937 end;
  B6937:
    D.ResultWord(60);
    PC := 6942;
    D.Invoke(D.Target(4),5);
    Exit;
  B6942:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    PC := 6950;
    D.Invoke(D.Target(8),18);
    Exit;
  B6950:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(6981); goto B6981 end else begin D.Step(6958); goto B6958 end;
  B6958:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (5));
    D.ResultWord(v4);
    D.ResultWord(71);
    PC := 6968;
    D.Invoke(D.Target(8),1);
    Exit;
  B6968:
    PC := 6971;
    D.Invoke(D.Target(4),3);
    Exit;
  B6971:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 6981;
    D.Enter(60,D.Frame^);
    Exit;
  B6981:
    D.ResultWord(44);
    PC := 6984;
    D.Enter(4,D.Frame^);
    Exit;
  B6984:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B6985, B7000, B7009, B7012, B7014, B7016, B7019, B7022, B7025, B7027, B7033, B7036, B7038, B7046, B7053, B7056, B7058, B7064, B7067, B7074, B7077, B7079, B7086, B7092, B7095, B7103, B7106, B7108, B7113, B7118, B7124, B7131, B7133, B7135, B7137, B7139, B7141, B7143, B7145, B7147, B7149, B7150, B7155, B7179, B7181, B7193, B7196, B7198, B7199, B7202, B7204, B7208;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6985: goto B6985;
      7000: goto B7000;
      7009: goto B7009;
      7012: goto B7012;
      7014: goto B7014;
      7016: goto B7016;
      7019: goto B7019;
      7022: goto B7022;
      7025: goto B7025;
      7027: goto B7027;
      7033: goto B7033;
      7036: goto B7036;
      7038: goto B7038;
      7046: goto B7046;
      7053: goto B7053;
      7056: goto B7056;
      7058: goto B7058;
      7064: goto B7064;
      7067: goto B7067;
      7074: goto B7074;
      7077: goto B7077;
      7079: goto B7079;
      7086: goto B7086;
      7092: goto B7092;
      7095: goto B7095;
      7103: goto B7103;
      7106: goto B7106;
      7108: goto B7108;
      7113: goto B7113;
      7118: goto B7118;
      7124: goto B7124;
      7131: goto B7131;
      7133: goto B7133;
      7135: goto B7135;
      7137: goto B7137;
      7139: goto B7139;
      7141: goto B7141;
      7143: goto B7143;
      7145: goto B7145;
      7147: goto B7147;
      7149: goto B7149;
      7150: goto B7150;
      7155: goto B7155;
      7179: goto B7179;
      7181: goto B7181;
      7193: goto B7193;
      7196: goto B7196;
      7198: goto B7198;
      7199: goto B7199;
      7202: goto B7202;
      7204: goto B7204;
      7208: goto B7208;
    else D.Trap('invalid continuation') end;
  B6985:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+284;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Pool()+339;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(7000); goto B7000 end;
  B7000:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord((v1>=0) and (v1<=75));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(7149); goto B7149 end else begin D.Step(7009); goto B7009 end;
  B7009:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7012:
    PC := 7014;
    D.Enter(63,D.Frame^);
    Exit;
  B7014:
    begin D.Step(7181); goto B7181 end;
  B7016:
    PC := 7019;
    D.Invoke(D.Target(4),3);
    Exit;
  B7019:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7022;
    D.Enter(64,D.Frame^);
    Exit;
  B7022:
    D.ResultWord(44);
    PC := 7025;
    D.Enter(4,D.Frame^);
    Exit;
  B7025:
    begin D.Step(7181); goto B7181 end;
  B7027:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(77);
    PC := 7033;
    D.Invoke(D.Target(8),2);
    Exit;
  B7033:
    PC := 7036;
    D.Invoke(D.Target(4),3);
    Exit;
  B7036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7038;
    D.Enter(15,D.Frame^);
    Exit;
  B7038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    D.ResultWord(40);
    PC := 7046;
    D.Enter(4,D.Frame^);
    Exit;
  B7046:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7053;
    D.Enter(60,D.Frame^);
    Exit;
  B7053:
    D.ResultWord(44);
    PC := 7056;
    D.Enter(4,D.Frame^);
    Exit;
  B7056:
    begin D.Step(7181); goto B7181 end;
  B7058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(77);
    PC := 7064;
    D.Invoke(D.Target(8),2);
    Exit;
  B7064:
    PC := 7067;
    D.Invoke(D.Target(4),3);
    Exit;
  B7067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7074;
    D.Enter(60,D.Frame^);
    Exit;
  B7074:
    D.ResultWord(71);
    PC := 7077;
    D.Enter(4,D.Frame^);
    Exit;
  B7077:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7079;
    D.Enter(15,D.Frame^);
    Exit;
  B7079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    begin D.Step(7181); goto B7181 end;
  B7086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(77);
    PC := 7092;
    D.Invoke(D.Target(8),2);
    Exit;
  B7092:
    PC := 7095;
    D.Invoke(D.Target(4),3);
    Exit;
  B7095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7103;
    D.Enter(60,D.Frame^);
    Exit;
  B7103:
    D.ResultWord(44);
    PC := 7106;
    D.Enter(4,D.Frame^);
    Exit;
  B7106:
    begin D.Step(7181); goto B7181 end;
  B7108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7118); goto B7118 end else begin D.Step(7113); goto B7113 end;
  B7113:
    D.ResultWord(58);
    PC := 7118;
    D.Invoke(D.Target(4),5);
    Exit;
  B7118:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(78);
    PC := 7124;
    D.Invoke(D.Target(8),2);
    Exit;
  B7124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    PC := 7131;
    D.Invoke(D.Target(4),3);
    Exit;
  B7131:
    begin D.Step(7181); goto B7181 end;
  B7133:
    PC := 7135;
    D.Enter(65,D.Frame^);
    Exit;
  B7135:
    begin D.Step(7181); goto B7181 end;
  B7137:
    PC := 7139;
    D.Enter(67,D.Frame^);
    Exit;
  B7139:
    begin D.Step(7181); goto B7181 end;
  B7141:
    PC := 7143;
    D.Enter(68,D.Frame^);
    Exit;
  B7143:
    begin D.Step(7181); goto B7181 end;
  B7145:
    PC := 7147;
    D.Enter(66,D.Frame^);
    Exit;
  B7147:
    begin D.Step(7181); goto B7181 end;
  B7149:
    v1 := D.Argument();
    begin D.Step(7150); goto B7150 end;
  B7150:
    D.ResultWord(29);
    PC := 7155;
    D.Invoke(D.Target(4),5);
    Exit;
  B7155:
    v1 := D.Reserve(5);
    D.Words[D.Check(Int64(v1)+0)] := 18;
    D.Words[D.Check(Int64(v1)+1)] := 42;
    D.Words[D.Check(Int64(v1)+2)] := 43;
    D.Words[D.Check(Int64(v1)+3)] := 71;
    D.Words[D.Check(Int64(v1)+4)] := 17;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7179;
    D.Enter(5,D.Frame^);
    Exit;
  B7179:
    D.Release(5);
    begin D.Step(7181); goto B7181 end;
  B7181:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := LongInt(Int64(v1) - (17));
    v3 := Ord((v2>=0) and (v2<=54));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7198); goto B7198 end else begin D.Step(7193); goto B7193 end;
  B7193:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7196:
    begin D.Step(7204); goto B7204 end;
  B7198:
    v1 := D.Argument();
    begin D.Step(7199); goto B7199 end;
  B7199:
    D.ResultWord(18);
    PC := 7202;
    D.Enter(4,D.Frame^);
    Exit;
  B7202:
    begin D.Step(7000); goto B7000 end;
  B7204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7208;
    D.Invoke(D.Target(8),18);
    Exit;
  B7208:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B7209, B7215, B7221, B7223, B7229, B7235, B7238, B7243, B7248, B7264, B7268, B7271, B7273, B7278;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7209: goto B7209;
      7215: goto B7215;
      7221: goto B7221;
      7223: goto B7223;
      7229: goto B7229;
      7235: goto B7235;
      7238: goto B7238;
      7243: goto B7243;
      7248: goto B7248;
      7264: goto B7264;
      7268: goto B7268;
      7271: goto B7271;
      7273: goto B7273;
      7278: goto B7278;
    else D.Trap('invalid continuation') end;
  B7209:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(7215); goto B7215 end;
  B7215:
    v1 := D.Words[D.Global(13)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7221;
    D.Invoke(D.Target(3),16);
    Exit;
  B7221:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7273); goto B7273 end else begin D.Step(7223); goto B7223 end;
  B7223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(7264); goto B7264 end else begin D.Step(7229); goto B7229 end;
  B7229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(7238); goto B7238 end else begin D.Step(7235); goto B7235 end;
  B7235:
    D.Trap('TRAP 72');
    Exit;
  B7238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 7243;
    D.Invoke(D.Target(5),10);
    Exit;
  B7243:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 7248;
    D.Invoke(D.Target(5),18);
    Exit;
  B7248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+3)] := v10;
    begin D.Step(7215); goto B7215 end;
  B7264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(7215); goto B7215 end else begin D.Step(7268); goto B7268 end;
  B7268:
    D.Trap('TRAP 72');
    Exit;
  B7271:
    begin D.Step(7215); goto B7215 end;
  B7273:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 7278;
    D.Invoke(D.Target(3),14);
    Exit;
  B7278:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B7279, B7290, B7294, B7297, B7298, B7304, B7312, B7314, B7322, B7325, B7327, B7335, B7341, B7346, B7348, B7355, B7359;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7279: goto B7279;
      7290: goto B7290;
      7294: goto B7294;
      7297: goto B7297;
      7298: goto B7298;
      7304: goto B7304;
      7312: goto B7312;
      7314: goto B7314;
      7322: goto B7322;
      7325: goto B7325;
      7327: goto B7327;
      7335: goto B7335;
      7341: goto B7341;
      7346: goto B7346;
      7348: goto B7348;
      7355: goto B7355;
      7359: goto B7359;
    else D.Trap('invalid continuation') end;
  B7279:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(7298); goto B7298 end else begin D.Step(7290); goto B7290 end;
  B7290:
    D.ResultWord(0);
    PC := 7294;
    D.Invoke(D.Target(4),6);
    Exit;
  B7294:
    PC := 7297;
    D.Invoke(D.Target(4),3);
    Exit;
  B7297:
    D.ReturnFrame();
    Exit;
  B7298:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7312); goto B7312 end else begin D.Step(7304); goto B7304 end;
  B7304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7312;
    D.Invoke(D.Target(3),15);
    Exit;
  B7312:
    D.ResultWord(0);
    PC := 7314;
    D.Enter(4,D.Frame^);
    Exit;
  B7314:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(7327); goto B7327 end else begin D.Step(7322); goto B7322 end;
  B7322:
    PC := 7325;
    D.Invoke(D.Target(4),3);
    Exit;
  B7325:
    begin D.Step(7298); goto B7298 end;
  B7327:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7348); goto B7348 end else begin D.Step(7335); goto B7335 end;
  B7335:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7348); goto B7348 end else begin D.Step(7341); goto B7341 end;
  B7341:
    D.ResultWord(28);
    PC := 7346;
    D.Invoke(D.Target(4),6);
    Exit;
  B7346:
    begin D.Step(7298); goto B7298 end;
  B7348:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(7359); goto B7359 end else begin D.Step(7355); goto B7355 end;
  B7355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7359;
    D.Invoke(D.Target(4),6);
    Exit;
  B7359:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B7360, B7377, B7380, B7383, B7387, B7391, B7394, B7399, B7405, B7407;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7360: goto B7360;
      7377: goto B7377;
      7380: goto B7380;
      7383: goto B7383;
      7387: goto B7387;
      7391: goto B7391;
      7394: goto B7394;
      7399: goto B7399;
      7405: goto B7405;
      7407: goto B7407;
    else D.Trap('invalid continuation') end;
  B7360:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 = 32);
    D.Words[D.Check(D.Frame^+6)] := v3;
    if v3=0 then begin D.Step(7383); goto B7383 end else begin D.Step(7377); goto B7377 end;
  B7377:
    PC := 7380;
    D.Invoke(D.Target(4),3);
    Exit;
  B7380:
    D.ResultWord(58);
    PC := 7383;
    D.Enter(4,D.Frame^);
    Exit;
  B7383:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 7387;
    D.Enter(18,D.Frame^);
    Exit;
  B7387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7391;
    D.Invoke(D.Target(5),18);
    Exit;
  B7391:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(7407); goto B7407 end else begin D.Step(7394); goto B7394 end;
  B7394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 7399;
    D.Invoke(D.Target(5),24);
    Exit;
  B7399:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7405;
    D.Invoke(D.Target(8),10);
    Exit;
  B7405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B7410, B7423, B7426, B7430, B7434, B7440, B7447, B7451;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7410: goto B7410;
      7423: goto B7423;
      7426: goto B7426;
      7430: goto B7430;
      7434: goto B7434;
      7440: goto B7440;
      7447: goto B7447;
      7451: goto B7451;
    else D.Trap('invalid continuation') end;
  B7410:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 = 21);
    if v3=0 then begin D.Step(7447); goto B7447 end else begin D.Step(7423); goto B7423 end;
  B7423:
    PC := 7426;
    D.Invoke(D.Target(4),3);
    Exit;
  B7426:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 7430;
    D.Enter(18,D.Frame^);
    Exit;
  B7430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7434;
    D.Invoke(D.Target(5),18);
    Exit;
  B7434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7440;
    D.Invoke(D.Target(5),36);
    Exit;
  B7440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    D.ReturnFrame();
    Exit;
  B7447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7451;
    D.Invoke(D.Target(5),35);
    Exit;
  B7451:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B7452, B7465, B7468, B7471, B7475, B7479, B7486, B7491, B7498, B7503, B7508, B7516, B7529;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7452: goto B7452;
      7465: goto B7465;
      7468: goto B7468;
      7471: goto B7471;
      7475: goto B7475;
      7479: goto B7479;
      7486: goto B7486;
      7491: goto B7491;
      7498: goto B7498;
      7503: goto B7503;
      7508: goto B7508;
      7516: goto B7516;
      7529: goto B7529;
    else D.Trap('invalid continuation') end;
  B7452:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    PC := 7465;
    D.Enter(59,D.Frame^);
    Exit;
  B7465:
    D.ResultWord(30);
    PC := 7468;
    D.Enter(4,D.Frame^);
    Exit;
  B7468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7471;
    D.Enter(59,D.Frame^);
    Exit;
  B7471:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7475;
    D.Enter(10,D.Frame^);
    Exit;
  B7475:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7479;
    D.Enter(10,D.Frame^);
    Exit;
  B7479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(7491); goto B7491 end else begin D.Step(7486); goto B7486 end;
  B7486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7491;
    D.Enter(10,D.Frame^);
    Exit;
  B7491:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(7503); goto B7503 end else begin D.Step(7498); goto B7498 end;
  B7498:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7503;
    D.Enter(10,D.Frame^);
    Exit;
  B7503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7508;
    D.Enter(9,D.Frame^);
    Exit;
  B7508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7516;
    D.Invoke(D.Target(5),27);
    Exit;
  B7516:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 7529;
    D.Invoke(D.Target(8),12);
    Exit;
  B7529:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B7530, B7544, B7557, B7565, B7569, B7572, B7573, B7579, B7584, B7590, B7596, B7599, B7609, B7619, B7626, B7629, B7631, B7639, B7642, B7644, B7653, B7659, B7664, B7666, B7674, B7677;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7530: goto B7530;
      7544: goto B7544;
      7557: goto B7557;
      7565: goto B7565;
      7569: goto B7569;
      7572: goto B7572;
      7573: goto B7573;
      7579: goto B7579;
      7584: goto B7584;
      7590: goto B7590;
      7596: goto B7596;
      7599: goto B7599;
      7609: goto B7609;
      7619: goto B7619;
      7626: goto B7626;
      7629: goto B7629;
      7631: goto B7631;
      7639: goto B7639;
      7642: goto B7642;
      7644: goto B7644;
      7653: goto B7653;
      7659: goto B7659;
      7664: goto B7664;
      7666: goto B7666;
      7674: goto B7674;
      7677: goto B7677;
    else D.Trap('invalid continuation') end;
  B7530:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 7544;
    D.Invoke(D.Target(5),29);
    Exit;
  B7544:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 7557;
    D.Invoke(D.Target(8),13);
    Exit;
  B7557:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    if v2=0 then begin D.Step(7573); goto B7573 end else begin D.Step(7565); goto B7565 end;
  B7565:
    D.ResultWord(0);
    PC := 7569;
    D.Invoke(D.Target(4),6);
    Exit;
  B7569:
    PC := 7572;
    D.Invoke(D.Target(4),3);
    Exit;
  B7572:
    D.ReturnFrame();
    Exit;
  B7573:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7629); goto B7629 end else begin D.Step(7579); goto B7579 end;
  B7579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 7584;
    D.Invoke(D.Target(5),30);
    Exit;
  B7584:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7596); goto B7596 end else begin D.Step(7590); goto B7590 end;
  B7590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    begin D.Step(7599); goto B7599 end;
  B7596:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(7599); goto B7599 end;
  B7599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7609;
    D.Invoke(D.Target(8),19);
    Exit;
  B7609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7619;
    D.Invoke(D.Target(8),3);
    Exit;
  B7619:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7626;
    D.Invoke(D.Target(5),6);
    Exit;
  B7626:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7629); goto B7629 end;
  B7629:
    D.ResultWord(0);
    PC := 7631;
    D.Enter(4,D.Frame^);
    Exit;
  B7631:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(7644); goto B7644 end else begin D.Step(7639); goto B7639 end;
  B7639:
    PC := 7642;
    D.Invoke(D.Target(4),3);
    Exit;
  B7642:
    begin D.Step(7573); goto B7573 end;
  B7644:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7666); goto B7666 end else begin D.Step(7653); goto B7653 end;
  B7653:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7666); goto B7666 end else begin D.Step(7659); goto B7659 end;
  B7659:
    D.ResultWord(28);
    PC := 7664;
    D.Invoke(D.Target(4),6);
    Exit;
  B7664:
    begin D.Step(7573); goto B7573 end;
  B7666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v4);
    PC := 7674;
    D.Invoke(D.Target(8),18);
    Exit;
  B7674:
    D.ResultWord(25);
    PC := 7677;
    D.Enter(4,D.Frame^);
    Exit;
  B7677:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B7678, B7691, B7699, B7706, B7709, B7715, B7722, B7731;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7678: goto B7678;
      7691: goto B7691;
      7699: goto B7699;
      7706: goto B7706;
      7709: goto B7709;
      7715: goto B7715;
      7722: goto B7722;
      7731: goto B7731;
    else D.Trap('invalid continuation') end;
  B7678:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7691;
    D.Enter(74,D.Frame^);
    Exit;
  B7691:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(7706); goto B7706 end else begin D.Step(7699); goto B7699 end;
  B7699:
    D.Words[D.ExternalAddress(D.Target(4),2)] := 32;
    begin D.Step(7709); goto B7709 end;
  B7706:
    D.ResultWord(58);
    PC := 7709;
    D.Enter(4,D.Frame^);
    Exit;
  B7709:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7715;
    D.Enter(74,D.Frame^);
    Exit;
  B7715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7722;
    D.Invoke(D.Target(5),21);
    Exit;
  B7722:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 7731;
    D.Invoke(D.Target(8),8);
    Exit;
  B7731:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B7732, B7740, B7745, B7750, B7757, B7761, B7769, B7771, B7775, B7779, B7786, B7790, B7798, B7803, B7809, B7816;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7732: goto B7732;
      7740: goto B7740;
      7745: goto B7745;
      7750: goto B7750;
      7757: goto B7757;
      7761: goto B7761;
      7769: goto B7769;
      7771: goto B7771;
      7775: goto B7775;
      7779: goto B7779;
      7786: goto B7786;
      7790: goto B7790;
      7798: goto B7798;
      7803: goto B7803;
      7809: goto B7809;
      7816: goto B7816;
    else D.Trap('invalid continuation') end;
  B7732:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.ResultWord(68);
    PC := 7740;
    D.Enter(4,D.Frame^);
    Exit;
  B7740:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(7761); goto B7761 end else begin D.Step(7745); goto B7745 end;
  B7745:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7750;
    D.Enter(74,D.Frame^);
    Exit;
  B7750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 7757;
    D.Invoke(D.Target(5),25);
    Exit;
  B7757:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(7809); goto B7809 end;
  B7761:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7769;
    D.Invoke(D.Target(5),9);
    Exit;
  B7769:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7790); goto B7790 end else begin D.Step(7771); goto B7771 end;
  B7771:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 7775;
    D.Enter(18,D.Frame^);
    Exit;
  B7775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7779;
    D.Invoke(D.Target(5),18);
    Exit;
  B7779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 7786;
    D.Invoke(D.Target(5),25);
    Exit;
  B7786:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(7809); goto B7809 end;
  B7790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    PC := 7798;
    D.Invoke(D.Target(5),26);
    Exit;
  B7798:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    PC := 7803;
    D.Invoke(D.Target(4),3);
    Exit;
  B7803:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7809;
    D.Invoke(D.Target(3),15);
    Exit;
  B7809:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7816;
    D.Invoke(D.Target(8),14);
    Exit;
  B7816:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B7817, B7831, B7837, B7840, B7847, B7853, B7855, B7863, B7869, B7871, B7876;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7817: goto B7817;
      7831: goto B7831;
      7837: goto B7837;
      7840: goto B7840;
      7847: goto B7847;
      7853: goto B7853;
      7855: goto B7855;
      7863: goto B7863;
      7869: goto B7869;
      7871: goto B7871;
      7876: goto B7876;
    else D.Trap('invalid continuation') end;
  B7817:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    PC := 7831;
    D.Invoke(D.Target(3),13);
    Exit;
  B7831:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 7837;
    D.Enter(71,D.Frame^);
    Exit;
  B7837:
    PC := 7840;
    D.Invoke(D.Target(4),3);
    Exit;
  B7840:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7847;
    D.Enter(74,D.Frame^);
    Exit;
  B7847:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7853;
    D.Invoke(D.Target(3),16);
    Exit;
  B7853:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7871); goto B7871 end else begin D.Step(7855); goto B7855 end;
  B7855:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7863;
    D.Invoke(D.Target(5),32);
    Exit;
  B7863:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7869;
    D.Invoke(D.Target(8),4);
    Exit;
  B7869:
    begin D.Step(7847); goto B7847 end;
  B7871:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 7876;
    D.Invoke(D.Target(3),14);
    Exit;
  B7876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B7877, B7891, B7894, B7901, B7903, B7911, B7914, B7918, B7923, B7931, B7934, B7937, B7941, B7946, B7954, B7957, B7959, B7962, B7970, B7978, B7986, B7994, B7997;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7877: goto B7877;
      7891: goto B7891;
      7894: goto B7894;
      7901: goto B7901;
      7903: goto B7903;
      7911: goto B7911;
      7914: goto B7914;
      7918: goto B7918;
      7923: goto B7923;
      7931: goto B7931;
      7934: goto B7934;
      7937: goto B7937;
      7941: goto B7941;
      7946: goto B7946;
      7954: goto B7954;
      7957: goto B7957;
      7959: goto B7959;
      7962: goto B7962;
      7970: goto B7970;
      7978: goto B7978;
      7986: goto B7986;
      7994: goto B7994;
      7997: goto B7997;
    else D.Trap('invalid continuation') end;
  B7877:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 = 42);
    if v4=0 then begin D.Step(7903); goto B7903 end else begin D.Step(7891); goto B7891 end;
  B7891:
    PC := 7894;
    D.Invoke(D.Target(4),3);
    Exit;
  B7894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 7901;
    D.Enter(80,v4);
    Exit;
  B7901:
    begin D.Step(7978); goto B7978 end;
  B7903:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(7959); goto B7959 end else begin D.Step(7911); goto B7911 end;
  B7911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7914;
    D.Enter(59,D.Frame^);
    Exit;
  B7914:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7918;
    D.Enter(10,D.Frame^);
    Exit;
  B7918:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7923;
    D.Enter(9,D.Frame^);
    Exit;
  B7923:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(7946); goto B7946 end else begin D.Step(7931); goto B7931 end;
  B7931:
    PC := 7934;
    D.Invoke(D.Target(4),3);
    Exit;
  B7934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7937;
    D.Enter(59,D.Frame^);
    Exit;
  B7937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7941;
    D.Enter(10,D.Frame^);
    Exit;
  B7941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7946;
    D.Enter(9,D.Frame^);
    Exit;
  B7946:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(7903); goto B7903 end else begin D.Step(7954); goto B7954 end;
  B7954:
    D.ResultWord(28);
    PC := 7957;
    D.Enter(4,D.Frame^);
    Exit;
  B7957:
    begin D.Step(7903); goto B7903 end;
  B7959:
    PC := 7962;
    D.Invoke(D.Target(4),3);
    Exit;
  B7962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(74);
    PC := 7970;
    D.Invoke(D.Target(8),2);
    Exit;
  B7970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v3);
    PC := 7978;
    D.Enter(80,v5);
    Exit;
  B7978:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(7997); goto B7997 end else begin D.Step(7986); goto B7986 end;
  B7986:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(7997); goto B7997 end else begin D.Step(7994); goto B7994 end;
  B7994:
    D.ResultWord(17);
    PC := 7997;
    D.Enter(4,D.Frame^);
    Exit;
  B7997:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B7998, B8008, B8016, B8020, B8025, B8029, B8037, B8040, B8047, B8050, B8054, B8058, B8066, B8069, B8077, B8083, B8086, B8092, B8100, B8108, B8111, B8113, B8117, B8119, B8122;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7998: goto B7998;
      8008: goto B8008;
      8016: goto B8016;
      8020: goto B8020;
      8025: goto B8025;
      8029: goto B8029;
      8037: goto B8037;
      8040: goto B8040;
      8047: goto B8047;
      8050: goto B8050;
      8054: goto B8054;
      8058: goto B8058;
      8066: goto B8066;
      8069: goto B8069;
      8077: goto B8077;
      8083: goto B8083;
      8086: goto B8086;
      8092: goto B8092;
      8100: goto B8100;
      8108: goto B8108;
      8111: goto B8111;
      8113: goto B8113;
      8117: goto B8117;
      8119: goto B8119;
      8122: goto B8122;
    else D.Trap('invalid continuation') end;
  B7998:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.ResultWord(35);
    PC := 8008;
    D.Enter(4,D.Frame^);
    Exit;
  B8008:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(8020); goto B8020 end else begin D.Step(8016); goto B8016 end;
  B8016:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(8047); goto B8047 end;
  B8020:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(8040); goto B8040 end else begin D.Step(8025); goto B8025 end;
  B8025:
    D.ResultWord(0);
    PC := 8029;
    D.Invoke(D.Target(4),6);
    Exit;
  B8029:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 44;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8037;
    D.Enter(5,D.Frame^);
    Exit;
  B8037:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8040:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 8047;
    D.Invoke(D.Target(4),3);
    Exit;
  B8047:
    D.ResultWord(21);
    PC := 8050;
    D.Enter(4,D.Frame^);
    Exit;
  B8050:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 8054;
    D.Enter(18,D.Frame^);
    Exit;
  B8054:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8058;
    D.Invoke(D.Target(5),18);
    Exit;
  B8058:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 8066;
    D.Invoke(D.Target(5),19);
    Exit;
  B8066:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(8083); goto B8083 end else begin D.Step(8069); goto B8069 end;
  B8069:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8077;
    D.Invoke(D.Target(5),32);
    Exit;
  B8077:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8083;
    D.Invoke(D.Target(8),4);
    Exit;
  B8083:
    D.ResultWord(58);
    PC := 8086;
    D.Enter(4,D.Frame^);
    Exit;
  B8086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(76);
    PC := 8092;
    D.Invoke(D.Target(8),2);
    Exit;
  B8092:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(8119); goto B8119 end else begin D.Step(8100); goto B8100 end;
  B8100:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 17);
    if v2=0 then begin D.Step(8113); goto B8113 end else begin D.Step(8108); goto B8108 end;
  B8108:
    PC := 8111;
    D.Invoke(D.Target(4),3);
    Exit;
  B8111:
    begin D.Step(8092); goto B8092 end;
  B8113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 8117;
    D.Enter(83,D.Frame^);
    Exit;
  B8117:
    begin D.Step(8092); goto B8092 end;
  B8119:
    PC := 8122;
    D.Invoke(D.Target(4),3);
    Exit;
  B8122:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B8123, B8124, B8130, B8134, B8136, B8144, B8148, B8150, B8158, B8166, B8172, B8175, B8183, B8188, B8196, B8201, B8203, B8211, B8219, B8227, B8230, B8232, B8236;
  var v1, v2: LongInt;
  begin
    case PC of
      8123: goto B8123;
      8124: goto B8124;
      8130: goto B8130;
      8134: goto B8134;
      8136: goto B8136;
      8144: goto B8144;
      8148: goto B8148;
      8150: goto B8150;
      8158: goto B8158;
      8166: goto B8166;
      8172: goto B8172;
      8175: goto B8175;
      8183: goto B8183;
      8188: goto B8188;
      8196: goto B8196;
      8201: goto B8201;
      8203: goto B8203;
      8211: goto B8211;
      8219: goto B8219;
      8227: goto B8227;
      8230: goto B8230;
      8232: goto B8232;
      8236: goto B8236;
    else D.Trap('invalid continuation') end;
  B8123:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(8124); goto B8124 end;
  B8124:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8136); goto B8136 end else begin D.Step(8130); goto B8130 end;
  B8130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8134;
    D.Enter(81,v2);
    Exit;
  B8134:
    begin D.Step(8203); goto B8203 end;
  B8136:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 35);
    if v2=0 then begin D.Step(8150); goto B8150 end else begin D.Step(8144); goto B8144 end;
  B8144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8148;
    D.Enter(82,v2);
    Exit;
  B8148:
    begin D.Step(8203); goto B8203 end;
  B8150:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 44);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8172); goto B8172 end end else begin D.Step(8158); goto B8158 end;
  B8158:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 17);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8172); goto B8172 end end else begin D.Step(8166); goto B8166 end;
  B8166:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 42);
    D.ResultWord(v2);
    begin D.Step(8172); goto B8172 end;
  B8172:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8232); goto B8232 end else begin D.Step(8175); goto B8175 end;
  B8175:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 18);
    if v2=0 then begin D.Step(8203); goto B8203 end else begin D.Step(8183); goto B8183 end;
  B8183:
    D.ResultWord(44);
    PC := 8188;
    D.Invoke(D.Target(4),6);
    Exit;
  B8188:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 44;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8196;
    D.Enter(5,D.Frame^);
    Exit;
  B8196:
    D.Release(1);
    PC := 8201;
    D.Invoke(D.Target(4),3);
    Exit;
  B8201:
    begin D.Step(8232); goto B8232 end;
  B8203:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(8124); goto B8124 end else begin D.Step(8211); goto B8211 end;
  B8211:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 17);
    if v2=0 then begin D.Step(8124); goto B8124 end else begin D.Step(8219); goto B8219 end;
  B8219:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(8124); goto B8124 end else begin D.Step(8227); goto B8227 end;
  B8227:
    D.ResultWord(18);
    PC := 8230;
    D.Enter(4,D.Frame^);
    Exit;
  B8230:
    begin D.Step(8124); goto B8124 end;
  B8232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8236;
    D.Invoke(D.Target(8),18);
    Exit;
  B8236:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B8237, B8243, B8252, B8261, B8263, B8272, B8279, B8295;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8237: goto B8237;
      8243: goto B8243;
      8252: goto B8252;
      8261: goto B8261;
      8263: goto B8263;
      8272: goto B8272;
      8279: goto B8279;
      8295: goto B8295;
    else D.Trap('invalid continuation') end;
  B8237:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 8243;
    D.Invoke(D.Target(5),31);
    Exit;
  B8243:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(4),3);
    v5 := Ord((Cardinal(15)<32) and Odd(Cardinal(v4) shr (15 and 31)));
    if v5=0 then begin D.Step(8263); goto B8263 end else begin D.Step(8252); goto B8252 end;
  B8252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    D.ResultWord(24);
    PC := 8261;
    D.Invoke(D.Target(8),1);
    Exit;
  B8261:
    begin D.Step(8272); goto B8272 end;
  B8263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    D.ResultWord(20);
    PC := 8272;
    D.Invoke(D.Target(8),1);
    Exit;
  B8272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v4);
    PC := 8279;
    D.Enter(80,D.Frame^);
    Exit;
  B8279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v8)+0)] := v11;
    D.ResultWord(44);
    PC := 8295;
    D.Enter(4,D.Frame^);
    Exit;
  B8295:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B8296, B8310, B8319, B8327, B8332, B8333, B8336, B8346, B8349, B8355, B8363, B8366, B8371, B8373, B8378, B8387, B8394, B8403, B8413, B8421, B8424, B8426, B8434, B8437, B8447, B8450, B8454, B8458, B8462, B8467, B8477, B8485, B8495, B8498, B8502, B8510;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8296: goto B8296;
      8310: goto B8310;
      8319: goto B8319;
      8327: goto B8327;
      8332: goto B8332;
      8333: goto B8333;
      8336: goto B8336;
      8346: goto B8346;
      8349: goto B8349;
      8355: goto B8355;
      8363: goto B8363;
      8366: goto B8366;
      8371: goto B8371;
      8373: goto B8373;
      8378: goto B8378;
      8387: goto B8387;
      8394: goto B8394;
      8403: goto B8403;
      8413: goto B8413;
      8421: goto B8421;
      8424: goto B8424;
      8426: goto B8426;
      8434: goto B8434;
      8437: goto B8437;
      8447: goto B8447;
      8450: goto B8450;
      8454: goto B8454;
      8458: goto B8458;
      8462: goto B8462;
      8467: goto B8467;
      8477: goto B8477;
      8485: goto B8485;
      8495: goto B8495;
      8498: goto B8498;
      8502: goto B8502;
      8510: goto B8510;
    else D.Trap('invalid continuation') end;
  B8296:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 8310;
    D.Invoke(D.Target(5),33);
    Exit;
  B8310:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 8319;
    D.Invoke(D.Target(8),15);
    Exit;
  B8319:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 24);
    if v2=0 then begin D.Step(8333); goto B8333 end else begin D.Step(8327); goto B8327 end;
  B8327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 8332;
    D.Invoke(D.Target(5),35);
    Exit;
  B8332:
    D.ReturnFrame();
    Exit;
  B8333:
    PC := 8336;
    D.Invoke(D.Target(4),3);
    Exit;
  B8336:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(8355); goto B8355 end else begin D.Step(8346); goto B8346 end;
  B8346:
    PC := 8349;
    D.Invoke(D.Target(4),3);
    Exit;
  B8349:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(8387); goto B8387 end;
  B8355:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(8373); goto B8373 end else begin D.Step(8363); goto B8363 end;
  B8363:
    PC := 8366;
    D.Invoke(D.Target(4),3);
    Exit;
  B8366:
    D.ResultWord(41);
    PC := 8371;
    D.Invoke(D.Target(4),5);
    Exit;
  B8371:
    begin D.Step(8387); goto B8387 end;
  B8373:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(8387); goto B8387 end else begin D.Step(8378); goto B8378 end;
  B8378:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 32);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8426); goto B8426 end else begin D.Step(8387); goto B8387 end;
  B8387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v4);
    PC := 8394;
    D.Enter(72,D.Frame^);
    Exit;
  B8394:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8403;
    D.Invoke(D.Target(5),34);
    Exit;
  B8403:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8413;
    D.Invoke(D.Target(8),6);
    Exit;
  B8413:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(8336); goto B8336 end else begin D.Step(8421); goto B8421 end;
  B8421:
    D.ResultWord(28);
    PC := 8424;
    D.Enter(4,D.Frame^);
    Exit;
  B8424:
    begin D.Step(8336); goto B8336 end;
  B8426:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 69);
    if v2=0 then begin D.Step(8495); goto B8495 end else begin D.Step(8434); goto B8434 end;
  B8434:
    PC := 8437;
    D.Invoke(D.Target(4),3);
    Exit;
  B8437:
    D.Words[D.Check(D.Frame^+6)] := 6;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(8454); goto B8454 end else begin D.Step(8447); goto B8447 end;
  B8447:
    PC := 8450;
    D.Invoke(D.Target(4),3);
    Exit;
  B8450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 xor (5);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(8454); goto B8454 end;
  B8454:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 8458;
    D.Enter(18,D.Frame^);
    Exit;
  B8458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8462;
    D.Invoke(D.Target(5),18);
    Exit;
  B8462:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 8467;
    D.Invoke(D.Target(5),24);
    Exit;
  B8467:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8477;
    D.Invoke(D.Target(8),10);
    Exit;
  B8477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8485;
    D.Invoke(D.Target(5),34);
    Exit;
  B8485:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8495;
    D.Invoke(D.Target(8),6);
    Exit;
  B8495:
    D.ResultWord(25);
    PC := 8498;
    D.Enter(4,D.Frame^);
    Exit;
  B8498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 8502;
    D.Enter(73,D.Frame^);
    Exit;
  B8502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    D.ResultWord(v4);
    PC := 8510;
    D.Invoke(D.Target(8),18);
    Exit;
  B8510:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B8511, B8527, B8531, B8535, B8540, B8555, B8565, B8568, B8572, B8575, B8576, B8580, B8583, B8584, B8587, B8588, B8591, B8595, B8602, B8610, B8611, B8614, B8615, B8618, B8619, B8622, B8623, B8626, B8630, B8638, B8646, B8647, B8650, B8651, B8652, B8656;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8511: goto B8511;
      8527: goto B8527;
      8531: goto B8531;
      8535: goto B8535;
      8540: goto B8540;
      8555: goto B8555;
      8565: goto B8565;
      8568: goto B8568;
      8572: goto B8572;
      8575: goto B8575;
      8576: goto B8576;
      8580: goto B8580;
      8583: goto B8583;
      8584: goto B8584;
      8587: goto B8587;
      8588: goto B8588;
      8591: goto B8591;
      8595: goto B8595;
      8602: goto B8602;
      8610: goto B8610;
      8611: goto B8611;
      8614: goto B8614;
      8615: goto B8615;
      8618: goto B8618;
      8619: goto B8619;
      8622: goto B8622;
      8623: goto B8623;
      8626: goto B8626;
      8630: goto B8630;
      8638: goto B8638;
      8646: goto B8646;
      8647: goto B8647;
      8650: goto B8650;
      8651: goto B8651;
      8652: goto B8652;
      8656: goto B8656;
    else D.Trap('invalid continuation') end;
  B8511:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+415;
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.ExternalWord(D.Target(4),2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(8540); goto B8540 end else begin D.Step(8527); goto B8527 end;
  B8527:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 8531;
    D.Enter(18,D.Frame^);
    Exit;
  B8531:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8535;
    D.Invoke(D.Target(5),18);
    Exit;
  B8535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B8540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    if (v3<0) or (v3>77) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 8555;
    D.Invoke(D.Target(4),3);
    Exit;
  B8555:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (22));
    v3 := Ord((v2>=0) and (v2<=48));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(8651); goto B8651 end else begin D.Step(8565); goto B8565 end;
  B8565:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8572;
    D.Enter(75,D.Frame^);
    Exit;
  B8572:
    D.ResultWord(23);
    PC := 8575;
    D.Enter(4,D.Frame^);
    Exit;
  B8575:
    D.ReturnFrame();
    Exit;
  B8576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 8580;
    D.Enter(75,D.Frame^);
    Exit;
  B8580:
    D.ResultWord(27);
    PC := 8583;
    D.Enter(4,D.Frame^);
    Exit;
  B8583:
    D.ReturnFrame();
    Exit;
  B8584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8587;
    D.Enter(76,D.Frame^);
    Exit;
  B8587:
    D.ReturnFrame();
    Exit;
  B8588:
    D.ResultWord(58);
    PC := 8591;
    D.Enter(4,D.Frame^);
    Exit;
  B8591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8595;
    D.Enter(74,D.Frame^);
    Exit;
  B8595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 8602;
    D.Invoke(D.Target(5),23);
    Exit;
  B8602:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 8610;
    D.Invoke(D.Target(8),11);
    Exit;
  B8610:
    D.ReturnFrame();
    Exit;
  B8611:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8614;
    D.Enter(84,D.Frame^);
    Exit;
  B8614:
    D.ReturnFrame();
    Exit;
  B8615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8618;
    D.Enter(79,D.Frame^);
    Exit;
  B8618:
    D.ReturnFrame();
    Exit;
  B8619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8622;
    D.Enter(77,D.Frame^);
    Exit;
  B8622:
    D.ReturnFrame();
    Exit;
  B8623:
    D.ResultWord(58);
    PC := 8626;
    D.Enter(4,D.Frame^);
    Exit;
  B8626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8630;
    D.Enter(74,D.Frame^);
    Exit;
  B8630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 8638;
    D.Invoke(D.Target(5),22);
    Exit;
  B8638:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 8646;
    D.Invoke(D.Target(8),9);
    Exit;
  B8646:
    D.ReturnFrame();
    Exit;
  B8647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8650;
    D.Enter(78,D.Frame^);
    Exit;
  B8650:
    D.ReturnFrame();
    Exit;
  B8651:
    v1 := D.Argument();
    begin D.Step(8652); goto B8652 end;
  B8652:
    D.ResultWord(7);
    PC := 8656;
    D.Invoke(D.Target(4),5);
    Exit;
  B8656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B8657, B8662, B8670, B8676, B8678, B8688, B8691, B8696, B8700, B8706, B8712, B8716, B8722, B8729, B8733, B8736, B8742, B8749, B8752, B8757, B8759, B8767, B8770, B8776, B8782, B8786, B8788, B8790, B8794, B8798, B8800, B8802, B8810, B8813, B8815, B8824, B8830, B8835, B8837, B8840, B8842;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8657: goto B8657;
      8662: goto B8662;
      8670: goto B8670;
      8676: goto B8676;
      8678: goto B8678;
      8688: goto B8688;
      8691: goto B8691;
      8696: goto B8696;
      8700: goto B8700;
      8706: goto B8706;
      8712: goto B8712;
      8716: goto B8716;
      8722: goto B8722;
      8729: goto B8729;
      8733: goto B8733;
      8736: goto B8736;
      8742: goto B8742;
      8749: goto B8749;
      8752: goto B8752;
      8757: goto B8757;
      8759: goto B8759;
      8767: goto B8767;
      8770: goto B8770;
      8776: goto B8776;
      8782: goto B8782;
      8786: goto B8786;
      8788: goto B8788;
      8790: goto B8790;
      8794: goto B8794;
      8798: goto B8798;
      8800: goto B8800;
      8802: goto B8802;
      8810: goto B8810;
      8813: goto B8813;
      8815: goto B8815;
      8824: goto B8824;
      8830: goto B8830;
      8835: goto B8835;
      8837: goto B8837;
      8840: goto B8840;
      8842: goto B8842;
    else D.Trap('invalid continuation') end;
  B8657:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(8662); goto B8662 end;
  B8662:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 52);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8676); goto B8676 end end else begin D.Step(8670); goto B8670 end;
  B8670:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 49);
    D.ResultWord(v2);
    begin D.Step(8676); goto B8676 end;
  B8676:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8842); goto B8842 end else begin D.Step(8678); goto B8678 end;
  B8678:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 49);
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=0 then begin D.Step(8733); goto B8733 end else begin D.Step(8688); goto B8688 end;
  B8688:
    PC := 8691;
    D.Invoke(D.Target(4),3);
    Exit;
  B8691:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(8706); goto B8706 end else begin D.Step(8696); goto B8696 end;
  B8696:
    D.ResultWord(0);
    PC := 8700;
    D.Invoke(D.Target(4),6);
    Exit;
  B8700:
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(8733); goto B8733 end;
  B8706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    PC := 8712;
    D.IndirectCall();
    Exit;
  B8712:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 8716;
    D.Invoke(D.Target(4),3);
    Exit;
  B8716:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(8733); goto B8733 end else begin D.Step(8722); goto B8722 end;
  B8722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(54);
    D.ResultWord(v2);
    PC := 8729;
    D.Invoke(D.Target(4),7);
    Exit;
  B8729:
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(8733); goto B8733 end;
  B8733:
    D.ResultWord(52);
    PC := 8736;
    D.Enter(4,D.Frame^);
    Exit;
  B8736:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8800); goto B8800 end else begin D.Step(8742); goto B8742 end;
  B8742:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 8749;
    D.Invoke(D.Target(4),3);
    Exit;
  B8749:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(8759); goto B8759 end else begin D.Step(8752); goto B8752 end;
  B8752:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8757;
    D.Invoke(D.Target(5),15);
    Exit;
  B8757:
    begin D.Step(8802); goto B8802 end;
  B8759:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(8790); goto B8790 end else begin D.Step(8767); goto B8767 end;
  B8767:
    PC := 8770;
    D.Invoke(D.Target(4),3);
    Exit;
  B8770:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8786); goto B8786 end else begin D.Step(8776); goto B8776 end;
  B8776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    PC := 8782;
    D.IndirectCall();
    Exit;
  B8782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8786;
    D.Invoke(D.Target(5),14);
    Exit;
  B8786:
    D.ResultWord(0);
    PC := 8788;
    D.Enter(4,D.Frame^);
    Exit;
  B8788:
    begin D.Step(8802); goto B8802 end;
  B8790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 8794;
    D.IndirectCall();
    Exit;
  B8794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8798;
    D.Invoke(D.Target(5),14);
    Exit;
  B8798:
    begin D.Step(8802); goto B8802 end;
  B8800:
    D.ResultWord(0);
    PC := 8802;
    D.Enter(4,D.Frame^);
    Exit;
  B8802:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(8815); goto B8815 end else begin D.Step(8810); goto B8810 end;
  B8810:
    PC := 8813;
    D.Invoke(D.Target(4),3);
    Exit;
  B8813:
    begin D.Step(8736); goto B8736 end;
  B8815:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 18);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8837); goto B8837 end else begin D.Step(8824); goto B8824 end;
  B8824:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8837); goto B8837 end else begin D.Step(8830); goto B8830 end;
  B8830:
    D.ResultWord(28);
    PC := 8835;
    D.Invoke(D.Target(4),6);
    Exit;
  B8835:
    begin D.Step(8736); goto B8736 end;
  B8837:
    D.ResultWord(18);
    PC := 8840;
    D.Enter(4,D.Frame^);
    Exit;
  B8840:
    begin D.Step(8662); goto B8662 end;
  B8842:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B8843, B8853, B8859, B8865, B8872, B8877, B8884, B8890, B8898, B8899, B8905, B8911, B8918, B8925, B8930, B8931, B8938, B8939, B8946;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8843: goto B8843;
      8853: goto B8853;
      8859: goto B8859;
      8865: goto B8865;
      8872: goto B8872;
      8877: goto B8877;
      8884: goto B8884;
      8890: goto B8890;
      8898: goto B8898;
      8899: goto B8899;
      8905: goto B8905;
      8911: goto B8911;
      8918: goto B8918;
      8925: goto B8925;
      8930: goto B8930;
      8931: goto B8931;
      8938: goto B8938;
      8939: goto B8939;
      8946: goto B8946;
    else D.Trap('invalid continuation') end;
  B8843:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 = 5);
    if v5=0 then begin D.Step(8899); goto B8899 end else begin D.Step(8853); goto B8853 end;
  B8853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(8899); goto B8899 end else begin D.Step(8859); goto B8859 end;
  B8859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(8899); goto B8899 end else begin D.Step(8865); goto B8865 end;
  B8865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8899); goto B8899 end else begin D.Step(8872); goto B8872 end;
  B8872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8877;
    D.Enter(11,D.Frame^);
    Exit;
  B8877:
    v1 := D.Argument();
    if (v1<0) or (v1>64) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(8890); goto B8890 end else begin D.Step(8884); goto B8884 end;
  B8884:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 8890;
    D.Invoke(D.Target(4),7);
    Exit;
  B8890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 3);
    D.Trap('TRAP 72');
    Exit;
  B8898:
    D.ReturnFrame();
    Exit;
  B8899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(8939); goto B8939 end else begin D.Step(8905); goto B8905 end;
  B8905:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(8939); goto B8939 end else begin D.Step(8911); goto B8911 end;
  B8911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(8939); goto B8939 end else begin D.Step(8918); goto B8918 end;
  B8918:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(8931); goto B8931 end else begin D.Step(8925); goto B8925 end;
  B8925:
    D.ResultWord(44);
    PC := 8930;
    D.Invoke(D.Target(4),5);
    Exit;
  B8930:
    D.ReturnFrame();
    Exit;
  B8931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8938;
    D.Invoke(D.Target(5),20);
    Exit;
  B8938:
    D.ReturnFrame();
    Exit;
  B8939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(17);
    D.ResultWord(v2);
    PC := 8946;
    D.Invoke(D.Target(4),7);
    Exit;
  B8946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B8947, B8956, B8976, B8981;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8947: goto B8947;
      8956: goto B8956;
      8976: goto B8976;
      8981: goto B8981;
    else D.Trap('invalid continuation') end;
  B8947:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 8956;
    D.Invoke(D.Target(5),1);
    Exit;
  B8956:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+4)] := 72;
    v6 := D.ExternalWord(D.Target(5),3);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 8976;
    D.Invoke(D.Target(4),1);
    Exit;
  B8976:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 8981;
    D.Invoke(D.Target(5),7);
    Exit;
  B8981:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B8982, B8991, B9001, B9011, B9016, B9025, B9034, B9037, B9047, B9057, B9067, B9077, B9082, B9091;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8982: goto B8982;
      8991: goto B8991;
      9001: goto B9001;
      9011: goto B9011;
      9016: goto B9016;
      9025: goto B9025;
      9034: goto B9034;
      9037: goto B9037;
      9047: goto B9047;
      9057: goto B9057;
      9067: goto B9067;
      9077: goto B9077;
      9082: goto B9082;
      9091: goto B9091;
    else D.Trap('invalid continuation') end;
  B8982:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 8991;
    D.Invoke(D.Target(5),33);
    Exit;
  B8991:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(5),15);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9001;
    D.Invoke(D.Target(5),34);
    Exit;
  B9001:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 9011;
    D.Invoke(D.Target(5),34);
    Exit;
  B9011:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 9016;
    D.Invoke(D.Target(5),35);
    Exit;
  B9016:
    v1 := -(7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+464;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 9025;
    D.Enter(88,D.Frame^);
    Exit;
  B9025:
    v1 := -(9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+465;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 9034;
    D.Enter(88,D.Frame^);
    Exit;
  B9034:
    PC := 9037;
    D.Invoke(D.Target(5),33);
    Exit;
  B9037:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(5),15);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9047;
    D.Invoke(D.Target(5),34);
    Exit;
  B9047:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 9057;
    D.Invoke(D.Target(5),34);
    Exit;
  B9057:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 9067;
    D.Invoke(D.Target(5),34);
    Exit;
  B9067:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 9077;
    D.Invoke(D.Target(5),34);
    Exit;
  B9077:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 9082;
    D.Invoke(D.Target(5),35);
    Exit;
  B9082:
    v1 := -(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+467;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 9091;
    D.Enter(88,D.Frame^);
    Exit;
  B9091:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B9092, B9101, B9104, B9106, B9107, B9113, B9120, B9121, B9126, B9133, B9139, B9140, B9147, B9154;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9092: goto B9092;
      9101: goto B9101;
      9104: goto B9104;
      9106: goto B9106;
      9107: goto B9107;
      9113: goto B9113;
      9120: goto B9120;
      9121: goto B9121;
      9126: goto B9126;
      9133: goto B9133;
      9139: goto B9139;
      9140: goto B9140;
      9147: goto B9147;
      9154: goto B9154;
    else D.Trap('invalid continuation') end;
  B9092:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(9104); goto B9104 end end else begin D.Step(9101); goto B9101 end;
  B9101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(9104); goto B9104 end;
  B9104:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9107); goto B9107 end else begin D.Step(9106); goto B9106 end;
  B9106:
    D.ReturnFrame();
    Exit;
  B9107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(9121); goto B9121 end else begin D.Step(9113); goto B9113 end;
  B9113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(53);
    D.ResultWord(v2);
    PC := 9120;
    D.Invoke(D.Target(4),7);
    Exit;
  B9120:
    D.ReturnFrame();
    Exit;
  B9121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 9126;
    D.Enter(11,D.Frame^);
    Exit;
  B9126:
    v1 := D.Argument();
    if (v1<0) or (v1>64) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(9140); goto B9140 end else begin D.Step(9133); goto B9133 end;
  B9133:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 9139;
    D.Invoke(D.Target(4),7);
    Exit;
  B9139:
    D.ReturnFrame();
    Exit;
  B9140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9154); goto B9154 end else begin D.Step(9147); goto B9147 end;
  B9147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(16);
    D.ResultWord(v2);
    PC := 9154;
    D.Invoke(D.Target(4),7);
    Exit;
  B9154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+7)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B9164, B9181, B9187, B9190, B9193, B9202, B9208, B9211, B9212, B9216;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9164: goto B9164;
      9181: goto B9181;
      9187: goto B9187;
      9190: goto B9190;
      9193: goto B9193;
      9202: goto B9202;
      9208: goto B9208;
      9211: goto B9211;
      9212: goto B9212;
      9216: goto B9216;
    else D.Trap('invalid continuation') end;
  B9164:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9181;
    D.Invoke(D.Target(4),1);
    Exit;
  B9181:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 9187;
    D.Invoke(D.Target(5),11);
    Exit;
  B9187:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9193); goto B9193 end else begin D.Step(9190); goto B9190 end;
  B9190:
    D.Trap('TRAP 72');
    Exit;
  B9193:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9202;
    D.Invoke(D.Target(4),1);
    Exit;
  B9202:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    PC := 9208;
    D.Invoke(D.Target(5),11);
    Exit;
  B9208:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9212); goto B9212 end else begin D.Step(9211); goto B9211 end;
  B9211:
    D.ReturnFrame();
    Exit;
  B9212:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9216;
    D.Enter(89,D.Frame^);
    Exit;
  B9216:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B9217, B9224, B9229, B9230, B9240, B9250, B9260;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9217: goto B9217;
      9224: goto B9224;
      9229: goto B9229;
      9230: goto B9230;
      9240: goto B9240;
      9250: goto B9250;
      9260: goto B9260;
    else D.Trap('invalid continuation') end;
  B9217:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 7);
    if v4=0 then begin D.Step(9230); goto B9230 end else begin D.Step(9224); goto B9224 end;
  B9224:
    D.ResultWord(54);
    PC := 9229;
    D.Invoke(D.Target(4),5);
    Exit;
  B9229:
    D.ReturnFrame();
    Exit;
  B9230:
    v1 := D.Pool()+469;
    v2 := D.Pool()+470;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 9240;
    D.Enter(91,D.Frame^);
    Exit;
  B9240:
    v1 := D.Pool()+473;
    v2 := D.Pool()+475;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 9250;
    D.Enter(91,D.Frame^);
    Exit;
  B9250:
    v1 := D.Pool()+478;
    v2 := D.Pool()+480;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 9260;
    D.Enter(91,D.Frame^);
    Exit;
  B9260:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B9261, B9275, B9278, B9281, B9286, B9290, B9291, B9298, B9304, B9311, B9314, B9322, B9325, B9330, B9334, B9336, B9346, B9350, B9358, B9363, B9365, B9368, B9372, B9376, B9384, B9387, B9389, B9392, B9394, B9402, B9405, B9410, B9414, B9416, B9422, B9426, B9429, B9431, B9435, B9438;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9261: goto B9261;
      9275: goto B9275;
      9278: goto B9278;
      9281: goto B9281;
      9286: goto B9286;
      9290: goto B9290;
      9291: goto B9291;
      9298: goto B9298;
      9304: goto B9304;
      9311: goto B9311;
      9314: goto B9314;
      9322: goto B9322;
      9325: goto B9325;
      9330: goto B9330;
      9334: goto B9334;
      9336: goto B9336;
      9346: goto B9346;
      9350: goto B9350;
      9358: goto B9358;
      9363: goto B9363;
      9365: goto B9365;
      9368: goto B9368;
      9372: goto B9372;
      9376: goto B9376;
      9384: goto B9384;
      9387: goto B9387;
      9389: goto B9389;
      9392: goto B9392;
      9394: goto B9394;
      9402: goto B9402;
      9405: goto B9405;
      9410: goto B9410;
      9414: goto B9414;
      9416: goto B9416;
      9422: goto B9422;
      9426: goto B9426;
      9429: goto B9429;
      9431: goto B9431;
      9435: goto B9435;
      9438: goto B9438;
    else D.Trap('invalid continuation') end;
  B9261:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 75);
    if v2=0 then begin D.Step(9278); goto B9278 end else begin D.Step(9275); goto B9275 end;
  B9275:
    D.Trap('TRAP 72');
    Exit;
  B9278:
    PC := 9281;
    D.Invoke(D.Target(4),3);
    Exit;
  B9281:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9291); goto B9291 end else begin D.Step(9286); goto B9286 end;
  B9286:
    D.ResultWord(0);
    PC := 9290;
    D.Invoke(D.Target(4),6);
    Exit;
  B9290:
    D.ReturnFrame();
    Exit;
  B9291:
    v1 := D.Pool()+483;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 9298;
    D.Invoke(D.Target(4),1);
    Exit;
  B9298:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(9311); goto B9311 end else begin D.Step(9304); goto B9304 end;
  B9304:
    v1 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 9311;
    D.Invoke(D.Target(4),7);
    Exit;
  B9311:
    PC := 9314;
    D.Invoke(D.Target(4),3);
    Exit;
  B9314:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(9394); goto B9394 end else begin D.Step(9322); goto B9322 end;
  B9322:
    PC := 9325;
    D.Invoke(D.Target(4),3);
    Exit;
  B9325:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9336); goto B9336 end else begin D.Step(9330); goto B9330 end;
  B9330:
    D.ResultWord(0);
    PC := 9334;
    D.Invoke(D.Target(4),6);
    Exit;
  B9334:
    begin D.Step(9389); goto B9389 end;
  B9336:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9346;
    D.Invoke(D.Target(5),12);
    Exit;
  B9346:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 9350;
    D.Invoke(D.Target(4),3);
    Exit;
  B9350:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(9365); goto B9365 end else begin D.Step(9358); goto B9358 end;
  B9358:
    D.ResultWord(21);
    PC := 9363;
    D.Invoke(D.Target(4),6);
    Exit;
  B9363:
    begin D.Step(9389); goto B9389 end;
  B9365:
    PC := 9368;
    D.Invoke(D.Target(4),3);
    Exit;
  B9368:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9372;
    D.Enter(18,D.Frame^);
    Exit;
  B9372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9376;
    D.Enter(89,D.Frame^);
    Exit;
  B9376:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(9389); goto B9389 end else begin D.Step(9384); goto B9384 end;
  B9384:
    PC := 9387;
    D.Invoke(D.Target(4),3);
    Exit;
  B9387:
    begin D.Step(9325); goto B9325 end;
  B9389:
    D.ResultWord(25);
    PC := 9392;
    D.Enter(4,D.Frame^);
    Exit;
  B9392:
    begin D.Step(9435); goto B9435 end;
  B9394:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(9431); goto B9431 end else begin D.Step(9402); goto B9402 end;
  B9402:
    PC := 9405;
    D.Invoke(D.Target(4),3);
    Exit;
  B9405:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9416); goto B9416 end else begin D.Step(9410); goto B9410 end;
  B9410:
    D.ResultWord(0);
    PC := 9414;
    D.Invoke(D.Target(4),6);
    Exit;
  B9414:
    begin D.Step(9435); goto B9435 end;
  B9416:
    v1 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    PC := 9422;
    D.Invoke(D.Target(5),10);
    Exit;
  B9422:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 9426;
    D.Invoke(D.Target(4),3);
    Exit;
  B9426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9429;
    D.Enter(90,D.Frame^);
    Exit;
  B9429:
    begin D.Step(9435); goto B9435 end;
  B9431:
    D.ResultWord(6);
    PC := 9435;
    D.Invoke(D.Target(4),5);
    Exit;
  B9435:
    D.ResultWord(18);
    PC := 9438;
    D.Enter(4,D.Frame^);
    Exit;
  B9438:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B9439, B9455, B9458, B9461, B9467, B9473, B9480, B9483, B9490, B9494, B9495, B9498, B9506, B9526, B9534, B9537, B9539, B9545, B9550, B9552, B9555, B9556;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      9439: goto B9439;
      9455: goto B9455;
      9458: goto B9458;
      9461: goto B9461;
      9467: goto B9467;
      9473: goto B9473;
      9480: goto B9480;
      9483: goto B9483;
      9490: goto B9490;
      9494: goto B9494;
      9495: goto B9495;
      9498: goto B9498;
      9506: goto B9506;
      9526: goto B9526;
      9534: goto B9534;
      9537: goto B9537;
      9539: goto B9539;
      9545: goto B9545;
      9550: goto B9550;
      9552: goto B9552;
      9555: goto B9555;
      9556: goto B9556;
    else D.Trap('invalid continuation') end;
  B9439:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 <> 37);
    if v4=0 then begin D.Step(9458); goto B9458 end else begin D.Step(9455); goto B9455 end;
  B9455:
    D.Trap('TRAP 72');
    Exit;
  B9458:
    PC := 9461;
    D.Invoke(D.Target(4),3);
    Exit;
  B9461:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9556); goto B9556 end else begin D.Step(9467); goto B9467 end;
  B9467:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9473;
    D.Invoke(D.Target(5),1);
    Exit;
  B9473:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9480;
    D.Invoke(D.Target(5),6);
    Exit;
  B9480:
    PC := 9483;
    D.Invoke(D.Target(4),3);
    Exit;
  B9483:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(9495); goto B9495 end else begin D.Step(9490); goto B9490 end;
  B9490:
    D.ResultWord(5);
    PC := 9494;
    D.Invoke(D.Target(4),6);
    Exit;
  B9494:
    D.ReturnFrame();
    Exit;
  B9495:
    PC := 9498;
    D.Invoke(D.Target(4),3);
    Exit;
  B9498:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 9506;
    D.Enter(59,D.Frame^);
    Exit;
  B9506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (4));
    v9 := D.Check(v8);
    D.Words[v9] := D.Words[v9] and not (1 shl 10);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 9526;
    D.Invoke(D.Target(8),3);
    Exit;
  B9526:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(9539); goto B9539 end else begin D.Step(9534); goto B9534 end;
  B9534:
    PC := 9537;
    D.Invoke(D.Target(4),3);
    Exit;
  B9537:
    begin D.Step(9461); goto B9461 end;
  B9539:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9552); goto B9552 end else begin D.Step(9545); goto B9545 end;
  B9545:
    D.ResultWord(18);
    PC := 9550;
    D.Invoke(D.Target(4),6);
    Exit;
  B9550:
    begin D.Step(9461); goto B9461 end;
  B9552:
    D.ResultWord(18);
    PC := 9555;
    D.Enter(4,D.Frame^);
    Exit;
  B9555:
    D.ReturnFrame();
    Exit;
  B9556:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B9557, B9570, B9573, B9578, B9584, B9587, B9591, B9595, B9597, B9603, B9609, B9611, B9617, B9628, B9634, B9636, B9641;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9557: goto B9557;
      9570: goto B9570;
      9573: goto B9573;
      9578: goto B9578;
      9584: goto B9584;
      9587: goto B9587;
      9591: goto B9591;
      9595: goto B9595;
      9597: goto B9597;
      9603: goto B9603;
      9609: goto B9609;
      9611: goto B9611;
      9617: goto B9617;
      9628: goto B9628;
      9634: goto B9634;
      9636: goto B9636;
      9641: goto B9641;
    else D.Trap('invalid continuation') end;
  B9557:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9573); goto B9573 end else begin D.Step(9570); goto B9570 end;
  B9570:
    D.Trap('TRAP 72');
    Exit;
  B9573:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9578;
    D.Invoke(D.Target(3),13);
    Exit;
  B9578:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 9584;
    D.Enter(71,D.Frame^);
    Exit;
  B9584:
    PC := 9587;
    D.Invoke(D.Target(4),3);
    Exit;
  B9587:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(9595); goto B9595 end else begin D.Step(9591); goto B9591 end;
  B9591:
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(9597); goto B9597 end;
  B9595:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(9597); goto B9597 end;
  B9597:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9603;
    D.Enter(74,D.Frame^);
    Exit;
  B9603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9609;
    D.Invoke(D.Target(3),16);
    Exit;
  B9609:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9636); goto B9636 end else begin D.Step(9611); goto B9611 end;
  B9611:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 9617;
    D.Invoke(D.Target(5),1);
    Exit;
  B9617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9628;
    D.Invoke(D.Target(5),6);
    Exit;
  B9628:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9634;
    D.Invoke(D.Target(8),4);
    Exit;
  B9634:
    begin D.Step(9603); goto B9603 end;
  B9636:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9641;
    D.Invoke(D.Target(3),14);
    Exit;
  B9641:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B9642, B9649, B9655, B9657, B9660, B9662;
  var v1, v2: LongInt;
  begin
    case PC of
      9642: goto B9642;
      9649: goto B9649;
      9655: goto B9655;
      9657: goto B9657;
      9660: goto B9660;
      9662: goto B9662;
    else D.Trap('invalid continuation') end;
  B9642:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 9649;
    D.Invoke(D.Target(4),3);
    Exit;
  B9649:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9662); goto B9662 end else begin D.Step(9655); goto B9655 end;
  B9655:
    PC := 9657;
    D.Enter(96,D.Frame^);
    Exit;
  B9657:
    D.ResultWord(18);
    PC := 9660;
    D.Enter(4,D.Frame^);
    Exit;
  B9660:
    begin D.Step(9649); goto B9649 end;
  B9662:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B9663, B9680, B9683, B9686, B9692, B9699, B9706, B9709, B9719, B9721, B9727, B9734, B9741, B9746, B9751, B9757, B9762, B9768, B9770, B9776, B9781, B9783, B9789, B9794, B9808, B9820, B9824, B9831, B9839, B9843, B9849, B9858, B9872, B9879, B9883, B9890, B9894, B9897, B9899;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9663: goto B9663;
      9680: goto B9680;
      9683: goto B9683;
      9686: goto B9686;
      9692: goto B9692;
      9699: goto B9699;
      9706: goto B9706;
      9709: goto B9709;
      9719: goto B9719;
      9721: goto B9721;
      9727: goto B9727;
      9734: goto B9734;
      9741: goto B9741;
      9746: goto B9746;
      9751: goto B9751;
      9757: goto B9757;
      9762: goto B9762;
      9768: goto B9768;
      9770: goto B9770;
      9776: goto B9776;
      9781: goto B9781;
      9783: goto B9783;
      9789: goto B9789;
      9794: goto B9794;
      9808: goto B9808;
      9820: goto B9820;
      9824: goto B9824;
      9831: goto B9831;
      9839: goto B9839;
      9843: goto B9843;
      9849: goto B9849;
      9858: goto B9858;
      9872: goto B9872;
      9879: goto B9879;
      9883: goto B9883;
      9890: goto B9890;
      9894: goto B9894;
      9897: goto B9897;
      9899: goto B9899;
    else D.Trap('invalid continuation') end;
  B9663:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 <> 77);
    if v3=0 then begin D.Step(9683); goto B9683 end else begin D.Step(9680); goto B9680 end;
  B9680:
    D.Trap('TRAP 72');
    Exit;
  B9683:
    PC := 9686;
    D.Invoke(D.Target(4),3);
    Exit;
  B9686:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9899); goto B9899 end else begin D.Step(9692); goto B9692 end;
  B9692:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 9699;
    D.Invoke(D.Target(4),3);
    Exit;
  B9699:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(9831); goto B9831 end else begin D.Step(9706); goto B9706 end;
  B9706:
    PC := 9709;
    D.Invoke(D.Target(4),3);
    Exit;
  B9709:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9719;
    D.Invoke(D.Target(5),11);
    Exit;
  B9719:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9783); goto B9783 end else begin D.Step(9721); goto B9721 end;
  B9721:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(9770); goto B9770 end else begin D.Step(9727); goto B9727 end;
  B9727:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(9770); goto B9770 end else begin D.Step(9734); goto B9734 end;
  B9734:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(9746); goto B9746 end else begin D.Step(9741); goto B9741 end;
  B9741:
    D.ResultWord(44);
    PC := 9746;
    D.Invoke(D.Target(4),5);
    Exit;
  B9746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9751;
    D.Enter(74,D.Frame^);
    Exit;
  B9751:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 12);
    if v3=0 then begin D.Step(9762); goto B9762 end else begin D.Step(9757); goto B9757 end;
  B9757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9762;
    D.Invoke(D.Target(8),16);
    Exit;
  B9762:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9768;
    D.Invoke(D.Target(5),20);
    Exit;
  B9768:
    begin D.Step(9894); goto B9894 end;
  B9770:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(16);
    D.ResultWord(v1);
    PC := 9776;
    D.Invoke(D.Target(4),7);
    Exit;
  B9776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9781;
    D.Enter(74,D.Frame^);
    Exit;
  B9781:
    begin D.Step(9894); goto B9894 end;
  B9783:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 9789;
    D.Invoke(D.Target(5),1);
    Exit;
  B9789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9794;
    D.Invoke(D.Target(5),6);
    Exit;
  B9794:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 10);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (5));
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 9808;
    D.Enter(74,D.Frame^);
    Exit;
  B9808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(9824); goto B9824 end else begin D.Step(9820); goto B9820 end;
  B9820:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(9824); goto B9824 end;
  B9824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(9894); goto B9894 end;
  B9831:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(9890); goto B9890 end else begin D.Step(9839); goto B9839 end;
  B9839:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9890); goto B9890 end else begin D.Step(9843); goto B9843 end;
  B9843:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 9849;
    D.Invoke(D.Target(5),1);
    Exit;
  B9849:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.SaveValues();
    D.ResultWord(1);
    PC := 9858;
    D.Invoke(D.Target(5),28);
    Exit;
  B9858:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.ExternalWord(D.Target(5),15);
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 9872;
    D.Invoke(D.Target(5),6);
    Exit;
  B9872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(9883); goto B9883 end else begin D.Step(9879); goto B9879 end;
  B9879:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(9883); goto B9883 end;
  B9883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(9894); goto B9894 end;
  B9890:
    D.ResultWord(5);
    PC := 9894;
    D.Invoke(D.Target(4),6);
    Exit;
  B9894:
    D.ResultWord(18);
    PC := 9897;
    D.Enter(4,D.Frame^);
    Exit;
  B9897:
    begin D.Step(9686); goto B9686 end;
  B9899:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B9900, B9915, B9918, B9921, B9926, B9937, B9944, B9947, B9953, B9964, B9968, B9973, B9978, B9986, B9989, B9997, B10005, B10011, B10014, B10019, B10023, B10032, B10038, B10040, B10044, B10046, B10051, B10057, B10067, B10074, B10080, B10083, B10085, B10089, B10092;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9900: goto B9900;
      9915: goto B9915;
      9918: goto B9918;
      9921: goto B9921;
      9926: goto B9926;
      9937: goto B9937;
      9944: goto B9944;
      9947: goto B9947;
      9953: goto B9953;
      9964: goto B9964;
      9968: goto B9968;
      9973: goto B9973;
      9978: goto B9978;
      9986: goto B9986;
      9989: goto B9989;
      9997: goto B9997;
      10005: goto B10005;
      10011: goto B10011;
      10014: goto B10014;
      10019: goto B10019;
      10023: goto B10023;
      10032: goto B10032;
      10038: goto B10038;
      10040: goto B10040;
      10044: goto B10044;
      10046: goto B10046;
      10051: goto B10051;
      10057: goto B10057;
      10067: goto B10067;
      10074: goto B10074;
      10080: goto B10080;
      10083: goto B10083;
      10085: goto B10085;
      10089: goto B10089;
      10092: goto B10092;
    else D.Trap('invalid continuation') end;
  B9900:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 <> 56);
    if v3=0 then begin D.Step(9918); goto B9918 end else begin D.Step(9915); goto B9915 end;
  B9915:
    D.Trap('TRAP 72');
    Exit;
  B9918:
    PC := 9921;
    D.Invoke(D.Target(4),3);
    Exit;
  B9921:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9937); goto B9937 end else begin D.Step(9926); goto B9926 end;
  B9926:
    v1 := D.Pool()+485;
    v2 := -(1);
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 9937;
    D.Invoke(D.Target(4),9);
    Exit;
  B9937:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 9944;
    D.Invoke(D.Target(4),3);
    Exit;
  B9944:
    D.ResultWord(18);
    PC := 9947;
    D.Enter(4,D.Frame^);
    Exit;
  B9947:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 9953;
    D.Invoke(D.Target(5),1);
    Exit;
  B9953:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Global(9);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9964;
    D.Invoke(D.Target(5),6);
    Exit;
  B9964:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 9968;
    D.Invoke(D.Target(5),3);
    Exit;
  B9968:
    v1 := D.Token(5,13);
    D.ResultWord(v1);
    PC := 9973;
    D.Enter(85,D.Frame^);
    Exit;
  B9973:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 9978;
    D.Invoke(D.Target(3),13);
    Exit;
  B9978:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(10014); goto B10014 end else begin D.Step(9986); goto B9986 end;
  B9986:
    PC := 9989;
    D.Invoke(D.Target(4),3);
    Exit;
  B9989:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 63);
    if v2=0 then begin D.Step(10005); goto B10005 end else begin D.Step(9997); goto B9997 end;
  B9997:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 4);
    PC := 10005;
    D.Invoke(D.Target(4),3);
    Exit;
  B10005:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 10011;
    D.Enter(71,D.Frame^);
    Exit;
  B10011:
    PC := 10014;
    D.Invoke(D.Target(4),3);
    Exit;
  B10014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10019;
    D.Invoke(D.Target(8),7);
    Exit;
  B10019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 10023;
    D.Enter(93,D.Frame^);
    Exit;
  B10023:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalAddress(D.Target(4),3);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(10032); goto B10032 end;
  B10032:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10038;
    D.Invoke(D.Target(3),16);
    Exit;
  B10038:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10046); goto B10046 end else begin D.Step(10040); goto B10040 end;
  B10040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10044;
    D.Invoke(D.Target(5),16);
    Exit;
  B10044:
    begin D.Step(10032); goto B10032 end;
  B10046:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 10051;
    D.Invoke(D.Target(3),14);
    Exit;
  B10051:
    v1 := D.Token(0,86);
    D.ResultWord(v1);
    PC := 10057;
    D.Invoke(D.Target(5),5);
    Exit;
  B10057:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(10085); goto B10085 end else begin D.Step(10067); goto B10067 end;
  B10067:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10080); goto B10080 end else begin D.Step(10074); goto B10074 end;
  B10074:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(37);
    D.ResultWord(v1);
    PC := 10080;
    D.Invoke(D.Target(4),7);
    Exit;
  B10080:
    PC := 10083;
    D.Invoke(D.Target(4),3);
    Exit;
  B10083:
    begin D.Step(10089); goto B10089 end;
  B10085:
    D.ResultWord(0);
    PC := 10089;
    D.Invoke(D.Target(4),6);
    Exit;
  B10089:
    D.ResultWord(18);
    PC := 10092;
    D.Enter(4,D.Frame^);
    Exit;
  B10092:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B10093, B10110, B10116, B10121, B10122, B10128, B10133, B10145, B10148, B10154, B10162, B10165, B10169, B10175, B10181, B10184, B10194, B10197, B10200, B10204, B10208, B10213, B10219, B10221, B10224, B10232, B10238, B10240, B10246, B10253, B10258, B10262, B10270, B10276, B10279, B10291, B10299, B10304, B10310, B10312, B10318, B10326, B10329, B10331, B10336, B10344, B10347, B10357, B10360, B10364, B10370, B10377, B10381, B10384, B10387, B10391, B10395, B10400, B10405, B10407, B10415, B10422, B10424, B10430, B10435, B10441, B10448, B10451, B10454, B10459, B10464, B10472, B10475, B10479, B10483, B10489, B10494, B10499, B10504, B10505, B10511, B10516;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      10093: goto B10093;
      10110: goto B10110;
      10116: goto B10116;
      10121: goto B10121;
      10122: goto B10122;
      10128: goto B10128;
      10133: goto B10133;
      10145: goto B10145;
      10148: goto B10148;
      10154: goto B10154;
      10162: goto B10162;
      10165: goto B10165;
      10169: goto B10169;
      10175: goto B10175;
      10181: goto B10181;
      10184: goto B10184;
      10194: goto B10194;
      10197: goto B10197;
      10200: goto B10200;
      10204: goto B10204;
      10208: goto B10208;
      10213: goto B10213;
      10219: goto B10219;
      10221: goto B10221;
      10224: goto B10224;
      10232: goto B10232;
      10238: goto B10238;
      10240: goto B10240;
      10246: goto B10246;
      10253: goto B10253;
      10258: goto B10258;
      10262: goto B10262;
      10270: goto B10270;
      10276: goto B10276;
      10279: goto B10279;
      10291: goto B10291;
      10299: goto B10299;
      10304: goto B10304;
      10310: goto B10310;
      10312: goto B10312;
      10318: goto B10318;
      10326: goto B10326;
      10329: goto B10329;
      10331: goto B10331;
      10336: goto B10336;
      10344: goto B10344;
      10347: goto B10347;
      10357: goto B10357;
      10360: goto B10360;
      10364: goto B10364;
      10370: goto B10370;
      10377: goto B10377;
      10381: goto B10381;
      10384: goto B10384;
      10387: goto B10387;
      10391: goto B10391;
      10395: goto B10395;
      10400: goto B10400;
      10405: goto B10405;
      10407: goto B10407;
      10415: goto B10415;
      10422: goto B10422;
      10424: goto B10424;
      10430: goto B10430;
      10435: goto B10435;
      10441: goto B10441;
      10448: goto B10448;
      10451: goto B10451;
      10454: goto B10454;
      10459: goto B10459;
      10464: goto B10464;
      10472: goto B10472;
      10475: goto B10475;
      10479: goto B10479;
      10483: goto B10483;
      10489: goto B10489;
      10494: goto B10494;
      10499: goto B10499;
      10504: goto B10504;
      10505: goto B10505;
      10511: goto B10511;
      10516: goto B10516;
    else D.Trap('invalid continuation') end;
  B10093:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 <> 24);
    if v3=0 then begin D.Step(10122); goto B10122 end else begin D.Step(10110); goto B10110 end;
  B10110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(10121); goto B10121 end else begin D.Step(10116); goto B10116 end;
  B10116:
    D.ResultWord(27);
    PC := 10121;
    D.Invoke(D.Target(4),5);
    Exit;
  B10121:
    D.ReturnFrame();
    Exit;
  B10122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    PC := 10128;
    D.Invoke(D.Target(4),3);
    Exit;
  B10128:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 10133;
    D.Invoke(D.Target(3),13);
    Exit;
  B10133:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(10154); goto B10154 end else begin D.Step(10145); goto B10145 end;
  B10145:
    PC := 10148;
    D.Invoke(D.Target(4),3);
    Exit;
  B10148:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(10175); goto B10175 end;
  B10154:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(10169); goto B10169 end else begin D.Step(10162); goto B10162 end;
  B10162:
    PC := 10165;
    D.Invoke(D.Target(4),3);
    Exit;
  B10165:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(10175); goto B10175 end;
  B10169:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10331); goto B10331 end else begin D.Step(10175); goto B10175 end;
  B10175:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 10181;
    D.Enter(71,D.Frame^);
    Exit;
  B10181:
    PC := 10184;
    D.Invoke(D.Target(4),3);
    Exit;
  B10184:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 32);
    D.Words[D.Check(D.Frame^+6)] := v2;
    if v2=0 then begin D.Step(10200); goto B10200 end else begin D.Step(10194); goto B10194 end;
  B10194:
    PC := 10197;
    D.Invoke(D.Target(4),3);
    Exit;
  B10197:
    D.ResultWord(58);
    PC := 10200;
    D.Enter(4,D.Frame^);
    Exit;
  B10200:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 10204;
    D.Enter(18,D.Frame^);
    Exit;
  B10204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10208;
    D.Invoke(D.Target(5),18);
    Exit;
  B10208:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10299); goto B10299 end else begin D.Step(10213); goto B10213 end;
  B10213:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10219;
    D.Invoke(D.Target(3),16);
    Exit;
  B10219:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10299); goto B10299 end else begin D.Step(10221); goto B10221 end;
  B10221:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(10253); goto B10253 end else begin D.Step(10224); goto B10224 end;
  B10224:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(10240); goto B10240 end else begin D.Step(10232); goto B10232 end;
  B10232:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(19);
    D.ResultWord(v1);
    PC := 10238;
    D.Invoke(D.Target(4),7);
    Exit;
  B10238:
    begin D.Step(10262); goto B10262 end;
  B10240:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 10246;
    D.Enter(9,D.Frame^);
    Exit;
  B10246:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(10262); goto B10262 end;
  B10253:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 10258;
    D.Enter(9,D.Frame^);
    Exit;
  B10258:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(10262); goto B10262 end;
  B10262:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := v3 and (1);
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(10276); goto B10276 end else begin D.Step(10270); goto B10270 end;
  B10270:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(28);
    D.ResultWord(v1);
    PC := 10276;
    D.Invoke(D.Target(4),7);
    Exit;
  B10276:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(10291); goto B10291 end else begin D.Step(10279); goto B10279 end;
  B10279:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v6);
    PC := 10291;
    D.Invoke(D.Target(8),21);
    Exit;
  B10291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(10208); goto B10208 end;
  B10299:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(10318); goto B10318 end else begin D.Step(10304); goto B10304 end;
  B10304:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10310;
    D.Invoke(D.Target(3),16);
    Exit;
  B10310:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10318); goto B10318 end else begin D.Step(10312); goto B10312 end;
  B10312:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(27);
    D.ResultWord(v1);
    PC := 10318;
    D.Invoke(D.Target(4),7);
    Exit;
  B10318:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(10133); goto B10133 end else begin D.Step(10326); goto B10326 end;
  B10326:
    D.ResultWord(18);
    PC := 10329;
    D.Enter(4,D.Frame^);
    Exit;
  B10329:
    begin D.Step(10133); goto B10133 end;
  B10331:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 10336;
    D.Invoke(D.Target(3),14);
    Exit;
  B10336:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 69);
    if v2=0 then begin D.Step(10451); goto B10451 end else begin D.Step(10344); goto B10344 end;
  B10344:
    PC := 10347;
    D.Invoke(D.Target(4),3);
    Exit;
  B10347:
    D.Words[D.Check(D.Frame^+9)] := 6;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(10364); goto B10364 end else begin D.Step(10357); goto B10357 end;
  B10357:
    PC := 10360;
    D.Invoke(D.Target(4),3);
    Exit;
  B10360:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 xor (5);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(10364); goto B10364 end;
  B10364:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10377); goto B10377 end else begin D.Step(10370); goto B10370 end;
  B10370:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(10381); goto B10381 end;
  B10377:
    D.ResultWord(0);
    PC := 10381;
    D.Invoke(D.Target(4),6);
    Exit;
  B10381:
    PC := 10384;
    D.Invoke(D.Target(4),3);
    Exit;
  B10384:
    D.ResultWord(21);
    PC := 10387;
    D.Enter(4,D.Frame^);
    Exit;
  B10387:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 10391;
    D.Enter(18,D.Frame^);
    Exit;
  B10391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10395;
    D.Invoke(D.Target(5),18);
    Exit;
  B10395:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(10407); goto B10407 end else begin D.Step(10400); goto B10400 end;
  B10400:
    D.ResultWord(27);
    PC := 10405;
    D.Invoke(D.Target(4),5);
    Exit;
  B10405:
    begin D.Step(10451); goto B10451 end;
  B10407:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(10424); goto B10424 end else begin D.Step(10415); goto B10415 end;
  B10415:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(19);
    D.ResultWord(v2);
    PC := 10422;
    D.Invoke(D.Target(4),7);
    Exit;
  B10422:
    begin D.Step(10435); goto B10435 end;
  B10424:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 10430;
    D.Enter(9,D.Frame^);
    Exit;
  B10430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(10435); goto B10435 end;
  B10435:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(10448); goto B10448 end else begin D.Step(10441); goto B10441 end;
  B10441:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(28);
    D.ResultWord(v2);
    PC := 10448;
    D.Invoke(D.Target(4),7);
    Exit;
  B10448:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(10451); goto B10451 end;
  B10451:
    D.ResultWord(25);
    PC := 10454;
    D.Enter(4,D.Frame^);
    Exit;
  B10454:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10464); goto B10464 end else begin D.Step(10459); goto B10459 end;
  B10459:
    D.ResultWord(27);
    PC := 10464;
    D.Invoke(D.Target(4),5);
    Exit;
  B10464:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(10505); goto B10505 end else begin D.Step(10472); goto B10472 end;
  B10472:
    PC := 10475;
    D.Invoke(D.Target(4),3);
    Exit;
  B10475:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 10479;
    D.Enter(18,D.Frame^);
    Exit;
  B10479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10483;
    D.Invoke(D.Target(5),18);
    Exit;
  B10483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(10499); goto B10499 end else begin D.Step(10489); goto B10489 end;
  B10489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 10494;
    D.Enter(9,D.Frame^);
    Exit;
  B10494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B10499:
    D.ResultWord(19);
    PC := 10504;
    D.Invoke(D.Target(4),5);
    Exit;
  B10504:
    D.ReturnFrame();
    Exit;
  B10505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 14);
    if v3=0 then begin D.Step(10516); goto B10516 end else begin D.Step(10511); goto B10511 end;
  B10511:
    D.ResultWord(19);
    PC := 10516;
    D.Invoke(D.Target(4),5);
    Exit;
  B10516:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B10517, B10533, B10539, B10547, B10551, B10553, B10556, B10561, B10571, B10574, B10580, B10588, B10591, B10595, B10600, B10602, B10608, B10614, B10620, B10623, B10629, B10630, B10636, B10638, B10645, B10654, B10656, B10664, B10667, B10669, B10674, B10682, B10685, B10695, B10698, B10702, B10707, B10711, B10715, B10719, B10722, B10725, B10729, B10733, B10738, B10747, B10754, B10763, B10766, B10769, B10776;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10517: goto B10517;
      10533: goto B10533;
      10539: goto B10539;
      10547: goto B10547;
      10551: goto B10551;
      10553: goto B10553;
      10556: goto B10556;
      10561: goto B10561;
      10571: goto B10571;
      10574: goto B10574;
      10580: goto B10580;
      10588: goto B10588;
      10591: goto B10591;
      10595: goto B10595;
      10600: goto B10600;
      10602: goto B10602;
      10608: goto B10608;
      10614: goto B10614;
      10620: goto B10620;
      10623: goto B10623;
      10629: goto B10629;
      10630: goto B10630;
      10636: goto B10636;
      10638: goto B10638;
      10645: goto B10645;
      10654: goto B10654;
      10656: goto B10656;
      10664: goto B10664;
      10667: goto B10667;
      10669: goto B10669;
      10674: goto B10674;
      10682: goto B10682;
      10685: goto B10685;
      10695: goto B10695;
      10698: goto B10698;
      10702: goto B10702;
      10707: goto B10707;
      10711: goto B10711;
      10715: goto B10715;
      10719: goto B10719;
      10722: goto B10722;
      10725: goto B10725;
      10729: goto B10729;
      10733: goto B10733;
      10738: goto B10738;
      10747: goto B10747;
      10754: goto B10754;
      10763: goto B10763;
      10766: goto B10766;
      10769: goto B10769;
      10776: goto B10776;
    else D.Trap('invalid continuation') end;
  B10517:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    PC := 10533;
    D.Invoke(D.Target(5),33);
    Exit;
  B10533:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10539;
    D.Invoke(D.Target(8),15);
    Exit;
  B10539:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 24);
    if v2=0 then begin D.Step(10553); goto B10553 end else begin D.Step(10547); goto B10547 end;
  B10547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10551;
    D.Invoke(D.Target(5),35);
    Exit;
  B10551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B10553:
    PC := 10556;
    D.Invoke(D.Target(4),3);
    Exit;
  B10556:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 10561;
    D.Invoke(D.Target(3),13);
    Exit;
  B10561:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(10580); goto B10580 end else begin D.Step(10571); goto B10571 end;
  B10571:
    PC := 10574;
    D.Invoke(D.Target(4),3);
    Exit;
  B10574:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(10614); goto B10614 end;
  B10580:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(10608); goto B10608 end else begin D.Step(10588); goto B10588 end;
  B10588:
    PC := 10591;
    D.Invoke(D.Target(4),3);
    Exit;
  B10591:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10602); goto B10602 end else begin D.Step(10595); goto B10595 end;
  B10595:
    D.ResultWord(42);
    PC := 10600;
    D.Invoke(D.Target(4),5);
    Exit;
  B10600:
    begin D.Step(10614); goto B10614 end;
  B10602:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(10614); goto B10614 end;
  B10608:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10669); goto B10669 end else begin D.Step(10614); goto B10614 end;
  B10614:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 10620;
    D.Enter(71,D.Frame^);
    Exit;
  B10620:
    PC := 10623;
    D.Invoke(D.Target(4),3);
    Exit;
  B10623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 10629;
    D.Enter(72,D.Frame^);
    Exit;
  B10629:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(10630); goto B10630 end;
  B10630:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10636;
    D.Invoke(D.Target(3),16);
    Exit;
  B10636:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10656); goto B10656 end else begin D.Step(10638); goto B10638 end;
  B10638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10645;
    D.Invoke(D.Target(5),34);
    Exit;
  B10645:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10654;
    D.Invoke(D.Target(8),6);
    Exit;
  B10654:
    begin D.Step(10630); goto B10630 end;
  B10656:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(10561); goto B10561 end else begin D.Step(10664); goto B10664 end;
  B10664:
    D.ResultWord(18);
    PC := 10667;
    D.Enter(4,D.Frame^);
    Exit;
  B10667:
    begin D.Step(10561); goto B10561 end;
  B10669:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 10674;
    D.Invoke(D.Target(3),14);
    Exit;
  B10674:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 69);
    if v2=0 then begin D.Step(10763); goto B10763 end else begin D.Step(10682); goto B10682 end;
  B10682:
    PC := 10685;
    D.Invoke(D.Target(4),3);
    Exit;
  B10685:
    D.Words[D.Check(D.Frame^+7)] := 6;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(10702); goto B10702 end else begin D.Step(10695); goto B10695 end;
  B10695:
    PC := 10698;
    D.Invoke(D.Target(4),3);
    Exit;
  B10698:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 xor (5);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(10702); goto B10702 end;
  B10702:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(10715); goto B10715 end else begin D.Step(10707); goto B10707 end;
  B10707:
    D.ResultWord(0);
    PC := 10711;
    D.Invoke(D.Target(4),6);
    Exit;
  B10711:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(10719); goto B10719 end;
  B10715:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(10719); goto B10719 end;
  B10719:
    PC := 10722;
    D.Invoke(D.Target(4),3);
    Exit;
  B10722:
    D.ResultWord(21);
    PC := 10725;
    D.Enter(4,D.Frame^);
    Exit;
  B10725:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 10729;
    D.Enter(18,D.Frame^);
    Exit;
  B10729:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 10733;
    D.Invoke(D.Target(5),18);
    Exit;
  B10733:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 10738;
    D.Invoke(D.Target(5),24);
    Exit;
  B10738:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10747;
    D.Invoke(D.Target(8),10);
    Exit;
  B10747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10754;
    D.Invoke(D.Target(5),34);
    Exit;
  B10754:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10763;
    D.Invoke(D.Target(8),6);
    Exit;
  B10763:
    D.ResultWord(25);
    PC := 10766;
    D.Enter(4,D.Frame^);
    Exit;
  B10766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10769;
    D.Enter(73,D.Frame^);
    Exit;
  B10769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 10776;
    D.Invoke(D.Target(8),18);
    Exit;
  B10776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B10778, B10790, B10793, B10796, B10801, B10805, B10809, B10813, B10816, B10825, B10827, B10832, B10836, B10842, B10844, B10849, B10856, B10871, B10877, B10880;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10778: goto B10778;
      10790: goto B10790;
      10793: goto B10793;
      10796: goto B10796;
      10801: goto B10801;
      10805: goto B10805;
      10809: goto B10809;
      10813: goto B10813;
      10816: goto B10816;
      10825: goto B10825;
      10827: goto B10827;
      10832: goto B10832;
      10836: goto B10836;
      10842: goto B10842;
      10844: goto B10844;
      10849: goto B10849;
      10856: goto B10856;
      10871: goto B10871;
      10877: goto B10877;
      10880: goto B10880;
    else D.Trap('invalid continuation') end;
  B10778:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 <> 62);
    if v4=0 then begin D.Step(10793); goto B10793 end else begin D.Step(10790); goto B10790 end;
  B10790:
    D.Trap('TRAP 72');
    Exit;
  B10793:
    PC := 10796;
    D.Invoke(D.Target(4),3);
    Exit;
  B10796:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(10809); goto B10809 end else begin D.Step(10801); goto B10801 end;
  B10801:
    D.ResultWord(0);
    PC := 10805;
    D.Invoke(D.Target(4),6);
    Exit;
  B10805:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(10813); goto B10813 end;
  B10809:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(10813); goto B10813 end;
  B10813:
    PC := 10816;
    D.Invoke(D.Target(4),3);
    Exit;
  B10816:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10825;
    D.Invoke(D.Target(5),11);
    Exit;
  B10825:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(10832); goto B10832 end end else begin D.Step(10827); goto B10827 end;
  B10827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord((Cardinal(3)<32) and Odd(Cardinal(v3) shr (3 and 31)));
    D.ResultWord(v4);
    begin D.Step(10832); goto B10832 end;
  B10832:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(10844); goto B10844 end else begin D.Step(10836); goto B10836 end;
  B10836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 10842;
    D.Enter(99,v4);
    Exit;
  B10842:
    begin D.Step(10877); goto B10877 end;
  B10844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 10849;
    D.Invoke(D.Target(5),1);
    Exit;
  B10849:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 10856;
    D.Enter(100,v4);
    Exit;
  B10856:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Global(10);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 10871;
    D.Invoke(D.Target(5),6);
    Exit;
  B10871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 10877;
    D.Invoke(D.Target(8),5);
    Exit;
  B10877:
    D.ResultWord(18);
    PC := 10880;
    D.Enter(4,D.Frame^);
    Exit;
  B10880:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B10881, B10889, B10906, B10908, B10915, B10933, B10943, B10955, B10964, B10976, B10990, B11005, B11010, B11034, B11037;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      10881: goto B10881;
      10889: goto B10889;
      10906: goto B10906;
      10908: goto B10908;
      10915: goto B10915;
      10933: goto B10933;
      10943: goto B10943;
      10955: goto B10955;
      10964: goto B10964;
      10976: goto B10976;
      10990: goto B10990;
      11005: goto B11005;
      11010: goto B11010;
      11034: goto B11034;
      11037: goto B11037;
    else D.Trap('invalid continuation') end;
  B10881:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 10889;
    D.Invoke(D.Target(8),2);
    Exit;
  B10889:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(128);
    D.ResultWord(1);
    PC := 10906;
    D.Invoke(D.Target(3),10);
    Exit;
  B10906:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(10908); goto B10908 end;
  B10908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(10933); goto B10933 end else begin D.Step(10915); goto B10915 end;
  B10915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) + (v8));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 10933;
    D.Invoke(D.Target(3),10);
    Exit;
  B10933:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.ResultWord(v6);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 10943;
    D.Invoke(D.Target(4),4);
    Exit;
  B10943:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Bytes[D.ByteIndex(v10,v8)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(10964); goto B10964 end else begin D.Step(10955); goto B10955 end;
  B10955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(30);
    begin D.Step(10964); goto B10964 end;
  B10964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,v4)];
    v8 := Ord(v7 = 68);
    if v8=0 then begin D.Step(11005); goto B11005 end else begin D.Step(10976); goto B10976 end;
  B10976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,v5)];
    v9 := Ord(v8 = 78);
    if v9=0 then begin D.Step(11005); goto B11005 end else begin D.Step(10990); goto B10990 end;
  B10990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,v5)];
    v9 := Ord(v8 = 69);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(11010); goto B11010 end else begin D.Step(11005); goto B11005 end;
  B11005:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(10908); goto B10908 end;
  B11010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    D.Bytes[D.ByteIndex(v7,v5)] := Byte(0);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (7));
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) - (1));
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(1);
    PC := 11034;
    D.Invoke(D.Target(3),10);
    Exit;
  B11034:
    PC := 11037;
    D.Invoke(D.Target(4),3);
    Exit;
  B11037:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B11038, B11045, B11050, B11056, B11062, B11076, B11091, B11096, B11098, B11103, B11108;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      11038: goto B11038;
      11045: goto B11045;
      11050: goto B11050;
      11056: goto B11056;
      11062: goto B11062;
      11076: goto B11076;
      11091: goto B11091;
      11096: goto B11096;
      11098: goto B11098;
      11103: goto B11103;
      11108: goto B11108;
    else D.Trap('invalid continuation') end;
  B11038:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(11045); goto B11045 end;
  B11045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11108); goto B11108 end else begin D.Step(11050); goto B11050 end;
  B11050:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(11108); goto B11108 end else begin D.Step(11056); goto B11056 end;
  B11056:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 11062;
    D.Invoke(D.Target(5),1);
    Exit;
  B11062:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 11076;
    D.Invoke(D.Target(5),6);
    Exit;
  B11076:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 = 27);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(11096); goto B11096 end end else begin D.Step(11091); goto B11091 end;
  B11091:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 28);
    D.ResultWord(v3);
    begin D.Step(11096); goto B11096 end;
  B11096:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11103); goto B11103 end else begin D.Step(11098); goto B11098 end;
  B11098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    begin D.Step(11103); goto B11103 end;
  B11103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(11045); goto B11045 end;
  B11108:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B11109, B11120, B11124, B11125, B11133, B11136, B11139, B11145, B11150, B11156, B11164, B11170, B11175, B11186, B11198, B11205, B11208, B11214, B11223, B11229, B11235, B11244, B11247, B11253, B11257, B11265, B11272, B11275, B11277, B11281, B11284;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      11109: goto B11109;
      11120: goto B11120;
      11124: goto B11124;
      11125: goto B11125;
      11133: goto B11133;
      11136: goto B11136;
      11139: goto B11139;
      11145: goto B11145;
      11150: goto B11150;
      11156: goto B11156;
      11164: goto B11164;
      11170: goto B11170;
      11175: goto B11175;
      11186: goto B11186;
      11198: goto B11198;
      11205: goto B11205;
      11208: goto B11208;
      11214: goto B11214;
      11223: goto B11223;
      11229: goto B11229;
      11235: goto B11235;
      11244: goto B11244;
      11247: goto B11247;
      11253: goto B11253;
      11257: goto B11257;
      11265: goto B11265;
      11272: goto B11272;
      11275: goto B11275;
      11277: goto B11277;
      11281: goto B11281;
      11284: goto B11284;
    else D.Trap('invalid continuation') end;
  B11109:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11120;
    D.Enter(101,v4);
    Exit;
  B11120:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11125); goto B11125 end else begin D.Step(11124); goto B11124 end;
  B11124:
    D.ReturnFrame();
    Exit;
  B11125:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 48);
    if v2=0 then begin D.Step(11156); goto B11156 end else begin D.Step(11133); goto B11133 end;
  B11133:
    PC := 11136;
    D.Invoke(D.Target(4),3);
    Exit;
  B11136:
    D.ResultWord(18);
    PC := 11139;
    D.Enter(4,D.Frame^);
    Exit;
  B11139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(11150); goto B11150 end else begin D.Step(11145); goto B11145 end;
  B11145:
    D.ResultWord(18);
    PC := 11150;
    D.Invoke(D.Target(4),5);
    Exit;
  B11150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 3);
    D.ReturnFrame();
    Exit;
  B11156:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(11214); goto B11214 end else begin D.Step(11164); goto B11164 end;
  B11164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(11175); goto B11175 end else begin D.Step(11170); goto B11170 end;
  B11170:
    D.ResultWord(16);
    PC := 11175;
    D.Invoke(D.Target(4),5);
    Exit;
  B11175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(70);
    PC := 11186;
    D.Invoke(D.Target(8),2);
    Exit;
  B11186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 11198;
    D.Enter(102,v8);
    Exit;
  B11198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(11208); goto B11208 end else begin D.Step(11205); goto B11205 end;
  B11205:
    D.Trap('TRAP 72');
    Exit;
  B11208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(Int64(v2)+1)] := 5;
    begin D.Step(11247); goto B11247 end;
  B11214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 11223;
    D.Invoke(D.Target(5),3);
    Exit;
  B11223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 11229;
    D.Enter(103,v4);
    Exit;
  B11229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(69);
    PC := 11235;
    D.Invoke(D.Target(8),2);
    Exit;
  B11235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 11244;
    D.Enter(93,D.Frame^);
    Exit;
  B11244:
    PC := 11247;
    D.Invoke(D.Target(5),4);
    Exit;
  B11247:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11277); goto B11277 end else begin D.Step(11253); goto B11253 end;
  B11253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(11272); goto B11272 end else begin D.Step(11257); goto B11257 end;
  B11257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(4),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(11272); goto B11272 end else begin D.Step(11265); goto B11265 end;
  B11265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(37);
    D.ResultWord(v2);
    PC := 11272;
    D.Invoke(D.Target(4),7);
    Exit;
  B11272:
    PC := 11275;
    D.Invoke(D.Target(4),3);
    Exit;
  B11275:
    begin D.Step(11281); goto B11281 end;
  B11277:
    D.ResultWord(0);
    PC := 11281;
    D.Invoke(D.Target(4),6);
    Exit;
  B11281:
    D.ResultWord(18);
    PC := 11284;
    D.Enter(4,D.Frame^);
    Exit;
  B11284:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B11285, B11295, B11300, B11306, B11316, B11323, B11328;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11285: goto B11285;
      11295: goto B11295;
      11300: goto B11300;
      11306: goto B11306;
      11316: goto B11316;
      11323: goto B11323;
      11328: goto B11328;
    else D.Trap('invalid continuation') end;
  B11285:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(11295); goto B11295 end;
  B11295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11328); goto B11328 end else begin D.Step(11300); goto B11300 end;
  B11300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(11323); goto B11323 end else begin D.Step(11306); goto B11306 end;
  B11306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (264);
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(11323); goto B11323 end else begin D.Step(11316); goto B11316 end;
  B11316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(38);
    D.ResultWord(v2);
    PC := 11323;
    D.Invoke(D.Target(4),7);
    Exit;
  B11323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(11295); goto B11295 end;
  B11328:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B11329, B11345, B11352, B11364, B11367, B11371, B11373, B11378, B11380, B11383, B11388, B11393, B11395, B11399, B11401, B11403, B11407, B11412, B11414, B11416, B11420, B11425, B11427, B11431, B11436, B11443, B11448, B11450, B11452, B11454, B11456, B11457, B11461, B11464, B11466, B11469, B11476, B11484, B11487, B11491, B11496, B11498, B11506, B11512, B11517, B11525, B11530, B11532, B11538, B11543, B11550, B11555, B11558, B11569, B11573;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11329: goto B11329;
      11345: goto B11345;
      11352: goto B11352;
      11364: goto B11364;
      11367: goto B11367;
      11371: goto B11371;
      11373: goto B11373;
      11378: goto B11378;
      11380: goto B11380;
      11383: goto B11383;
      11388: goto B11388;
      11393: goto B11393;
      11395: goto B11395;
      11399: goto B11399;
      11401: goto B11401;
      11403: goto B11403;
      11407: goto B11407;
      11412: goto B11412;
      11414: goto B11414;
      11416: goto B11416;
      11420: goto B11420;
      11425: goto B11425;
      11427: goto B11427;
      11431: goto B11431;
      11436: goto B11436;
      11443: goto B11443;
      11448: goto B11448;
      11450: goto B11450;
      11452: goto B11452;
      11454: goto B11454;
      11456: goto B11456;
      11457: goto B11457;
      11461: goto B11461;
      11464: goto B11464;
      11466: goto B11466;
      11469: goto B11469;
      11476: goto B11476;
      11484: goto B11484;
      11487: goto B11487;
      11491: goto B11491;
      11496: goto B11496;
      11498: goto B11498;
      11506: goto B11506;
      11512: goto B11512;
      11517: goto B11517;
      11525: goto B11525;
      11530: goto B11530;
      11532: goto B11532;
      11538: goto B11538;
      11543: goto B11543;
      11550: goto B11550;
      11555: goto B11555;
      11558: goto B11558;
      11569: goto B11569;
      11573: goto B11573;
    else D.Trap('invalid continuation') end;
  B11329:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+486;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Global(13);
    D.ResultWord(v3);
    PC := 11345;
    D.Invoke(D.Target(3),13);
    Exit;
  B11345:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(12)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(11352); goto B11352 end;
  B11352:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := LongInt(Int64(v1) - (33));
    v3 := Ord((v2>=0) and (v2<=44));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(11456); goto B11456 end else begin D.Step(11364); goto B11364 end;
  B11364:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B11367:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11371;
    D.Enter(94,D.Frame^);
    Exit;
  B11371:
    begin D.Step(11352); goto B11352 end;
  B11373:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 11378;
    D.Enter(95,D.Frame^);
    Exit;
  B11378:
    begin D.Step(11352); goto B11352 end;
  B11380:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(11388); goto B11388 end else begin D.Step(11383); goto B11383 end;
  B11383:
    D.ResultWord(43);
    PC := 11388;
    D.Invoke(D.Target(4),5);
    Exit;
  B11388:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 11393;
    D.Enter(95,D.Frame^);
    Exit;
  B11393:
    begin D.Step(11352); goto B11352 end;
  B11395:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11399;
    D.Enter(97,D.Frame^);
    Exit;
  B11399:
    begin D.Step(11352); goto B11352 end;
  B11401:
    PC := 11403;
    D.Enter(70,D.Frame^);
    Exit;
  B11403:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11407;
    D.Enter(98,D.Frame^);
    Exit;
  B11407:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 11412;
    D.Invoke(D.Target(3),13);
    Exit;
  B11412:
    begin D.Step(11352); goto B11352 end;
  B11414:
    PC := 11416;
    D.Enter(70,D.Frame^);
    Exit;
  B11416:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11420;
    D.Enter(104,D.Frame^);
    Exit;
  B11420:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 11425;
    D.Invoke(D.Target(3),13);
    Exit;
  B11425:
    begin D.Step(11352); goto B11352 end;
  B11427:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11436); goto B11436 end else begin D.Step(11431); goto B11431 end;
  B11431:
    D.ResultWord(42);
    PC := 11436;
    D.Invoke(D.Target(4),5);
    Exit;
  B11436:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(11448); goto B11448 end else begin D.Step(11443); goto B11443 end;
  B11443:
    D.ResultWord(44);
    PC := 11448;
    D.Invoke(D.Target(4),5);
    Exit;
  B11448:
    PC := 11450;
    D.Enter(92,D.Frame^);
    Exit;
  B11450:
    begin D.Step(11352); goto B11352 end;
  B11452:
    PC := 11454;
    D.Enter(70,D.Frame^);
    Exit;
  B11454:
    begin D.Step(11466); goto B11466 end;
  B11456:
    v1 := D.Argument();
    begin D.Step(11457); goto B11457 end;
  B11457:
    D.ResultWord(6);
    PC := 11461;
    D.Invoke(D.Target(4),5);
    Exit;
  B11461:
    PC := 11464;
    D.Invoke(D.Target(4),3);
    Exit;
  B11464:
    begin D.Step(11352); goto B11352 end;
  B11466:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(11476); goto B11476 end else begin D.Step(11469); goto B11469 end;
  B11469:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(71);
    PC := 11476;
    D.Invoke(D.Target(8),2);
    Exit;
  B11476:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(11512); goto B11512 end else begin D.Step(11484); goto B11484 end;
  B11484:
    PC := 11487;
    D.Invoke(D.Target(4),3);
    Exit;
  B11487:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11498); goto B11498 end else begin D.Step(11491); goto B11491 end;
  B11491:
    D.ResultWord(42);
    PC := 11496;
    D.Invoke(D.Target(4),5);
    Exit;
  B11496:
    begin D.Step(11512); goto B11512 end;
  B11498:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(11512); goto B11512 end else begin D.Step(11506); goto B11506 end;
  B11506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    PC := 11512;
    D.Enter(60,D.Frame^);
    Exit;
  B11512:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11517;
    D.Invoke(D.Target(8),18);
    Exit;
  B11517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(11550); goto B11550 end else begin D.Step(11525); goto B11525 end;
  B11525:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 11530;
    D.Invoke(D.Target(8),18);
    Exit;
  B11530:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(11532); goto B11532 end;
  B11532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(11543); goto B11543 end else begin D.Step(11538); goto B11538 end;
  B11538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(11532); goto B11532 end;
  B11543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    begin D.Step(11550); goto B11550 end;
  B11550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(12)] := v1;
    D.ResultWord(44);
    PC := 11555;
    D.Enter(4,D.Frame^);
    Exit;
  B11555:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(11573); goto B11573 end else begin D.Step(11558); goto B11558 end;
  B11558:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalAddress(D.Target(4),3);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    PC := 11569;
    D.Enter(105,D.Frame^);
    Exit;
  B11569:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v1;
    begin D.Step(11573); goto B11573 end;
  B11573:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B11574, B11589, B11591, B11597, B11599, B11604, B11612, B11619;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11574: goto B11574;
      11589: goto B11589;
      11591: goto B11591;
      11597: goto B11597;
      11599: goto B11599;
      11604: goto B11604;
      11612: goto B11612;
      11619: goto B11619;
    else D.Trap('invalid continuation') end;
  B11574:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11589;
    D.Invoke(D.Target(5),11);
    Exit;
  B11589:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11599); goto B11599 end else begin D.Step(11591); goto B11591 end;
  B11591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(9)<32) and Odd(Cardinal(v2) shr (9 and 31)));
    if v3=0 then begin D.Step(11599); goto B11599 end else begin D.Step(11597); goto B11597 end;
  B11597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11599:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11604;
    D.Invoke(D.Target(7),1);
    Exit;
  B11604:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11612;
    D.Invoke(D.Target(5),12);
    Exit;
  B11612:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 11619;
    D.Invoke(D.Target(8),18);
    Exit;
  B11619:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B11621, B11631, B11634, B11638, B11646, B11649, B11653, B11655, B11663, B11674, B11675, B11678, B11683, B11694, B11695, B11708, B11711, B11721, B11724, B11731, B11738, B11741, B11744, B11749, B11755, B11763, B11771, B11779, B11782, B11791, B11796, B11804, B11809, B11815, B11820, B11830, B11835, B11841, B11843, B11848, B11850, B11853, B11861, B11866, B11874, B11879, B11885, B11889, B11897, B11899, B11910, B11916, B11922, B11929;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11621: goto B11621;
      11631: goto B11631;
      11634: goto B11634;
      11638: goto B11638;
      11646: goto B11646;
      11649: goto B11649;
      11653: goto B11653;
      11655: goto B11655;
      11663: goto B11663;
      11674: goto B11674;
      11675: goto B11675;
      11678: goto B11678;
      11683: goto B11683;
      11694: goto B11694;
      11695: goto B11695;
      11708: goto B11708;
      11711: goto B11711;
      11721: goto B11721;
      11724: goto B11724;
      11731: goto B11731;
      11738: goto B11738;
      11741: goto B11741;
      11744: goto B11744;
      11749: goto B11749;
      11755: goto B11755;
      11763: goto B11763;
      11771: goto B11771;
      11779: goto B11779;
      11782: goto B11782;
      11791: goto B11791;
      11796: goto B11796;
      11804: goto B11804;
      11809: goto B11809;
      11815: goto B11815;
      11820: goto B11820;
      11830: goto B11830;
      11835: goto B11835;
      11841: goto B11841;
      11843: goto B11843;
      11848: goto B11848;
      11850: goto B11850;
      11853: goto B11853;
      11861: goto B11861;
      11866: goto B11866;
      11874: goto B11874;
      11879: goto B11879;
      11885: goto B11885;
      11889: goto B11889;
      11897: goto B11897;
      11899: goto B11899;
      11910: goto B11910;
      11916: goto B11916;
      11922: goto B11922;
      11929: goto B11929;
    else D.Trap('invalid continuation') end;
  B11621:
    D.Reserve(4);
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 38);
    if v2=0 then begin D.Step(11638); goto B11638 end else begin D.Step(11631); goto B11631 end;
  B11631:
    PC := 11634;
    D.Invoke(D.Target(4),3);
    Exit;
  B11634:
    D.Words[D.Global(6)] := 0;
    begin D.Step(11655); goto B11655 end;
  B11638:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(11653); goto B11653 end else begin D.Step(11646); goto B11646 end;
  B11646:
    PC := 11649;
    D.Invoke(D.Target(4),3);
    Exit;
  B11649:
    D.Words[D.Global(6)] := 1;
    begin D.Step(11655); goto B11655 end;
  B11653:
    D.Words[D.Global(6)] := 2;
    begin D.Step(11655); goto B11655 end;
  B11655:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 56);
    if v2=0 then begin D.Step(11675); goto B11675 end else begin D.Step(11663); goto B11663 end;
  B11663:
    v1 := D.Pool()+531;
    v2 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11674;
    D.Invoke(D.Target(4),9);
    Exit;
  B11674:
    D.ReturnFrame();
    Exit;
  B11675:
    PC := 11678;
    D.Invoke(D.Target(4),3);
    Exit;
  B11678:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(11695); goto B11695 end else begin D.Step(11683); goto B11683 end;
  B11683:
    v1 := D.Pool()+532;
    v2 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11694;
    D.Invoke(D.Target(4),9);
    Exit;
  B11694:
    D.ReturnFrame();
    Exit;
  B11695:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 11708;
    D.Invoke(D.Target(4),2);
    Exit;
  B11708:
    PC := 11711;
    D.Invoke(D.Target(4),3);
    Exit;
  B11711:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 22);
    if v2=0 then begin D.Step(11741); goto B11741 end else begin D.Step(11721); goto B11721 end;
  B11721:
    PC := 11724;
    D.Invoke(D.Target(4),3);
    Exit;
  B11724:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(11738); goto B11738 end else begin D.Step(11731); goto B11731 end;
  B11731:
    v1 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 11738;
    D.Invoke(D.Target(4),3);
    Exit;
  B11738:
    D.ResultWord(23);
    PC := 11741;
    D.Enter(4,D.Frame^);
    Exit;
  B11741:
    D.ResultWord(18);
    PC := 11744;
    D.Enter(4,D.Frame^);
    Exit;
  B11744:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    PC := 11749;
    D.IndirectCall();
    Exit;
  B11749:
    v1 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 11755;
    D.Invoke(D.Target(5),1);
    Exit;
  B11755:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11763;
    D.Invoke(D.Target(5),6);
    Exit;
  B11763:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(68);
    PC := 11771;
    D.Invoke(D.Target(8),1);
    Exit;
  B11771:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v4);
    PC := 11779;
    D.Invoke(D.Target(5),3);
    Exit;
  B11779:
    PC := 11782;
    D.Invoke(D.Target(3),6);
    Exit;
  B11782:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(11804); goto B11804 end else begin D.Step(11791); goto B11791 end;
  B11791:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11796;
    D.Invoke(D.Target(7),1);
    Exit;
  B11796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(11815); goto B11815 end;
  B11804:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(11815); goto B11815 end else begin D.Step(11809); goto B11809 end;
  B11809:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(11815); goto B11815 end;
  B11815:
    v1 := D.Token(0,106);
    D.ResultWord(v1);
    PC := 11820;
    D.Enter(85,D.Frame^);
    Exit;
  B11820:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    D.Words[D.Global(12)] := 2147483520;
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.ResultWord(v5);
    PC := 11830;
    D.Enter(93,D.Frame^);
    Exit;
  B11830:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(11841); goto B11841 end end else begin D.Step(11835); goto B11835 end;
  B11835:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(11841); goto B11841 end;
  B11841:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11850); goto B11850 end else begin D.Step(11843); goto B11843 end;
  B11843:
    D.ResultWord(37);
    PC := 11848;
    D.Invoke(D.Target(4),5);
    Exit;
  B11848:
    begin D.Step(11866); goto B11866 end;
  B11850:
    PC := 11853;
    D.Invoke(D.Target(4),3);
    Exit;
  B11853:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 20);
    if v2=0 then begin D.Step(11866); goto B11866 end else begin D.Step(11861); goto B11861 end;
  B11861:
    D.ResultWord(20);
    PC := 11866;
    D.Invoke(D.Target(4),6);
    Exit;
  B11866:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    if v2=0 then begin D.Step(11879); goto B11879 end else begin D.Step(11874); goto B11874 end;
  B11874:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 11879;
    D.Invoke(D.Target(9),1);
    Exit;
  B11879:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11910); goto B11910 end else begin D.Step(11885); goto B11885 end;
  B11885:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11899); goto B11899 end else begin D.Step(11889); goto B11889 end;
  B11889:
    v1 := D.ExternalWord(D.Target(6),3);
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11897;
    D.IndirectCall();
    Exit;
  B11897:
    begin D.Step(11910); goto B11910 end;
  B11899:
    v1 := D.ExternalWord(D.Target(6),4);
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Global(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11910;
    D.IndirectCall();
    Exit;
  B11910:
    v1 := D.Token(0,86);
    D.ResultWord(v1);
    PC := 11916;
    D.Invoke(D.Target(5),5);
    Exit;
  B11916:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11929); goto B11929 end else begin D.Step(11922); goto B11922 end;
  B11922:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11929;
    D.Invoke(D.Target(7),2);
    Exit;
  B11929:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B11930, B11943, B11954, B11958, B11965, B11969, B11978, B11983;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11930: goto B11930;
      11943: goto B11943;
      11954: goto B11954;
      11958: goto B11958;
      11965: goto B11965;
      11969: goto B11969;
      11978: goto B11978;
      11983: goto B11983;
    else D.Trap('invalid continuation') end;
  B11930:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 11943;
    D.Invoke(D.Target(5),1);
    Exit;
  B11943:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11954;
    D.Invoke(D.Target(4),1);
    Exit;
  B11954:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 11958;
    D.Invoke(D.Target(5),6);
    Exit;
  B11958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(11969); goto B11969 end else begin D.Step(11965); goto B11965 end;
  B11965:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(11969); goto B11969 end;
  B11969:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=0 then begin D.Step(11983); goto B11983 end else begin D.Step(11978); goto B11978 end;
  B11978:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 6);
    begin D.Step(11983); goto B11983 end;
  B11983:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine110;
  label B11984, B11990, B11996, B12007;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      11984: goto B11984;
      11990: goto B11990;
      11996: goto B11996;
      12007: goto B12007;
    else D.Trap('invalid continuation') end;
  B11984:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11990;
    D.Invoke(D.Target(5),2);
    Exit;
  B11990:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11996;
    D.Invoke(D.Target(8),2);
    Exit;
  B11996:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 12007;
    D.Enter(109,v8);
    Exit;
  B12007:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B12008, B12021, B12033, B12038, B12043, B12047;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12008: goto B12008;
      12021: goto B12021;
      12033: goto B12033;
      12038: goto B12038;
      12043: goto B12043;
      12047: goto B12047;
    else D.Trap('invalid continuation') end;
  B12008:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 12021;
    D.Invoke(D.Target(5),1);
    Exit;
  B12021:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if v6=0 then begin D.Step(12038); goto B12038 end else begin D.Step(12033); goto B12033 end;
  B12033:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 6);
    begin D.Step(12038); goto B12038 end;
  B12038:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12043;
    D.Invoke(D.Target(4),1);
    Exit;
  B12043:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 12047;
    D.Invoke(D.Target(5),6);
    Exit;
  B12047:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine112;
  label B12048, B12065, B12077, B12081, B12088, B12095;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12048: goto B12048;
      12065: goto B12065;
      12077: goto B12077;
      12081: goto B12081;
      12088: goto B12088;
      12095: goto B12095;
    else D.Trap('invalid continuation') end;
  B12048:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 12065;
    D.Invoke(D.Target(5),1);
    Exit;
  B12065:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+4)] := 64;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12077;
    D.Invoke(D.Target(4),1);
    Exit;
  B12077:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 12081;
    D.Invoke(D.Target(5),6);
    Exit;
  B12081:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12088;
    D.Invoke(D.Target(8),19);
    Exit;
  B12088:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12095;
    D.Invoke(D.Target(8),3);
    Exit;
  B12095:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine113;
  label B12097, B12109, B12121, B12125, B12129, B12141, B12154, B12162, B12166, B12171, B12176, B12181, B12187;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      12097: goto B12097;
      12109: goto B12109;
      12121: goto B12121;
      12125: goto B12125;
      12129: goto B12129;
      12141: goto B12141;
      12154: goto B12154;
      12162: goto B12162;
      12166: goto B12166;
      12171: goto B12171;
      12176: goto B12176;
      12181: goto B12181;
      12187: goto B12187;
    else D.Trap('invalid continuation') end;
  B12097:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 12109;
    D.Invoke(D.Target(5),1);
    Exit;
  B12109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 528;
    v2 := D.Pool()+533;
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 12121;
    D.Invoke(D.Target(4),1);
    Exit;
  B12121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12125;
    D.Invoke(D.Target(5),6);
    Exit;
  B12125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12129;
    D.Invoke(D.Target(5),3);
    Exit;
  B12129:
    v1 := D.ExternalAddress(D.Target(5),16);
    v2 := D.Pool()+535;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(13);
    PC := 12141;
    D.Enter(110,v3);
    Exit;
  B12141:
    v1 := D.ExternalAddress(D.Target(5),15);
    v2 := D.Pool()+537;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(25);
    PC := 12154;
    D.Enter(110,v3);
    Exit;
  B12154:
    v1 := D.Pool()+539;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 12162;
    D.Enter(111,v2);
    Exit;
  B12162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(12166); goto B12166 end;
  B12166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12181); goto B12181 end else begin D.Step(12171); goto B12171 end;
  B12171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 12176;
    D.Invoke(D.Target(5),16);
    Exit;
  B12176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(12166); goto B12166 end;
  B12181:
    v1 := D.Token(0,86);
    D.ResultWord(v1);
    PC := 12187;
    D.Invoke(D.Target(5),5);
    Exit;
  B12187:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B12188, B12196, B12209, B12220, B12231, B12243, B12264, B12275, B12285, B12296, B12304, B12315, B12325, B12334, B12341, B12352, B12361, B12371, B12384, B12391, B12398, B12405, B12412, B12419, B12426, B12433, B12440, B12447, B12454, B12461, B12468, B12475, B12483, B12490, B12498, B12506, B12514, B12522, B12530, B12538;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12188: goto B12188;
      12196: goto B12196;
      12209: goto B12209;
      12220: goto B12220;
      12231: goto B12231;
      12243: goto B12243;
      12264: goto B12264;
      12275: goto B12275;
      12285: goto B12285;
      12296: goto B12296;
      12304: goto B12304;
      12315: goto B12315;
      12325: goto B12325;
      12334: goto B12334;
      12341: goto B12341;
      12352: goto B12352;
      12361: goto B12361;
      12371: goto B12371;
      12384: goto B12384;
      12391: goto B12391;
      12398: goto B12398;
      12405: goto B12405;
      12412: goto B12412;
      12419: goto B12419;
      12426: goto B12426;
      12433: goto B12433;
      12440: goto B12440;
      12447: goto B12447;
      12454: goto B12454;
      12461: goto B12461;
      12468: goto B12468;
      12475: goto B12475;
      12483: goto B12483;
      12490: goto B12490;
      12498: goto B12498;
      12506: goto B12506;
      12514: goto B12514;
      12522: goto B12522;
      12530: goto B12530;
      12538: goto B12538;
    else D.Trap('invalid continuation') end;
  B12188:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    PC := 12196;
    D.Enter(113,D.Frame^);
    Exit;
  B12196:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.ExternalAddress(D.Target(5),7);
    v2 := D.Pool()+540;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(13);
    PC := 12209;
    D.Enter(110,D.Frame^);
    Exit;
  B12209:
    v1 := D.ExternalAddress(D.Target(5),8);
    v2 := D.Pool()+542;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(13);
    PC := 12220;
    D.Enter(110,D.Frame^);
    Exit;
  B12220:
    v1 := D.ExternalAddress(D.Target(5),9);
    v2 := D.Pool()+545;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(10);
    PC := 12231;
    D.Enter(110,D.Frame^);
    Exit;
  B12231:
    v1 := D.ExternalAddress(D.Target(5),11);
    v2 := D.Pool()+547;
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(26);
    PC := 12243;
    D.Enter(110,D.Frame^);
    Exit;
  B12243:
    v1 := D.ExternalWord(D.Target(5),11);
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.ExternalWord(D.Target(5),11);
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    v3 := D.ExternalAddress(D.Target(5),12);
    v4 := D.Pool()+549;
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(14);
    PC := 12264;
    D.Enter(110,D.Frame^);
    Exit;
  B12264:
    v1 := D.ExternalAddress(D.Target(5),10);
    v2 := D.Pool()+551;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(9);
    PC := 12275;
    D.Enter(110,D.Frame^);
    Exit;
  B12275:
    v1 := D.Pool()+553;
    v2 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 12285;
    D.Enter(112,D.Frame^);
    Exit;
  B12285:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+555;
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 12296;
    D.Enter(112,D.Frame^);
    Exit;
  B12296:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalAddress(D.Target(5),13);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 12304;
    D.Invoke(D.Target(5),2);
    Exit;
  B12304:
    v1 := D.ExternalWord(D.Target(5),13);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 12315;
    D.Invoke(D.Target(5),27);
    Exit;
  B12315:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Global(12);
    v5 := D.ExternalWord(D.Target(5),13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12325;
    D.Invoke(D.Target(8),17);
    Exit;
  B12325:
    v1 := D.ExternalWord(D.Target(5),13);
    v2 := D.Pool()+557;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 12334;
    D.Enter(109,D.Frame^);
    Exit;
  B12334:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 12341;
    D.Invoke(D.Target(5),22);
    Exit;
  B12341:
    v1 := D.Argument();
    D.Words[D.ExternalAddress(D.Target(5),14)] := v1;
    v2 := D.Global(12);
    v3 := D.ExternalWord(D.Target(5),14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12352;
    D.Invoke(D.Target(8),9);
    Exit;
  B12352:
    v1 := D.ExternalWord(D.Target(5),14);
    v2 := D.Pool()+559;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 12361;
    D.Enter(109,D.Frame^);
    Exit;
  B12361:
    v1 := D.Pool()+561;
    v2 := D.ExternalWord(D.Target(5),15);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 12371;
    D.Enter(112,D.Frame^);
    Exit;
  B12371:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Pool()+562;
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(13);
    PC := 12384;
    D.Enter(111,D.Frame^);
    Exit;
  B12384:
    v1 := D.Pool()+563;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 12391;
    D.Enter(111,D.Frame^);
    Exit;
  B12391:
    v1 := D.Pool()+564;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2);
    PC := 12398;
    D.Enter(111,D.Frame^);
    Exit;
  B12398:
    v1 := D.Pool()+565;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(9);
    PC := 12405;
    D.Enter(111,D.Frame^);
    Exit;
  B12405:
    v1 := D.Pool()+567;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(11);
    PC := 12412;
    D.Enter(111,D.Frame^);
    Exit;
  B12412:
    v1 := D.Pool()+569;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(10);
    PC := 12419;
    D.Enter(111,D.Frame^);
    Exit;
  B12419:
    v1 := D.Pool()+571;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(7);
    PC := 12426;
    D.Enter(111,D.Frame^);
    Exit;
  B12426:
    v1 := D.Pool()+573;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(4);
    PC := 12433;
    D.Enter(111,D.Frame^);
    Exit;
  B12433:
    v1 := D.Pool()+575;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(5);
    PC := 12440;
    D.Enter(111,D.Frame^);
    Exit;
  B12440:
    v1 := D.Pool()+576;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(8);
    PC := 12447;
    D.Enter(111,D.Frame^);
    Exit;
  B12447:
    v1 := D.Pool()+577;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 12454;
    D.Enter(111,D.Frame^);
    Exit;
  B12454:
    v1 := D.Pool()+578;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(6);
    PC := 12461;
    D.Enter(111,D.Frame^);
    Exit;
  B12461:
    v1 := D.Pool()+579;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(12);
    PC := 12468;
    D.Enter(111,D.Frame^);
    Exit;
  B12468:
    v1 := D.Pool()+581;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(14);
    PC := 12475;
    D.Enter(111,D.Frame^);
    Exit;
  B12475:
    v1 := D.Pool()+582;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 12483;
    D.Enter(111,D.Frame^);
    Exit;
  B12483:
    v1 := D.Pool()+583;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(15);
    PC := 12490;
    D.Enter(111,D.Frame^);
    Exit;
  B12490:
    v1 := D.Pool()+584;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 12498;
    D.Enter(111,D.Frame^);
    Exit;
  B12498:
    v1 := D.Pool()+585;
    v2 := -(4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 12506;
    D.Enter(111,D.Frame^);
    Exit;
  B12506:
    v1 := D.Pool()+586;
    v2 := -(2);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 12514;
    D.Enter(111,D.Frame^);
    Exit;
  B12514:
    v1 := D.Pool()+588;
    v2 := -(5);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 12522;
    D.Enter(111,D.Frame^);
    Exit;
  B12522:
    v1 := D.Pool()+590;
    v2 := -(3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 12530;
    D.Enter(111,D.Frame^);
    Exit;
  B12530:
    v1 := D.Pool()+592;
    v2 := -(6);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 12538;
    D.Enter(111,D.Frame^);
    Exit;
  B12538:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine114;
  label B12539, B12565;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12539: goto B12539;
      12565: goto B12565;
    else D.Trap('invalid continuation') end;
  B12539:
    D.SaveValues();
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Pool()+594;
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(3),4);
    D.Store(v9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 12565;
    D.IndirectCall();
    Exit;
  B12565:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B12568, B12608, B12611, B12613, B12615, B12618, B12640, B12645, B12648, B12651;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      12568: goto B12568;
      12608: goto B12608;
      12611: goto B12611;
      12613: goto B12613;
      12615: goto B12615;
      12618: goto B12618;
      12640: goto B12640;
      12645: goto B12645;
      12648: goto B12648;
      12651: goto B12651;
    else D.Trap('invalid continuation') end;
  B12568:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v5;
    v6 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v6,0)] := Byte(0);
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(9)] := 1;
    D.Words[D.Global(10)] := 1;
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v7);
    PC := 12608;
    D.Invoke(D.Target(4),12);
    Exit;
  B12608:
    PC := 12611;
    D.Invoke(D.Target(5),37);
    Exit;
  B12611:
    PC := 12613;
    D.Enter(108,D.Frame^);
    Exit;
  B12613:
    PC := 12615;
    D.Enter(87,D.Frame^);
    Exit;
  B12615:
    PC := 12618;
    D.Invoke(D.Target(7),3);
    Exit;
  B12618:
    v1 := D.Token(4,2);
    D.Words[D.ExternalAddress(D.Target(6),8)] := v1;
    v2 := D.Token(0,114);
    D.Words[D.ExternalAddress(D.Target(6),10)] := v2;
    v3 := D.ExternalWord(D.Target(4),3);
    v4 := 40 and (v3);
    v5 := Ord(v4=0);
    D.Words[D.Global(14)] := v5;
    PC := 12640;
    D.Enter(107,D.Frame^);
    Exit;
  B12640:
    D.Words[D.Global(14)] := 1;
    PC := 12645;
    D.Invoke(D.Target(7),4);
    Exit;
  B12645:
    PC := 12648;
    D.Invoke(D.Target(5),38);
    Exit;
  B12648:
    PC := 12651;
    D.Invoke(D.Target(4),13);
    Exit;
  B12651:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B12652, B12681, B12689, B12694, B12696, B12704, B12709, B12711, B12713, B12721, B12732, B12733, B12736, B12741, B12752, B12753, B12762, B12765, B12773, B12776, B12783, B12786, B12789, B12792, B12800, B12806, B12808, B12818, B12821, B12826, B12830, B12832, B12841, B12847, B12850, B12853, B12859, B12866, B12870, B12878, B12881, B12887, B12896, B12902, B12904, B12906, B12913, B12919, B12921, B12923, B12932, B12935, B12937, B12940, B12942, B12945, B12948;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12652: goto B12652;
      12681: goto B12681;
      12689: goto B12689;
      12694: goto B12694;
      12696: goto B12696;
      12704: goto B12704;
      12709: goto B12709;
      12711: goto B12711;
      12713: goto B12713;
      12721: goto B12721;
      12732: goto B12732;
      12733: goto B12733;
      12736: goto B12736;
      12741: goto B12741;
      12752: goto B12752;
      12753: goto B12753;
      12762: goto B12762;
      12765: goto B12765;
      12773: goto B12773;
      12776: goto B12776;
      12783: goto B12783;
      12786: goto B12786;
      12789: goto B12789;
      12792: goto B12792;
      12800: goto B12800;
      12806: goto B12806;
      12808: goto B12808;
      12818: goto B12818;
      12821: goto B12821;
      12826: goto B12826;
      12830: goto B12830;
      12832: goto B12832;
      12841: goto B12841;
      12847: goto B12847;
      12850: goto B12850;
      12853: goto B12853;
      12859: goto B12859;
      12866: goto B12866;
      12870: goto B12870;
      12878: goto B12878;
      12881: goto B12881;
      12887: goto B12887;
      12896: goto B12896;
      12902: goto B12902;
      12904: goto B12904;
      12906: goto B12906;
      12913: goto B12913;
      12919: goto B12919;
      12921: goto B12921;
      12923: goto B12923;
      12932: goto B12932;
      12935: goto B12935;
      12937: goto B12937;
      12940: goto B12940;
      12942: goto B12942;
      12945: goto B12945;
      12948: goto B12948;
    else D.Trap('invalid continuation') end;
  B12652:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v3;
    v4 := D.Words[D.Global(4)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v5,0)] := Byte(0);
    D.Words[D.Global(7)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    PC := 12681;
    D.Invoke(D.Target(4),12);
    Exit;
  B12681:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 38);
    if v2=0 then begin D.Step(12696); goto B12696 end else begin D.Step(12689); goto B12689 end;
  B12689:
    D.Words[D.Global(6)] := 0;
    PC := 12694;
    D.Invoke(D.Target(4),3);
    Exit;
  B12694:
    begin D.Step(12713); goto B12713 end;
  B12696:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(12711); goto B12711 end else begin D.Step(12704); goto B12704 end;
  B12704:
    D.Words[D.Global(6)] := 1;
    PC := 12709;
    D.Invoke(D.Target(4),3);
    Exit;
  B12709:
    begin D.Step(12713); goto B12713 end;
  B12711:
    D.Words[D.Global(6)] := 2;
    begin D.Step(12713); goto B12713 end;
  B12713:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 56);
    if v2=0 then begin D.Step(12733); goto B12733 end else begin D.Step(12721); goto B12721 end;
  B12721:
    v1 := D.Pool()+595;
    v2 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12732;
    D.Invoke(D.Target(4),9);
    Exit;
  B12732:
    D.ReturnFrame();
    Exit;
  B12733:
    PC := 12736;
    D.Invoke(D.Target(4),3);
    Exit;
  B12736:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(12753); goto B12753 end else begin D.Step(12741); goto B12741 end;
  B12741:
    v1 := D.Pool()+596;
    v2 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12752;
    D.Invoke(D.Target(4),9);
    Exit;
  B12752:
    D.ReturnFrame();
    Exit;
  B12753:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12762;
    D.Invoke(D.Target(4),2);
    Exit;
  B12762:
    PC := 12765;
    D.Invoke(D.Target(4),3);
    Exit;
  B12765:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 22);
    if v2=0 then begin D.Step(12789); goto B12789 end else begin D.Step(12773); goto B12773 end;
  B12773:
    PC := 12776;
    D.Invoke(D.Target(4),3);
    Exit;
  B12776:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(12786); goto B12786 end else begin D.Step(12783); goto B12783 end;
  B12783:
    PC := 12786;
    D.Invoke(D.Target(4),3);
    Exit;
  B12786:
    D.ResultWord(23);
    PC := 12789;
    D.Enter(4,D.Frame^);
    Exit;
  B12789:
    D.ResultWord(18);
    PC := 12792;
    D.Enter(4,D.Frame^);
    Exit;
  B12792:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 52);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(12806); goto B12806 end end else begin D.Step(12800); goto B12800 end;
  B12800:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 49);
    D.ResultWord(v2);
    begin D.Step(12806); goto B12806 end;
  B12806:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12942); goto B12942 end else begin D.Step(12808); goto B12808 end;
  B12808:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 49);
    D.Words[D.Check(D.Frame^+9)] := v2;
    if v2=0 then begin D.Step(12850); goto B12850 end else begin D.Step(12818); goto B12818 end;
  B12818:
    PC := 12821;
    D.Invoke(D.Target(4),3);
    Exit;
  B12821:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(12832); goto B12832 end else begin D.Step(12826); goto B12826 end;
  B12826:
    D.ResultWord(0);
    PC := 12830;
    D.Invoke(D.Target(4),6);
    Exit;
  B12830:
    begin D.Step(12850); goto B12850 end;
  B12832:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12841;
    D.Invoke(D.Target(4),2);
    Exit;
  B12841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12847;
    D.IndirectCall();
    Exit;
  B12847:
    PC := 12850;
    D.Invoke(D.Target(4),3);
    Exit;
  B12850:
    D.ResultWord(52);
    PC := 12853;
    D.Enter(4,D.Frame^);
    Exit;
  B12853:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12921); goto B12921 end else begin D.Step(12859); goto B12859 end;
  B12859:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 12866;
    D.Invoke(D.Target(4),3);
    Exit;
  B12866:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12923); goto B12923 end else begin D.Step(12870); goto B12870 end;
  B12870:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(12906); goto B12906 end else begin D.Step(12878); goto B12878 end;
  B12878:
    PC := 12881;
    D.Invoke(D.Target(4),3);
    Exit;
  B12881:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12902); goto B12902 end else begin D.Step(12887); goto B12887 end;
  B12887:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12896;
    D.Invoke(D.Target(4),2);
    Exit;
  B12896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12902;
    D.IndirectCall();
    Exit;
  B12902:
    D.ResultWord(0);
    PC := 12904;
    D.Enter(4,D.Frame^);
    Exit;
  B12904:
    begin D.Step(12923); goto B12923 end;
  B12906:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12913;
    D.Invoke(D.Target(4),2);
    Exit;
  B12913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12919;
    D.IndirectCall();
    Exit;
  B12919:
    begin D.Step(12923); goto B12923 end;
  B12921:
    D.ResultWord(0);
    PC := 12923;
    D.Enter(4,D.Frame^);
    Exit;
  B12923:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 28);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12937); goto B12937 end else begin D.Step(12932); goto B12932 end;
  B12932:
    PC := 12935;
    D.Invoke(D.Target(4),3);
    Exit;
  B12935:
    begin D.Step(12853); goto B12853 end;
  B12937:
    D.ResultWord(18);
    PC := 12940;
    D.Enter(4,D.Frame^);
    Exit;
  B12940:
    begin D.Step(12792); goto B12792 end;
  B12942:
    PC := 12945;
    D.Invoke(D.Target(4),13);
    Exit;
  B12945:
    PC := 12948;
    D.Invoke(D.Target(3),11);
    Exit;
  B12948:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B12949, B12958;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12949: goto B12949;
      12958: goto B12958;
    else D.Trap('invalid continuation') end;
  B12949:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12958;
    D.Invoke(D.Target(4),9);
    Exit;
  B12958:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine115;
  label B12959, B12968, B12969, B12980, B12999, B13007, B13016, B13028, B13032, B13041, B13057, B13059, B13070;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12959: goto B12959;
      12968: goto B12968;
      12969: goto B12969;
      12980: goto B12980;
      12999: goto B12999;
      13007: goto B13007;
      13016: goto B13016;
      13028: goto B13028;
      13032: goto B13032;
      13041: goto B13041;
      13057: goto B13057;
      13059: goto B13059;
      13070: goto B13070;
    else D.Trap('invalid continuation') end;
  B12959:
    D.Reserve(1);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    if v2=0 then begin D.Step(12969); goto B12969 end else begin D.Step(12968); goto B12968 end;
  B12968:
    D.ReturnFrame();
    Exit;
  B12969:
    v1 := D.Pool()+597;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12980;
    D.Invoke(D.Target(3),1);
    Exit;
  B12980:
    v1 := D.Pool()+605;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),9);
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(4),10);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 12999;
    D.Invoke(D.Target(3),1);
    Exit;
  B12999:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13032); goto B13032 end else begin D.Step(13007); goto B13007 end;
  B13007:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 13016;
    D.Invoke(D.Target(4),2);
    Exit;
  B13016:
    v1 := D.Pool()+610;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 13028;
    D.Invoke(D.Target(3),1);
    Exit;
  B13028:
    D.Release(1);
    begin D.Step(13059); goto B13059 end;
  B13032:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 13041;
    D.Invoke(D.Target(4),11);
    Exit;
  B13041:
    v1 := D.Pool()+612;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(4),2);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 13057;
    D.Invoke(D.Target(3),1);
    Exit;
  B13057:
    D.Release(2);
    begin D.Step(13059); goto B13059 end;
  B13059:
    v1 := D.Pool()+615;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 13070;
    D.Invoke(D.Target(3),1);
    Exit;
  B13070:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B13071, B13108;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      13071: goto B13071;
      13108: goto B13108;
    else D.Trap('invalid continuation') end;
  B13071:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+624;
    D.ForwardWords(v1,v2,7);
    D.Words[D.Global(2)] := 663808;
    D.Words[D.Global(4)] := 663808;
    v3 := -(1);
    D.Words[D.Global(6)] := v3;
    D.Words[D.Global(7)] := 0;
    v4 := D.Token(0,115);
    D.ResultWord(v4);
    PC := 13108;
    D.Invoke(D.Target(3),7);
    Exit;
  B13108:
    D.Words[D.Global(14)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    464..479: Routine4;
    480..525: Routine5;
    527..544: Routine6;
    545..558: Routine7;
    563..660: Routine8;
    661..683: Routine9;
    684..746: Routine10;
    747..812: Routine12;
    813..962: Routine11;
    964..982: Routine13;
    983..1098: Routine14;
    1099..1111: Routine16;
    1115..1127: Routine17;
    1143..1218: Routine18;
    1219..1272: Routine20;
    1274..1333: Routine21;
    1346..1515: Routine22;
    1522..1792: Routine23;
    1809..2046: Routine19;
    2047..2059: Routine24;
    2060..2119: Routine26;
    2120..2211: Routine27;
    2212..2242: Routine28;
    2248..2289: Routine29;
    2290..2632: Routine25;
    2633..2703: Routine30;
    2704..2743: Routine31;
    2756..2782: Routine33;
    2783..2950: Routine34;
    2951..3008: Routine35;
    3009..3233: Routine36;
    3254..3280: Routine37;
    3281..3463: Routine32;
    3464..3508: Routine38;
    3509..3612: Routine39;
    3613..3694: Routine40;
    3715..3766: Routine42;
    3767..3837: Routine43;
    3838..3908: Routine44;
    3909..4292: Routine41;
    4293..4462: Routine45;
    4467..4559: Routine46;
    4576..4588: Routine47;
    4601..4635: Routine48;
    4648..4802: Routine49;
    4803..4829: Routine50;
    4830..4915: Routine51;
    4916..5081: Routine52;
    5098..5132: Routine53;
    5152..5197: Routine54;
    5198..5416: Routine55;
    5417..5467: Routine56;
    5469..5682: Routine57;
    5684..5969: Routine58;
    5970..6019: Routine15;
    6021..6035: Routine59;
    6036..6072: Routine61;
    6073..6156: Routine62;
    6169..6207: Routine63;
    6208..6276: Routine64;
    6277..6333: Routine65;
    6334..6492: Routine66;
    6496..6711: Routine67;
    6717..6849: Routine69;
    6850..6984: Routine68;
    6985..7208: Routine60;
    7209..7278: Routine70;
    7279..7359: Routine71;
    7360..7407: Routine72;
    7410..7451: Routine73;
    7452..7529: Routine75;
    7530..7677: Routine76;
    7678..7731: Routine77;
    7732..7816: Routine78;
    7817..7876: Routine81;
    7877..7997: Routine83;
    7998..8122: Routine82;
    8123..8236: Routine80;
    8237..8295: Routine79;
    8296..8510: Routine84;
    8511..8656: Routine74;
    8657..8842: Routine85;
    8843..8946: Routine86;
    8947..8981: Routine88;
    8982..9091: Routine87;
    9092..9154: Routine89;
    9164..9216: Routine91;
    9217..9260: Routine90;
    9261..9438: Routine92;
    9439..9556: Routine94;
    9557..9641: Routine96;
    9642..9662: Routine95;
    9663..9899: Routine97;
    9900..10092: Routine98;
    10093..10516: Routine99;
    10517..10776: Routine100;
    10778..10880: Routine101;
    10881..11037: Routine102;
    11038..11108: Routine103;
    11109..11284: Routine104;
    11285..11328: Routine105;
    11329..11573: Routine93;
    11574..11619: Routine106;
    11621..11929: Routine107;
    11930..11983: Routine109;
    11984..12007: Routine110;
    12008..12047: Routine111;
    12048..12095: Routine112;
    12097..12187: Routine113;
    12188..12538: Routine108;
    12539..12565: Routine114;
    12568..12651: Routine1;
    12652..12948: Routine2;
    12949..12958: Routine3;
    12959..13070: Routine115;
    13071..13108: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
