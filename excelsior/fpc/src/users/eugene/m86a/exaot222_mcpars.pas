unit ExAot222_mcPars;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/mcPars.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init222(var Image: TCodeModule);
procedure Run222(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init222(var Image: TCodeModule);
  const DataBytes: array[0..2995] of Byte = (
    109,99,80,97,114,115,0,0,26,5,0,0,34,5,0,0,34,5,0,0,34,5,0,0,34,5,0,0,12,5,0,0,
    34,5,0,0,34,5,0,0,34,5,0,0,34,5,0,0,34,5,0,0,34,5,0,0,34,5,0,0,19,5,0,0,
    65,68,82,0,72,73,71,72,0,0,0,0,65,68,82,0,72,73,71,72,0,0,0,0,166,7,0,0,166,7,0,0,
    118,7,0,0,166,7,0,0,152,7,0,0,123,7,0,0,128,7,0,0,140,7,0,0,147,7,0,0,163,7,0,0,
    157,7,0,0,82,69,83,73,90,69,0,0,212,9,0,0,7,10,0,0,132,9,0,0,87,9,0,0,80,9,0,0,
    66,9,0,0,67,10,0,0,73,9,0,0,58,9,0,0,200,15,0,0,89,16,0,0,109,16,0,0,113,15,0,0,
    189,16,0,0,149,16,0,0,113,15,0,0,169,16,0,0,129,16,0,0,25,16,0,0,39,16,0,0,32,16,0,0,
    46,16,0,0,67,16,0,0,221,15,0,0,60,16,0,0,53,16,0,0,162,19,0,0,104,19,0,0,126,19,0,0,
    115,19,0,0,137,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,
    221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,
    221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,153,19,0,0,221,19,0,0,167,19,0,0,
    221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,199,19,0,0,221,19,0,0,221,19,0,0,
    221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,
    221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,
    221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,221,19,0,0,175,19,0,0,203,20,0,0,
    175,20,0,0,51,21,0,0,51,21,0,0,136,20,0,0,136,20,0,0,51,21,0,0,51,21,0,0,51,21,0,0,
    51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,
    51,21,0,0,51,21,0,0,51,21,0,0,119,20,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,
    51,21,0,0,51,21,0,0,51,21,0,0,231,20,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,
    51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,
    51,21,0,0,51,21,0,0,51,21,0,0,0,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,
    51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,51,21,0,0,25,21,0,0,98,21,0,0,98,21,0,0,
    97,21,0,0,97,21,0,0,98,21,0,0,98,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,
    97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,
    97,21,0,0,97,21,0,0,98,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,
    97,21,0,0,97,21,0,0,98,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,
    97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,
    97,21,0,0,97,21,0,0,98,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,
    97,21,0,0,97,21,0,0,97,21,0,0,97,21,0,0,98,21,0,0,56,23,0,0,61,23,0,0,66,23,0,0,
    71,23,0,0,76,23,0,0,81,23,0,0,140,23,0,0,140,23,0,0,140,23,0,0,140,23,0,0,140,23,0,0,
    140,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,
    139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,
    139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,
    139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,
    139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,139,23,0,0,
    139,23,0,0,139,23,0,0,139,23,0,0,140,23,0,0,56,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,
    51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,
    51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,
    51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,56,28,0,0,56,28,0,0,56,28,0,0,
    51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,
    51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,
    51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,51,28,0,0,
    51,28,0,0,51,28,0,0,56,28,0,0,120,27,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,
    2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,
    2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,56,28,0,0,33,28,0,0,2,28,0,0,2,28,0,0,
    2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,
    2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,249,27,0,0,2,28,0,0,
    2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,56,28,0,0,56,28,0,0,56,28,0,0,
    216,27,0,0,2,28,0,0,245,27,0,0,2,28,0,0,2,28,0,0,124,27,0,0,2,28,0,0,2,28,0,0,
    2,28,0,0,194,27,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,
    2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,2,28,0,0,166,27,0,0,241,27,0,0,2,28,0,0,
    2,28,0,0,2,28,0,0,56,28,0,0,2,28,0,0,2,28,0,0,135,27,0,0,253,27,0,0,140,33,0,0,
    224,33,0,0,156,33,0,0,224,33,0,0,148,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,
    224,33,0,0,191,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,
    224,33,0,0,224,33,0,0,195,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,
    224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,
    224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,219,33,0,0,183,33,0,0,
    224,33,0,0,187,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,224,33,0,0,160,33,0,0,
    78,69,87,0,68,73,83,80,79,83,69,0,82,69,83,73,90,69,0,0,78,69,87,0,65,76,76,79,67,65,84,69,
    0,0,0,0,68,73,83,80,79,83,69,0,68,69,65,76,76,79,67,65,84,69,0,0,82,69,83,73,90,69,0,0,
    82,69,65,76,76,79,67,65,84,69,0,0,83,84,79,82,65,71,69,0,0,0,0,0,214,44,0,0,219,44,0,0,
    219,44,0,0,219,44,0,0,129,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,
    219,44,0,0,214,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,
    219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,163,44,0,0,219,44,0,0,219,44,0,0,
    219,44,0,0,219,44,0,0,219,44,0,0,176,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,
    219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,219,44,0,0,142,44,0,0,135,44,0,0,219,44,0,0,
    189,44,0,0,219,44,0,0,157,44,0,0,0,0,0,0,0,0,0,0,83,89,83,84,69,77,0,0,87,79,82,68,
    0,0,0,0,65,68,68,82,69,83,83,0,65,68,82,0,73,78,84,69,71,69,82,0,46,73,78,84,69,71,69,82,
    0,0,0,0,67,72,65,82,0,0,0,0,80,82,79,67,0,0,0,0,82,69,65,76,0,0,0,0,66,79,79,76,
    69,65,78,0,70,65,76,83,69,0,0,0,84,82,85,69,0,0,0,0,66,73,84,83,69,84,0,0,83,84,82,73,
    78,71,0,0,78,73,76,0,65,66,83,0,79,68,68,0,79,82,68,0,83,73,90,69,0,0,0,0,66,89,84,69,
    83,0,0,0,66,73,84,83,0,0,0,0,70,76,79,65,84,0,0,0,84,82,85,78,67,0,0,0,67,65,80,0,
    67,72,82,0,77,73,78,0,77,65,88,0,72,73,71,72,0,0,0,0,82,69,70,0,76,79,87,0,76,69,78,0,
    73,78,67,0,68,69,67,0,73,78,67,76,0,0,0,0,69,88,67,76,0,0,0,0,72,65,76,84,0,0,0,0,
    65,83,83,69,82,84,0,0,0,0,0,0,0,0,0,0,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,
    42,42,42,42,42,42,42,42,42,42,42,42,42,92,110,0,116,101,120,116,112,111,115,61,37,100,46,37,100,32,32,32,
    32,0,0,0,115,121,61,34,37,115,34,0,115,121,61,37,115,32,91,37,100,93,0,0,92,110,42,42,42,42,42,42,
    42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,42,92,110,0,0,0,77,111,100,117,
    108,97,32,88,80,32,118,49,46,49,32,47,48,49,45,77,97,114,45,57,49,47,0,0,241,50,0,0,21,49,0,0,
    85,49,0,0,119,50,0,0,204,1,0,0,220,1,0,0,11,2,0,0,29,2,0,0,47,2,0,0,145,2,0,0,
    168,2,0,0,41,3,0,0,231,2,0,0,192,3,0,0,211,3,0,0,102,23,0,0,71,4,0,0,87,4,0,0,
    115,4,0,0,13,7,0,0,191,4,0,0,246,4,0,0,62,5,0,0,238,5,0,0,0,8,0,0,243,8,0,0,
    13,8,0,0,73,8,0,0,165,8,0,0,201,8,0,0,74,10,0,0,145,10,0,0,231,12,0,0,197,10,0,0,
    224,10,0,0,157,11,0,0,215,11,0,0,204,12,0,0,158,13,0,0,203,13,0,0,50,14,0,0,89,15,0,0,
    151,14,0,0,203,14,0,0,18,15,0,0,217,16,0,0,135,17,0,0,244,17,0,0,13,18,0,0,60,18,0,0,
    215,18,0,0,242,18,0,0,72,19,0,0,254,19,0,0,52,20,0,0,98,20,0,0,61,21,0,0,113,21,0,0,
    72,22,0,0,153,23,0,0,93,27,0,0,168,23,0,0,205,23,0,0,45,24,0,0,84,24,0,0,153,24,0,0,
    210,24,0,0,116,25,0,0,214,26,0,0,81,26,0,0,61,28,0,0,131,28,0,0,212,28,0,0,6,29,0,0,
    83,33,0,0,48,29,0,0,126,29,0,0,18,30,0,0,72,30,0,0,65,32,0,0,207,31,0,0,157,30,0,0,
    82,31,0,0,217,30,0,0,124,32,0,0,229,33,0,0,159,34,0,0,42,35,0,0,7,35,0,0,152,35,0,0,
    21,36,0,0,224,35,0,0,65,36,0,0,91,44,0,0,243,36,0,0,196,37,0,0,111,37,0,0,217,37,0,0,
    198,38,0,0,135,39,0,0,47,41,0,0,52,42,0,0,155,42,0,0,56,43,0,0,127,43,0,0,47,44,0,0,
    80,45,0,0,127,45,0,0,182,47,0,0,180,46,0,0,234,46,0,0,2,47,0,0,42,47,0,0,91,47,0,0,
    129,50,0,0,5,0,0,0,16,0,0,0,3,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'mcPars'; Path := Name+'.pas';
    Pool := 630; Procs := 115; Code := Procs;
    Multi := 2; Extra := 32;
    Globals := 25; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 225;
    Imports[1].Target := 220;
    Imports[2].Target := 224;
    Imports[3].Target := 227;
    Imports[4].Target := 221;
    Imports[5].Target := 223;
    Imports[6].Target := 226;
    Imports[7].Target := 234;
    Imports[8].Target := 231;
  end end;

procedure Run222(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B460, B468, B472, B475;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      460: goto B460;
      468: goto B468;
      472: goto B472;
      475: goto B475;
    else D.Trap('invalid continuation') end;
  B460:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(472); goto B472 end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 472;
    D.Invoke(D.Target(4),6);
    Exit;
  B472:
    PC := 475;
    D.Invoke(D.Target(4),3);
    Exit;
  B475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B476, B480, B488, B489, B491, B496, B507, B512, B517, B518, B521;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      476: goto B476;
      480: goto B480;
      488: goto B488;
      489: goto B489;
      491: goto B491;
      496: goto B496;
      507: goto B507;
      512: goto B512;
      517: goto B517;
      518: goto B518;
      521: goto B521;
    else D.Trap('invalid continuation') end;
  B476:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(489); goto B489 end else begin D.Step(488); goto B488 end;
  B488:
    D.ReturnFrame();
    Exit;
  B489:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(491); goto B491 end;
  B491:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(512); goto B512 end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(512); goto B512 end else begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(491); goto B491 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(518); goto B518 end else begin D.Step(517); goto B517 end;
  B517:
    D.ReturnFrame();
    Exit;
  B518:
    PC := 521;
    D.Invoke(D.Target(4),3);
    Exit;
  B521:
    begin D.Step(480); goto B480 end;
  end;
  procedure Routine6;
  label B523, B535, B540;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      523: goto B523;
      535: goto B535;
      540: goto B540;
    else D.Trap('invalid continuation') end;
  B523:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(2228223) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(540); goto B540 end else begin D.Step(535); goto B535 end;
  B535:
    D.ResultWord(22);
    PC := 540;
    D.Invoke(D.Target(4),5);
    Exit;
  B540:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B541, B548, B554;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      541: goto B541;
      548: goto B548;
      554: goto B554;
    else D.Trap('invalid continuation') end;
  B541:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(554); goto B554 end else begin D.Step(548); goto B548 end;
  B548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 4);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B559, B569, B573, B576, B579, B586, B591, B598, B603, B624, B628, B630, B632, B634, B639, B644, B646, B651, B656;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      559: goto B559;
      569: goto B569;
      573: goto B573;
      576: goto B576;
      579: goto B579;
      586: goto B586;
      591: goto B591;
      598: goto B598;
      603: goto B603;
      624: goto B624;
      628: goto B628;
      630: goto B630;
      632: goto B632;
      634: goto B634;
      639: goto B639;
      644: goto B644;
      646: goto B646;
      651: goto B651;
      656: goto B656;
    else D.Trap('invalid continuation') end;
  B559:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(573); goto B573 end end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(579); goto B579 end else begin D.Step(576); goto B576 end;
  B576:
    D.Trap('TRAP 72');
    Exit;
  B579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(591); goto B591 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(603); goto B603 end else begin D.Step(598); goto B598 end;
  B598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(603); goto B603 end;
  B603:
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
    if v11<>0 then begin D.ResultWord(1); begin D.Step(630); goto B630 end end else begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(630); goto B630 end end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Argument();
    if v1=0 then begin D.Step(634); goto B634 end else begin D.Step(632); goto B632 end;
  B632:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.ResultWord(0); begin D.Step(644); goto B644 end end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(4098) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(656); goto B656 end end else begin D.Step(646); goto B646 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.ResultWord(0); begin D.Step(656); goto B656 end end else begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(4098) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(656); goto B656 end;
  B656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B657, B666, B671, B673, B674, B679;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      657: goto B657;
      666: goto B666;
      671: goto B671;
      673: goto B673;
      674: goto B674;
      679: goto B679;
    else D.Trap('invalid continuation') end;
  B657:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(671); goto B671 end end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 671;
    D.Enter(8,D.Frame^);
    Exit;
  B671:
    v1 := D.Argument();
    if v1=0 then begin D.Step(674); goto B674 end else begin D.Step(673); goto B673 end;
  B673:
    D.ReturnFrame();
    Exit;
  B674:
    D.ResultWord(19);
    PC := 679;
    D.Invoke(D.Target(4),5);
    Exit;
  B679:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B680, B693, B701, B708, B712, B714, B721, B728, B739, B742;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      680: goto B680;
      693: goto B693;
      701: goto B701;
      708: goto B708;
      712: goto B712;
      714: goto B714;
      721: goto B721;
      728: goto B728;
      739: goto B739;
      742: goto B742;
    else D.Trap('invalid continuation') end;
  B680:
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
    if v6=0 then begin D.Step(742); goto B742 end else begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(3346) shr (v2 and 31)));
    if v3=0 then begin D.Step(742); goto B742 end else begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(712); goto B712 end end else begin D.Step(708); goto B708 end;
  B708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(712); goto B712 end;
  B712:
    v1 := D.Argument();
    if v1=0 then begin D.Step(721); goto B721 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    begin D.Step(739); goto B739 end;
  B721:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 728;
    D.Invoke(D.Target(8),1);
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(742); goto B742 end;
  B742:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B743, B756, B757, B765, B770, B776, B783, B785, B786, B793, B795, B796, B801, B804, B808;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      743: goto B743;
      756: goto B756;
      757: goto B757;
      765: goto B765;
      770: goto B770;
      776: goto B776;
      783: goto B783;
      785: goto B785;
      786: goto B786;
      793: goto B793;
      795: goto B795;
      796: goto B796;
      801: goto B801;
      804: goto B804;
      808: goto B808;
    else D.Trap('invalid continuation') end;
  B743:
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
    if v7=0 then begin D.Step(757); goto B757 end else begin D.Step(756); goto B756 end;
  B756:
    D.ReturnFrame();
    Exit;
  B757:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(49152) shr (v2 and 31)));
    if v3=0 then begin D.Step(776); goto B776 end else begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 770;
    D.Enter(11,D.Frame^);
    Exit;
  B770:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>64) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B776:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),16);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(786); goto B786 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 785;
    D.Enter(6,D.Frame^);
    Exit;
  B785:
    D.ReturnFrame();
    Exit;
  B786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),16);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(796); goto B796 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 795;
    D.Enter(6,D.Frame^);
    Exit;
  B795:
    D.ReturnFrame();
    Exit;
  B796:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 801;
    D.Enter(8,D.Frame^);
    Exit;
  B801:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(808); goto B808 end else begin D.Step(804); goto B804 end;
  B804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 19;
    begin D.Step(808); goto B808 end;
  B808:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B809, B824, B831, B833, B836, B842, B849, B852, B857, B863, B868, B873, B884, B887, B900, B907, B918, B921, B926, B929, B934, B937, B942, B950, B955, B958;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      809: goto B809;
      824: goto B824;
      831: goto B831;
      833: goto B833;
      836: goto B836;
      842: goto B842;
      849: goto B849;
      852: goto B852;
      857: goto B857;
      863: goto B863;
      868: goto B868;
      873: goto B873;
      884: goto B884;
      887: goto B887;
      900: goto B900;
      907: goto B907;
      918: goto B918;
      921: goto B921;
      926: goto B926;
      929: goto B929;
      934: goto B934;
      937: goto B937;
      942: goto B942;
      950: goto B950;
      955: goto B955;
      958: goto B958;
    else D.Trap('invalid continuation') end;
  B809:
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
    if v7<>0 then begin D.ResultWord(1); begin D.Step(831); goto B831 end end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(49152) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(831); goto B831 end;
  B831:
    v1 := D.Argument();
    if v1=0 then begin D.Step(836); goto B836 end else begin D.Step(833); goto B833 end;
  B833:
    D.ResultWord(19);
    D.ReturnFrame();
    Exit;
  B836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(857); goto B857 end else begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 849;
    D.Enter(12,D.Frame^);
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(857); goto B857 end else begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>64) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(873); goto B873 end;
  B873:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := v5 and (3);
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(887); goto B887 end else begin D.Step(884); goto B884 end;
  B884:
    D.ResultWord(28);
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v6 = 18);
    if v7=0 then begin D.Step(929); goto B929 end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 18);
    if v3=0 then begin D.Step(926); goto B926 end else begin D.Step(907); goto B907 end;
  B907:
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
    PC := 918;
    D.Enter(12,D.Frame^);
    Exit;
  B918:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(942); goto B942 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>64) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B926:
    D.ResultWord(19);
    D.ReturnFrame();
    Exit;
  B929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 934;
    D.Enter(12,D.Frame^);
    Exit;
  B934:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(942); goto B942 end else begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>64) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B942:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(863); goto B863 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(958); goto B958 end else begin D.Step(955); goto B955 end;
  B955:
    D.ResultWord(27);
    D.ReturnFrame();
    Exit;
  B958:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B960, B967, B974, B978;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      960: goto B960;
      967: goto B967;
      974: goto B974;
      978: goto B978;
    else D.Trap('invalid continuation') end;
  B960:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 967;
    D.Enter(11,D.Frame^);
    Exit;
  B967:
    v1 := D.Argument();
    if (v1<0) or (v1>64) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(978); goto B978 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 978;
    D.Invoke(D.Target(4),5);
    Exit;
  B978:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B979, B988, B993, B995, B996, B1002, B1004, B1005, B1011, B1013, B1014, B1022, B1025, B1026, B1036, B1046, B1056, B1064, B1066, B1071, B1072, B1075, B1077, B1080, B1082, B1083, B1088, B1089, B1094;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      979: goto B979;
      988: goto B988;
      993: goto B993;
      995: goto B995;
      996: goto B996;
      1002: goto B1002;
      1004: goto B1004;
      1005: goto B1005;
      1011: goto B1011;
      1013: goto B1013;
      1014: goto B1014;
      1022: goto B1022;
      1025: goto B1025;
      1026: goto B1026;
      1036: goto B1036;
      1046: goto B1046;
      1056: goto B1056;
      1064: goto B1064;
      1066: goto B1066;
      1071: goto B1071;
      1072: goto B1072;
      1075: goto B1075;
      1077: goto B1077;
      1080: goto B1080;
      1082: goto B1082;
      1083: goto B1083;
      1088: goto B1088;
      1089: goto B1089;
      1094: goto B1094;
    else D.Trap('invalid continuation') end;
  B979:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(993); goto B993 end end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 993;
    D.Enter(8,D.Frame^);
    Exit;
  B993:
    v1 := D.Argument();
    if v1=0 then begin D.Step(996); goto B996 end else begin D.Step(995); goto B995 end;
  B995:
    D.ReturnFrame();
    Exit;
  B996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(1005); goto B1005 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1004;
    D.Enter(6,D.Frame^);
    Exit;
  B1004:
    D.ReturnFrame();
    Exit;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(1014); goto B1014 end else begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1013;
    D.Enter(6,D.Frame^);
    Exit;
  B1013:
    D.ReturnFrame();
    Exit;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(49152) shr (v2 and 31)));
    if v3=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1025;
    D.Enter(13,D.Frame^);
    Exit;
  B1025:
    D.ReturnFrame();
    Exit;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1441792) shr (v2 and 31)));
    if v3=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1441792) shr (v2 and 31)));
    if v3=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1046); goto B1046 end;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1310720) shr (v2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1064); goto B1064 end end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1310720) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(1064); goto B1064 end;
  B1064:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1072); goto B1072 end else begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1071;
    D.Enter(9,D.Frame^);
    Exit;
  B1071:
    D.ReturnFrame();
    Exit;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1075;
    D.Enter(7,D.Frame^);
    Exit;
  B1075:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1080;
    D.Enter(7,D.Frame^);
    Exit;
  B1080:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1083); goto B1083 end else begin D.Step(1082); goto B1082 end;
  B1082:
    D.ReturnFrame();
    Exit;
  B1083:
    D.ResultWord(19);
    PC := 1088;
    D.Invoke(D.Target(4),5);
    Exit;
  B1088:
    D.ReturnFrame();
    Exit;
  B1089:
    D.ResultWord(19);
    PC := 1094;
    D.Invoke(D.Target(4),5);
    Exit;
  B1094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1095, B1103, B1107;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1095: goto B1095;
      1103: goto B1103;
      1107: goto B1107;
    else D.Trap('invalid continuation') end;
  B1095:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1107;
    D.Invoke(D.Target(4),5);
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1111, B1123;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1111: goto B1111;
      1123: goto B1123;
    else D.Trap('invalid continuation') end;
  B1111:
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
    PC := 1123;
    D.Invoke(D.Target(8),1);
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1139, B1145, B1149, B1155, B1163, B1168, B1176, B1183, B1186, B1191, B1195, B1196, B1207, B1212, B1214;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1139: goto B1139;
      1145: goto B1145;
      1149: goto B1149;
      1155: goto B1155;
      1163: goto B1163;
      1168: goto B1168;
      1176: goto B1176;
      1183: goto B1183;
      1186: goto B1186;
      1191: goto B1191;
      1195: goto B1195;
      1196: goto B1196;
      1207: goto B1207;
      1212: goto B1212;
      1214: goto B1214;
    else D.Trap('invalid continuation') end;
  B1139:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),2);
    if v2=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1145); goto B1145 end;
  B1145:
    D.ResultWord(0);
    PC := 1149;
    D.Invoke(D.Target(4),6);
    Exit;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    PC := 1163;
    D.Invoke(D.Target(5),10);
    Exit;
  B1163:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    PC := 1168;
    D.Invoke(D.Target(4),3);
    Exit;
  B1168:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(1214); goto B1214 end else begin D.Step(1176); goto B1176 end;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 = 7);
    if v4=0 then begin D.Step(1214); goto B1214 end else begin D.Step(1183); goto B1183 end;
  B1183:
    PC := 1186;
    D.Invoke(D.Target(4),3);
    Exit;
  B1186:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1191); goto B1191 end;
  B1191:
    D.ResultWord(0);
    PC := 1195;
    D.Invoke(D.Target(4),6);
    Exit;
  B1195:
    D.ReturnFrame();
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1207;
    D.Invoke(D.Target(5),12);
    Exit;
  B1207:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    PC := 1212;
    D.Invoke(D.Target(4),3);
    Exit;
  B1212:
    begin D.Step(1168); goto B1168 end;
  B1214:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1215, B1224, B1229, B1238, B1246, B1256, B1258, B1263, B1268;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1215: goto B1215;
      1224: goto B1224;
      1229: goto B1229;
      1238: goto B1238;
      1246: goto B1246;
      1256: goto B1256;
      1258: goto B1258;
      1263: goto B1263;
      1268: goto B1268;
    else D.Trap('invalid continuation') end;
  B1215:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1224); goto B1224 end;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1268); goto B1268 end else begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 19);
    if v4=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1246); goto B1246 end;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.ExternalWord(D.Target(4),5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1256;
    D.Invoke(D.Target(5),11);
    Exit;
  B1256:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1224); goto B1224 end;
  B1268:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1270, B1289, B1292, B1299, B1306, B1313, B1314, B1319, B1322, B1329;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1270: goto B1270;
      1289: goto B1289;
      1292: goto B1292;
      1299: goto B1299;
      1306: goto B1306;
      1313: goto B1313;
      1314: goto B1314;
      1319: goto B1319;
      1322: goto B1322;
      1329: goto B1329;
    else D.Trap('invalid continuation') end;
  B1270:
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
    if v7=0 then begin D.Step(1313); goto B1313 end else begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(1322); goto B1322 end;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(1322); goto B1322 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),16);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(1322); goto B1322 end;
  B1313:
    v1 := D.Argument();
    begin D.Step(1314); goto B1314 end;
  B1314:
    D.ResultWord(19);
    PC := 1319;
    D.Invoke(D.Target(4),5);
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1322); goto B1322 end;
  B1322:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(67);
    PC := 1329;
    D.Invoke(D.Target(8),1);
    Exit;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v4)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1342, B1354, B1362, B1369, B1373, B1379, B1385, B1388, B1396, B1401, B1408, B1419, B1426, B1430, B1432, B1437, B1449, B1455, B1461, B1483, B1495, B1511;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1342: goto B1342;
      1354: goto B1354;
      1362: goto B1362;
      1369: goto B1369;
      1373: goto B1373;
      1379: goto B1379;
      1385: goto B1385;
      1388: goto B1388;
      1396: goto B1396;
      1401: goto B1401;
      1408: goto B1408;
      1419: goto B1419;
      1426: goto B1426;
      1430: goto B1430;
      1432: goto B1432;
      1437: goto B1437;
      1449: goto B1449;
      1455: goto B1455;
      1461: goto B1461;
      1483: goto B1483;
      1495: goto B1495;
      1511: goto B1511;
    else D.Trap('invalid continuation') end;
  B1342:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1354;
    D.Enter(15,D.Frame^);
    Exit;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(1408); goto B1408 end else begin D.Step(1362); goto B1362 end;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1369;
    D.Enter(10,D.Frame^);
    Exit;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1373;
    D.Enter(9,D.Frame^);
    Exit;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(19)<32) and Odd(Cardinal(v1) shr (19 and 31)));
    if v2=0 then begin D.Step(1437); goto B1437 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1401;
    D.Enter(17,D.Frame^);
    Exit;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    begin D.Step(1437); goto B1437 end;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1310720) shr (v3 and 31)));
    if v4=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1426;
    D.Enter(10,D.Frame^);
    Exit;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1430;
    D.Enter(9,D.Frame^);
    Exit;
  B1430:
    begin D.Step(1437); goto B1437 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1437;
    D.Enter(16,D.Frame^);
    Exit;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(62);
    PC := 1449;
    D.Invoke(D.Target(8),1);
    Exit;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(1495); goto B1495 end else begin D.Step(1455); goto B1455 end;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1495); goto B1495 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(5),15);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v7)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (5));
    D.ResultWord(v11);
    D.ResultWord(67);
    PC := 1483;
    D.Invoke(D.Target(8),1);
    Exit;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+4)] := v8;
    begin D.Step(1511); goto B1511 end;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    begin D.Step(1511); goto B1511 end;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and not (3);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1518, B1534, B1543, B1547, B1554, B1573, B1582, B1586, B1593, B1612, B1617, B1621, B1629, B1638, B1642, B1650, B1653, B1681, B1690, B1694, B1702, B1705, B1733, B1738, B1742, B1750, B1755, B1759, B1766, B1773, B1777, B1788;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1518: goto B1518;
      1534: goto B1534;
      1543: goto B1543;
      1547: goto B1547;
      1554: goto B1554;
      1573: goto B1573;
      1582: goto B1582;
      1586: goto B1586;
      1593: goto B1593;
      1612: goto B1612;
      1617: goto B1617;
      1621: goto B1621;
      1629: goto B1629;
      1638: goto B1638;
      1642: goto B1642;
      1650: goto B1650;
      1653: goto B1653;
      1681: goto B1681;
      1690: goto B1690;
      1694: goto B1694;
      1702: goto B1702;
      1705: goto B1705;
      1733: goto B1733;
      1738: goto B1738;
      1742: goto B1742;
      1750: goto B1750;
      1755: goto B1755;
      1759: goto B1759;
      1766: goto B1766;
      1773: goto B1773;
      1777: goto B1777;
      1788: goto B1788;
    else D.Trap('invalid continuation') end;
  B1518:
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
    if v6=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+16;
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1543;
    D.Invoke(D.Target(4),1);
    Exit;
  B1543:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 1554;
    D.Invoke(D.Target(8),1);
    Exit;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),15);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(5),15);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v6)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    D.ReturnFrame();
    Exit;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+17;
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1582;
    D.Invoke(D.Target(4),1);
    Exit;
  B1582:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(1612); goto B1612 end else begin D.Step(1586); goto B1586 end;
  B1586:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 1593;
    D.Invoke(D.Target(8),1);
    Exit;
  B1593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(5),7);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v6)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    D.ReturnFrame();
    Exit;
  B1612:
    D.ResultWord(49);
    PC := 1617;
    D.Invoke(D.Target(4),5);
    Exit;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 21);
    if v4=0 then begin D.Step(1742); goto B1742 end else begin D.Step(1629); goto B1629 end;
  B1629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+19;
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1638;
    D.Invoke(D.Target(4),1);
    Exit;
  B1638:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(1681); goto B1681 end else begin D.Step(1642); goto B1642 end;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 67);
    if v4=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1650); goto B1650 end;
  B1650:
    D.Trap('TRAP 72');
    Exit;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),15);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.ExternalWord(D.Target(5),15);
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v8)+2)] := 39;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v10)+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    D.Words[D.Check(Int64(v15)+5)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1681:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+20;
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1690;
    D.Invoke(D.Target(4),1);
    Exit;
  B1690:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(1733); goto B1733 end else begin D.Step(1694); goto B1694 end;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 67);
    if v4=0 then begin D.Step(1705); goto B1705 end else begin D.Step(1702); goto B1702 end;
  B1702:
    D.Trap('TRAP 72');
    Exit;
  B1705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.ExternalWord(D.Target(5),7);
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v8)+2)] := 33;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v10)+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    D.Words[D.Check(Int64(v15)+5)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1733:
    D.ResultWord(49);
    PC := 1738;
    D.Invoke(D.Target(4),5);
    Exit;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 19);
    if v4=0 then begin D.Step(1759); goto B1759 end else begin D.Step(1750); goto B1750 end;
  B1750:
    D.ResultWord(49);
    PC := 1755;
    D.Invoke(D.Target(4),5);
    Exit;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1766;
    D.Invoke(D.Target(5),12);
    Exit;
  B1766:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1773); goto B1773 end;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(63);
    PC := 1788;
    D.Invoke(D.Target(8),1);
    Exit;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1805, B1819, B1823, B1825, B1826, B1831, B1835, B1837, B1859, B1862, B1868, B1871, B1873, B1877, B1905, B1908, B1910, B1915, B1920, B1931, B1932, B1937, B1939, B1944, B1947, B1949, B1952, B1954, B1955, B1958, B1965, B1973, B1976, B1979, B1981, B1989, B1992, B1997, B2001, B2002, B2008, B2011, B2013, B2021, B2024, B2027, B2035, B2042, B2045, B2047;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1805: goto B1805;
      1819: goto B1819;
      1823: goto B1823;
      1825: goto B1825;
      1826: goto B1826;
      1831: goto B1831;
      1835: goto B1835;
      1837: goto B1837;
      1859: goto B1859;
      1862: goto B1862;
      1868: goto B1868;
      1871: goto B1871;
      1873: goto B1873;
      1877: goto B1877;
      1905: goto B1905;
      1908: goto B1908;
      1910: goto B1910;
      1915: goto B1915;
      1920: goto B1920;
      1931: goto B1931;
      1932: goto B1932;
      1937: goto B1937;
      1939: goto B1939;
      1944: goto B1944;
      1947: goto B1947;
      1949: goto B1949;
      1952: goto B1952;
      1954: goto B1954;
      1955: goto B1955;
      1958: goto B1958;
      1965: goto B1965;
      1973: goto B1973;
      1976: goto B1976;
      1979: goto B1979;
      1981: goto B1981;
      1989: goto B1989;
      1992: goto B1992;
      1997: goto B1997;
      2001: goto B2001;
      2002: goto B2002;
      2008: goto B2008;
      2011: goto B2011;
      2013: goto B2013;
      2021: goto B2021;
      2024: goto B2024;
      2027: goto B2027;
      2035: goto B2035;
      2042: goto B2042;
      2045: goto B2045;
      2047: goto B2047;
    else D.Trap('invalid continuation') end;
  B1805:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+22;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.ExternalWord(D.Target(4),2);
    if v3=0 then begin D.Step(1826); goto B1826 end else begin D.Step(1819); goto B1819 end;
  B1819:
    D.ResultWord(10);
    PC := 1823;
    D.Invoke(D.Target(4),5);
    Exit;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1825;
    D.Enter(15,D.Frame^);
    Exit;
  B1825:
    D.ReturnFrame();
    Exit;
  B1826:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1835;
    D.Enter(20,D.Frame^);
    Exit;
  B1835:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1837); goto B1837 end;
  B1837:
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
    PC := 1859;
    D.Invoke(D.Target(8),20);
    Exit;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1862;
    D.Enter(21,D.Frame^);
    Exit;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1868;
    D.Enter(23,D.Frame^);
    Exit;
  B1868:
    PC := 1871;
    D.Invoke(D.Target(4),3);
    Exit;
  B1871:
    begin D.Step(1965); goto B1965 end;
  B1873:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1877;
    D.Enter(18,D.Frame^);
    Exit;
  B1877:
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
    if v16=0 then begin D.Step(1954); goto B1954 end else begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1908:
    begin D.Step(1958); goto B1958 end;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1958); goto B1958 end;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1958); goto B1958 end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1931;
    D.Invoke(D.Target(8),20);
    Exit;
  B1931:
    D.ReturnFrame();
    Exit;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 1937;
    D.Enter(16,D.Frame^);
    Exit;
  B1937:
    begin D.Step(1958); goto B1958 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    D.ReturnFrame();
    Exit;
  B1944:
    D.Trap('TRAP 72');
    Exit;
  B1947:
    begin D.Step(1958); goto B1958 end;
  B1949:
    D.Trap('TRAP 72');
    Exit;
  B1952:
    begin D.Step(1958); goto B1958 end;
  B1954:
    v1 := D.Argument();
    begin D.Step(1955); goto B1955 end;
  B1955:
    D.Trap('TRAP 72');
    Exit;
  B1958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1965;
    D.Invoke(D.Target(8),20);
    Exit;
  B1965:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 19);
    if v2=0 then begin D.Step(1981); goto B1981 end else begin D.Step(1973); goto B1973 end;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1976;
    D.Enter(21,D.Frame^);
    Exit;
  B1976:
    PC := 1979;
    D.Invoke(D.Target(4),3);
    Exit;
  B1979:
    begin D.Step(1965); goto B1965 end;
  B1981:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(2013); goto B2013 end else begin D.Step(1989); goto B1989 end;
  B1989:
    PC := 1992;
    D.Invoke(D.Target(4),3);
    Exit;
  B1992:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(2002); goto B2002 end else begin D.Step(1997); goto B1997 end;
  B1997:
    D.ResultWord(0);
    PC := 2001;
    D.Invoke(D.Target(4),6);
    Exit;
  B2001:
    D.ReturnFrame();
    Exit;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2008;
    D.Enter(23,D.Frame^);
    Exit;
  B2008:
    PC := 2011;
    D.Invoke(D.Target(4),3);
    Exit;
  B2011:
    begin D.Step(1965); goto B1965 end;
  B2013:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 22);
    if v2=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2021); goto B2021 end;
  B2021:
    PC := 2024;
    D.Invoke(D.Target(4),3);
    Exit;
  B2024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2027;
    D.Enter(22,D.Frame^);
    Exit;
  B2027:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(2042); goto B2042 end else begin D.Step(2035); goto B2035 end;
  B2035:
    D.Words[D.ExternalAddress(D.Target(4),2)] := 22;
    begin D.Step(1965); goto B1965 end;
  B2042:
    D.ResultWord(23);
    PC := 2045;
    D.Enter(4,D.Frame^);
    Exit;
  B2045:
    begin D.Step(1965); goto B1965 end;
  B2047:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2048, B2055, B2060;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2048: goto B2048;
      2055: goto B2055;
      2060: goto B2060;
    else D.Trap('invalid continuation') end;
  B2048:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 3);
    if v4=0 then begin D.Step(2060); goto B2060 end else begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(52);
    PC := 2060;
    D.Enter(16,D.Frame^);
    Exit;
  B2060:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2061, B2071, B2074, B2080, B2092, B2100, B2103, B2105, B2109, B2114, B2120;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2061: goto B2061;
      2071: goto B2071;
      2074: goto B2074;
      2080: goto B2080;
      2092: goto B2092;
      2100: goto B2100;
      2103: goto B2103;
      2105: goto B2105;
      2109: goto B2109;
      2114: goto B2114;
      2120: goto B2120;
    else D.Trap('invalid continuation') end;
  B2061:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2071;
    D.Enter(19,D.Frame^);
    Exit;
  B2071:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2074;
    D.Enter(24,D.Frame^);
    Exit;
  B2074:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2080;
    D.Invoke(D.Target(8),2);
    Exit;
  B2080:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v7);
    PC := 2092;
    D.Invoke(D.Target(5),19);
    Exit;
  B2092:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(2120); goto B2120 end else begin D.Step(2100); goto B2100 end;
  B2100:
    PC := 2103;
    D.Invoke(D.Target(4),3);
    Exit;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2105;
    D.Enter(15,D.Frame^);
    Exit;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2109;
    D.Enter(10,D.Frame^);
    Exit;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2114;
    D.Enter(9,D.Frame^);
    Exit;
  B2114:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+6)] := v5;
    begin D.Step(2120); goto B2120 end;
  B2120:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2121, B2131, B2134, B2140, B2149, B2151, B2169, B2174, B2175, B2180, B2186, B2194, B2198, B2200, B2205, B2212;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2121: goto B2121;
      2131: goto B2131;
      2134: goto B2134;
      2140: goto B2140;
      2149: goto B2149;
      2151: goto B2151;
      2169: goto B2169;
      2174: goto B2174;
      2175: goto B2175;
      2180: goto B2180;
      2186: goto B2186;
      2194: goto B2194;
      2198: goto B2198;
      2200: goto B2200;
      2205: goto B2205;
      2212: goto B2212;
    else D.Trap('invalid continuation') end;
  B2121:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 2131;
    D.Enter(19,D.Frame^);
    Exit;
  B2131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2134;
    D.Enter(24,D.Frame^);
    Exit;
  B2134:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2140;
    D.Invoke(D.Target(8),2);
    Exit;
  B2140:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    D.ResultWord(28);
    PC := 2149;
    D.Enter(4,D.Frame^);
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2151;
    D.Enter(15,D.Frame^);
    Exit;
  B2151:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord((Cardinal(v8)<32) and Odd(Cardinal(65568) shr (v8 and 31)));
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(2175); goto B2175 end else begin D.Step(2169); goto B2169 end;
  B2169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 2174;
    D.Enter(16,D.Frame^);
    Exit;
  B2174:
    D.ReturnFrame();
    Exit;
  B2175:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2180;
    D.Enter(10,D.Frame^);
    Exit;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2186;
    D.Enter(9,D.Frame^);
    Exit;
  B2186:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2198); goto B2198 end end else begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(2198); goto B2198 end;
  B2198:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2212); goto B2212 end else begin D.Step(2200); goto B2200 end;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2205;
    D.Enter(17,D.Frame^);
    Exit;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v6;
    begin D.Step(2212); goto B2212 end;
  B2212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2213, B2222, B2226, B2228, B2234, B2240, B2243;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2213: goto B2213;
      2222: goto B2222;
      2226: goto B2226;
      2228: goto B2228;
      2234: goto B2234;
      2240: goto B2240;
      2243: goto B2243;
    else D.Trap('invalid continuation') end;
  B2213:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2226); goto B2226 end end else begin D.Step(2222); goto B2222 end;
  B2222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(2226); goto B2226 end;
  B2226:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2234); goto B2234 end else begin D.Step(2228); goto B2228 end;
  B2228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(62);
    D.ResultWord(v1);
    PC := 2234;
    D.Invoke(D.Target(4),7);
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2243); goto B2243 end else begin D.Step(2240); goto B2240 end;
  B2240:
    D.Trap('TRAP 72');
    Exit;
  B2243:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2249, B2262, B2273, B2276, B2279, B2285, B2290;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2249: goto B2249;
      2262: goto B2262;
      2273: goto B2273;
      2276: goto B2276;
      2279: goto B2279;
      2285: goto B2285;
      2290: goto B2290;
    else D.Trap('invalid continuation') end;
  B2249:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2262;
    D.Invoke(D.Target(4),1);
    Exit;
  B2262:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2273;
    D.Invoke(D.Target(5),11);
    Exit;
  B2273:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2279); goto B2279 end else begin D.Step(2276); goto B2276 end;
  B2276:
    D.Trap('TRAP 72');
    Exit;
  B2279:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2285;
    D.Invoke(D.Target(8),20);
    Exit;
  B2285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2290;
    D.Enter(28,v3);
    Exit;
  B2290:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2291, B2309, B2315, B2324, B2327, B2335, B2337, B2342, B2345, B2346, B2349, B2359, B2362, B2367, B2370, B2375, B2377, B2382, B2384, B2389, B2391, B2393, B2399, B2405, B2418, B2421, B2423, B2429, B2436, B2439, B2442, B2448, B2460, B2466, B2468, B2476, B2484, B2487, B2489, B2494, B2500, B2505, B2507, B2509, B2514, B2516, B2519, B2522, B2528, B2540, B2546, B2548, B2556, B2558, B2560, B2565, B2567, B2570, B2573, B2579, B2592, B2597, B2600, B2602, B2607, B2613, B2624, B2626, B2627, B2630, B2633;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2291: goto B2291;
      2309: goto B2309;
      2315: goto B2315;
      2324: goto B2324;
      2327: goto B2327;
      2335: goto B2335;
      2337: goto B2337;
      2342: goto B2342;
      2345: goto B2345;
      2346: goto B2346;
      2349: goto B2349;
      2359: goto B2359;
      2362: goto B2362;
      2367: goto B2367;
      2370: goto B2370;
      2375: goto B2375;
      2377: goto B2377;
      2382: goto B2382;
      2384: goto B2384;
      2389: goto B2389;
      2391: goto B2391;
      2393: goto B2393;
      2399: goto B2399;
      2405: goto B2405;
      2418: goto B2418;
      2421: goto B2421;
      2423: goto B2423;
      2429: goto B2429;
      2436: goto B2436;
      2439: goto B2439;
      2442: goto B2442;
      2448: goto B2448;
      2460: goto B2460;
      2466: goto B2466;
      2468: goto B2468;
      2476: goto B2476;
      2484: goto B2484;
      2487: goto B2487;
      2489: goto B2489;
      2494: goto B2494;
      2500: goto B2500;
      2505: goto B2505;
      2507: goto B2507;
      2509: goto B2509;
      2514: goto B2514;
      2516: goto B2516;
      2519: goto B2519;
      2522: goto B2522;
      2528: goto B2528;
      2540: goto B2540;
      2546: goto B2546;
      2548: goto B2548;
      2556: goto B2556;
      2558: goto B2558;
      2560: goto B2560;
      2565: goto B2565;
      2567: goto B2567;
      2570: goto B2570;
      2573: goto B2573;
      2579: goto B2579;
      2592: goto B2592;
      2597: goto B2597;
      2600: goto B2600;
      2602: goto B2602;
      2607: goto B2607;
      2613: goto B2613;
      2624: goto B2624;
      2626: goto B2626;
      2627: goto B2627;
      2630: goto B2630;
      2633: goto B2633;
    else D.Trap('invalid continuation') end;
  B2291:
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
    if v8=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2309); goto B2309 end;
  B2309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(89);
    PC := 2315;
    D.Invoke(D.Target(8),2);
    Exit;
  B2315:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(2633); goto B2633 end else begin D.Step(2324); goto B2324 end;
  B2324:
    PC := 2327;
    D.Invoke(D.Target(4),3);
    Exit;
  B2327:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(2342); goto B2342 end else begin D.Step(2335); goto B2335 end;
  B2335:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2337;
    D.Enter(15,D.Frame^);
    Exit;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    begin D.Step(2342); goto B2342 end;
  B2342:
    D.ResultWord(25);
    PC := 2345;
    D.Enter(4,D.Frame^);
    Exit;
  B2345:
    D.ReturnFrame();
    Exit;
  B2346:
    D.ResultWord(24);
    PC := 2349;
    D.Enter(4,D.Frame^);
    Exit;
  B2349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2626); goto B2626 end else begin D.Step(2359); goto B2359 end;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(85);
    PC := 2367;
    D.Enter(26,D.Frame^);
    Exit;
  B2367:
    begin D.Step(2630); goto B2630 end;
  B2370:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(86);
    PC := 2375;
    D.Enter(26,D.Frame^);
    Exit;
  B2375:
    begin D.Step(2630); goto B2630 end;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 2382;
    D.Enter(27,D.Frame^);
    Exit;
  B2382:
    begin D.Step(2630); goto B2630 end;
  B2384:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(82);
    PC := 2389;
    D.Enter(27,D.Frame^);
    Exit;
  B2389:
    begin D.Step(2630); goto B2630 end;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2393;
    D.Enter(15,D.Frame^);
    Exit;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2399;
    D.Enter(9,D.Frame^);
    Exit;
  B2399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(88);
    PC := 2405;
    D.Invoke(D.Target(8),2);
    Exit;
  B2405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := Ord(v5 = 28);
    if v6=0 then begin D.Step(2630); goto B2630 end else begin D.Step(2418); goto B2418 end;
  B2418:
    PC := 2421;
    D.Invoke(D.Target(4),3);
    Exit;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2423;
    D.Enter(15,D.Frame^);
    Exit;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2429;
    D.Invoke(D.Target(5),19);
    Exit;
  B2429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    begin D.Step(2630); goto B2630 end;
  B2436:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2439;
    D.Enter(19,D.Frame^);
    Exit;
  B2439:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2442;
    D.Enter(24,D.Frame^);
    Exit;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(90);
    PC := 2448;
    D.Invoke(D.Target(8),2);
    Exit;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 = 12);
    if v8=0 then begin D.Step(2468); goto B2468 end else begin D.Step(2460); goto B2460 end;
  B2460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2466;
    D.Enter(28,D.Frame^);
    Exit;
  B2466:
    begin D.Step(2630); goto B2630 end;
  B2468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 20);
    if v4=0 then begin D.Step(2509); goto B2509 end else begin D.Step(2476); goto B2476 end;
  B2476:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(2505); goto B2505 end else begin D.Step(2484); goto B2484 end;
  B2484:
    PC := 2487;
    D.Invoke(D.Target(4),3);
    Exit;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2489;
    D.Enter(15,D.Frame^);
    Exit;
  B2489:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2494;
    D.Enter(10,D.Frame^);
    Exit;
  B2494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2500;
    D.Enter(9,D.Frame^);
    Exit;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    begin D.Step(2505); goto B2505 end;
  B2505:
    PC := 2507;
    D.Enter(29,D.Frame^);
    Exit;
  B2507:
    begin D.Step(2630); goto B2630 end;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 2514;
    D.Enter(16,D.Frame^);
    Exit;
  B2514:
    begin D.Step(2630); goto B2630 end;
  B2516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2519;
    D.Enter(19,D.Frame^);
    Exit;
  B2519:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2522;
    D.Enter(24,D.Frame^);
    Exit;
  B2522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(91);
    PC := 2528;
    D.Invoke(D.Target(8),2);
    Exit;
  B2528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 = 12);
    if v8=0 then begin D.Step(2548); goto B2548 end else begin D.Step(2540); goto B2540 end;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2546;
    D.Enter(28,D.Frame^);
    Exit;
  B2546:
    begin D.Step(2630); goto B2630 end;
  B2548:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 20);
    if v4=0 then begin D.Step(2560); goto B2560 end else begin D.Step(2556); goto B2556 end;
  B2556:
    PC := 2558;
    D.Enter(29,D.Frame^);
    Exit;
  B2558:
    begin D.Step(2630); goto B2630 end;
  B2560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 2565;
    D.Enter(16,D.Frame^);
    Exit;
  B2565:
    begin D.Step(2630); goto B2630 end;
  B2567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2570;
    D.Enter(19,D.Frame^);
    Exit;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2573;
    D.Enter(24,D.Frame^);
    Exit;
  B2573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(92);
    PC := 2579;
    D.Invoke(D.Target(8),2);
    Exit;
  B2579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 <> 20);
    if v8=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 2597;
    D.Enter(16,D.Frame^);
    Exit;
  B2597:
    D.ResultWord(28);
    PC := 2600;
    D.Enter(4,D.Frame^);
    Exit;
  B2600:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2602;
    D.Enter(15,D.Frame^);
    Exit;
  B2602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2607;
    D.Enter(10,D.Frame^);
    Exit;
  B2607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2613;
    D.Enter(9,D.Frame^);
    Exit;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2624;
    D.Enter(28,D.Frame^);
    Exit;
  B2624:
    begin D.Step(2630); goto B2630 end;
  B2626:
    v1 := D.Argument();
    begin D.Step(2627); goto B2627 end;
  B2627:
    D.Trap('TRAP 72');
    Exit;
  B2630:
    D.ResultWord(25);
    PC := 2633;
    D.Enter(4,D.Frame^);
    Exit;
  B2633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2634, B2652, B2663, B2675, B2687, B2695, B2704;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2634: goto B2634;
      2652: goto B2652;
      2663: goto B2663;
      2675: goto B2675;
      2687: goto B2687;
      2695: goto B2695;
      2704: goto B2704;
    else D.Trap('invalid continuation') end;
  B2634:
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
    PC := 2652;
    D.Invoke(D.Target(5),27);
    Exit;
  B2652:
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
    PC := 2663;
    D.Invoke(D.Target(8),12);
    Exit;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 2675;
    D.Invoke(D.Target(8),19);
    Exit;
  B2675:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2687;
    D.Invoke(D.Target(8),19);
    Exit;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2695;
    D.Invoke(D.Target(5),21);
    Exit;
  B2695:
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
    PC := 2704;
    D.Invoke(D.Target(8),8);
    Exit;
  B2704:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2705, B2717, B2725, B2744;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2705: goto B2705;
      2717: goto B2717;
      2725: goto B2725;
      2744: goto B2744;
    else D.Trap('invalid continuation') end;
  B2705:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(68);
    PC := 2717;
    D.Invoke(D.Target(8),1);
    Exit;
  B2717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 2725;
    D.Enter(30,D.Frame^);
    Exit;
  B2725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v5)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (6));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v11);
    PC := 2744;
    D.Invoke(D.Target(8),19);
    Exit;
  B2744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2757, B2768, B2771, B2773, B2780, B2783;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2757: goto B2757;
      2768: goto B2768;
      2771: goto B2771;
      2773: goto B2773;
      2780: goto B2780;
      2783: goto B2783;
    else D.Trap('invalid continuation') end;
  B2757:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 = 17);
    if v5=0 then begin D.ResultWord(0); begin D.Step(2783); goto B2783 end end else begin D.Step(2768); goto B2768 end;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 2771;
    D.Enter(7,D.Frame^);
    Exit;
  B2771:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2783); goto B2783 end end else begin D.Step(2773); goto B2773 end;
  B2773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 17);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2783); goto B2783 end end else begin D.Step(2780); goto B2780 end;
  B2780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 2783;
    D.Enter(7,D.Frame^);
    Exit;
  B2783:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2784, B2796, B2805, B2816, B2821, B2822, B2834, B2839, B2840, B2847, B2848, B2856, B2859, B2869, B2874, B2875, B2880, B2881, B2889, B2892, B2893, B2901, B2910, B2919, B2920, B2929, B2934, B2935, B2941, B2946, B2947, B2953, B2960, B2962, B2963, B2967, B2972;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2784: goto B2784;
      2796: goto B2796;
      2805: goto B2805;
      2816: goto B2816;
      2821: goto B2821;
      2822: goto B2822;
      2834: goto B2834;
      2839: goto B2839;
      2840: goto B2840;
      2847: goto B2847;
      2848: goto B2848;
      2856: goto B2856;
      2859: goto B2859;
      2869: goto B2869;
      2874: goto B2874;
      2875: goto B2875;
      2880: goto B2880;
      2881: goto B2881;
      2889: goto B2889;
      2892: goto B2892;
      2893: goto B2893;
      2901: goto B2901;
      2910: goto B2910;
      2919: goto B2919;
      2920: goto B2920;
      2929: goto B2929;
      2934: goto B2934;
      2935: goto B2935;
      2941: goto B2941;
      2946: goto B2946;
      2947: goto B2947;
      2953: goto B2953;
      2960: goto B2960;
      2962: goto B2962;
      2963: goto B2963;
      2967: goto B2967;
      2972: goto B2972;
    else D.Trap('invalid continuation') end;
  B2784:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 18);
    if v6=0 then begin D.Step(2848); goto B2848 end else begin D.Step(2796); goto B2796 end;
  B2796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),16);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2822); goto B2822 end else begin D.Step(2805); goto B2805 end;
  B2805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(2228223) shr (v3 and 31)));
    if v4=0 then begin D.Step(2972); goto B2972 end else begin D.Step(2816); goto B2816 end;
  B2816:
    D.ResultWord(19);
    PC := 2821;
    D.Invoke(D.Target(4),5);
    Exit;
  B2821:
    D.ReturnFrame();
    Exit;
  B2822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2840); goto B2840 end else begin D.Step(2834); goto B2834 end;
  B2834:
    D.ResultWord(19);
    PC := 2839;
    D.Invoke(D.Target(4),5);
    Exit;
  B2839:
    D.ReturnFrame();
    Exit;
  B2840:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2847;
    D.Enter(9,D.Frame^);
    Exit;
  B2847:
    D.ReturnFrame();
    Exit;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.ExternalWord(D.Target(5),16);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2881); goto B2881 end else begin D.Step(2856); goto B2856 end;
  B2856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2859;
    D.Enter(6,D.Frame^);
    Exit;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord((Cardinal(0)<32) and Odd(Cardinal(v5) shr (0 and 31)));
    if v6=0 then begin D.Step(2875); goto B2875 end else begin D.Step(2869); goto B2869 end;
  B2869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 2874;
    D.Enter(17,D.Frame^);
    Exit;
  B2874:
    D.ReturnFrame();
    Exit;
  B2875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 2880;
    D.Enter(17,D.Frame^);
    Exit;
  B2880:
    D.ReturnFrame();
    Exit;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),16);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2893); goto B2893 end else begin D.Step(2889); goto B2889 end;
  B2889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2892;
    D.Enter(6,D.Frame^);
    Exit;
  B2892:
    D.ReturnFrame();
    Exit;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(2920); goto B2920 end else begin D.Step(2901); goto B2901 end;
  B2901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),16);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2920); goto B2920 end else begin D.Step(2910); goto B2910 end;
  B2910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(30);
    PC := 2919;
    D.Enter(17,D.Frame^);
    Exit;
  B2919:
    D.ReturnFrame();
    Exit;
  B2920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(49152) shr (v3 and 31)));
    if v4=0 then begin D.Step(2935); goto B2935 end else begin D.Step(2929); goto B2929 end;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2934;
    D.Enter(13,D.Frame^);
    Exit;
  B2934:
    D.ReturnFrame();
    Exit;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(2947); goto B2947 end else begin D.Step(2941); goto B2941 end;
  B2941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2946;
    D.Enter(9,D.Frame^);
    Exit;
  B2946:
    D.ReturnFrame();
    Exit;
  B2947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2963); goto B2963 end else begin D.Step(2953); goto B2953 end;
  B2953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2960;
    D.Enter(33,v5);
    Exit;
  B2960:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2963); goto B2963 end else begin D.Step(2962); goto B2962 end;
  B2962:
    D.ReturnFrame();
    Exit;
  B2963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2967;
    D.Enter(10,D.Frame^);
    Exit;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2972;
    D.Enter(9,D.Frame^);
    Exit;
  B2972:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2973, B2987, B2990, B3002, B3007, B3009, B3014, B3025, B3030;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2973: goto B2973;
      2987: goto B2987;
      2990: goto B2990;
      3002: goto B3002;
      3007: goto B3007;
      3009: goto B3009;
      3014: goto B3014;
      3025: goto B3025;
      3030: goto B3030;
    else D.Trap('invalid continuation') end;
  B2973:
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
    if v6=0 then begin D.Step(2990); goto B2990 end else begin D.Step(2987); goto B2987 end;
  B2987:
    D.Trap('TRAP 72');
    Exit;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(49152) shr (v4 and 31)));
    if v5=0 then begin D.Step(3009); goto B3009 end else begin D.Step(3002); goto B3002 end;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3007;
    D.Enter(13,D.Frame^);
    Exit;
  B3007:
    begin D.Step(3014); goto B3014 end;
  B3009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3014;
    D.Enter(9,D.Frame^);
    Exit;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord((Cardinal(0)<32) and Odd(Cardinal(v5) shr (0 and 31)));
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(3030); goto B3030 end else begin D.Step(3025); goto B3025 end;
  B3025:
    D.ResultWord(28);
    PC := 3030;
    D.Invoke(D.Target(4),5);
    Exit;
  B3030:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3031, B3055, B3069, B3078, B3084, B3087, B3090, B3096, B3101, B3103, B3105, B3111, B3115, B3120, B3129, B3130, B3138, B3146, B3150, B3152, B3158, B3164, B3167, B3170, B3174, B3180, B3185, B3187, B3194, B3204, B3222, B3225, B3227, B3230, B3235, B3245, B3255;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3031: goto B3031;
      3055: goto B3055;
      3069: goto B3069;
      3078: goto B3078;
      3084: goto B3084;
      3087: goto B3087;
      3090: goto B3090;
      3096: goto B3096;
      3101: goto B3101;
      3103: goto B3103;
      3105: goto B3105;
      3111: goto B3111;
      3115: goto B3115;
      3120: goto B3120;
      3129: goto B3129;
      3130: goto B3130;
      3138: goto B3138;
      3146: goto B3146;
      3150: goto B3150;
      3152: goto B3152;
      3158: goto B3158;
      3164: goto B3164;
      3167: goto B3167;
      3170: goto B3170;
      3174: goto B3174;
      3180: goto B3180;
      3185: goto B3185;
      3187: goto B3187;
      3194: goto B3194;
      3204: goto B3204;
      3222: goto B3222;
      3225: goto B3225;
      3227: goto B3227;
      3230: goto B3230;
      3235: goto B3235;
      3245: goto B3245;
      3255: goto B3255;
    else D.Trap('invalid continuation') end;
  B3031:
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
    D.ResultWord(73);
    PC := 3055;
    D.Invoke(D.Target(8),2);
    Exit;
  B3055:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(3235); goto B3235 end else begin D.Step(3069); goto B3069 end;
  B3069:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3227); goto B3227 end else begin D.Step(3078); goto B3078 end;
  B3078:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(3103); goto B3103 end else begin D.Step(3084); goto B3084 end;
  B3084:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3087;
    D.Enter(19,D.Frame^);
    Exit;
  B3087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3090;
    D.Enter(24,D.Frame^);
    Exit;
  B3090:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(3105); goto B3105 end else begin D.Step(3096); goto B3096 end;
  B3096:
    D.ResultWord(56);
    PC := 3101;
    D.Invoke(D.Target(4),5);
    Exit;
  B3101:
    begin D.Step(3105); goto B3105 end;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3105;
    D.Enter(15,D.Frame^);
    Exit;
  B3105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3111); goto B3111 end;
  B3111:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3115); goto B3115 end;
  B3115:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3120;
    D.Enter(35,v3);
    Exit;
  B3120:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+6)] := v5;
    D.ResultWord(25);
    PC := 3129;
    D.Enter(4,D.Frame^);
    Exit;
  B3129:
    D.ReturnFrame();
    Exit;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(5),16);
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3174); goto B3174 end else begin D.Step(3138); goto B3138 end;
  B3138:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(49152) shr (v2 and 31)));
    if v3=0 then begin D.Step(3152); goto B3152 end else begin D.Step(3146); goto B3146 end;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3150;
    D.Enter(13,D.Frame^);
    Exit;
  B3150:
    begin D.Step(3174); goto B3174 end;
  B3152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3167); goto B3167 end else begin D.Step(3158); goto B3158 end;
  B3158:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3164;
    D.Enter(33,v4);
    Exit;
  B3164:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3174); goto B3174 end else begin D.Step(3167); goto B3167 end;
  B3167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3170;
    D.Enter(10,D.Frame^);
    Exit;
  B3170:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3174;
    D.Enter(9,D.Frame^);
    Exit;
  B3174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(3187); goto B3187 end else begin D.Step(3180); goto B3180 end;
  B3180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 3185;
    D.Enter(17,D.Frame^);
    Exit;
  B3185:
    begin D.Step(3204); goto B3204 end;
  B3187:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(5),16);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3204); goto B3204 end else begin D.Step(3194); goto B3194 end;
  B3194:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(66);
    PC := 3204;
    D.Enter(17,D.Frame^);
    Exit;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.ExternalWord(D.Target(4),2);
    v8 := Ord(v7 = 28);
    if v8=0 then begin D.Step(3227); goto B3227 end else begin D.Step(3222); goto B3222 end;
  B3222:
    PC := 3225;
    D.Invoke(D.Target(4),3);
    Exit;
  B3225:
    begin D.Step(3069); goto B3069 end;
  B3227:
    D.ResultWord(25);
    PC := 3230;
    D.Enter(4,D.Frame^);
    Exit;
  B3230:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3235;
    D.Invoke(D.Target(8),18);
    Exit;
  B3235:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    D.ResultWord(68);
    PC := 3245;
    D.Invoke(D.Target(8),1);
    Exit;
  B3245:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3255;
    D.Enter(30,D.Frame^);
    Exit;
  B3255:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v9)+5)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    D.Words[D.Check(Int64(v15)+4)] := v17;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3276, B3282, B3283, B3290, B3296, B3297, B3302;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3276: goto B3276;
      3282: goto B3282;
      3283: goto B3283;
      3290: goto B3290;
      3296: goto B3296;
      3297: goto B3297;
      3302: goto B3302;
    else D.Trap('invalid continuation') end;
  B3276:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3283); goto B3283 end else begin D.Step(3282); goto B3282 end;
  B3282:
    D.ReturnFrame();
    Exit;
  B3283:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord((Cardinal(1)<32) and Odd(Cardinal(v3) shr (1 and 31)));
    if v4=0 then begin D.Step(3297); goto B3297 end else begin D.Step(3290); goto B3290 end;
  B3290:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3296;
    D.Enter(36,v3);
    Exit;
  B3296:
    D.ReturnFrame();
    Exit;
  B3297:
    D.ResultWord(27);
    PC := 3302;
    D.Invoke(D.Target(4),5);
    Exit;
  B3302:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3303, B3318, B3320, B3321, B3324, B3332, B3334, B3337, B3338, B3340, B3343, B3348, B3353, B3355, B3359, B3361, B3363, B3369, B3373, B3374, B3380, B3383, B3386, B3392, B3397, B3401, B3403, B3405, B3411, B3414, B3416, B3427, B3433, B3436, B3438, B3442, B3445, B3451, B3464, B3472, B3475, B3477, B3480, B3482, B3485;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3303: goto B3303;
      3318: goto B3318;
      3320: goto B3320;
      3321: goto B3321;
      3324: goto B3324;
      3332: goto B3332;
      3334: goto B3334;
      3337: goto B3337;
      3338: goto B3338;
      3340: goto B3340;
      3343: goto B3343;
      3348: goto B3348;
      3353: goto B3353;
      3355: goto B3355;
      3359: goto B3359;
      3361: goto B3361;
      3363: goto B3363;
      3369: goto B3369;
      3373: goto B3373;
      3374: goto B3374;
      3380: goto B3380;
      3383: goto B3383;
      3386: goto B3386;
      3392: goto B3392;
      3397: goto B3397;
      3401: goto B3401;
      3403: goto B3403;
      3405: goto B3405;
      3411: goto B3411;
      3414: goto B3414;
      3416: goto B3416;
      3427: goto B3427;
      3433: goto B3433;
      3436: goto B3436;
      3438: goto B3438;
      3442: goto B3442;
      3445: goto B3445;
      3451: goto B3451;
      3464: goto B3464;
      3472: goto B3472;
      3475: goto B3475;
      3477: goto B3477;
      3480: goto B3480;
      3482: goto B3482;
      3485: goto B3485;
    else D.Trap('invalid continuation') end;
  B3303:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(4),2);
    v5 := Ord(v4 <> 24);
    if v5=0 then begin D.Step(3321); goto B3321 end else begin D.Step(3318); goto B3318 end;
  B3318:
    PC := 3320;
    D.Enter(37,D.Frame^);
    Exit;
  B3320:
    D.ReturnFrame();
    Exit;
  B3321:
    PC := 3324;
    D.Invoke(D.Target(4),3);
    Exit;
  B3324:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    if v2=0 then begin D.Step(3338); goto B3338 end else begin D.Step(3332); goto B3332 end;
  B3332:
    PC := 3334;
    D.Enter(37,D.Frame^);
    Exit;
  B3334:
    PC := 3337;
    D.Invoke(D.Target(4),3);
    Exit;
  B3337:
    D.ReturnFrame();
    Exit;
  B3338:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(3340); goto B3340 end;
  B3340:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3355); goto B3355 end else begin D.Step(3343); goto B3343 end;
  B3343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3355); goto B3355 end else begin D.Step(3348); goto B3348 end;
  B3348:
    D.ResultWord(27);
    PC := 3353;
    D.Invoke(D.Target(4),5);
    Exit;
  B3353:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3355); goto B3355 end;
  B3355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3363); goto B3363 end else begin D.Step(3359); goto B3359 end;
  B3359:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3361;
    D.Enter(15,D.Frame^);
    Exit;
  B3361:
    begin D.Step(3442); goto B3442 end;
  B3363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(3374); goto B3374 end else begin D.Step(3369); goto B3369 end;
  B3369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3373;
    D.Enter(36,D.Frame^);
    Exit;
  B3373:
    D.ReturnFrame();
    Exit;
  B3374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(3403); goto B3403 end else begin D.Step(3380); goto B3380 end;
  B3380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3383;
    D.Enter(19,D.Frame^);
    Exit;
  B3383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3386;
    D.Enter(24,D.Frame^);
    Exit;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(3397); goto B3397 end else begin D.Step(3392); goto B3392 end;
  B3392:
    D.ResultWord(56);
    PC := 3397;
    D.Invoke(D.Target(4),5);
    Exit;
  B3397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3401;
    D.Enter(34,D.Frame^);
    Exit;
  B3401:
    begin D.Step(3442); goto B3442 end;
  B3403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3405;
    D.Enter(15,D.Frame^);
    Exit;
  B3405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3438); goto B3438 end else begin D.Step(3411); goto B3411 end;
  B3411:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3414;
    D.Enter(7,D.Frame^);
    Exit;
  B3414:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3438); goto B3438 end else begin D.Step(3416); goto B3416 end;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(393216) shr (v3 and 31)));
    if v4=0 then begin D.Step(3438); goto B3438 end else begin D.Step(3427); goto B3427 end;
  B3427:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 3433;
    D.Enter(9,D.Frame^);
    Exit;
  B3433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3436;
    D.Enter(31,D.Frame^);
    Exit;
  B3436:
    begin D.Step(3442); goto B3442 end;
  B3438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3442;
    D.Enter(34,D.Frame^);
    Exit;
  B3442:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3464); goto B3464 end else begin D.Step(3445); goto B3445 end;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(73);
    PC := 3451;
    D.Invoke(D.Target(8),2);
    Exit;
  B3451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v6)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(3464); goto B3464 end;
  B3464:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(3477); goto B3477 end else begin D.Step(3472); goto B3472 end;
  B3472:
    PC := 3475;
    D.Invoke(D.Target(4),3);
    Exit;
  B3475:
    begin D.Step(3340); goto B3340 end;
  B3477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3482); goto B3482 end else begin D.Step(3480); goto B3480 end;
  B3480:
    PC := 3482;
    D.Enter(37,D.Frame^);
    Exit;
  B3482:
    D.ResultWord(25);
    PC := 3485;
    D.Enter(4,D.Frame^);
    Exit;
  B3485:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3486, B3499, B3500, B3503, B3512, B3514, B3522, B3525, B3527, B3530;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3486: goto B3486;
      3499: goto B3499;
      3500: goto B3500;
      3503: goto B3503;
      3512: goto B3512;
      3514: goto B3514;
      3522: goto B3522;
      3525: goto B3525;
      3527: goto B3527;
      3530: goto B3530;
    else D.Trap('invalid continuation') end;
  B3486:
    D.Reserve(1);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 <> 24);
    if v3=0 then begin D.Step(3500); goto B3500 end else begin D.Step(3499); goto B3499 end;
  B3499:
    D.ReturnFrame();
    Exit;
  B3500:
    PC := 3503;
    D.Invoke(D.Target(4),3);
    Exit;
  B3503:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3527); goto B3527 end else begin D.Step(3512); goto B3512 end;
  B3512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3514;
    D.Enter(15,D.Frame^);
    Exit;
  B3514:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(3527); goto B3527 end else begin D.Step(3522); goto B3522 end;
  B3522:
    PC := 3525;
    D.Invoke(D.Target(4),3);
    Exit;
  B3525:
    begin D.Step(3503); goto B3503 end;
  B3527:
    PC := 3530;
    D.Invoke(D.Target(4),3);
    Exit;
  B3530:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3531, B3541, B3547, B3551, B3552, B3557, B3559, B3560, B3567, B3572, B3579, B3586, B3591, B3593, B3598, B3603, B3605, B3606, B3612, B3626, B3633;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3531: goto B3531;
      3541: goto B3541;
      3547: goto B3547;
      3551: goto B3551;
      3552: goto B3552;
      3557: goto B3557;
      3559: goto B3559;
      3560: goto B3560;
      3567: goto B3567;
      3572: goto B3572;
      3579: goto B3579;
      3586: goto B3586;
      3591: goto B3591;
      3593: goto B3593;
      3598: goto B3598;
      3603: goto B3603;
      3605: goto B3605;
      3606: goto B3606;
      3612: goto B3612;
      3626: goto B3626;
      3633: goto B3633;
    else D.Trap('invalid continuation') end;
  B3531:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 6);
    if v5=0 then begin D.Step(3560); goto B3560 end else begin D.Step(3541); goto B3541 end;
  B3541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(3552); goto B3552 end else begin D.Step(3547); goto B3547 end;
  B3547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3551;
    D.Enter(25,D.Frame^);
    Exit;
  B3551:
    D.ReturnFrame();
    Exit;
  B3552:
    D.ResultWord(39);
    PC := 3557;
    D.Invoke(D.Target(4),5);
    Exit;
  B3557:
    PC := 3559;
    D.Enter(38,D.Frame^);
    Exit;
  B3559:
    D.ReturnFrame();
    Exit;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(10) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3572); goto B3572 end else begin D.Step(3567); goto B3567 end;
  B3567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(53);
    PC := 3572;
    D.Enter(16,D.Frame^);
    Exit;
  B3572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 14);
    if v4=0 then begin D.Step(3606); goto B3606 end else begin D.Step(3579); goto B3579 end;
  B3579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(3593); goto B3593 end else begin D.Step(3586); goto B3586 end;
  B3586:
    D.ResultWord(39);
    PC := 3591;
    D.Invoke(D.Target(4),5);
    Exit;
  B3591:
    begin D.Step(3603); goto B3603 end;
  B3593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=0 then begin D.Step(3603); goto B3603 end else begin D.Step(3598); goto B3598 end;
  B3598:
    D.ResultWord(53);
    PC := 3603;
    D.Invoke(D.Target(4),5);
    Exit;
  B3603:
    PC := 3605;
    D.Enter(38,D.Frame^);
    Exit;
  B3605:
    D.ReturnFrame();
    Exit;
  B3606:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(74);
    PC := 3612;
    D.Invoke(D.Target(8),2);
    Exit;
  B3612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (6));
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 3626;
    D.Enter(32,D.Frame^);
    Exit;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 3633;
    D.Invoke(D.Target(8),18);
    Exit;
  B3633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3634, B3646, B3651, B3658, B3665, B3670, B3672, B3677, B3682, B3684, B3693, B3700, B3708, B3714;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3634: goto B3634;
      3646: goto B3646;
      3651: goto B3651;
      3658: goto B3658;
      3665: goto B3665;
      3670: goto B3670;
      3672: goto B3672;
      3677: goto B3677;
      3682: goto B3682;
      3684: goto B3684;
      3693: goto B3693;
      3700: goto B3700;
      3708: goto B3708;
      3714: goto B3714;
    else D.Trap('invalid continuation') end;
  B3634:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(10) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3651); goto B3651 end else begin D.Step(3646); goto B3646 end;
  B3646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(53);
    PC := 3651;
    D.Enter(16,D.Frame^);
    Exit;
  B3651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 15);
    if v4=0 then begin D.Step(3693); goto B3693 end else begin D.Step(3658); goto B3658 end;
  B3658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 14);
    if v4=0 then begin D.Step(3672); goto B3672 end else begin D.Step(3665); goto B3665 end;
  B3665:
    D.ResultWord(40);
    PC := 3670;
    D.Invoke(D.Target(4),5);
    Exit;
  B3670:
    begin D.Step(3682); goto B3682 end;
  B3672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=0 then begin D.Step(3682); goto B3682 end else begin D.Step(3677); goto B3677 end;
  B3677:
    D.ResultWord(53);
    PC := 3682;
    D.Invoke(D.Target(4),5);
    Exit;
  B3682:
    PC := 3684;
    D.Enter(38,D.Frame^);
    Exit;
  B3684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B3693:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(74);
    PC := 3700;
    D.Invoke(D.Target(8),1);
    Exit;
  B3700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (6));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3708;
    D.Enter(32,D.Frame^);
    Exit;
  B3708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3714;
    D.Invoke(D.Target(8),18);
    Exit;
  B3714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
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
    D.Words[D.Check(Int64(v10)+4)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3735, B3742, B3751, B3756, B3758, B3769, B3774, B3777, B3786;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3735: goto B3735;
      3742: goto B3742;
      3751: goto B3751;
      3756: goto B3756;
      3758: goto B3758;
      3769: goto B3769;
      3774: goto B3774;
      3777: goto B3777;
      3786: goto B3786;
    else D.Trap('invalid continuation') end;
  B3735:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3742;
    D.Enter(19,D.Frame^);
    Exit;
  B3742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(298) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3758); goto B3758 end else begin D.Step(3751); goto B3751 end;
  B3751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 3756;
    D.Enter(16,D.Frame^);
    Exit;
  B3756:
    begin D.Step(3777); goto B3777 end;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1310720) shr (v3 and 31)));
    if v4=0 then begin D.Step(3774); goto B3774 end else begin D.Step(3769); goto B3769 end;
  B3769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(3777); goto B3777 end;
  B3774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(3777); goto B3777 end;
  B3777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3786;
    D.Enter(17,D.Frame^);
    Exit;
  B3786:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3787, B3794, B3801, B3806, B3808, B3820, B3825, B3827, B3835, B3845, B3853, B3857;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3787: goto B3787;
      3794: goto B3794;
      3801: goto B3801;
      3806: goto B3806;
      3808: goto B3808;
      3820: goto B3820;
      3825: goto B3825;
      3827: goto B3827;
      3835: goto B3835;
      3845: goto B3845;
      3853: goto B3853;
      3857: goto B3857;
    else D.Trap('invalid continuation') end;
  B3787:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3794;
    D.Enter(19,D.Frame^);
    Exit;
  B3794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(10) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3808); goto B3808 end else begin D.Step(3801); goto B3801 end;
  B3801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 3806;
    D.Enter(16,D.Frame^);
    Exit;
  B3806:
    begin D.Step(3853); goto B3853 end;
  B3808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3827); goto B3827 end else begin D.Step(3820); goto B3820 end;
  B3820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 3825;
    D.Enter(16,D.Frame^);
    Exit;
  B3825:
    begin D.Step(3853); goto B3853 end;
  B3827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(3845); goto B3845 end else begin D.Step(3835); goto B3835 end;
  B3835:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    begin D.Step(3853); goto B3853 end;
  B3845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(3853); goto B3853 end;
  B3853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3857;
    D.Enter(17,D.Frame^);
    Exit;
  B3857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3858, B3865, B3872, B3877, B3879, B3891, B3896, B3898, B3906, B3916, B3924, B3928;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3858: goto B3858;
      3865: goto B3865;
      3872: goto B3872;
      3877: goto B3877;
      3879: goto B3879;
      3891: goto B3891;
      3896: goto B3896;
      3898: goto B3898;
      3906: goto B3906;
      3916: goto B3916;
      3924: goto B3924;
      3928: goto B3928;
    else D.Trap('invalid continuation') end;
  B3858:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3865;
    D.Enter(19,D.Frame^);
    Exit;
  B3865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(10) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3879); goto B3879 end else begin D.Step(3872); goto B3872 end;
  B3872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 3877;
    D.Enter(16,D.Frame^);
    Exit;
  B3877:
    begin D.Step(3924); goto B3924 end;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3898); goto B3898 end else begin D.Step(3891); goto B3891 end;
  B3891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 3896;
    D.Enter(16,D.Frame^);
    Exit;
  B3896:
    begin D.Step(3924); goto B3924 end;
  B3898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(3916); goto B3916 end else begin D.Step(3906); goto B3906 end;
  B3906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(3924); goto B3924 end;
  B3916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(3924); goto B3924 end;
  B3924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3928;
    D.Enter(17,D.Frame^);
    Exit;
  B3928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3929, B3942, B3950, B3953, B3957, B3963, B3968, B3989, B3996, B4004, B4011, B4017, B4022, B4027, B4029, B4034, B4040, B4043, B4046, B4059, B4061, B4064, B4067, B4070, B4074, B4080, B4085, B4087, B4094, B4099, B4101, B4107, B4114, B4119, B4121, B4126, B4128, B4133, B4135, B4140, B4142, B4147, B4149, B4154, B4156, B4161, B4163, B4165, B4172, B4178, B4183, B4185, B4187, B4193, B4203, B4205, B4207, B4213, B4223, B4225, B4227, B4233, B4243, B4245, B4247, B4253, B4263, B4265, B4267, B4273, B4283, B4285, B4287, B4293, B4303, B4305, B4309, B4312;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3929: goto B3929;
      3942: goto B3942;
      3950: goto B3950;
      3953: goto B3953;
      3957: goto B3957;
      3963: goto B3963;
      3968: goto B3968;
      3989: goto B3989;
      3996: goto B3996;
      4004: goto B4004;
      4011: goto B4011;
      4017: goto B4017;
      4022: goto B4022;
      4027: goto B4027;
      4029: goto B4029;
      4034: goto B4034;
      4040: goto B4040;
      4043: goto B4043;
      4046: goto B4046;
      4059: goto B4059;
      4061: goto B4061;
      4064: goto B4064;
      4067: goto B4067;
      4070: goto B4070;
      4074: goto B4074;
      4080: goto B4080;
      4085: goto B4085;
      4087: goto B4087;
      4094: goto B4094;
      4099: goto B4099;
      4101: goto B4101;
      4107: goto B4107;
      4114: goto B4114;
      4119: goto B4119;
      4121: goto B4121;
      4126: goto B4126;
      4128: goto B4128;
      4133: goto B4133;
      4135: goto B4135;
      4140: goto B4140;
      4142: goto B4142;
      4147: goto B4147;
      4149: goto B4149;
      4154: goto B4154;
      4156: goto B4156;
      4161: goto B4161;
      4163: goto B4163;
      4165: goto B4165;
      4172: goto B4172;
      4178: goto B4178;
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
      4287: goto B4287;
      4293: goto B4293;
      4303: goto B4303;
      4305: goto B4305;
      4309: goto B4309;
      4312: goto B4312;
    else D.Trap('invalid continuation') end;
  B3929:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+44;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.ResultWord(24);
    PC := 3942;
    D.Enter(4,D.Frame^);
    Exit;
  B3942:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=16));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4305); goto B4305 end else begin D.Step(3950); goto B3950 end;
  B3950:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3953:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 3957;
    D.Enter(18,D.Frame^);
    Exit;
  B3957:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(3968); goto B3968 end else begin D.Step(3963); goto B3963 end;
  B3963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 3968;
    D.Enter(16,D.Frame^);
    Exit;
  B3968:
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
    if v13=0 then begin D.Step(3996); goto B3996 end else begin D.Step(3989); goto B3989 end;
  B3989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(4017); goto B4017 end;
  B3996:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 16);
    if v4=0 then begin D.Step(4011); goto B4011 end else begin D.Step(4004); goto B4004 end;
  B4004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(4017); goto B4017 end;
  B4011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4017;
    D.Invoke(D.Target(5),19);
    Exit;
  B4017:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(4029); goto B4029 end else begin D.Step(4022); goto B4022 end;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 4027;
    D.Enter(17,D.Frame^);
    Exit;
  B4027:
    begin D.Step(4034); goto B4034 end;
  B4029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(37);
    PC := 4034;
    D.Enter(17,D.Frame^);
    Exit;
  B4034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(4309); goto B4309 end;
  B4040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4043;
    D.Enter(19,D.Frame^);
    Exit;
  B4043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4046;
    D.Enter(24,D.Frame^);
    Exit;
  B4046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),15);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 10;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(39);
    PC := 4059;
    D.Enter(17,D.Frame^);
    Exit;
  B4059:
    begin D.Step(4309); goto B4309 end;
  B4061:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4064;
    D.Enter(19,D.Frame^);
    Exit;
  B4064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4067;
    D.Enter(24,D.Frame^);
    Exit;
  B4067:
    D.ResultWord(28);
    PC := 4070;
    D.Enter(4,D.Frame^);
    Exit;
  B4070:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4074;
    D.Enter(18,D.Frame^);
    Exit;
  B4074:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(4087); goto B4087 end else begin D.Step(4080); goto B4080 end;
  B4080:
    D.ResultWord(20);
    PC := 4085;
    D.Invoke(D.Target(4),5);
    Exit;
  B4085:
    begin D.Step(4114); goto B4114 end;
  B4087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 12);
    if v4=0 then begin D.Step(4101); goto B4101 end else begin D.Step(4094); goto B4094 end;
  B4094:
    D.ResultWord(50);
    PC := 4099;
    D.Invoke(D.Target(4),5);
    Exit;
  B4099:
    begin D.Step(4114); goto B4114 end;
  B4101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 4107;
    D.Enter(9,D.Frame^);
    Exit;
  B4107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 10;
    begin D.Step(4114); goto B4114 end;
  B4114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 4119;
    D.Enter(17,D.Frame^);
    Exit;
  B4119:
    begin D.Step(4309); goto B4309 end;
  B4121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(40);
    PC := 4126;
    D.Enter(42,D.Frame^);
    Exit;
  B4126:
    begin D.Step(4309); goto B4309 end;
  B4128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(41);
    PC := 4133;
    D.Enter(42,D.Frame^);
    Exit;
  B4133:
    begin D.Step(4309); goto B4309 end;
  B4135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(36);
    PC := 4140;
    D.Enter(42,D.Frame^);
    Exit;
  B4140:
    begin D.Step(4309); goto B4309 end;
  B4142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 4147;
    D.Enter(43,D.Frame^);
    Exit;
  B4147:
    begin D.Step(4309); goto B4309 end;
  B4149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 4154;
    D.Enter(43,D.Frame^);
    Exit;
  B4154:
    begin D.Step(4309); goto B4309 end;
  B4156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 4161;
    D.Enter(44,D.Frame^);
    Exit;
  B4161:
    begin D.Step(4309); goto B4309 end;
  B4163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4165;
    D.Enter(15,D.Frame^);
    Exit;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 6);
    if v4=0 then begin D.Step(4178); goto B4178 end else begin D.Step(4172); goto B4172 end;
  B4172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4178;
    D.Invoke(D.Target(5),19);
    Exit;
  B4178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(42);
    PC := 4183;
    D.Enter(17,D.Frame^);
    Exit;
  B4183:
    begin D.Step(4309); goto B4309 end;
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
    v2 := D.ExternalWord(D.Target(5),10);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(43);
    PC := 4203;
    D.Enter(17,D.Frame^);
    Exit;
  B4203:
    begin D.Step(4309); goto B4309 end;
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
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 4223;
    D.Enter(17,D.Frame^);
    Exit;
  B4223:
    begin D.Step(4309); goto B4309 end;
  B4225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4227;
    D.Enter(15,D.Frame^);
    Exit;
  B4227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4233;
    D.Invoke(D.Target(5),19);
    Exit;
  B4233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4243;
    D.Enter(17,D.Frame^);
    Exit;
  B4243:
    begin D.Step(4309); goto B4309 end;
  B4245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4247;
    D.Enter(15,D.Frame^);
    Exit;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4253;
    D.Enter(9,D.Frame^);
    Exit;
  B4253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(44);
    PC := 4263;
    D.Enter(17,D.Frame^);
    Exit;
  B4263:
    begin D.Step(4309); goto B4309 end;
  B4265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4267;
    D.Enter(15,D.Frame^);
    Exit;
  B4267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 4273;
    D.Invoke(D.Target(5),19);
    Exit;
  B4273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),12);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(65);
    PC := 4283;
    D.Enter(17,D.Frame^);
    Exit;
  B4283:
    begin D.Step(4309); goto B4309 end;
  B4285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4287;
    D.Enter(15,D.Frame^);
    Exit;
  B4287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4293;
    D.Enter(9,D.Frame^);
    Exit;
  B4293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 4303;
    D.Enter(17,D.Frame^);
    Exit;
  B4303:
    begin D.Step(4309); goto B4309 end;
  B4305:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B4309:
    D.ResultWord(25);
    PC := 4312;
    D.Enter(4,D.Frame^);
    Exit;
  B4312:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4313, B4336, B4344, B4346, B4350, B4355, B4361, B4364, B4372, B4375, B4377, B4381, B4386, B4392, B4395, B4401, B4416, B4423, B4431, B4434, B4436, B4444, B4447, B4449, B4454, B4456, B4459, B4467, B4482;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4313: goto B4313;
      4336: goto B4336;
      4344: goto B4344;
      4346: goto B4346;
      4350: goto B4350;
      4355: goto B4355;
      4361: goto B4361;
      4364: goto B4364;
      4372: goto B4372;
      4375: goto B4375;
      4377: goto B4377;
      4381: goto B4381;
      4386: goto B4386;
      4392: goto B4392;
      4395: goto B4395;
      4401: goto B4401;
      4416: goto B4416;
      4423: goto B4423;
      4431: goto B4431;
      4434: goto B4434;
      4436: goto B4436;
      4444: goto B4444;
      4447: goto B4447;
      4449: goto B4449;
      4454: goto B4454;
      4456: goto B4456;
      4459: goto B4459;
      4467: goto B4467;
      4482: goto B4482;
    else D.Trap('invalid continuation') end;
  B4313:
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
    PC := 4336;
    D.Invoke(D.Target(4),3);
    Exit;
  B4336:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 27);
    if v2=0 then begin D.Step(4456); goto B4456 end else begin D.Step(4344); goto B4344 end;
  B4344:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4346;
    D.Enter(15,D.Frame^);
    Exit;
  B4346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4350;
    D.Enter(10,D.Frame^);
    Exit;
  B4350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4355;
    D.Enter(9,D.Frame^);
    Exit;
  B4355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4364); goto B4364 end else begin D.Step(4361); goto B4361 end;
  B4361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(4364); goto B4364 end;
  B4364:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(4416); goto B4416 end else begin D.Step(4372); goto B4372 end;
  B4372:
    PC := 4375;
    D.Invoke(D.Target(4),3);
    Exit;
  B4375:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4377;
    D.Enter(15,D.Frame^);
    Exit;
  B4377:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4381;
    D.Enter(10,D.Frame^);
    Exit;
  B4381:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4386;
    D.Enter(9,D.Frame^);
    Exit;
  B4386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4395); goto B4395 end else begin D.Step(4392); goto B4392 end;
  B4392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(4395); goto B4395 end;
  B4395:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 4401;
    D.Invoke(D.Target(8),2);
    Exit;
  B4401:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+6)] := v10;
    begin D.Step(4423); goto B4423 end;
  B4416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(4423); goto B4423 end;
  B4423:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4431); goto B4431 end;
  B4431:
    PC := 4434;
    D.Invoke(D.Target(4),3);
    Exit;
  B4434:
    begin D.Step(4459); goto B4459 end;
  B4436:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(4449); goto B4449 end else begin D.Step(4444); goto B4444 end;
  B4444:
    PC := 4447;
    D.Invoke(D.Target(4),3);
    Exit;
  B4447:
    begin D.Step(4344); goto B4344 end;
  B4449:
    D.ResultWord(27);
    PC := 4454;
    D.Invoke(D.Target(4),6);
    Exit;
  B4454:
    begin D.Step(4459); goto B4459 end;
  B4456:
    PC := 4459;
    D.Invoke(D.Target(4),3);
    Exit;
  B4459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(68);
    PC := 4467;
    D.Invoke(D.Target(8),1);
    Exit;
  B4467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v6)+4)] := v8;
    v9 := D.Check(D.Frame^+8);
    D.ResultWord(v9);
    PC := 4482;
    D.Invoke(D.Target(8),18);
    Exit;
  B4482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4487, B4508, B4510, B4513, B4517, B4523, B4526, B4543, B4546, B4548, B4556, B4559, B4561, B4566, B4574, B4579;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4487: goto B4487;
      4508: goto B4508;
      4510: goto B4510;
      4513: goto B4513;
      4517: goto B4517;
      4523: goto B4523;
      4526: goto B4526;
      4543: goto B4543;
      4546: goto B4546;
      4548: goto B4548;
      4556: goto B4556;
      4559: goto B4559;
      4561: goto B4561;
      4566: goto B4566;
      4574: goto B4574;
      4579: goto B4579;
    else D.Trap('invalid continuation') end;
  B4487:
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
    PC := 4508;
    D.Invoke(D.Target(4),3);
    Exit;
  B4508:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4510;
    D.Enter(15,D.Frame^);
    Exit;
  B4510:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4513;
    D.Enter(10,D.Frame^);
    Exit;
  B4513:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4517;
    D.Enter(9,D.Frame^);
    Exit;
  B4517:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4526); goto B4526 end else begin D.Step(4523); goto B4523 end;
  B4523:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(4526); goto B4526 end;
  B4526:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.ExternalWord(D.Target(4),2);
    v8 := Ord(v7 = 27);
    if v8=0 then begin D.Step(4548); goto B4548 end else begin D.Step(4543); goto B4543 end;
  B4543:
    PC := 4546;
    D.Invoke(D.Target(4),3);
    Exit;
  B4546:
    begin D.Step(4566); goto B4566 end;
  B4548:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(4561); goto B4561 end else begin D.Step(4556); goto B4556 end;
  B4556:
    PC := 4559;
    D.Invoke(D.Target(4),3);
    Exit;
  B4559:
    begin D.Step(4508); goto B4508 end;
  B4561:
    D.ResultWord(27);
    PC := 4566;
    D.Invoke(D.Target(4),6);
    Exit;
  B4566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(68);
    PC := 4574;
    D.Invoke(D.Target(8),1);
    Exit;
  B4574:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4579;
    D.Invoke(D.Target(8),18);
    Exit;
  B4579:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Words[D.Check(Int64(v10)+4)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4596, B4608;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4596: goto B4596;
      4608: goto B4608;
    else D.Trap('invalid continuation') end;
  B4596:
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
    PC := 4608;
    D.Enter(46,v7);
    Exit;
  B4608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+4)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4621, B4633, B4638, B4639, B4646, B4655;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4621: goto B4621;
      4633: goto B4633;
      4638: goto B4638;
      4639: goto B4639;
      4646: goto B4646;
      4655: goto B4655;
    else D.Trap('invalid continuation') end;
  B4621:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 <> 26);
    if v4=0 then begin D.Step(4639); goto B4639 end else begin D.Step(4633); goto B4633 end;
  B4633:
    D.ResultWord(26);
    PC := 4638;
    D.Invoke(D.Target(4),6);
    Exit;
  B4638:
    D.ReturnFrame();
    Exit;
  B4639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4646;
    D.Enter(46,v4);
    Exit;
  B4646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4655;
    D.Enter(30,D.Frame^);
    Exit;
  B4655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+4)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4668, B4677, B4685, B4691, B4694, B4696, B4699, B4708, B4713, B4719, B4725, B4731, B4732, B4737, B4739, B4740, B4743, B4744, B4752, B4758, B4763, B4765, B4776, B4782, B4784, B4792, B4798, B4800, B4804, B4808, B4817, B4822;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4668: goto B4668;
      4677: goto B4677;
      4685: goto B4685;
      4691: goto B4691;
      4694: goto B4694;
      4696: goto B4696;
      4699: goto B4699;
      4708: goto B4708;
      4713: goto B4713;
      4719: goto B4719;
      4725: goto B4725;
      4731: goto B4731;
      4732: goto B4732;
      4737: goto B4737;
      4739: goto B4739;
      4740: goto B4740;
      4743: goto B4743;
      4744: goto B4744;
      4752: goto B4752;
      4758: goto B4758;
      4763: goto B4763;
      4765: goto B4765;
      4776: goto B4776;
      4782: goto B4782;
      4784: goto B4784;
      4792: goto B4792;
      4798: goto B4798;
      4800: goto B4800;
      4804: goto B4804;
      4808: goto B4808;
      4817: goto B4817;
      4822: goto B4822;
    else D.Trap('invalid continuation') end;
  B4668:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 4677;
    D.Enter(19,D.Frame^);
    Exit;
  B4677:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(4744); goto B4744 end else begin D.Step(4685); goto B4685 end;
  B4685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(4713); goto B4713 end else begin D.Step(4691); goto B4691 end;
  B4691:
    PC := 4694;
    D.Invoke(D.Target(4),3);
    Exit;
  B4694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4696;
    D.Enter(15,D.Frame^);
    Exit;
  B4696:
    D.ResultWord(25);
    PC := 4699;
    D.Enter(4,D.Frame^);
    Exit;
  B4699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(32);
    PC := 4708;
    D.Enter(17,D.Frame^);
    Exit;
  B4708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,6);
    D.ReturnFrame();
    Exit;
  B4713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(4740); goto B4740 end else begin D.Step(4719); goto B4719 end;
  B4719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4732); goto B4732 end else begin D.Step(4725); goto B4725 end;
  B4725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4731;
    D.Enter(41,v4);
    Exit;
  B4731:
    D.ReturnFrame();
    Exit;
  B4732:
    D.ResultWord(40);
    PC := 4737;
    D.Invoke(D.Target(4),5);
    Exit;
  B4737:
    PC := 4739;
    D.Enter(38,D.Frame^);
    Exit;
  B4739:
    D.ReturnFrame();
    Exit;
  B4740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4743;
    D.Enter(40,D.Frame^);
    Exit;
  B4743:
    D.ReturnFrame();
    Exit;
  B4744:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 26);
    if v2=0 then begin D.Step(4808); goto B4808 end else begin D.Step(4752); goto B4752 end;
  B4752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(4765); goto B4765 end else begin D.Step(4758); goto B4758 end;
  B4758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 4763;
    D.Enter(16,D.Frame^);
    Exit;
  B4763:
    begin D.Step(4804); goto B4804 end;
  B4765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(65568) shr (v3 and 31)));
    if v4=0 then begin D.Step(4784); goto B4784 end else begin D.Step(4776); goto B4776 end;
  B4776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4782;
    D.Enter(45,v3);
    Exit;
  B4782:
    begin D.Step(4804); goto B4804 end;
  B4784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 17);
    if v4=0 then begin D.Step(4800); goto B4800 end else begin D.Step(4792); goto B4792 end;
  B4792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4798;
    D.Enter(47,v3);
    Exit;
  B4798:
    begin D.Step(4804); goto B4804 end;
  B4800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4804;
    D.Enter(16,D.Frame^);
    Exit;
  B4804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B4808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1066) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4822); goto B4822 end else begin D.Step(4817); goto B4817 end;
  B4817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 4822;
    D.Enter(16,D.Frame^);
    Exit;
  B4822:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4823, B4849;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4823: goto B4823;
      4849: goto B4849;
    else D.Trap('invalid continuation') end;
  B4823:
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
    PC := 4849;
    D.Invoke(D.Target(8),19);
    Exit;
  B4849:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B4850, B4868, B4878, B4903, B4914, B4935;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      4850: goto B4850;
      4868: goto B4868;
      4878: goto B4878;
      4903: goto B4903;
      4914: goto B4914;
      4935: goto B4935;
    else D.Trap('invalid continuation') end;
  B4850:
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
    PC := 4868;
    D.Enter(30,D.Frame^);
    Exit;
  B4868:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 4878;
    D.Invoke(D.Target(8),1);
    Exit;
  B4878:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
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
    PC := 4903;
    D.Invoke(D.Target(3),10);
    Exit;
  B4903:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4935); goto B4935 end else begin D.Step(4914); goto B4914 end;
  B4914:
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
    if v14=0 then begin D.Step(4914); goto B4914 end else begin D.Step(4935); goto B4935 end;
  B4935:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B4936, B4965, B4968, B4975, B4978, B4979, B4986, B4989, B4990, B4997, B5000, B5001, B5013, B5016, B5017, B5020, B5022, B5025, B5026, B5030, B5031, B5038, B5039, B5042, B5046, B5052, B5062, B5063, B5066, B5069, B5073, B5077, B5083, B5084, B5085, B5089, B5101;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4936: goto B4936;
      4965: goto B4965;
      4968: goto B4968;
      4975: goto B4975;
      4978: goto B4978;
      4979: goto B4979;
      4986: goto B4986;
      4989: goto B4989;
      4990: goto B4990;
      4997: goto B4997;
      5000: goto B5000;
      5001: goto B5001;
      5013: goto B5013;
      5016: goto B5016;
      5017: goto B5017;
      5020: goto B5020;
      5022: goto B5022;
      5025: goto B5025;
      5026: goto B5026;
      5030: goto B5030;
      5031: goto B5031;
      5038: goto B5038;
      5039: goto B5039;
      5042: goto B5042;
      5046: goto B5046;
      5052: goto B5052;
      5062: goto B5062;
      5063: goto B5063;
      5066: goto B5066;
      5069: goto B5069;
      5073: goto B5073;
      5077: goto B5077;
      5083: goto B5083;
      5084: goto B5084;
      5085: goto B5085;
      5089: goto B5089;
      5101: goto B5101;
    else D.Trap('invalid continuation') end;
  B4936:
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
    if v8=0 then begin D.Step(5084); goto B5084 end else begin D.Step(4965); goto B4965 end;
  B4965:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),8);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4975;
    D.Enter(50,v3);
    Exit;
  B4975:
    PC := 4978;
    D.Invoke(D.Target(4),3);
    Exit;
  B4978:
    D.ReturnFrame();
    Exit;
  B4979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4986;
    D.Enter(50,v3);
    Exit;
  B4986:
    PC := 4989;
    D.Invoke(D.Target(4),3);
    Exit;
  B4989:
    D.ReturnFrame();
    Exit;
  B4990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),12);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4997;
    D.Enter(50,v3);
    Exit;
  B4997:
    PC := 5000;
    D.Invoke(D.Target(4),3);
    Exit;
  B5000:
    D.ReturnFrame();
    Exit;
  B5001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),7);
    v3 := D.ExternalWord(D.Target(4),8);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 5013;
    D.Enter(51,v4);
    Exit;
  B5013:
    PC := 5016;
    D.Invoke(D.Target(4),3);
    Exit;
  B5016:
    D.ReturnFrame();
    Exit;
  B5017:
    PC := 5020;
    D.Invoke(D.Target(4),3);
    Exit;
  B5020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5022;
    D.Enter(15,D.Frame^);
    Exit;
  B5022:
    D.ResultWord(25);
    PC := 5025;
    D.Enter(4,D.Frame^);
    Exit;
  B5025:
    D.ReturnFrame();
    Exit;
  B5026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5030;
    D.Enter(49,v2);
    Exit;
  B5030:
    D.ReturnFrame();
    Exit;
  B5031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),13);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5038;
    D.Enter(45,v3);
    Exit;
  B5038:
    D.ReturnFrame();
    Exit;
  B5039:
    PC := 5042;
    D.Invoke(D.Target(4),3);
    Exit;
  B5042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5046;
    D.Enter(52,v2);
    Exit;
  B5046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5052;
    D.Enter(9,D.Frame^);
    Exit;
  B5052:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),10);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(61);
    PC := 5062;
    D.Enter(17,D.Frame^);
    Exit;
  B5062:
    D.ReturnFrame();
    Exit;
  B5063:
    PC := 5066;
    D.Invoke(D.Target(4),3);
    Exit;
  B5066:
    D.ResultWord(58);
    PC := 5069;
    D.Enter(4,D.Frame^);
    Exit;
  B5069:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5073;
    D.Enter(18,D.Frame^);
    Exit;
  B5073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5077;
    D.Invoke(D.Target(5),18);
    Exit;
  B5077:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5083;
    D.Enter(48,v4);
    Exit;
  B5083:
    D.ReturnFrame();
    Exit;
  B5084:
    v1 := D.Argument();
    begin D.Step(5085); goto B5085 end;
  B5085:
    D.ResultWord(5);
    PC := 5089;
    D.Invoke(D.Target(4),5);
    Exit;
  B5089:
    v1 := D.Reserve(2);
    D.Words[D.Check(Int64(v1)+0)] := 25;
    D.Words[D.Check(Int64(v1)+1)] := 18;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5101;
    D.Enter(5,D.Frame^);
    Exit;
  B5101:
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
  label B5118, B5132, B5137, B5143, B5146, B5152;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5118: goto B5118;
      5132: goto B5132;
      5137: goto B5137;
      5143: goto B5143;
      5146: goto B5146;
      5152: goto B5152;
    else D.Trap('invalid continuation') end;
  B5118:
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
    if v7=0 then begin D.Step(5137); goto B5137 end else begin D.Step(5132); goto B5132 end;
  B5132:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5137); goto B5137 end;
  B5137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(5146); goto B5146 end else begin D.Step(5143); goto B5143 end;
  B5143:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    begin D.Step(5146); goto B5146 end;
  B5146:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5152;
    D.Invoke(D.Target(8),1);
    Exit;
  B5152:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v7)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5172, B5182, B5183, B5189, B5196, B5197, B5203, B5210, B5211, B5217;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5172: goto B5172;
      5182: goto B5182;
      5183: goto B5183;
      5189: goto B5189;
      5196: goto B5196;
      5197: goto B5197;
      5203: goto B5203;
      5210: goto B5210;
      5211: goto B5211;
      5217: goto B5217;
    else D.Trap('invalid continuation') end;
  B5172:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    if v6=0 then begin D.Step(5183); goto B5183 end else begin D.Step(5182); goto B5182 end;
  B5182:
    D.ReturnFrame();
    Exit;
  B5183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(5197); goto B5197 end else begin D.Step(5189); goto B5189 end;
  B5189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v4) shr (v3 and 31)));
    if v5=0 then begin D.Step(5197); goto B5197 end else begin D.Step(5196); goto B5196 end;
  B5196:
    D.ReturnFrame();
    Exit;
  B5197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(5211); goto B5211 end else begin D.Step(5203); goto B5203 end;
  B5203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v4) shr (v3 and 31)));
    if v5=0 then begin D.Step(5211); goto B5211 end else begin D.Step(5210); goto B5210 end;
  B5210:
    D.ReturnFrame();
    Exit;
  B5211:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 5217;
    D.Enter(16,D.Frame^);
    Exit;
  B5217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B5218, B5236, B5239, B5245, B5251, B5256, B5259, B5266, B5275, B5280, B5285, B5290, B5295, B5299, B5303, B5308, B5318, B5323, B5327, B5331, B5336, B5346, B5351, B5355, B5359, B5364, B5371, B5376, B5380, B5384, B5389, B5396, B5401, B5405, B5409, B5414, B5421, B5426, B5427, B5430, B5436;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5218: goto B5218;
      5236: goto B5236;
      5239: goto B5239;
      5245: goto B5245;
      5251: goto B5251;
      5256: goto B5256;
      5259: goto B5259;
      5266: goto B5266;
      5275: goto B5275;
      5280: goto B5280;
      5285: goto B5285;
      5290: goto B5290;
      5295: goto B5295;
      5299: goto B5299;
      5303: goto B5303;
      5308: goto B5308;
      5318: goto B5318;
      5323: goto B5323;
      5327: goto B5327;
      5331: goto B5331;
      5336: goto B5336;
      5346: goto B5346;
      5351: goto B5351;
      5355: goto B5355;
      5359: goto B5359;
      5364: goto B5364;
      5371: goto B5371;
      5376: goto B5376;
      5380: goto B5380;
      5384: goto B5384;
      5389: goto B5389;
      5396: goto B5396;
      5401: goto B5401;
      5405: goto B5405;
      5409: goto B5409;
      5414: goto B5414;
      5421: goto B5421;
      5426: goto B5426;
      5427: goto B5427;
      5430: goto B5430;
      5436: goto B5436;
    else D.Trap('invalid continuation') end;
  B5218:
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
    if v7=0 then begin D.Step(5426); goto B5426 end else begin D.Step(5236); goto B5236 end;
  B5236:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5245;
    D.Enter(9,D.Frame^);
    Exit;
  B5245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5251;
    D.Enter(9,D.Frame^);
    Exit;
  B5251:
    D.Words[D.Check(D.Frame^+7)] := 54;
    begin D.Step(5430); goto B5430 end;
  B5256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5259;
    D.Enter(6,D.Frame^);
    Exit;
  B5259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(134);
    PC := 5266;
    D.Enter(54,v3);
    Exit;
  B5266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(34) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5280); goto B5280 end else begin D.Step(5275); goto B5275 end;
  B5275:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),16);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(5280); goto B5280 end;
  B5280:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 15);
    if v2=0 then begin D.Step(5290); goto B5290 end else begin D.Step(5285); goto B5285 end;
  B5285:
    D.Words[D.Check(D.Frame^+7)] := 59;
    begin D.Step(5430); goto B5430 end;
  B5290:
    D.Words[D.Check(D.Frame^+7)] := 60;
    begin D.Step(5430); goto B5430 end;
  B5295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5299;
    D.Enter(10,D.Frame^);
    Exit;
  B5299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5303;
    D.Enter(10,D.Frame^);
    Exit;
  B5303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5308;
    D.Enter(9,D.Frame^);
    Exit;
  B5308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5318;
    D.Enter(54,v3);
    Exit;
  B5318:
    D.Words[D.Check(D.Frame^+7)] := 55;
    begin D.Step(5430); goto B5430 end;
  B5323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5327;
    D.Enter(10,D.Frame^);
    Exit;
  B5327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5331;
    D.Enter(10,D.Frame^);
    Exit;
  B5331:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5336;
    D.Enter(9,D.Frame^);
    Exit;
  B5336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5346;
    D.Enter(54,v3);
    Exit;
  B5346:
    D.Words[D.Check(D.Frame^+7)] := 54;
    begin D.Step(5430); goto B5430 end;
  B5351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5355;
    D.Enter(10,D.Frame^);
    Exit;
  B5355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5359;
    D.Enter(10,D.Frame^);
    Exit;
  B5359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5364;
    D.Enter(9,D.Frame^);
    Exit;
  B5364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(134);
    PC := 5371;
    D.Enter(54,v3);
    Exit;
  B5371:
    D.Words[D.Check(D.Frame^+7)] := 56;
    begin D.Step(5430); goto B5430 end;
  B5376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5380;
    D.Enter(10,D.Frame^);
    Exit;
  B5380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5384;
    D.Enter(10,D.Frame^);
    Exit;
  B5384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5389;
    D.Enter(9,D.Frame^);
    Exit;
  B5389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(134);
    PC := 5396;
    D.Enter(54,v3);
    Exit;
  B5396:
    D.Words[D.Check(D.Frame^+7)] := 57;
    begin D.Step(5430); goto B5430 end;
  B5401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5405;
    D.Enter(10,D.Frame^);
    Exit;
  B5405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5409;
    D.Enter(10,D.Frame^);
    Exit;
  B5409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5414;
    D.Enter(9,D.Frame^);
    Exit;
  B5414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(134);
    PC := 5421;
    D.Enter(54,v3);
    Exit;
  B5421:
    D.Words[D.Check(D.Frame^+7)] := 58;
    begin D.Step(5430); goto B5430 end;
  B5426:
    v1 := D.Argument();
    begin D.Step(5427); goto B5427 end;
  B5427:
    D.Trap('TRAP 72');
    Exit;
  B5430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5436;
    D.Enter(53,v4);
    Exit;
  B5436:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B5437, B5451, B5467, B5470, B5472, B5473, B5474, B5477, B5481, B5487;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5437: goto B5437;
      5451: goto B5451;
      5467: goto B5467;
      5470: goto B5470;
      5472: goto B5472;
      5473: goto B5473;
      5474: goto B5474;
      5477: goto B5477;
      5481: goto B5481;
      5487: goto B5487;
    else D.Trap('invalid continuation') end;
  B5437:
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
    PC := 5451;
    D.Enter(52,v5);
    Exit;
  B5451:
    v1 := D.ExternalWord(D.Target(4),2);
    if (v1<0) or (v1>77) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(Int64(v1) - (11));
    v3 := Ord((v2>=0) and (v2<=54));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5472); goto B5472 end else begin D.Step(5467); goto B5467 end;
  B5467:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5470:
    begin D.Step(5474); goto B5474 end;
  B5472:
    v1 := D.Argument();
    begin D.Step(5473); goto B5473 end;
  B5473:
    D.ReturnFrame();
    Exit;
  B5474:
    PC := 5477;
    D.Invoke(D.Target(4),3);
    Exit;
  B5477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5481;
    D.Enter(52,v2);
    Exit;
  B5481:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5487;
    D.Enter(55,v4);
    Exit;
  B5487:
    begin D.Step(5451); goto B5451 end;
  end;
  procedure Routine57;
  label B5489, B5502, B5505, B5509, B5519, B5521, B5528, B5531, B5535, B5545, B5552, B5557, B5562, B5564, B5568, B5580, B5585, B5591, B5592, B5595, B5599, B5605, B5611, B5617, B5624, B5626, B5635, B5640, B5646, B5648, B5652, B5656, B5661, B5671, B5676, B5683, B5685, B5690, B5697, B5699, B5702;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5489: goto B5489;
      5502: goto B5502;
      5505: goto B5505;
      5509: goto B5509;
      5519: goto B5519;
      5521: goto B5521;
      5528: goto B5528;
      5531: goto B5531;
      5535: goto B5535;
      5545: goto B5545;
      5552: goto B5552;
      5557: goto B5557;
      5562: goto B5562;
      5564: goto B5564;
      5568: goto B5568;
      5580: goto B5580;
      5585: goto B5585;
      5591: goto B5591;
      5592: goto B5592;
      5595: goto B5595;
      5599: goto B5599;
      5605: goto B5605;
      5611: goto B5611;
      5617: goto B5617;
      5624: goto B5624;
      5626: goto B5626;
      5635: goto B5635;
      5640: goto B5640;
      5646: goto B5646;
      5648: goto B5648;
      5652: goto B5652;
      5656: goto B5656;
      5661: goto B5661;
      5671: goto B5671;
      5676: goto B5676;
      5683: goto B5683;
      5685: goto B5685;
      5690: goto B5690;
      5697: goto B5697;
      5699: goto B5699;
      5702: goto B5702;
    else D.Trap('invalid continuation') end;
  B5489:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 = 14);
    if v4=0 then begin D.Step(5521); goto B5521 end else begin D.Step(5502); goto B5502 end;
  B5502:
    PC := 5505;
    D.Invoke(D.Target(4),3);
    Exit;
  B5505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5509;
    D.Enter(56,v2);
    Exit;
  B5509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5519;
    D.Enter(54,v3);
    Exit;
  B5519:
    begin D.Step(5568); goto B5568 end;
  B5521:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(5564); goto B5564 end else begin D.Step(5528); goto B5528 end;
  B5528:
    PC := 5531;
    D.Invoke(D.Target(4),3);
    Exit;
  B5531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5535;
    D.Enter(56,v2);
    Exit;
  B5535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5545;
    D.Enter(54,v3);
    Exit;
  B5545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(5557); goto B5557 end else begin D.Step(5552); goto B5552 end;
  B5552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5557); goto B5557 end;
  B5557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(53);
    PC := 5562;
    D.Enter(17,D.Frame^);
    Exit;
  B5562:
    begin D.Step(5568); goto B5568 end;
  B5564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5568;
    D.Enter(56,v2);
    Exit;
  B5568:
    v1 := D.ExternalWord(D.Target(4),2);
    if (v1<0) or (v1>77) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(5592); goto B5592 end else begin D.Step(5580); goto B5580 end;
  B5580:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(5592); goto B5592 end else begin D.Step(5585); goto B5585 end;
  B5585:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 59);
    if v2=0 then begin D.Step(5592); goto B5592 end else begin D.Step(5591); goto B5591 end;
  B5591:
    D.ReturnFrame();
    Exit;
  B5592:
    PC := 5595;
    D.Invoke(D.Target(4),3);
    Exit;
  B5595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 5599;
    D.Enter(56,v2);
    Exit;
  B5599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(5626); goto B5626 end else begin D.Step(5605); goto B5605 end;
  B5605:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5611;
    D.Enter(9,D.Frame^);
    Exit;
  B5611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5617;
    D.Enter(9,D.Frame^);
    Exit;
  B5617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(52);
    PC := 5624;
    D.Enter(53,v3);
    Exit;
  B5624:
    begin D.Step(5568); goto B5568 end;
  B5626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(4224) shr (v3 and 31)));
    if v4=0 then begin D.Step(5648); goto B5648 end else begin D.Step(5635); goto B5635 end;
  B5635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5640;
    D.Enter(10,D.Frame^);
    Exit;
  B5640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5646;
    D.Enter(9,D.Frame^);
    Exit;
  B5646:
    begin D.Step(5661); goto B5661 end;
  B5648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5652;
    D.Enter(10,D.Frame^);
    Exit;
  B5652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5656;
    D.Enter(10,D.Frame^);
    Exit;
  B5656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5661;
    D.Enter(9,D.Frame^);
    Exit;
  B5661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(65766);
    PC := 5671;
    D.Enter(54,v3);
    Exit;
  B5671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(5685); goto B5685 end else begin D.Step(5676); goto B5676 end;
  B5676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(53);
    PC := 5683;
    D.Enter(53,v3);
    Exit;
  B5683:
    begin D.Step(5568); goto B5568 end;
  B5685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 14);
    if v2=0 then begin D.Step(5699); goto B5699 end else begin D.Step(5690); goto B5690 end;
  B5690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(52);
    PC := 5697;
    D.Enter(53,v3);
    Exit;
  B5697:
    begin D.Step(5568); goto B5568 end;
  B5699:
    D.Trap('TRAP 72');
    Exit;
  B5702:
    begin D.Step(5568); goto B5568 end;
  end;
  procedure Routine58;
  label B5704, B5719, B5731, B5736, B5738, B5743, B5749, B5754, B5765, B5774, B5776, B5787, B5794, B5796, B5802, B5808, B5811, B5813, B5818, B5829, B5836, B5838, B5844, B5850, B5853, B5855, B5860, B5862, B5873, B5877, B5882, B5889, B5894, B5897, B5899, B5908, B5913, B5916, B5918, B5926, B5928, B5933, B5941, B5944, B5949, B5954, B5959, B5964, B5969, B5974, B5978, B5989;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5704: goto B5704;
      5719: goto B5719;
      5731: goto B5731;
      5736: goto B5736;
      5738: goto B5738;
      5743: goto B5743;
      5749: goto B5749;
      5754: goto B5754;
      5765: goto B5765;
      5774: goto B5774;
      5776: goto B5776;
      5787: goto B5787;
      5794: goto B5794;
      5796: goto B5796;
      5802: goto B5802;
      5808: goto B5808;
      5811: goto B5811;
      5813: goto B5813;
      5818: goto B5818;
      5829: goto B5829;
      5836: goto B5836;
      5838: goto B5838;
      5844: goto B5844;
      5850: goto B5850;
      5853: goto B5853;
      5855: goto B5855;
      5860: goto B5860;
      5862: goto B5862;
      5873: goto B5873;
      5877: goto B5877;
      5882: goto B5882;
      5889: goto B5889;
      5894: goto B5894;
      5897: goto B5897;
      5899: goto B5899;
      5908: goto B5908;
      5913: goto B5913;
      5916: goto B5916;
      5918: goto B5918;
      5926: goto B5926;
      5928: goto B5928;
      5933: goto B5933;
      5941: goto B5941;
      5944: goto B5944;
      5949: goto B5949;
      5954: goto B5954;
      5959: goto B5959;
      5964: goto B5964;
      5969: goto B5969;
      5974: goto B5974;
      5978: goto B5978;
      5989: goto B5989;
    else D.Trap('invalid continuation') end;
  B5704:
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
    if v6=0 then begin D.Step(5754); goto B5754 end else begin D.Step(5719); goto B5719 end;
  B5719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(65568) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5738); goto B5738 end else begin D.Step(5731); goto B5731 end;
  B5731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 5736;
    D.Enter(16,D.Frame^);
    Exit;
  B5736:
    begin D.Step(5749); goto B5749 end;
  B5738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 5743;
    D.Enter(10,D.Frame^);
    Exit;
  B5743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5749;
    D.Enter(9,D.Frame^);
    Exit;
  B5749:
    D.Words[D.Check(D.Frame^+8)] := 51;
    begin D.Step(5978); goto B5978 end;
  B5754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5774); goto B5774 end end else begin D.Step(5765); goto B5765 end;
  B5765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    D.ResultWord(v4);
    begin D.Step(5774); goto B5774 end;
  B5774:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5862); goto B5862 end else begin D.Step(5776); goto B5776 end;
  B5776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    if v4=0 then begin D.Step(5796); goto B5796 end else begin D.Step(5787); goto B5787 end;
  B5787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5794;
    D.Enter(9,D.Frame^);
    Exit;
  B5794:
    begin D.Step(5818); goto B5818 end;
  B5796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5813); goto B5813 end else begin D.Step(5802); goto B5802 end;
  B5802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5808;
    D.Enter(9,D.Frame^);
    Exit;
  B5808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5811;
    D.Enter(31,D.Frame^);
    Exit;
  B5811:
    begin D.Step(5818); goto B5818 end;
  B5813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 5818;
    D.Enter(16,D.Frame^);
    Exit;
  B5818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    if v4=0 then begin D.Step(5838); goto B5838 end else begin D.Step(5829); goto B5829 end;
  B5829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5836;
    D.Enter(9,D.Frame^);
    Exit;
  B5836:
    begin D.Step(5933); goto B5933 end;
  B5838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5855); goto B5855 end else begin D.Step(5844); goto B5844 end;
  B5844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5850;
    D.Enter(9,D.Frame^);
    Exit;
  B5850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5853;
    D.Enter(31,D.Frame^);
    Exit;
  B5853:
    begin D.Step(5933); goto B5933 end;
  B5855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 5860;
    D.Enter(16,D.Frame^);
    Exit;
  B5860:
    begin D.Step(5933); goto B5933 end;
  B5862:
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
    PC := 5873;
    D.Enter(10,D.Frame^);
    Exit;
  B5873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5877;
    D.Enter(10,D.Frame^);
    Exit;
  B5877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5882;
    D.Enter(9,D.Frame^);
    Exit;
  B5882:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(53504) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(5897); goto B5897 end end else begin D.Step(5889); goto B5889 end;
  B5889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.ResultWord(0); begin D.Step(5897); goto B5897 end end else begin D.Step(5894); goto B5894 end;
  B5894:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 6);
    D.ResultWord(v2);
    begin D.Step(5897); goto B5897 end;
  B5897:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5926); goto B5926 end end else begin D.Step(5899); goto B5899 end;
  B5899:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(65568) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(5916); goto B5916 end end else begin D.Step(5908); goto B5908 end;
  B5908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 9);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5916); goto B5916 end end else begin D.Step(5913); goto B5913 end;
  B5913:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 10);
    D.ResultWord(v2);
    begin D.Step(5916); goto B5916 end;
  B5916:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5926); goto B5926 end end else begin D.Step(5918); goto B5918 end;
  B5918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(122878) shr (v1 and 31)));
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(5926); goto B5926 end;
  B5926:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5933); goto B5933 end else begin D.Step(5928); goto B5928 end;
  B5928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 5933;
    D.Enter(16,D.Frame^);
    Exit;
  B5933:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5974); goto B5974 end else begin D.Step(5941); goto B5941 end;
  B5941:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5944:
    D.Words[D.Check(D.Frame^+8)] := 45;
    begin D.Step(5978); goto B5978 end;
  B5949:
    D.Words[D.Check(D.Frame^+8)] := 46;
    begin D.Step(5978); goto B5978 end;
  B5954:
    D.Words[D.Check(D.Frame^+8)] := 47;
    begin D.Step(5978); goto B5978 end;
  B5959:
    D.Words[D.Check(D.Frame^+8)] := 49;
    begin D.Step(5978); goto B5978 end;
  B5964:
    D.Words[D.Check(D.Frame^+8)] := 48;
    begin D.Step(5978); goto B5978 end;
  B5969:
    D.Words[D.Check(D.Frame^+8)] := 50;
    begin D.Step(5978); goto B5978 end;
  B5974:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B5978:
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
    PC := 5989;
    D.Enter(53,v6);
    Exit;
  B5989:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B5990, B6003, B6021, B6024, B6026, B6027, B6028, B6031, B6034, B6039;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5990: goto B5990;
      6003: goto B6003;
      6021: goto B6021;
      6024: goto B6024;
      6026: goto B6026;
      6027: goto B6027;
      6028: goto B6028;
      6031: goto B6031;
      6034: goto B6034;
      6039: goto B6039;
    else D.Trap('invalid continuation') end;
  B5990:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+235;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6003;
    D.Enter(57,D.Frame^);
    Exit;
  B6003:
    v1 := D.ExternalWord(D.Target(4),2);
    if (v1<0) or (v1>77) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := LongInt(Int64(v2) - (5));
    v4 := Ord((v3>=0) and (v3<=48));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(6026); goto B6026 end else begin D.Step(6021); goto B6021 end;
  B6021:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6024:
    begin D.Step(6028); goto B6028 end;
  B6026:
    v1 := D.Argument();
    begin D.Step(6027); goto B6027 end;
  B6027:
    D.ReturnFrame();
    Exit;
  B6028:
    PC := 6031;
    D.Invoke(D.Target(4),3);
    Exit;
  B6031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6034;
    D.Enter(57,D.Frame^);
    Exit;
  B6034:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6039;
    D.Enter(58,D.Frame^);
    Exit;
  B6039:
    begin D.Step(6003); goto B6003 end;
  end;
  procedure Routine59;
  label B6041, B6044, B6050, B6055;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6041: goto B6041;
      6044: goto B6044;
      6050: goto B6050;
      6055: goto B6055;
    else D.Trap('invalid continuation') end;
  B6041:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 6044;
    D.Enter(15,D.Frame^);
    Exit;
  B6044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(6055); goto B6055 end else begin D.Step(6050); goto B6050 end;
  B6050:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 6055;
    D.Enter(16,D.Frame^);
    Exit;
  B6055:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B6056, B6068, B6076, B6080, B6082, B6087, B6092;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6056: goto B6056;
      6068: goto B6068;
      6076: goto B6076;
      6080: goto B6080;
      6082: goto B6082;
      6087: goto B6087;
      6092: goto B6092;
    else D.Trap('invalid continuation') end;
  B6056:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(1536) shr (v4 and 31)));
    if v5=0 then begin D.Step(6092); goto B6092 end else begin D.Step(6068); goto B6068 end;
  B6068:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6080); goto B6080 end end else begin D.Step(6076); goto B6076 end;
  B6076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(6080); goto B6080 end;
  B6080:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6092); goto B6092 end else begin D.Step(6082); goto B6082 end;
  B6082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 6087;
    D.Enter(17,D.Frame^);
    Exit;
  B6087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    begin D.Step(6092); goto B6092 end;
  B6092:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B6093, B6103, B6108, B6109, B6115, B6120, B6121, B6127, B6130, B6132, B6143, B6147, B6149, B6152, B6154, B6158, B6163, B6169, B6176;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6093: goto B6093;
      6103: goto B6103;
      6108: goto B6108;
      6109: goto B6109;
      6115: goto B6115;
      6120: goto B6120;
      6121: goto B6121;
      6127: goto B6127;
      6130: goto B6130;
      6132: goto B6132;
      6143: goto B6143;
      6147: goto B6147;
      6149: goto B6149;
      6152: goto B6152;
      6154: goto B6154;
      6158: goto B6158;
      6163: goto B6163;
      6169: goto B6169;
      6176: goto B6176;
    else D.Trap('invalid continuation') end;
  B6093:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(6109); goto B6109 end else begin D.Step(6103); goto B6103 end;
  B6103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(52);
    PC := 6108;
    D.Enter(16,D.Frame^);
    Exit;
  B6108:
    D.ReturnFrame();
    Exit;
  B6109:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(6121); goto B6121 end else begin D.Step(6115); goto B6115 end;
  B6115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(56);
    PC := 6120;
    D.Enter(16,D.Frame^);
    Exit;
  B6120:
    D.ReturnFrame();
    Exit;
  B6121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6154); goto B6154 end else begin D.Step(6127); goto B6127 end;
  B6127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 6130;
    D.Enter(7,D.Frame^);
    Exit;
  B6130:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6154); goto B6154 end else begin D.Step(6132); goto B6132 end;
  B6132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(1441792) shr (v3 and 31)));
    if v4=0 then begin D.Step(6154); goto B6154 end else begin D.Step(6143); goto B6143 end;
  B6143:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    PC := 6147;
    D.Enter(7,D.Frame^);
    Exit;
  B6147:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6154); goto B6154 end else begin D.Step(6149); goto B6149 end;
  B6149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6152;
    D.Enter(31,D.Frame^);
    Exit;
  B6152:
    begin D.Step(6169); goto B6169 end;
  B6154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6158;
    D.Enter(10,D.Frame^);
    Exit;
  B6158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6163;
    D.Enter(14,D.Frame^);
    Exit;
  B6163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6169;
    D.Enter(61,v4);
    Exit;
  B6169:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(73);
    PC := 6176;
    D.Invoke(D.Target(8),2);
    Exit;
  B6176:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v8)+6)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B6189, B6200, B6208, B6211, B6214, B6216, B6221, B6222, B6227;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6189: goto B6189;
      6200: goto B6200;
      6208: goto B6208;
      6211: goto B6211;
      6214: goto B6214;
      6216: goto B6216;
      6221: goto B6221;
      6222: goto B6222;
      6227: goto B6227;
    else D.Trap('invalid continuation') end;
  B6189:
    D.Reserve(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 6200;
    D.Enter(19,D.Frame^);
    Exit;
  B6200:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 29);
    if v2=0 then begin D.Step(6222); goto B6222 end else begin D.Step(6208); goto B6208 end;
  B6208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6211;
    D.Enter(24,D.Frame^);
    Exit;
  B6211:
    PC := 6214;
    D.Invoke(D.Target(4),3);
    Exit;
  B6214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6216;
    D.Enter(15,D.Frame^);
    Exit;
  B6216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6221;
    D.Enter(62,v3);
    Exit;
  B6221:
    D.ReturnFrame();
    Exit;
  B6222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6227;
    D.Enter(39,D.Frame^);
    Exit;
  B6227:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B6228, B6240, B6242, B6250, B6258, B6266, B6269, B6277, B6278, B6286, B6289, B6296;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6228: goto B6228;
      6240: goto B6240;
      6242: goto B6242;
      6250: goto B6250;
      6258: goto B6258;
      6266: goto B6266;
      6269: goto B6269;
      6277: goto B6277;
      6278: goto B6278;
      6286: goto B6286;
      6289: goto B6289;
      6296: goto B6296;
    else D.Trap('invalid continuation') end;
  B6228:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(76);
    PC := 6240;
    D.Invoke(D.Target(8),2);
    Exit;
  B6240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6242;
    D.Enter(15,D.Frame^);
    Exit;
  B6242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    D.ResultWord(76);
    PC := 6250;
    D.Enter(4,D.Frame^);
    Exit;
  B6250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6258;
    D.Enter(60,D.Frame^);
    Exit;
  B6258:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(6278); goto B6278 end else begin D.Step(6266); goto B6266 end;
  B6266:
    PC := 6269;
    D.Invoke(D.Target(4),3);
    Exit;
  B6269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6277;
    D.Enter(60,D.Frame^);
    Exit;
  B6277:
    D.ReturnFrame();
    Exit;
  B6278:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(6296); goto B6296 end else begin D.Step(6286); goto B6286 end;
  B6286:
    PC := 6289;
    D.Invoke(D.Target(4),3);
    Exit;
  B6289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 6296;
    D.Enter(64,v4);
    Exit;
  B6296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B6297, B6309, B6312, B6321, B6323, B6330, B6338, B6347, B6353;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6297: goto B6297;
      6309: goto B6309;
      6312: goto B6312;
      6321: goto B6321;
      6323: goto B6323;
      6330: goto B6330;
      6338: goto B6338;
      6347: goto B6347;
      6353: goto B6353;
    else D.Trap('invalid continuation') end;
  B6297:
    D.Reserve(1);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(80);
    PC := 6309;
    D.Invoke(D.Target(8),2);
    Exit;
  B6309:
    PC := 6312;
    D.Invoke(D.Target(4),3);
    Exit;
  B6312:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(6353); goto B6353 end else begin D.Step(6321); goto B6321 end;
  B6321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6323;
    D.Enter(15,D.Frame^);
    Exit;
  B6323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 6330;
    D.Enter(10,D.Frame^);
    Exit;
  B6330:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6338;
    D.Enter(14,D.Frame^);
    Exit;
  B6338:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6347;
    D.Enter(61,v5);
    Exit;
  B6347:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    begin D.Step(6353); goto B6353 end;
  B6353:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B6354, B6364, B6371, B6374, B6377, B6382, B6388, B6399, B6404, B6412, B6417, B6423, B6428, B6435, B6447, B6456, B6466, B6476, B6492, B6501, B6504, B6509, B6512;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6354: goto B6354;
      6364: goto B6364;
      6371: goto B6371;
      6374: goto B6374;
      6377: goto B6377;
      6382: goto B6382;
      6388: goto B6388;
      6399: goto B6399;
      6404: goto B6404;
      6412: goto B6412;
      6417: goto B6417;
      6423: goto B6423;
      6428: goto B6428;
      6435: goto B6435;
      6447: goto B6447;
      6456: goto B6456;
      6466: goto B6466;
      6476: goto B6476;
      6492: goto B6492;
      6501: goto B6501;
      6504: goto B6504;
      6509: goto B6509;
      6512: goto B6512;
    else D.Trap('invalid continuation') end;
  B6354:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 6364;
    D.Invoke(D.Target(4),3);
    Exit;
  B6364:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(72);
    PC := 6371;
    D.Invoke(D.Target(8),2);
    Exit;
  B6371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6374;
    D.Enter(19,D.Frame^);
    Exit;
  B6374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6377;
    D.Enter(24,D.Frame^);
    Exit;
  B6377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 6382;
    D.Enter(17,D.Frame^);
    Exit;
  B6382:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 6388;
    D.Invoke(D.Target(5),1);
    Exit;
  B6388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 3);
    if v6=0 then begin D.Step(6404); goto B6404 end else begin D.Step(6399); goto B6399 end;
  B6399:
    D.ResultWord(47);
    PC := 6404;
    D.Invoke(D.Target(4),5);
    Exit;
  B6404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 19);
    if v4=0 then begin D.Step(6417); goto B6417 end else begin D.Step(6412); goto B6412 end;
  B6412:
    D.ResultWord(49);
    PC := 6417;
    D.Invoke(D.Target(4),5);
    Exit;
  B6417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(6428); goto B6428 end else begin D.Step(6423); goto B6423 end;
  B6423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    begin D.Step(6428); goto B6428 end;
  B6428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 6435;
    D.Invoke(D.Target(5),25);
    Exit;
  B6435:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 6447;
    D.Invoke(D.Target(8),14);
    Exit;
  B6447:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6456;
    D.Invoke(D.Target(8),4);
    Exit;
  B6456:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    D.ResultWord(73);
    PC := 6466;
    D.Invoke(D.Target(8),2);
    Exit;
  B6466:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6476;
    D.Invoke(D.Target(8),20);
    Exit;
  B6476:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.Check(Int64(v9)+6)] := v11;
    D.ResultWord(40);
    PC := 6492;
    D.Enter(4,D.Frame^);
    Exit;
  B6492:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6501;
    D.Enter(60,D.Frame^);
    Exit;
  B6501:
    D.ResultWord(44);
    PC := 6504;
    D.Enter(4,D.Frame^);
    Exit;
  B6504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(6512); goto B6512 end else begin D.Step(6509); goto B6509 end;
  B6509:
    D.Trap('TRAP 72');
    Exit;
  B6512:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(11)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B6516, B6528, B6537, B6541, B6543, B6547, B6554, B6558, B6563, B6565, B6571, B6576, B6582, B6587, B6598, B6601, B6604, B6606, B6610, B6615, B6622, B6629, B6640, B6643, B6645, B6652, B6660, B6665, B6673, B6676, B6678, B6683, B6690, B6695, B6702, B6706, B6711, B6719, B6728, B6731;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6516: goto B6516;
      6528: goto B6528;
      6537: goto B6537;
      6541: goto B6541;
      6543: goto B6543;
      6547: goto B6547;
      6554: goto B6554;
      6558: goto B6558;
      6563: goto B6563;
      6565: goto B6565;
      6571: goto B6571;
      6576: goto B6576;
      6582: goto B6582;
      6587: goto B6587;
      6598: goto B6598;
      6601: goto B6601;
      6604: goto B6604;
      6606: goto B6606;
      6610: goto B6610;
      6615: goto B6615;
      6622: goto B6622;
      6629: goto B6629;
      6640: goto B6640;
      6643: goto B6643;
      6645: goto B6645;
      6652: goto B6652;
      6660: goto B6660;
      6665: goto B6665;
      6673: goto B6673;
      6676: goto B6676;
      6678: goto B6678;
      6683: goto B6683;
      6690: goto B6690;
      6695: goto B6695;
      6702: goto B6702;
      6706: goto B6706;
      6711: goto B6711;
      6719: goto B6719;
      6728: goto B6728;
      6731: goto B6731;
    else D.Trap('invalid continuation') end;
  B6516:
    D.Reserve(4);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    PC := 6528;
    D.Invoke(D.Target(4),3);
    Exit;
  B6528:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    if v2=0 then begin D.Step(6543); goto B6543 end else begin D.Step(6537); goto B6537 end;
  B6537:
    D.ResultWord(0);
    PC := 6541;
    D.Invoke(D.Target(4),6);
    Exit;
  B6541:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6543); goto B6543 end;
  B6543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6547;
    D.Invoke(D.Target(5),10);
    Exit;
  B6547:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(6565); goto B6565 end else begin D.Step(6554); goto B6554 end;
  B6554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(6587); goto B6587 end else begin D.Step(6558); goto B6558 end;
  B6558:
    D.ResultWord(52);
    PC := 6563;
    D.Invoke(D.Target(4),5);
    Exit;
  B6563:
    begin D.Step(6587); goto B6587 end;
  B6565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(6576); goto B6576 end else begin D.Step(6571); goto B6571 end;
  B6571:
    D.ResultWord(56);
    PC := 6576;
    D.Invoke(D.Target(4),5);
    Exit;
  B6576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(6587); goto B6587 end else begin D.Step(6582); goto B6582 end;
  B6582:
    D.ResultWord(61);
    PC := 6587;
    D.Invoke(D.Target(4),5);
    Exit;
  B6587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (5));
    D.ResultWord(v5);
    PC := 6598;
    D.Invoke(D.Target(5),19);
    Exit;
  B6598:
    PC := 6601;
    D.Invoke(D.Target(4),3);
    Exit;
  B6601:
    D.ResultWord(29);
    PC := 6604;
    D.Enter(4,D.Frame^);
    Exit;
  B6604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6606;
    D.Enter(15,D.Frame^);
    Exit;
  B6606:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6610;
    D.Enter(10,D.Frame^);
    Exit;
  B6610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6615;
    D.Enter(9,D.Frame^);
    Exit;
  B6615:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(78);
    PC := 6622;
    D.Invoke(D.Target(8),2);
    Exit;
  B6622:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(73);
    PC := 6629;
    D.Invoke(D.Target(8),1);
    Exit;
  B6629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6640;
    D.Invoke(D.Target(8),20);
    Exit;
  B6640:
    D.ResultWord(68);
    PC := 6643;
    D.Enter(4,D.Frame^);
    Exit;
  B6643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6645;
    D.Enter(15,D.Frame^);
    Exit;
  B6645:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 6652;
    D.Invoke(D.Target(8),2);
    Exit;
  B6652:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6660;
    D.Enter(10,D.Frame^);
    Exit;
  B6660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6665;
    D.Enter(9,D.Frame^);
    Exit;
  B6665:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 34);
    if v2=0 then begin D.Step(6706); goto B6706 end else begin D.Step(6673); goto B6673 end;
  B6673:
    PC := 6676;
    D.Invoke(D.Target(4),3);
    Exit;
  B6676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6678;
    D.Enter(15,D.Frame^);
    Exit;
  B6678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6683;
    D.Enter(10,D.Frame^);
    Exit;
  B6683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(6695); goto B6695 end else begin D.Step(6690); goto B6690 end;
  B6690:
    D.ResultWord(19);
    PC := 6695;
    D.Invoke(D.Target(4),5);
    Exit;
  B6695:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(52);
    PC := 6702;
    D.Invoke(D.Target(8),2);
    Exit;
  B6702:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    begin D.Step(6706); goto B6706 end;
  B6706:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 6711;
    D.Invoke(D.Target(8),18);
    Exit;
  B6711:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    D.ResultWord(40);
    PC := 6719;
    D.Enter(4,D.Frame^);
    Exit;
  B6719:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 6728;
    D.Enter(60,D.Frame^);
    Exit;
  B6728:
    D.ResultWord(44);
    PC := 6731;
    D.Enter(4,D.Frame^);
    Exit;
  B6731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B6737, B6747, B6750, B6754, B6759, B6766, B6773, B6786, B6789, B6792, B6796, B6801, B6808, B6813, B6821, B6824, B6826, B6834, B6839, B6842, B6850, B6858, B6866, B6869;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6737: goto B6737;
      6747: goto B6747;
      6750: goto B6750;
      6754: goto B6754;
      6759: goto B6759;
      6766: goto B6766;
      6773: goto B6773;
      6786: goto B6786;
      6789: goto B6789;
      6792: goto B6792;
      6796: goto B6796;
      6801: goto B6801;
      6808: goto B6808;
      6813: goto B6813;
      6821: goto B6821;
      6824: goto B6824;
      6826: goto B6826;
      6834: goto B6834;
      6839: goto B6839;
      6842: goto B6842;
      6850: goto B6850;
      6858: goto B6858;
      6866: goto B6866;
      6869: goto B6869;
    else D.Trap('invalid continuation') end;
  B6737:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(6747); goto B6747 end;
  B6747:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6750;
    D.Enter(59,D.Frame^);
    Exit;
  B6750:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6754;
    D.Enter(10,D.Frame^);
    Exit;
  B6754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6759;
    D.Enter(9,D.Frame^);
    Exit;
  B6759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6766;
    D.Enter(61,v5);
    Exit;
  B6766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 6773;
    D.Invoke(D.Target(8),2);
    Exit;
  B6773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.ExternalWord(D.Target(4),2);
    v6 := Ord(v5 = 30);
    if v6=0 then begin D.Step(6813); goto B6813 end else begin D.Step(6786); goto B6786 end;
  B6786:
    PC := 6789;
    D.Invoke(D.Target(4),3);
    Exit;
  B6789:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 6792;
    D.Enter(59,D.Frame^);
    Exit;
  B6792:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6796;
    D.Enter(10,D.Frame^);
    Exit;
  B6796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6801;
    D.Enter(9,D.Frame^);
    Exit;
  B6801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6808;
    D.Enter(61,v5);
    Exit;
  B6808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    begin D.Step(6813); goto B6813 end;
  B6813:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(6826); goto B6826 end else begin D.Step(6821); goto B6821 end;
  B6821:
    PC := 6824;
    D.Invoke(D.Target(4),3);
    Exit;
  B6824:
    begin D.Step(6747); goto B6747 end;
  B6826:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(6839); goto B6839 end else begin D.Step(6834); goto B6834 end;
  B6834:
    D.ResultWord(21);
    PC := 6839;
    D.Invoke(D.Target(4),6);
    Exit;
  B6839:
    PC := 6842;
    D.Invoke(D.Target(4),3);
    Exit;
  B6842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 6850;
    D.Enter(60,D.Frame^);
    Exit;
  B6850:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(6869); goto B6869 end else begin D.Step(6858); goto B6858 end;
  B6858:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(6869); goto B6869 end else begin D.Step(6866); goto B6866 end;
  B6866:
    D.ResultWord(17);
    PC := 6869;
    D.Enter(4,D.Frame^);
    Exit;
  B6869:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B6870, B6882, B6885, B6887, B6893, B6896, B6904, B6912, B6920, B6928, B6931, B6933, B6943, B6950, B6954, B6957, B6962, B6970, B6978, B6988, B6991, B7001, B7004;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6870: goto B6870;
      6882: goto B6882;
      6885: goto B6885;
      6887: goto B6887;
      6893: goto B6893;
      6896: goto B6896;
      6904: goto B6904;
      6912: goto B6912;
      6920: goto B6920;
      6928: goto B6928;
      6931: goto B6931;
      6933: goto B6933;
      6943: goto B6943;
      6950: goto B6950;
      6954: goto B6954;
      6957: goto B6957;
      6962: goto B6962;
      6970: goto B6970;
      6978: goto B6978;
      6988: goto B6988;
      6991: goto B6991;
      7001: goto B7001;
      7004: goto B7004;
    else D.Trap('invalid continuation') end;
  B6870:
    D.Reserve(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(77);
    PC := 6882;
    D.Invoke(D.Target(8),2);
    Exit;
  B6882:
    PC := 6885;
    D.Invoke(D.Target(4),3);
    Exit;
  B6885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6887;
    D.Enter(15,D.Frame^);
    Exit;
  B6887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6893;
    D.Invoke(D.Target(5),19);
    Exit;
  B6893:
    D.ResultWord(58);
    PC := 6896;
    D.Enter(4,D.Frame^);
    Exit;
  B6896:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(6904); goto B6904 end;
  B6904:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(6954); goto B6954 end else begin D.Step(6912); goto B6912 end;
  B6912:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(6954); goto B6954 end else begin D.Step(6920); goto B6920 end;
  B6920:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 17);
    if v2=0 then begin D.Step(6933); goto B6933 end else begin D.Step(6928); goto B6928 end;
  B6928:
    PC := 6931;
    D.Invoke(D.Target(4),3);
    Exit;
  B6931:
    begin D.Step(6904); goto B6904 end;
  B6933:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (5));
    D.ResultWord(v4);
    D.ResultWord(75);
    PC := 6943;
    D.Invoke(D.Target(8),2);
    Exit;
  B6943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 6950;
    D.Enter(69,D.Frame^);
    Exit;
  B6950:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(6904); goto B6904 end;
  B6954:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6962); goto B6962 end else begin D.Step(6957); goto B6957 end;
  B6957:
    D.ResultWord(60);
    PC := 6962;
    D.Invoke(D.Target(4),5);
    Exit;
  B6962:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (5));
    D.ResultWord(v4);
    PC := 6970;
    D.Invoke(D.Target(8),18);
    Exit;
  B6970:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(7001); goto B7001 end else begin D.Step(6978); goto B6978 end;
  B6978:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    D.ResultWord(72);
    PC := 6988;
    D.Invoke(D.Target(8),1);
    Exit;
  B6988:
    PC := 6991;
    D.Invoke(D.Target(4),3);
    Exit;
  B6991:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 7001;
    D.Enter(60,D.Frame^);
    Exit;
  B7001:
    D.ResultWord(44);
    PC := 7004;
    D.Enter(4,D.Frame^);
    Exit;
  B7004:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B7005, B7020, B7029, B7032, B7034, B7036, B7039, B7042, B7045, B7047, B7053, B7056, B7058, B7066, B7073, B7076, B7078, B7084, B7087, B7094, B7097, B7099, B7106, B7112, B7115, B7123, B7126, B7128, B7133, B7138, B7144, B7151, B7153, B7155, B7157, B7159, B7161, B7163, B7165, B7167, B7169, B7170, B7175, B7199, B7201, B7213, B7216, B7218, B7219, B7222, B7224, B7228;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7005: goto B7005;
      7020: goto B7020;
      7029: goto B7029;
      7032: goto B7032;
      7034: goto B7034;
      7036: goto B7036;
      7039: goto B7039;
      7042: goto B7042;
      7045: goto B7045;
      7047: goto B7047;
      7053: goto B7053;
      7056: goto B7056;
      7058: goto B7058;
      7066: goto B7066;
      7073: goto B7073;
      7076: goto B7076;
      7078: goto B7078;
      7084: goto B7084;
      7087: goto B7087;
      7094: goto B7094;
      7097: goto B7097;
      7099: goto B7099;
      7106: goto B7106;
      7112: goto B7112;
      7115: goto B7115;
      7123: goto B7123;
      7126: goto B7126;
      7128: goto B7128;
      7133: goto B7133;
      7138: goto B7138;
      7144: goto B7144;
      7151: goto B7151;
      7153: goto B7153;
      7155: goto B7155;
      7157: goto B7157;
      7159: goto B7159;
      7161: goto B7161;
      7163: goto B7163;
      7165: goto B7165;
      7167: goto B7167;
      7169: goto B7169;
      7170: goto B7170;
      7175: goto B7175;
      7199: goto B7199;
      7201: goto B7201;
      7213: goto B7213;
      7216: goto B7216;
      7218: goto B7218;
      7219: goto B7219;
      7222: goto B7222;
      7224: goto B7224;
      7228: goto B7228;
    else D.Trap('invalid continuation') end;
  B7005:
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
    begin D.Step(7020); goto B7020 end;
  B7020:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord((v1>=0) and (v1<=75));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(7169); goto B7169 end else begin D.Step(7029); goto B7029 end;
  B7029:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7032:
    PC := 7034;
    D.Enter(63,D.Frame^);
    Exit;
  B7034:
    begin D.Step(7201); goto B7201 end;
  B7036:
    PC := 7039;
    D.Invoke(D.Target(4),3);
    Exit;
  B7039:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7042;
    D.Enter(64,D.Frame^);
    Exit;
  B7042:
    D.ResultWord(44);
    PC := 7045;
    D.Enter(4,D.Frame^);
    Exit;
  B7045:
    begin D.Step(7201); goto B7201 end;
  B7047:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(78);
    PC := 7053;
    D.Invoke(D.Target(8),2);
    Exit;
  B7053:
    PC := 7056;
    D.Invoke(D.Target(4),3);
    Exit;
  B7056:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7058;
    D.Enter(15,D.Frame^);
    Exit;
  B7058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    D.ResultWord(40);
    PC := 7066;
    D.Enter(4,D.Frame^);
    Exit;
  B7066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7073;
    D.Enter(60,D.Frame^);
    Exit;
  B7073:
    D.ResultWord(44);
    PC := 7076;
    D.Enter(4,D.Frame^);
    Exit;
  B7076:
    begin D.Step(7201); goto B7201 end;
  B7078:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(78);
    PC := 7084;
    D.Invoke(D.Target(8),2);
    Exit;
  B7084:
    PC := 7087;
    D.Invoke(D.Target(4),3);
    Exit;
  B7087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7094;
    D.Enter(60,D.Frame^);
    Exit;
  B7094:
    D.ResultWord(71);
    PC := 7097;
    D.Enter(4,D.Frame^);
    Exit;
  B7097:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7099;
    D.Enter(15,D.Frame^);
    Exit;
  B7099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    begin D.Step(7201); goto B7201 end;
  B7106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(78);
    PC := 7112;
    D.Invoke(D.Target(8),2);
    Exit;
  B7112:
    PC := 7115;
    D.Invoke(D.Target(4),3);
    Exit;
  B7115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7123;
    D.Enter(60,D.Frame^);
    Exit;
  B7123:
    D.ResultWord(44);
    PC := 7126;
    D.Enter(4,D.Frame^);
    Exit;
  B7126:
    begin D.Step(7201); goto B7201 end;
  B7128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7138); goto B7138 end else begin D.Step(7133); goto B7133 end;
  B7133:
    D.ResultWord(58);
    PC := 7138;
    D.Invoke(D.Target(4),5);
    Exit;
  B7138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 7144;
    D.Invoke(D.Target(8),2);
    Exit;
  B7144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    PC := 7151;
    D.Invoke(D.Target(4),3);
    Exit;
  B7151:
    begin D.Step(7201); goto B7201 end;
  B7153:
    PC := 7155;
    D.Enter(65,D.Frame^);
    Exit;
  B7155:
    begin D.Step(7201); goto B7201 end;
  B7157:
    PC := 7159;
    D.Enter(67,D.Frame^);
    Exit;
  B7159:
    begin D.Step(7201); goto B7201 end;
  B7161:
    PC := 7163;
    D.Enter(68,D.Frame^);
    Exit;
  B7163:
    begin D.Step(7201); goto B7201 end;
  B7165:
    PC := 7167;
    D.Enter(66,D.Frame^);
    Exit;
  B7167:
    begin D.Step(7201); goto B7201 end;
  B7169:
    v1 := D.Argument();
    begin D.Step(7170); goto B7170 end;
  B7170:
    D.ResultWord(29);
    PC := 7175;
    D.Invoke(D.Target(4),5);
    Exit;
  B7175:
    v1 := D.Reserve(5);
    D.Words[D.Check(Int64(v1)+0)] := 18;
    D.Words[D.Check(Int64(v1)+1)] := 42;
    D.Words[D.Check(Int64(v1)+2)] := 43;
    D.Words[D.Check(Int64(v1)+3)] := 71;
    D.Words[D.Check(Int64(v1)+4)] := 17;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7199;
    D.Enter(5,D.Frame^);
    Exit;
  B7199:
    D.Release(5);
    begin D.Step(7201); goto B7201 end;
  B7201:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := LongInt(Int64(v1) - (17));
    v3 := Ord((v2>=0) and (v2<=54));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7218); goto B7218 end else begin D.Step(7213); goto B7213 end;
  B7213:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7216:
    begin D.Step(7224); goto B7224 end;
  B7218:
    v1 := D.Argument();
    begin D.Step(7219); goto B7219 end;
  B7219:
    D.ResultWord(18);
    PC := 7222;
    D.Enter(4,D.Frame^);
    Exit;
  B7222:
    begin D.Step(7020); goto B7020 end;
  B7224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7228;
    D.Invoke(D.Target(8),18);
    Exit;
  B7228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B7229, B7235, B7241, B7243, B7249, B7255, B7258, B7263, B7268, B7284, B7288, B7291, B7293, B7298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7229: goto B7229;
      7235: goto B7235;
      7241: goto B7241;
      7243: goto B7243;
      7249: goto B7249;
      7255: goto B7255;
      7258: goto B7258;
      7263: goto B7263;
      7268: goto B7268;
      7284: goto B7284;
      7288: goto B7288;
      7291: goto B7291;
      7293: goto B7293;
      7298: goto B7298;
    else D.Trap('invalid continuation') end;
  B7229:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(7235); goto B7235 end;
  B7235:
    v1 := D.Words[D.Global(13)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7241;
    D.Invoke(D.Target(3),16);
    Exit;
  B7241:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7293); goto B7293 end else begin D.Step(7243); goto B7243 end;
  B7243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(7284); goto B7284 end else begin D.Step(7249); goto B7249 end;
  B7249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(7258); goto B7258 end else begin D.Step(7255); goto B7255 end;
  B7255:
    D.Trap('TRAP 72');
    Exit;
  B7258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 7263;
    D.Invoke(D.Target(5),10);
    Exit;
  B7263:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 7268;
    D.Invoke(D.Target(5),18);
    Exit;
  B7268:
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
    D.Words[D.Check(Int64(v7)+4)] := v10;
    begin D.Step(7235); goto B7235 end;
  B7284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(7235); goto B7235 end else begin D.Step(7288); goto B7288 end;
  B7288:
    D.Trap('TRAP 72');
    Exit;
  B7291:
    begin D.Step(7235); goto B7235 end;
  B7293:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 7298;
    D.Invoke(D.Target(3),14);
    Exit;
  B7298:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B7299, B7310, B7314, B7317, B7318, B7324, B7332, B7334, B7342, B7345, B7347, B7355, B7361, B7366, B7368, B7375, B7379;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7299: goto B7299;
      7310: goto B7310;
      7314: goto B7314;
      7317: goto B7317;
      7318: goto B7318;
      7324: goto B7324;
      7332: goto B7332;
      7334: goto B7334;
      7342: goto B7342;
      7345: goto B7345;
      7347: goto B7347;
      7355: goto B7355;
      7361: goto B7361;
      7366: goto B7366;
      7368: goto B7368;
      7375: goto B7375;
      7379: goto B7379;
    else D.Trap('invalid continuation') end;
  B7299:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(7318); goto B7318 end else begin D.Step(7310); goto B7310 end;
  B7310:
    D.ResultWord(0);
    PC := 7314;
    D.Invoke(D.Target(4),6);
    Exit;
  B7314:
    PC := 7317;
    D.Invoke(D.Target(4),3);
    Exit;
  B7317:
    D.ReturnFrame();
    Exit;
  B7318:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7332); goto B7332 end else begin D.Step(7324); goto B7324 end;
  B7324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7332;
    D.Invoke(D.Target(3),15);
    Exit;
  B7332:
    D.ResultWord(0);
    PC := 7334;
    D.Enter(4,D.Frame^);
    Exit;
  B7334:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(7347); goto B7347 end else begin D.Step(7342); goto B7342 end;
  B7342:
    PC := 7345;
    D.Invoke(D.Target(4),3);
    Exit;
  B7345:
    begin D.Step(7318); goto B7318 end;
  B7347:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7368); goto B7368 end else begin D.Step(7355); goto B7355 end;
  B7355:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7368); goto B7368 end else begin D.Step(7361); goto B7361 end;
  B7361:
    D.ResultWord(28);
    PC := 7366;
    D.Invoke(D.Target(4),6);
    Exit;
  B7366:
    begin D.Step(7318); goto B7318 end;
  B7368:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(7379); goto B7379 end else begin D.Step(7375); goto B7375 end;
  B7375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7379;
    D.Invoke(D.Target(4),6);
    Exit;
  B7379:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B7380, B7397, B7400, B7403, B7407, B7411, B7414, B7419, B7425, B7427;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7380: goto B7380;
      7397: goto B7397;
      7400: goto B7400;
      7403: goto B7403;
      7407: goto B7407;
      7411: goto B7411;
      7414: goto B7414;
      7419: goto B7419;
      7425: goto B7425;
      7427: goto B7427;
    else D.Trap('invalid continuation') end;
  B7380:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 = 32);
    D.Words[D.Check(D.Frame^+6)] := v3;
    if v3=0 then begin D.Step(7403); goto B7403 end else begin D.Step(7397); goto B7397 end;
  B7397:
    PC := 7400;
    D.Invoke(D.Target(4),3);
    Exit;
  B7400:
    D.ResultWord(58);
    PC := 7403;
    D.Enter(4,D.Frame^);
    Exit;
  B7403:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 7407;
    D.Enter(18,D.Frame^);
    Exit;
  B7407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7411;
    D.Invoke(D.Target(5),18);
    Exit;
  B7411:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(7427); goto B7427 end else begin D.Step(7414); goto B7414 end;
  B7414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 7419;
    D.Invoke(D.Target(5),24);
    Exit;
  B7419:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7425;
    D.Invoke(D.Target(8),10);
    Exit;
  B7425:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B7427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B7430, B7443, B7446, B7450, B7454, B7460, B7467, B7471;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7430: goto B7430;
      7443: goto B7443;
      7446: goto B7446;
      7450: goto B7450;
      7454: goto B7454;
      7460: goto B7460;
      7467: goto B7467;
      7471: goto B7471;
    else D.Trap('invalid continuation') end;
  B7430:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 = 21);
    if v3=0 then begin D.Step(7467); goto B7467 end else begin D.Step(7443); goto B7443 end;
  B7443:
    PC := 7446;
    D.Invoke(D.Target(4),3);
    Exit;
  B7446:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 7450;
    D.Enter(18,D.Frame^);
    Exit;
  B7450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7454;
    D.Invoke(D.Target(5),18);
    Exit;
  B7454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7460;
    D.Invoke(D.Target(5),36);
    Exit;
  B7460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v5;
    D.ReturnFrame();
    Exit;
  B7467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7471;
    D.Invoke(D.Target(5),35);
    Exit;
  B7471:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B7472, B7485, B7488, B7491, B7495, B7499, B7506, B7511, B7518, B7523, B7528, B7536, B7549;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7472: goto B7472;
      7485: goto B7485;
      7488: goto B7488;
      7491: goto B7491;
      7495: goto B7495;
      7499: goto B7499;
      7506: goto B7506;
      7511: goto B7511;
      7518: goto B7518;
      7523: goto B7523;
      7528: goto B7528;
      7536: goto B7536;
      7549: goto B7549;
    else D.Trap('invalid continuation') end;
  B7472:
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
    PC := 7485;
    D.Enter(59,D.Frame^);
    Exit;
  B7485:
    D.ResultWord(30);
    PC := 7488;
    D.Enter(4,D.Frame^);
    Exit;
  B7488:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7491;
    D.Enter(59,D.Frame^);
    Exit;
  B7491:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7495;
    D.Enter(10,D.Frame^);
    Exit;
  B7495:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7499;
    D.Enter(10,D.Frame^);
    Exit;
  B7499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(7511); goto B7511 end else begin D.Step(7506); goto B7506 end;
  B7506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7511;
    D.Enter(10,D.Frame^);
    Exit;
  B7511:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(7523); goto B7523 end else begin D.Step(7518); goto B7518 end;
  B7518:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7523;
    D.Enter(10,D.Frame^);
    Exit;
  B7523:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7528;
    D.Enter(9,D.Frame^);
    Exit;
  B7528:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7536;
    D.Invoke(D.Target(5),27);
    Exit;
  B7536:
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
    PC := 7549;
    D.Invoke(D.Target(8),12);
    Exit;
  B7549:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B7550, B7564, B7577, B7585, B7589, B7592, B7593, B7599, B7604, B7610, B7616, B7619, B7629, B7639, B7646, B7649, B7651, B7659, B7662, B7664, B7673, B7679, B7684, B7686, B7694, B7697;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7550: goto B7550;
      7564: goto B7564;
      7577: goto B7577;
      7585: goto B7585;
      7589: goto B7589;
      7592: goto B7592;
      7593: goto B7593;
      7599: goto B7599;
      7604: goto B7604;
      7610: goto B7610;
      7616: goto B7616;
      7619: goto B7619;
      7629: goto B7629;
      7639: goto B7639;
      7646: goto B7646;
      7649: goto B7649;
      7651: goto B7651;
      7659: goto B7659;
      7662: goto B7662;
      7664: goto B7664;
      7673: goto B7673;
      7679: goto B7679;
      7684: goto B7684;
      7686: goto B7686;
      7694: goto B7694;
      7697: goto B7697;
    else D.Trap('invalid continuation') end;
  B7550:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 7564;
    D.Invoke(D.Target(5),29);
    Exit;
  B7564:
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
    PC := 7577;
    D.Invoke(D.Target(8),13);
    Exit;
  B7577:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    if v2=0 then begin D.Step(7593); goto B7593 end else begin D.Step(7585); goto B7585 end;
  B7585:
    D.ResultWord(0);
    PC := 7589;
    D.Invoke(D.Target(4),6);
    Exit;
  B7589:
    PC := 7592;
    D.Invoke(D.Target(4),3);
    Exit;
  B7592:
    D.ReturnFrame();
    Exit;
  B7593:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7649); goto B7649 end else begin D.Step(7599); goto B7599 end;
  B7599:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 7604;
    D.Invoke(D.Target(5),30);
    Exit;
  B7604:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7616); goto B7616 end else begin D.Step(7610); goto B7610 end;
  B7610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    begin D.Step(7619); goto B7619 end;
  B7616:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(7619); goto B7619 end;
  B7619:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7629;
    D.Invoke(D.Target(8),19);
    Exit;
  B7629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7639;
    D.Invoke(D.Target(8),3);
    Exit;
  B7639:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7646;
    D.Invoke(D.Target(5),6);
    Exit;
  B7646:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7649); goto B7649 end;
  B7649:
    D.ResultWord(0);
    PC := 7651;
    D.Enter(4,D.Frame^);
    Exit;
  B7651:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(7664); goto B7664 end else begin D.Step(7659); goto B7659 end;
  B7659:
    PC := 7662;
    D.Invoke(D.Target(4),3);
    Exit;
  B7662:
    begin D.Step(7593); goto B7593 end;
  B7664:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 25);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7686); goto B7686 end else begin D.Step(7673); goto B7673 end;
  B7673:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7686); goto B7686 end else begin D.Step(7679); goto B7679 end;
  B7679:
    D.ResultWord(28);
    PC := 7684;
    D.Invoke(D.Target(4),6);
    Exit;
  B7684:
    begin D.Step(7593); goto B7593 end;
  B7686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    PC := 7694;
    D.Invoke(D.Target(8),18);
    Exit;
  B7694:
    D.ResultWord(25);
    PC := 7697;
    D.Enter(4,D.Frame^);
    Exit;
  B7697:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B7698, B7711, B7719, B7726, B7729, B7735, B7742, B7751;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7698: goto B7698;
      7711: goto B7711;
      7719: goto B7719;
      7726: goto B7726;
      7729: goto B7729;
      7735: goto B7735;
      7742: goto B7742;
      7751: goto B7751;
    else D.Trap('invalid continuation') end;
  B7698:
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
    PC := 7711;
    D.Enter(74,D.Frame^);
    Exit;
  B7711:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(7726); goto B7726 end else begin D.Step(7719); goto B7719 end;
  B7719:
    D.Words[D.ExternalAddress(D.Target(4),2)] := 32;
    begin D.Step(7729); goto B7729 end;
  B7726:
    D.ResultWord(58);
    PC := 7729;
    D.Enter(4,D.Frame^);
    Exit;
  B7729:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7735;
    D.Enter(74,D.Frame^);
    Exit;
  B7735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7742;
    D.Invoke(D.Target(5),21);
    Exit;
  B7742:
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
    PC := 7751;
    D.Invoke(D.Target(8),8);
    Exit;
  B7751:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B7752, B7760, B7765, B7770, B7777, B7781, B7789, B7791, B7795, B7799, B7806, B7810, B7818, B7823, B7829, B7836;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7752: goto B7752;
      7760: goto B7760;
      7765: goto B7765;
      7770: goto B7770;
      7777: goto B7777;
      7781: goto B7781;
      7789: goto B7789;
      7791: goto B7791;
      7795: goto B7795;
      7799: goto B7799;
      7806: goto B7806;
      7810: goto B7810;
      7818: goto B7818;
      7823: goto B7823;
      7829: goto B7829;
      7836: goto B7836;
    else D.Trap('invalid continuation') end;
  B7752:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.ResultWord(68);
    PC := 7760;
    D.Enter(4,D.Frame^);
    Exit;
  B7760:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(7781); goto B7781 end else begin D.Step(7765); goto B7765 end;
  B7765:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7770;
    D.Enter(74,D.Frame^);
    Exit;
  B7770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 7777;
    D.Invoke(D.Target(5),25);
    Exit;
  B7777:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(7829); goto B7829 end;
  B7781:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7789;
    D.Invoke(D.Target(5),9);
    Exit;
  B7789:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7810); goto B7810 end else begin D.Step(7791); goto B7791 end;
  B7791:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 7795;
    D.Enter(18,D.Frame^);
    Exit;
  B7795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7799;
    D.Invoke(D.Target(5),18);
    Exit;
  B7799:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 7806;
    D.Invoke(D.Target(5),25);
    Exit;
  B7806:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(7829); goto B7829 end;
  B7810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    PC := 7818;
    D.Invoke(D.Target(5),26);
    Exit;
  B7818:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    PC := 7823;
    D.Invoke(D.Target(4),3);
    Exit;
  B7823:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7829;
    D.Invoke(D.Target(3),15);
    Exit;
  B7829:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7836;
    D.Invoke(D.Target(8),14);
    Exit;
  B7836:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B7837, B7851, B7857, B7860, B7867, B7873, B7875, B7883, B7889, B7891, B7896;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7837: goto B7837;
      7851: goto B7851;
      7857: goto B7857;
      7860: goto B7860;
      7867: goto B7867;
      7873: goto B7873;
      7875: goto B7875;
      7883: goto B7883;
      7889: goto B7889;
      7891: goto B7891;
      7896: goto B7896;
    else D.Trap('invalid continuation') end;
  B7837:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    PC := 7851;
    D.Invoke(D.Target(3),13);
    Exit;
  B7851:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 7857;
    D.Enter(71,D.Frame^);
    Exit;
  B7857:
    PC := 7860;
    D.Invoke(D.Target(4),3);
    Exit;
  B7860:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7867;
    D.Enter(74,D.Frame^);
    Exit;
  B7867:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7873;
    D.Invoke(D.Target(3),16);
    Exit;
  B7873:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7891); goto B7891 end else begin D.Step(7875); goto B7875 end;
  B7875:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7883;
    D.Invoke(D.Target(5),32);
    Exit;
  B7883:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7889;
    D.Invoke(D.Target(8),4);
    Exit;
  B7889:
    begin D.Step(7867); goto B7867 end;
  B7891:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 7896;
    D.Invoke(D.Target(3),14);
    Exit;
  B7896:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B7897, B7911, B7914, B7921, B7923, B7931, B7934, B7938, B7943, B7951, B7954, B7957, B7961, B7966, B7974, B7977, B7979, B7982, B7990, B7998, B8006, B8014, B8017;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7897: goto B7897;
      7911: goto B7911;
      7914: goto B7914;
      7921: goto B7921;
      7923: goto B7923;
      7931: goto B7931;
      7934: goto B7934;
      7938: goto B7938;
      7943: goto B7943;
      7951: goto B7951;
      7954: goto B7954;
      7957: goto B7957;
      7961: goto B7961;
      7966: goto B7966;
      7974: goto B7974;
      7977: goto B7977;
      7979: goto B7979;
      7982: goto B7982;
      7990: goto B7990;
      7998: goto B7998;
      8006: goto B8006;
      8014: goto B8014;
      8017: goto B8017;
    else D.Trap('invalid continuation') end;
  B7897:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 = 42);
    if v4=0 then begin D.Step(7923); goto B7923 end else begin D.Step(7911); goto B7911 end;
  B7911:
    PC := 7914;
    D.Invoke(D.Target(4),3);
    Exit;
  B7914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    D.ResultWord(v2);
    PC := 7921;
    D.Enter(80,v4);
    Exit;
  B7921:
    begin D.Step(7998); goto B7998 end;
  B7923:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(7979); goto B7979 end else begin D.Step(7931); goto B7931 end;
  B7931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7934;
    D.Enter(59,D.Frame^);
    Exit;
  B7934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7938;
    D.Enter(10,D.Frame^);
    Exit;
  B7938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7943;
    D.Enter(9,D.Frame^);
    Exit;
  B7943:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(7966); goto B7966 end else begin D.Step(7951); goto B7951 end;
  B7951:
    PC := 7954;
    D.Invoke(D.Target(4),3);
    Exit;
  B7954:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7957;
    D.Enter(59,D.Frame^);
    Exit;
  B7957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7961;
    D.Enter(10,D.Frame^);
    Exit;
  B7961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7966;
    D.Enter(9,D.Frame^);
    Exit;
  B7966:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(7923); goto B7923 end else begin D.Step(7974); goto B7974 end;
  B7974:
    D.ResultWord(28);
    PC := 7977;
    D.Enter(4,D.Frame^);
    Exit;
  B7977:
    begin D.Step(7923); goto B7923 end;
  B7979:
    PC := 7982;
    D.Invoke(D.Target(4),3);
    Exit;
  B7982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(75);
    PC := 7990;
    D.Invoke(D.Target(8),2);
    Exit;
  B7990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v3);
    PC := 7998;
    D.Enter(80,v5);
    Exit;
  B7998:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(8017); goto B8017 end else begin D.Step(8006); goto B8006 end;
  B8006:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(8017); goto B8017 end else begin D.Step(8014); goto B8014 end;
  B8014:
    D.ResultWord(17);
    PC := 8017;
    D.Enter(4,D.Frame^);
    Exit;
  B8017:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B8018, B8028, B8036, B8040, B8045, B8049, B8057, B8060, B8067, B8070, B8074, B8078, B8086, B8089, B8097, B8103, B8106, B8112, B8120, B8128, B8131, B8133, B8137, B8139, B8142;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8018: goto B8018;
      8028: goto B8028;
      8036: goto B8036;
      8040: goto B8040;
      8045: goto B8045;
      8049: goto B8049;
      8057: goto B8057;
      8060: goto B8060;
      8067: goto B8067;
      8070: goto B8070;
      8074: goto B8074;
      8078: goto B8078;
      8086: goto B8086;
      8089: goto B8089;
      8097: goto B8097;
      8103: goto B8103;
      8106: goto B8106;
      8112: goto B8112;
      8120: goto B8120;
      8128: goto B8128;
      8131: goto B8131;
      8133: goto B8133;
      8137: goto B8137;
      8139: goto B8139;
      8142: goto B8142;
    else D.Trap('invalid continuation') end;
  B8018:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.ResultWord(35);
    PC := 8028;
    D.Enter(4,D.Frame^);
    Exit;
  B8028:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(8040); goto B8040 end else begin D.Step(8036); goto B8036 end;
  B8036:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(8067); goto B8067 end;
  B8040:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(8060); goto B8060 end else begin D.Step(8045); goto B8045 end;
  B8045:
    D.ResultWord(0);
    PC := 8049;
    D.Invoke(D.Target(4),6);
    Exit;
  B8049:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 44;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8057;
    D.Enter(5,D.Frame^);
    Exit;
  B8057:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B8060:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 8067;
    D.Invoke(D.Target(4),3);
    Exit;
  B8067:
    D.ResultWord(21);
    PC := 8070;
    D.Enter(4,D.Frame^);
    Exit;
  B8070:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 8074;
    D.Enter(18,D.Frame^);
    Exit;
  B8074:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8078;
    D.Invoke(D.Target(5),18);
    Exit;
  B8078:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 8086;
    D.Invoke(D.Target(5),19);
    Exit;
  B8086:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(8103); goto B8103 end else begin D.Step(8089); goto B8089 end;
  B8089:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8097;
    D.Invoke(D.Target(5),32);
    Exit;
  B8097:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8103;
    D.Invoke(D.Target(8),4);
    Exit;
  B8103:
    D.ResultWord(58);
    PC := 8106;
    D.Enter(4,D.Frame^);
    Exit;
  B8106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(77);
    PC := 8112;
    D.Invoke(D.Target(8),2);
    Exit;
  B8112:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(8139); goto B8139 end else begin D.Step(8120); goto B8120 end;
  B8120:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 17);
    if v2=0 then begin D.Step(8133); goto B8133 end else begin D.Step(8128); goto B8128 end;
  B8128:
    PC := 8131;
    D.Invoke(D.Target(4),3);
    Exit;
  B8131:
    begin D.Step(8112); goto B8112 end;
  B8133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 8137;
    D.Enter(83,D.Frame^);
    Exit;
  B8137:
    begin D.Step(8112); goto B8112 end;
  B8139:
    PC := 8142;
    D.Invoke(D.Target(4),3);
    Exit;
  B8142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B8143, B8144, B8150, B8154, B8156, B8164, B8168, B8170, B8178, B8186, B8192, B8195, B8203, B8208, B8216, B8221, B8223, B8231, B8239, B8247, B8250, B8252, B8256;
  var v1, v2: LongInt;
  begin
    case PC of
      8143: goto B8143;
      8144: goto B8144;
      8150: goto B8150;
      8154: goto B8154;
      8156: goto B8156;
      8164: goto B8164;
      8168: goto B8168;
      8170: goto B8170;
      8178: goto B8178;
      8186: goto B8186;
      8192: goto B8192;
      8195: goto B8195;
      8203: goto B8203;
      8208: goto B8208;
      8216: goto B8216;
      8221: goto B8221;
      8223: goto B8223;
      8231: goto B8231;
      8239: goto B8239;
      8247: goto B8247;
      8250: goto B8250;
      8252: goto B8252;
      8256: goto B8256;
    else D.Trap('invalid continuation') end;
  B8143:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(8144); goto B8144 end;
  B8144:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8156); goto B8156 end else begin D.Step(8150); goto B8150 end;
  B8150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8154;
    D.Enter(81,v2);
    Exit;
  B8154:
    begin D.Step(8223); goto B8223 end;
  B8156:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 35);
    if v2=0 then begin D.Step(8170); goto B8170 end else begin D.Step(8164); goto B8164 end;
  B8164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8168;
    D.Enter(82,v2);
    Exit;
  B8168:
    begin D.Step(8223); goto B8223 end;
  B8170:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 44);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8192); goto B8192 end end else begin D.Step(8178); goto B8178 end;
  B8178:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 17);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8192); goto B8192 end end else begin D.Step(8186); goto B8186 end;
  B8186:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 42);
    D.ResultWord(v2);
    begin D.Step(8192); goto B8192 end;
  B8192:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8252); goto B8252 end else begin D.Step(8195); goto B8195 end;
  B8195:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 18);
    if v2=0 then begin D.Step(8223); goto B8223 end else begin D.Step(8203); goto B8203 end;
  B8203:
    D.ResultWord(44);
    PC := 8208;
    D.Invoke(D.Target(4),6);
    Exit;
  B8208:
    v1 := D.Reserve(1);
    D.Words[D.Check(Int64(v1)+0)] := 44;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8216;
    D.Enter(5,D.Frame^);
    Exit;
  B8216:
    D.Release(1);
    PC := 8221;
    D.Invoke(D.Target(4),3);
    Exit;
  B8221:
    begin D.Step(8252); goto B8252 end;
  B8223:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(8144); goto B8144 end else begin D.Step(8231); goto B8231 end;
  B8231:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 17);
    if v2=0 then begin D.Step(8144); goto B8144 end else begin D.Step(8239); goto B8239 end;
  B8239:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(8144); goto B8144 end else begin D.Step(8247); goto B8247 end;
  B8247:
    D.ResultWord(18);
    PC := 8250;
    D.Enter(4,D.Frame^);
    Exit;
  B8250:
    begin D.Step(8144); goto B8144 end;
  B8252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8256;
    D.Invoke(D.Target(8),18);
    Exit;
  B8256:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B8257, B8263, B8272, B8281, B8283, B8292, B8299, B8315;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8257: goto B8257;
      8263: goto B8263;
      8272: goto B8272;
      8281: goto B8281;
      8283: goto B8283;
      8292: goto B8292;
      8299: goto B8299;
      8315: goto B8315;
    else D.Trap('invalid continuation') end;
  B8257:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 8263;
    D.Invoke(D.Target(5),31);
    Exit;
  B8263:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(4),3);
    v5 := Ord((Cardinal(15)<32) and Odd(Cardinal(v4) shr (15 and 31)));
    if v5=0 then begin D.Step(8283); goto B8283 end else begin D.Step(8272); goto B8272 end;
  B8272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    D.ResultWord(24);
    PC := 8281;
    D.Invoke(D.Target(8),1);
    Exit;
  B8281:
    begin D.Step(8292); goto B8292 end;
  B8283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    D.ResultWord(20);
    PC := 8292;
    D.Invoke(D.Target(8),1);
    Exit;
  B8292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    PC := 8299;
    D.Enter(80,D.Frame^);
    Exit;
  B8299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v3)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v8)+0)] := v11;
    D.ResultWord(44);
    PC := 8315;
    D.Enter(4,D.Frame^);
    Exit;
  B8315:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B8316, B8330, B8339, B8347, B8352, B8353, B8356, B8366, B8369, B8375, B8383, B8386, B8391, B8393, B8398, B8407, B8414, B8423, B8433, B8441, B8444, B8446, B8454, B8457, B8467, B8470, B8474, B8478, B8482, B8487, B8497, B8505, B8515, B8518, B8522, B8530;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8316: goto B8316;
      8330: goto B8330;
      8339: goto B8339;
      8347: goto B8347;
      8352: goto B8352;
      8353: goto B8353;
      8356: goto B8356;
      8366: goto B8366;
      8369: goto B8369;
      8375: goto B8375;
      8383: goto B8383;
      8386: goto B8386;
      8391: goto B8391;
      8393: goto B8393;
      8398: goto B8398;
      8407: goto B8407;
      8414: goto B8414;
      8423: goto B8423;
      8433: goto B8433;
      8441: goto B8441;
      8444: goto B8444;
      8446: goto B8446;
      8454: goto B8454;
      8457: goto B8457;
      8467: goto B8467;
      8470: goto B8470;
      8474: goto B8474;
      8478: goto B8478;
      8482: goto B8482;
      8487: goto B8487;
      8497: goto B8497;
      8505: goto B8505;
      8515: goto B8515;
      8518: goto B8518;
      8522: goto B8522;
      8530: goto B8530;
    else D.Trap('invalid continuation') end;
  B8316:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 8330;
    D.Invoke(D.Target(5),33);
    Exit;
  B8330:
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
    PC := 8339;
    D.Invoke(D.Target(8),15);
    Exit;
  B8339:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 24);
    if v2=0 then begin D.Step(8353); goto B8353 end else begin D.Step(8347); goto B8347 end;
  B8347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 8352;
    D.Invoke(D.Target(5),35);
    Exit;
  B8352:
    D.ReturnFrame();
    Exit;
  B8353:
    PC := 8356;
    D.Invoke(D.Target(4),3);
    Exit;
  B8356:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(8375); goto B8375 end else begin D.Step(8366); goto B8366 end;
  B8366:
    PC := 8369;
    D.Invoke(D.Target(4),3);
    Exit;
  B8369:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(8407); goto B8407 end;
  B8375:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(8393); goto B8393 end else begin D.Step(8383); goto B8383 end;
  B8383:
    PC := 8386;
    D.Invoke(D.Target(4),3);
    Exit;
  B8386:
    D.ResultWord(41);
    PC := 8391;
    D.Invoke(D.Target(4),5);
    Exit;
  B8391:
    begin D.Step(8407); goto B8407 end;
  B8393:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(8407); goto B8407 end else begin D.Step(8398); goto B8398 end;
  B8398:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 32);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8446); goto B8446 end else begin D.Step(8407); goto B8407 end;
  B8407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    PC := 8414;
    D.Enter(72,D.Frame^);
    Exit;
  B8414:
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
    PC := 8423;
    D.Invoke(D.Target(5),34);
    Exit;
  B8423:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8433;
    D.Invoke(D.Target(8),6);
    Exit;
  B8433:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(8356); goto B8356 end else begin D.Step(8441); goto B8441 end;
  B8441:
    D.ResultWord(28);
    PC := 8444;
    D.Enter(4,D.Frame^);
    Exit;
  B8444:
    begin D.Step(8356); goto B8356 end;
  B8446:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 69);
    if v2=0 then begin D.Step(8515); goto B8515 end else begin D.Step(8454); goto B8454 end;
  B8454:
    PC := 8457;
    D.Invoke(D.Target(4),3);
    Exit;
  B8457:
    D.Words[D.Check(D.Frame^+6)] := 6;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(8474); goto B8474 end else begin D.Step(8467); goto B8467 end;
  B8467:
    PC := 8470;
    D.Invoke(D.Target(4),3);
    Exit;
  B8470:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 xor (5);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(8474); goto B8474 end;
  B8474:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 8478;
    D.Enter(18,D.Frame^);
    Exit;
  B8478:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 8482;
    D.Invoke(D.Target(5),18);
    Exit;
  B8482:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 8487;
    D.Invoke(D.Target(5),24);
    Exit;
  B8487:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8497;
    D.Invoke(D.Target(8),10);
    Exit;
  B8497:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8505;
    D.Invoke(D.Target(5),34);
    Exit;
  B8505:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8515;
    D.Invoke(D.Target(8),6);
    Exit;
  B8515:
    D.ResultWord(25);
    PC := 8518;
    D.Enter(4,D.Frame^);
    Exit;
  B8518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 8522;
    D.Enter(73,D.Frame^);
    Exit;
  B8522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    PC := 8530;
    D.Invoke(D.Target(8),18);
    Exit;
  B8530:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B8531, B8547, B8551, B8555, B8560, B8575, B8585, B8588, B8592, B8595, B8596, B8600, B8603, B8604, B8607, B8608, B8611, B8615, B8622, B8630, B8631, B8634, B8635, B8638, B8639, B8642, B8643, B8646, B8650, B8658, B8666, B8667, B8670, B8671, B8672, B8676;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8531: goto B8531;
      8547: goto B8547;
      8551: goto B8551;
      8555: goto B8555;
      8560: goto B8560;
      8575: goto B8575;
      8585: goto B8585;
      8588: goto B8588;
      8592: goto B8592;
      8595: goto B8595;
      8596: goto B8596;
      8600: goto B8600;
      8603: goto B8603;
      8604: goto B8604;
      8607: goto B8607;
      8608: goto B8608;
      8611: goto B8611;
      8615: goto B8615;
      8622: goto B8622;
      8630: goto B8630;
      8631: goto B8631;
      8634: goto B8634;
      8635: goto B8635;
      8638: goto B8638;
      8639: goto B8639;
      8642: goto B8642;
      8643: goto B8643;
      8646: goto B8646;
      8650: goto B8650;
      8658: goto B8658;
      8666: goto B8666;
      8667: goto B8667;
      8670: goto B8670;
      8671: goto B8671;
      8672: goto B8672;
      8676: goto B8676;
    else D.Trap('invalid continuation') end;
  B8531:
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
    if v5=0 then begin D.Step(8560); goto B8560 end else begin D.Step(8547); goto B8547 end;
  B8547:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 8551;
    D.Enter(18,D.Frame^);
    Exit;
  B8551:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 8555;
    D.Invoke(D.Target(5),18);
    Exit;
  B8555:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B8560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    if (v3<0) or (v3>77) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 8575;
    D.Invoke(D.Target(4),3);
    Exit;
  B8575:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (22));
    v3 := Ord((v2>=0) and (v2<=48));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(8671); goto B8671 end else begin D.Step(8585); goto B8585 end;
  B8585:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8592;
    D.Enter(75,D.Frame^);
    Exit;
  B8592:
    D.ResultWord(23);
    PC := 8595;
    D.Enter(4,D.Frame^);
    Exit;
  B8595:
    D.ReturnFrame();
    Exit;
  B8596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 8600;
    D.Enter(75,D.Frame^);
    Exit;
  B8600:
    D.ResultWord(27);
    PC := 8603;
    D.Enter(4,D.Frame^);
    Exit;
  B8603:
    D.ReturnFrame();
    Exit;
  B8604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8607;
    D.Enter(76,D.Frame^);
    Exit;
  B8607:
    D.ReturnFrame();
    Exit;
  B8608:
    D.ResultWord(58);
    PC := 8611;
    D.Enter(4,D.Frame^);
    Exit;
  B8611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8615;
    D.Enter(74,D.Frame^);
    Exit;
  B8615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 8622;
    D.Invoke(D.Target(5),23);
    Exit;
  B8622:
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
    PC := 8630;
    D.Invoke(D.Target(8),11);
    Exit;
  B8630:
    D.ReturnFrame();
    Exit;
  B8631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8634;
    D.Enter(84,D.Frame^);
    Exit;
  B8634:
    D.ReturnFrame();
    Exit;
  B8635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8638;
    D.Enter(79,D.Frame^);
    Exit;
  B8638:
    D.ReturnFrame();
    Exit;
  B8639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8642;
    D.Enter(77,D.Frame^);
    Exit;
  B8642:
    D.ReturnFrame();
    Exit;
  B8643:
    D.ResultWord(58);
    PC := 8646;
    D.Enter(4,D.Frame^);
    Exit;
  B8646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8650;
    D.Enter(74,D.Frame^);
    Exit;
  B8650:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 8658;
    D.Invoke(D.Target(5),22);
    Exit;
  B8658:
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
    PC := 8666;
    D.Invoke(D.Target(8),9);
    Exit;
  B8666:
    D.ReturnFrame();
    Exit;
  B8667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8670;
    D.Enter(78,D.Frame^);
    Exit;
  B8670:
    D.ReturnFrame();
    Exit;
  B8671:
    v1 := D.Argument();
    begin D.Step(8672); goto B8672 end;
  B8672:
    D.ResultWord(7);
    PC := 8676;
    D.Invoke(D.Target(4),5);
    Exit;
  B8676:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B8677, B8682, B8690, B8696, B8698, B8708, B8711, B8716, B8720, B8726, B8732, B8736, B8742, B8749, B8753, B8756, B8762, B8769, B8772, B8777, B8779, B8787, B8790, B8796, B8802, B8806, B8808, B8810, B8814, B8818, B8820, B8822, B8830, B8833, B8835, B8844, B8850, B8855, B8857, B8860, B8862;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8677: goto B8677;
      8682: goto B8682;
      8690: goto B8690;
      8696: goto B8696;
      8698: goto B8698;
      8708: goto B8708;
      8711: goto B8711;
      8716: goto B8716;
      8720: goto B8720;
      8726: goto B8726;
      8732: goto B8732;
      8736: goto B8736;
      8742: goto B8742;
      8749: goto B8749;
      8753: goto B8753;
      8756: goto B8756;
      8762: goto B8762;
      8769: goto B8769;
      8772: goto B8772;
      8777: goto B8777;
      8779: goto B8779;
      8787: goto B8787;
      8790: goto B8790;
      8796: goto B8796;
      8802: goto B8802;
      8806: goto B8806;
      8808: goto B8808;
      8810: goto B8810;
      8814: goto B8814;
      8818: goto B8818;
      8820: goto B8820;
      8822: goto B8822;
      8830: goto B8830;
      8833: goto B8833;
      8835: goto B8835;
      8844: goto B8844;
      8850: goto B8850;
      8855: goto B8855;
      8857: goto B8857;
      8860: goto B8860;
      8862: goto B8862;
    else D.Trap('invalid continuation') end;
  B8677:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(8682); goto B8682 end;
  B8682:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 52);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8696); goto B8696 end end else begin D.Step(8690); goto B8690 end;
  B8690:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 49);
    D.ResultWord(v2);
    begin D.Step(8696); goto B8696 end;
  B8696:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8862); goto B8862 end else begin D.Step(8698); goto B8698 end;
  B8698:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 49);
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=0 then begin D.Step(8753); goto B8753 end else begin D.Step(8708); goto B8708 end;
  B8708:
    PC := 8711;
    D.Invoke(D.Target(4),3);
    Exit;
  B8711:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(8726); goto B8726 end else begin D.Step(8716); goto B8716 end;
  B8716:
    D.ResultWord(0);
    PC := 8720;
    D.Invoke(D.Target(4),6);
    Exit;
  B8720:
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(8753); goto B8753 end;
  B8726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    PC := 8732;
    D.IndirectCall();
    Exit;
  B8732:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 8736;
    D.Invoke(D.Target(4),3);
    Exit;
  B8736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(8753); goto B8753 end else begin D.Step(8742); goto B8742 end;
  B8742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(54);
    D.ResultWord(v2);
    PC := 8749;
    D.Invoke(D.Target(4),7);
    Exit;
  B8749:
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(8753); goto B8753 end;
  B8753:
    D.ResultWord(52);
    PC := 8756;
    D.Enter(4,D.Frame^);
    Exit;
  B8756:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8820); goto B8820 end else begin D.Step(8762); goto B8762 end;
  B8762:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 8769;
    D.Invoke(D.Target(4),3);
    Exit;
  B8769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(8779); goto B8779 end else begin D.Step(8772); goto B8772 end;
  B8772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8777;
    D.Invoke(D.Target(5),15);
    Exit;
  B8777:
    begin D.Step(8822); goto B8822 end;
  B8779:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(8810); goto B8810 end else begin D.Step(8787); goto B8787 end;
  B8787:
    PC := 8790;
    D.Invoke(D.Target(4),3);
    Exit;
  B8790:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8806); goto B8806 end else begin D.Step(8796); goto B8796 end;
  B8796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    PC := 8802;
    D.IndirectCall();
    Exit;
  B8802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8806;
    D.Invoke(D.Target(5),14);
    Exit;
  B8806:
    D.ResultWord(0);
    PC := 8808;
    D.Enter(4,D.Frame^);
    Exit;
  B8808:
    begin D.Step(8822); goto B8822 end;
  B8810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 8814;
    D.IndirectCall();
    Exit;
  B8814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8818;
    D.Invoke(D.Target(5),14);
    Exit;
  B8818:
    begin D.Step(8822); goto B8822 end;
  B8820:
    D.ResultWord(0);
    PC := 8822;
    D.Enter(4,D.Frame^);
    Exit;
  B8822:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 28);
    if v2=0 then begin D.Step(8835); goto B8835 end else begin D.Step(8830); goto B8830 end;
  B8830:
    PC := 8833;
    D.Invoke(D.Target(4),3);
    Exit;
  B8833:
    begin D.Step(8756); goto B8756 end;
  B8835:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 18);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8857); goto B8857 end else begin D.Step(8844); goto B8844 end;
  B8844:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8857); goto B8857 end else begin D.Step(8850); goto B8850 end;
  B8850:
    D.ResultWord(28);
    PC := 8855;
    D.Invoke(D.Target(4),6);
    Exit;
  B8855:
    begin D.Step(8756); goto B8756 end;
  B8857:
    D.ResultWord(18);
    PC := 8860;
    D.Enter(4,D.Frame^);
    Exit;
  B8860:
    begin D.Step(8682); goto B8682 end;
  B8862:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B8863, B8873, B8879, B8885, B8892, B8897, B8904, B8910, B8918, B8919, B8925, B8931, B8938, B8945, B8950, B8951, B8958, B8959, B8966;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8863: goto B8863;
      8873: goto B8873;
      8879: goto B8879;
      8885: goto B8885;
      8892: goto B8892;
      8897: goto B8897;
      8904: goto B8904;
      8910: goto B8910;
      8918: goto B8918;
      8919: goto B8919;
      8925: goto B8925;
      8931: goto B8931;
      8938: goto B8938;
      8945: goto B8945;
      8950: goto B8950;
      8951: goto B8951;
      8958: goto B8958;
      8959: goto B8959;
      8966: goto B8966;
    else D.Trap('invalid continuation') end;
  B8863:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4 = 5);
    if v5=0 then begin D.Step(8919); goto B8919 end else begin D.Step(8873); goto B8873 end;
  B8873:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(8919); goto B8919 end else begin D.Step(8879); goto B8879 end;
  B8879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(8919); goto B8919 end else begin D.Step(8885); goto B8885 end;
  B8885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8919); goto B8919 end else begin D.Step(8892); goto B8892 end;
  B8892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8897;
    D.Enter(11,D.Frame^);
    Exit;
  B8897:
    v1 := D.Argument();
    if (v1<0) or (v1>64) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(8910); goto B8910 end else begin D.Step(8904); goto B8904 end;
  B8904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 8910;
    D.Invoke(D.Target(4),7);
    Exit;
  B8910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 3);
    D.Trap('TRAP 72');
    Exit;
  B8918:
    D.ReturnFrame();
    Exit;
  B8919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(8959); goto B8959 end else begin D.Step(8925); goto B8925 end;
  B8925:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(8959); goto B8959 end else begin D.Step(8931); goto B8931 end;
  B8931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(8959); goto B8959 end else begin D.Step(8938); goto B8938 end;
  B8938:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(8951); goto B8951 end else begin D.Step(8945); goto B8945 end;
  B8945:
    D.ResultWord(44);
    PC := 8950;
    D.Invoke(D.Target(4),5);
    Exit;
  B8950:
    D.ReturnFrame();
    Exit;
  B8951:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8958;
    D.Invoke(D.Target(5),20);
    Exit;
  B8958:
    D.ReturnFrame();
    Exit;
  B8959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(17);
    D.ResultWord(v2);
    PC := 8966;
    D.Invoke(D.Target(4),7);
    Exit;
  B8966:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B8967, B8976, B8996, B9001;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8967: goto B8967;
      8976: goto B8976;
      8996: goto B8996;
      9001: goto B9001;
    else D.Trap('invalid continuation') end;
  B8967:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 8976;
    D.Invoke(D.Target(5),1);
    Exit;
  B8976:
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
    PC := 8996;
    D.Invoke(D.Target(4),1);
    Exit;
  B8996:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 9001;
    D.Invoke(D.Target(5),7);
    Exit;
  B9001:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B9002, B9011, B9021, B9031, B9036, B9045, B9054, B9057, B9067, B9077, B9087, B9097, B9102, B9111;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9002: goto B9002;
      9011: goto B9011;
      9021: goto B9021;
      9031: goto B9031;
      9036: goto B9036;
      9045: goto B9045;
      9054: goto B9054;
      9057: goto B9057;
      9067: goto B9067;
      9077: goto B9077;
      9087: goto B9087;
      9097: goto B9097;
      9102: goto B9102;
      9111: goto B9111;
    else D.Trap('invalid continuation') end;
  B9002:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 9011;
    D.Invoke(D.Target(5),33);
    Exit;
  B9011:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(5),15);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9021;
    D.Invoke(D.Target(5),34);
    Exit;
  B9021:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 9031;
    D.Invoke(D.Target(5),34);
    Exit;
  B9031:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 9036;
    D.Invoke(D.Target(5),35);
    Exit;
  B9036:
    v1 := -(7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+464;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 9045;
    D.Enter(88,D.Frame^);
    Exit;
  B9045:
    v1 := -(9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+465;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 9054;
    D.Enter(88,D.Frame^);
    Exit;
  B9054:
    PC := 9057;
    D.Invoke(D.Target(5),33);
    Exit;
  B9057:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(5),15);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(1);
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
    D.ResultWord(1);
    PC := 9077;
    D.Invoke(D.Target(5),34);
    Exit;
  B9077:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 9087;
    D.Invoke(D.Target(5),34);
    Exit;
  B9087:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 9097;
    D.Invoke(D.Target(5),34);
    Exit;
  B9097:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 9102;
    D.Invoke(D.Target(5),35);
    Exit;
  B9102:
    v1 := -(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+467;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 9111;
    D.Enter(88,D.Frame^);
    Exit;
  B9111:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B9112, B9121, B9124, B9126, B9127, B9133, B9140, B9141, B9146, B9153, B9159, B9160, B9167, B9174;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9112: goto B9112;
      9121: goto B9121;
      9124: goto B9124;
      9126: goto B9126;
      9127: goto B9127;
      9133: goto B9133;
      9140: goto B9140;
      9141: goto B9141;
      9146: goto B9146;
      9153: goto B9153;
      9159: goto B9159;
      9160: goto B9160;
      9167: goto B9167;
      9174: goto B9174;
    else D.Trap('invalid continuation') end;
  B9112:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(9124); goto B9124 end end else begin D.Step(9121); goto B9121 end;
  B9121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(9124); goto B9124 end;
  B9124:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9127); goto B9127 end else begin D.Step(9126); goto B9126 end;
  B9126:
    D.ReturnFrame();
    Exit;
  B9127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(9141); goto B9141 end else begin D.Step(9133); goto B9133 end;
  B9133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(53);
    D.ResultWord(v2);
    PC := 9140;
    D.Invoke(D.Target(4),7);
    Exit;
  B9140:
    D.ReturnFrame();
    Exit;
  B9141:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 9146;
    D.Enter(11,D.Frame^);
    Exit;
  B9146:
    v1 := D.Argument();
    if (v1<0) or (v1>64) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(9160); goto B9160 end else begin D.Step(9153); goto B9153 end;
  B9153:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 9159;
    D.Invoke(D.Target(4),7);
    Exit;
  B9159:
    D.ReturnFrame();
    Exit;
  B9160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9174); goto B9174 end else begin D.Step(9167); goto B9167 end;
  B9167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(16);
    D.ResultWord(v2);
    PC := 9174;
    D.Invoke(D.Target(4),7);
    Exit;
  B9174:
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
  label B9184, B9201, B9207, B9210, B9213, B9222, B9228, B9231, B9232, B9236;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9184: goto B9184;
      9201: goto B9201;
      9207: goto B9207;
      9210: goto B9210;
      9213: goto B9213;
      9222: goto B9222;
      9228: goto B9228;
      9231: goto B9231;
      9232: goto B9232;
      9236: goto B9236;
    else D.Trap('invalid continuation') end;
  B9184:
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
    PC := 9201;
    D.Invoke(D.Target(4),1);
    Exit;
  B9201:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    PC := 9207;
    D.Invoke(D.Target(5),11);
    Exit;
  B9207:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9213); goto B9213 end else begin D.Step(9210); goto B9210 end;
  B9210:
    D.Trap('TRAP 72');
    Exit;
  B9213:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9222;
    D.Invoke(D.Target(4),1);
    Exit;
  B9222:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    PC := 9228;
    D.Invoke(D.Target(5),11);
    Exit;
  B9228:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9232); goto B9232 end else begin D.Step(9231); goto B9231 end;
  B9231:
    D.ReturnFrame();
    Exit;
  B9232:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9236;
    D.Enter(89,D.Frame^);
    Exit;
  B9236:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B9237, B9244, B9249, B9250, B9260, B9270, B9280;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9237: goto B9237;
      9244: goto B9244;
      9249: goto B9249;
      9250: goto B9250;
      9260: goto B9260;
      9270: goto B9270;
      9280: goto B9280;
    else D.Trap('invalid continuation') end;
  B9237:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <> 7);
    if v4=0 then begin D.Step(9250); goto B9250 end else begin D.Step(9244); goto B9244 end;
  B9244:
    D.ResultWord(54);
    PC := 9249;
    D.Invoke(D.Target(4),5);
    Exit;
  B9249:
    D.ReturnFrame();
    Exit;
  B9250:
    v1 := D.Pool()+469;
    v2 := D.Pool()+470;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 9260;
    D.Enter(91,D.Frame^);
    Exit;
  B9260:
    v1 := D.Pool()+473;
    v2 := D.Pool()+475;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 9270;
    D.Enter(91,D.Frame^);
    Exit;
  B9270:
    v1 := D.Pool()+478;
    v2 := D.Pool()+480;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 9280;
    D.Enter(91,D.Frame^);
    Exit;
  B9280:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B9281, B9295, B9298, B9301, B9306, B9310, B9311, B9318, B9324, B9331, B9334, B9342, B9345, B9350, B9354, B9356, B9366, B9370, B9378, B9383, B9385, B9388, B9392, B9396, B9404, B9407, B9409, B9412, B9414, B9422, B9425, B9430, B9434, B9436, B9442, B9446, B9449, B9451, B9455, B9458;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9281: goto B9281;
      9295: goto B9295;
      9298: goto B9298;
      9301: goto B9301;
      9306: goto B9306;
      9310: goto B9310;
      9311: goto B9311;
      9318: goto B9318;
      9324: goto B9324;
      9331: goto B9331;
      9334: goto B9334;
      9342: goto B9342;
      9345: goto B9345;
      9350: goto B9350;
      9354: goto B9354;
      9356: goto B9356;
      9366: goto B9366;
      9370: goto B9370;
      9378: goto B9378;
      9383: goto B9383;
      9385: goto B9385;
      9388: goto B9388;
      9392: goto B9392;
      9396: goto B9396;
      9404: goto B9404;
      9407: goto B9407;
      9409: goto B9409;
      9412: goto B9412;
      9414: goto B9414;
      9422: goto B9422;
      9425: goto B9425;
      9430: goto B9430;
      9434: goto B9434;
      9436: goto B9436;
      9442: goto B9442;
      9446: goto B9446;
      9449: goto B9449;
      9451: goto B9451;
      9455: goto B9455;
      9458: goto B9458;
    else D.Trap('invalid continuation') end;
  B9281:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 75);
    if v2=0 then begin D.Step(9298); goto B9298 end else begin D.Step(9295); goto B9295 end;
  B9295:
    D.Trap('TRAP 72');
    Exit;
  B9298:
    PC := 9301;
    D.Invoke(D.Target(4),3);
    Exit;
  B9301:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9311); goto B9311 end else begin D.Step(9306); goto B9306 end;
  B9306:
    D.ResultWord(0);
    PC := 9310;
    D.Invoke(D.Target(4),6);
    Exit;
  B9310:
    D.ReturnFrame();
    Exit;
  B9311:
    v1 := D.Pool()+483;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 9318;
    D.Invoke(D.Target(4),1);
    Exit;
  B9318:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(9331); goto B9331 end else begin D.Step(9324); goto B9324 end;
  B9324:
    v1 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(14);
    D.ResultWord(v1);
    PC := 9331;
    D.Invoke(D.Target(4),7);
    Exit;
  B9331:
    PC := 9334;
    D.Invoke(D.Target(4),3);
    Exit;
  B9334:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(9414); goto B9414 end else begin D.Step(9342); goto B9342 end;
  B9342:
    PC := 9345;
    D.Invoke(D.Target(4),3);
    Exit;
  B9345:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9356); goto B9356 end else begin D.Step(9350); goto B9350 end;
  B9350:
    D.ResultWord(0);
    PC := 9354;
    D.Invoke(D.Target(4),6);
    Exit;
  B9354:
    begin D.Step(9409); goto B9409 end;
  B9356:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9366;
    D.Invoke(D.Target(5),12);
    Exit;
  B9366:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 9370;
    D.Invoke(D.Target(4),3);
    Exit;
  B9370:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 21);
    if v2=0 then begin D.Step(9385); goto B9385 end else begin D.Step(9378); goto B9378 end;
  B9378:
    D.ResultWord(21);
    PC := 9383;
    D.Invoke(D.Target(4),6);
    Exit;
  B9383:
    begin D.Step(9409); goto B9409 end;
  B9385:
    PC := 9388;
    D.Invoke(D.Target(4),3);
    Exit;
  B9388:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9392;
    D.Enter(18,D.Frame^);
    Exit;
  B9392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9396;
    D.Enter(89,D.Frame^);
    Exit;
  B9396:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(9409); goto B9409 end else begin D.Step(9404); goto B9404 end;
  B9404:
    PC := 9407;
    D.Invoke(D.Target(4),3);
    Exit;
  B9407:
    begin D.Step(9345); goto B9345 end;
  B9409:
    D.ResultWord(25);
    PC := 9412;
    D.Enter(4,D.Frame^);
    Exit;
  B9412:
    begin D.Step(9455); goto B9455 end;
  B9414:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(9451); goto B9451 end else begin D.Step(9422); goto B9422 end;
  B9422:
    PC := 9425;
    D.Invoke(D.Target(4),3);
    Exit;
  B9425:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9436); goto B9436 end else begin D.Step(9430); goto B9430 end;
  B9430:
    D.ResultWord(0);
    PC := 9434;
    D.Invoke(D.Target(4),6);
    Exit;
  B9434:
    begin D.Step(9455); goto B9455 end;
  B9436:
    v1 := D.ExternalWord(D.Target(4),5);
    D.ResultWord(v1);
    PC := 9442;
    D.Invoke(D.Target(5),10);
    Exit;
  B9442:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 9446;
    D.Invoke(D.Target(4),3);
    Exit;
  B9446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9449;
    D.Enter(90,D.Frame^);
    Exit;
  B9449:
    begin D.Step(9455); goto B9455 end;
  B9451:
    D.ResultWord(6);
    PC := 9455;
    D.Invoke(D.Target(4),5);
    Exit;
  B9455:
    D.ResultWord(18);
    PC := 9458;
    D.Enter(4,D.Frame^);
    Exit;
  B9458:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B9459, B9475, B9478, B9481, B9487, B9493, B9500, B9503, B9510, B9514, B9515, B9518, B9526, B9552, B9560, B9563, B9565, B9571, B9576, B9578, B9581, B9582;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      9459: goto B9459;
      9475: goto B9475;
      9478: goto B9478;
      9481: goto B9481;
      9487: goto B9487;
      9493: goto B9493;
      9500: goto B9500;
      9503: goto B9503;
      9510: goto B9510;
      9514: goto B9514;
      9515: goto B9515;
      9518: goto B9518;
      9526: goto B9526;
      9552: goto B9552;
      9560: goto B9560;
      9563: goto B9563;
      9565: goto B9565;
      9571: goto B9571;
      9576: goto B9576;
      9578: goto B9578;
      9581: goto B9581;
      9582: goto B9582;
    else D.Trap('invalid continuation') end;
  B9459:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 <> 37);
    if v4=0 then begin D.Step(9478); goto B9478 end else begin D.Step(9475); goto B9475 end;
  B9475:
    D.Trap('TRAP 72');
    Exit;
  B9478:
    PC := 9481;
    D.Invoke(D.Target(4),3);
    Exit;
  B9481:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9582); goto B9582 end else begin D.Step(9487); goto B9487 end;
  B9487:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9493;
    D.Invoke(D.Target(5),1);
    Exit;
  B9493:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9500;
    D.Invoke(D.Target(5),6);
    Exit;
  B9500:
    PC := 9503;
    D.Invoke(D.Target(4),3);
    Exit;
  B9503:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(9515); goto B9515 end else begin D.Step(9510); goto B9510 end;
  B9510:
    D.ResultWord(5);
    PC := 9514;
    D.Invoke(D.Target(4),6);
    Exit;
  B9514:
    D.ReturnFrame();
    Exit;
  B9515:
    PC := 9518;
    D.Invoke(D.Target(4),3);
    Exit;
  B9518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 9526;
    D.Enter(59,D.Frame^);
    Exit;
  B9526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if (v9<0) or (v9>10) then D.Trap('range');
    D.Words[D.Check(Int64(v7)+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := D.Check(v11);
    D.Words[v12] := D.Words[v12] and not (1 shl 10);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 9552;
    D.Invoke(D.Target(8),3);
    Exit;
  B9552:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(9565); goto B9565 end else begin D.Step(9560); goto B9560 end;
  B9560:
    PC := 9563;
    D.Invoke(D.Target(4),3);
    Exit;
  B9563:
    begin D.Step(9481); goto B9481 end;
  B9565:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9578); goto B9578 end else begin D.Step(9571); goto B9571 end;
  B9571:
    D.ResultWord(18);
    PC := 9576;
    D.Invoke(D.Target(4),6);
    Exit;
  B9576:
    begin D.Step(9481); goto B9481 end;
  B9578:
    D.ResultWord(18);
    PC := 9581;
    D.Enter(4,D.Frame^);
    Exit;
  B9581:
    D.ReturnFrame();
    Exit;
  B9582:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B9583, B9596, B9599, B9604, B9610, B9613, B9617, B9621, B9623, B9629, B9635, B9637, B9643, B9654, B9660, B9662, B9667;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9583: goto B9583;
      9596: goto B9596;
      9599: goto B9599;
      9604: goto B9604;
      9610: goto B9610;
      9613: goto B9613;
      9617: goto B9617;
      9621: goto B9621;
      9623: goto B9623;
      9629: goto B9629;
      9635: goto B9635;
      9637: goto B9637;
      9643: goto B9643;
      9654: goto B9654;
      9660: goto B9660;
      9662: goto B9662;
      9667: goto B9667;
    else D.Trap('invalid continuation') end;
  B9583:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9599); goto B9599 end else begin D.Step(9596); goto B9596 end;
  B9596:
    D.Trap('TRAP 72');
    Exit;
  B9599:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9604;
    D.Invoke(D.Target(3),13);
    Exit;
  B9604:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 9610;
    D.Enter(71,D.Frame^);
    Exit;
  B9610:
    PC := 9613;
    D.Invoke(D.Target(4),3);
    Exit;
  B9613:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(9621); goto B9621 end else begin D.Step(9617); goto B9617 end;
  B9617:
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(9623); goto B9623 end;
  B9621:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(9623); goto B9623 end;
  B9623:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9629;
    D.Enter(74,D.Frame^);
    Exit;
  B9629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9635;
    D.Invoke(D.Target(3),16);
    Exit;
  B9635:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9662); goto B9662 end else begin D.Step(9637); goto B9637 end;
  B9637:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 9643;
    D.Invoke(D.Target(5),1);
    Exit;
  B9643:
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
    PC := 9654;
    D.Invoke(D.Target(5),6);
    Exit;
  B9654:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9660;
    D.Invoke(D.Target(8),4);
    Exit;
  B9660:
    begin D.Step(9629); goto B9629 end;
  B9662:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9667;
    D.Invoke(D.Target(3),14);
    Exit;
  B9667:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B9668, B9675, B9681, B9683, B9686, B9688;
  var v1, v2: LongInt;
  begin
    case PC of
      9668: goto B9668;
      9675: goto B9675;
      9681: goto B9681;
      9683: goto B9683;
      9686: goto B9686;
      9688: goto B9688;
    else D.Trap('invalid continuation') end;
  B9668:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 9675;
    D.Invoke(D.Target(4),3);
    Exit;
  B9675:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9688); goto B9688 end else begin D.Step(9681); goto B9681 end;
  B9681:
    PC := 9683;
    D.Enter(96,D.Frame^);
    Exit;
  B9683:
    D.ResultWord(18);
    PC := 9686;
    D.Enter(4,D.Frame^);
    Exit;
  B9686:
    begin D.Step(9675); goto B9675 end;
  B9688:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B9689, B9706, B9709, B9712, B9718, B9725, B9732, B9735, B9745, B9747, B9753, B9760, B9767, B9772, B9777, B9783, B9788, B9794, B9796, B9802, B9807, B9809, B9815, B9820, B9834, B9846, B9850, B9857, B9865, B9869, B9875, B9884, B9898, B9905, B9909, B9916, B9920, B9923, B9925;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9689: goto B9689;
      9706: goto B9706;
      9709: goto B9709;
      9712: goto B9712;
      9718: goto B9718;
      9725: goto B9725;
      9732: goto B9732;
      9735: goto B9735;
      9745: goto B9745;
      9747: goto B9747;
      9753: goto B9753;
      9760: goto B9760;
      9767: goto B9767;
      9772: goto B9772;
      9777: goto B9777;
      9783: goto B9783;
      9788: goto B9788;
      9794: goto B9794;
      9796: goto B9796;
      9802: goto B9802;
      9807: goto B9807;
      9809: goto B9809;
      9815: goto B9815;
      9820: goto B9820;
      9834: goto B9834;
      9846: goto B9846;
      9850: goto B9850;
      9857: goto B9857;
      9865: goto B9865;
      9869: goto B9869;
      9875: goto B9875;
      9884: goto B9884;
      9898: goto B9898;
      9905: goto B9905;
      9909: goto B9909;
      9916: goto B9916;
      9920: goto B9920;
      9923: goto B9923;
      9925: goto B9925;
    else D.Trap('invalid continuation') end;
  B9689:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 <> 77);
    if v3=0 then begin D.Step(9709); goto B9709 end else begin D.Step(9706); goto B9706 end;
  B9706:
    D.Trap('TRAP 72');
    Exit;
  B9709:
    PC := 9712;
    D.Invoke(D.Target(4),3);
    Exit;
  B9712:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9925); goto B9925 end else begin D.Step(9718); goto B9718 end;
  B9718:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 9725;
    D.Invoke(D.Target(4),3);
    Exit;
  B9725:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(9857); goto B9857 end else begin D.Step(9732); goto B9732 end;
  B9732:
    PC := 9735;
    D.Invoke(D.Target(4),3);
    Exit;
  B9735:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9745;
    D.Invoke(D.Target(5),11);
    Exit;
  B9745:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9809); goto B9809 end else begin D.Step(9747); goto B9747 end;
  B9747:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(9796); goto B9796 end else begin D.Step(9753); goto B9753 end;
  B9753:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(9796); goto B9796 end else begin D.Step(9760); goto B9760 end;
  B9760:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(9772); goto B9772 end else begin D.Step(9767); goto B9767 end;
  B9767:
    D.ResultWord(44);
    PC := 9772;
    D.Invoke(D.Target(4),5);
    Exit;
  B9772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9777;
    D.Enter(74,D.Frame^);
    Exit;
  B9777:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 12);
    if v3=0 then begin D.Step(9788); goto B9788 end else begin D.Step(9783); goto B9783 end;
  B9783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9788;
    D.Invoke(D.Target(8),16);
    Exit;
  B9788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9794;
    D.Invoke(D.Target(5),20);
    Exit;
  B9794:
    begin D.Step(9920); goto B9920 end;
  B9796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(16);
    D.ResultWord(v1);
    PC := 9802;
    D.Invoke(D.Target(4),7);
    Exit;
  B9802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9807;
    D.Enter(74,D.Frame^);
    Exit;
  B9807:
    begin D.Step(9920); goto B9920 end;
  B9809:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 9815;
    D.Invoke(D.Target(5),1);
    Exit;
  B9815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9820;
    D.Invoke(D.Target(5),6);
    Exit;
  B9820:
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
    PC := 9834;
    D.Enter(74,D.Frame^);
    Exit;
  B9834:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(9850); goto B9850 end else begin D.Step(9846); goto B9846 end;
  B9846:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(9850); goto B9850 end;
  B9850:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(9920); goto B9920 end;
  B9857:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(9916); goto B9916 end else begin D.Step(9865); goto B9865 end;
  B9865:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9916); goto B9916 end else begin D.Step(9869); goto B9869 end;
  B9869:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 9875;
    D.Invoke(D.Target(5),1);
    Exit;
  B9875:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.SaveValues();
    D.ResultWord(1);
    PC := 9884;
    D.Invoke(D.Target(5),28);
    Exit;
  B9884:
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
    PC := 9898;
    D.Invoke(D.Target(5),6);
    Exit;
  B9898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(9909); goto B9909 end else begin D.Step(9905); goto B9905 end;
  B9905:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(9909); goto B9909 end;
  B9909:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(9920); goto B9920 end;
  B9916:
    D.ResultWord(5);
    PC := 9920;
    D.Invoke(D.Target(4),6);
    Exit;
  B9920:
    D.ResultWord(18);
    PC := 9923;
    D.Enter(4,D.Frame^);
    Exit;
  B9923:
    begin D.Step(9712); goto B9712 end;
  B9925:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B9926, B9941, B9944, B9947, B9952, B9963, B9970, B9973, B9979, B9990, B9994, B9999, B10004, B10012, B10015, B10023, B10031, B10037, B10040, B10045, B10049, B10058, B10064, B10066, B10070, B10072, B10077, B10083, B10093, B10100, B10106, B10109, B10111, B10115, B10118;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9926: goto B9926;
      9941: goto B9941;
      9944: goto B9944;
      9947: goto B9947;
      9952: goto B9952;
      9963: goto B9963;
      9970: goto B9970;
      9973: goto B9973;
      9979: goto B9979;
      9990: goto B9990;
      9994: goto B9994;
      9999: goto B9999;
      10004: goto B10004;
      10012: goto B10012;
      10015: goto B10015;
      10023: goto B10023;
      10031: goto B10031;
      10037: goto B10037;
      10040: goto B10040;
      10045: goto B10045;
      10049: goto B10049;
      10058: goto B10058;
      10064: goto B10064;
      10066: goto B10066;
      10070: goto B10070;
      10072: goto B10072;
      10077: goto B10077;
      10083: goto B10083;
      10093: goto B10093;
      10100: goto B10100;
      10106: goto B10106;
      10109: goto B10109;
      10111: goto B10111;
      10115: goto B10115;
      10118: goto B10118;
    else D.Trap('invalid continuation') end;
  B9926:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 <> 56);
    if v3=0 then begin D.Step(9944); goto B9944 end else begin D.Step(9941); goto B9941 end;
  B9941:
    D.Trap('TRAP 72');
    Exit;
  B9944:
    PC := 9947;
    D.Invoke(D.Target(4),3);
    Exit;
  B9947:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(9963); goto B9963 end else begin D.Step(9952); goto B9952 end;
  B9952:
    v1 := D.Pool()+485;
    v2 := -(1);
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 9963;
    D.Invoke(D.Target(4),9);
    Exit;
  B9963:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 9970;
    D.Invoke(D.Target(4),3);
    Exit;
  B9970:
    D.ResultWord(18);
    PC := 9973;
    D.Enter(4,D.Frame^);
    Exit;
  B9973:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 9979;
    D.Invoke(D.Target(5),1);
    Exit;
  B9979:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Global(9);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9990;
    D.Invoke(D.Target(5),6);
    Exit;
  B9990:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 9994;
    D.Invoke(D.Target(5),3);
    Exit;
  B9994:
    v1 := D.Token(5,13);
    D.ResultWord(v1);
    PC := 9999;
    D.Enter(85,D.Frame^);
    Exit;
  B9999:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 10004;
    D.Invoke(D.Target(3),13);
    Exit;
  B10004:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(10040); goto B10040 end else begin D.Step(10012); goto B10012 end;
  B10012:
    PC := 10015;
    D.Invoke(D.Target(4),3);
    Exit;
  B10015:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 63);
    if v2=0 then begin D.Step(10031); goto B10031 end else begin D.Step(10023); goto B10023 end;
  B10023:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 4);
    PC := 10031;
    D.Invoke(D.Target(4),3);
    Exit;
  B10031:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 10037;
    D.Enter(71,D.Frame^);
    Exit;
  B10037:
    PC := 10040;
    D.Invoke(D.Target(4),3);
    Exit;
  B10040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10045;
    D.Invoke(D.Target(8),7);
    Exit;
  B10045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 10049;
    D.Enter(93,D.Frame^);
    Exit;
  B10049:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalAddress(D.Target(4),3);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(10058); goto B10058 end;
  B10058:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10064;
    D.Invoke(D.Target(3),16);
    Exit;
  B10064:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10072); goto B10072 end else begin D.Step(10066); goto B10066 end;
  B10066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10070;
    D.Invoke(D.Target(5),16);
    Exit;
  B10070:
    begin D.Step(10058); goto B10058 end;
  B10072:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 10077;
    D.Invoke(D.Target(3),14);
    Exit;
  B10077:
    v1 := D.Token(0,86);
    D.ResultWord(v1);
    PC := 10083;
    D.Invoke(D.Target(5),5);
    Exit;
  B10083:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v1;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(10111); goto B10111 end else begin D.Step(10093); goto B10093 end;
  B10093:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10106); goto B10106 end else begin D.Step(10100); goto B10100 end;
  B10100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(37);
    D.ResultWord(v1);
    PC := 10106;
    D.Invoke(D.Target(4),7);
    Exit;
  B10106:
    PC := 10109;
    D.Invoke(D.Target(4),3);
    Exit;
  B10109:
    begin D.Step(10115); goto B10115 end;
  B10111:
    D.ResultWord(0);
    PC := 10115;
    D.Invoke(D.Target(4),6);
    Exit;
  B10115:
    D.ResultWord(18);
    PC := 10118;
    D.Enter(4,D.Frame^);
    Exit;
  B10118:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B10119, B10136, B10142, B10147, B10148, B10154, B10159, B10171, B10174, B10180, B10188, B10191, B10195, B10201, B10207, B10210, B10220, B10223, B10226, B10230, B10234, B10239, B10245, B10247, B10250, B10258, B10264, B10266, B10272, B10279, B10284, B10288, B10296, B10302, B10305, B10317, B10325, B10330, B10336, B10338, B10344, B10352, B10355, B10357, B10362, B10370, B10373, B10383, B10386, B10390, B10396, B10403, B10407, B10410, B10413, B10417, B10421, B10426, B10431, B10433, B10441, B10448, B10450, B10456, B10461, B10467, B10474, B10477, B10480, B10485, B10490, B10498, B10501, B10505, B10509, B10515, B10520, B10525, B10530, B10531, B10537, B10542;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      10119: goto B10119;
      10136: goto B10136;
      10142: goto B10142;
      10147: goto B10147;
      10148: goto B10148;
      10154: goto B10154;
      10159: goto B10159;
      10171: goto B10171;
      10174: goto B10174;
      10180: goto B10180;
      10188: goto B10188;
      10191: goto B10191;
      10195: goto B10195;
      10201: goto B10201;
      10207: goto B10207;
      10210: goto B10210;
      10220: goto B10220;
      10223: goto B10223;
      10226: goto B10226;
      10230: goto B10230;
      10234: goto B10234;
      10239: goto B10239;
      10245: goto B10245;
      10247: goto B10247;
      10250: goto B10250;
      10258: goto B10258;
      10264: goto B10264;
      10266: goto B10266;
      10272: goto B10272;
      10279: goto B10279;
      10284: goto B10284;
      10288: goto B10288;
      10296: goto B10296;
      10302: goto B10302;
      10305: goto B10305;
      10317: goto B10317;
      10325: goto B10325;
      10330: goto B10330;
      10336: goto B10336;
      10338: goto B10338;
      10344: goto B10344;
      10352: goto B10352;
      10355: goto B10355;
      10357: goto B10357;
      10362: goto B10362;
      10370: goto B10370;
      10373: goto B10373;
      10383: goto B10383;
      10386: goto B10386;
      10390: goto B10390;
      10396: goto B10396;
      10403: goto B10403;
      10407: goto B10407;
      10410: goto B10410;
      10413: goto B10413;
      10417: goto B10417;
      10421: goto B10421;
      10426: goto B10426;
      10431: goto B10431;
      10433: goto B10433;
      10441: goto B10441;
      10448: goto B10448;
      10450: goto B10450;
      10456: goto B10456;
      10461: goto B10461;
      10467: goto B10467;
      10474: goto B10474;
      10477: goto B10477;
      10480: goto B10480;
      10485: goto B10485;
      10490: goto B10490;
      10498: goto B10498;
      10501: goto B10501;
      10505: goto B10505;
      10509: goto B10509;
      10515: goto B10515;
      10520: goto B10520;
      10525: goto B10525;
      10530: goto B10530;
      10531: goto B10531;
      10537: goto B10537;
      10542: goto B10542;
    else D.Trap('invalid continuation') end;
  B10119:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := Ord(v2 <> 24);
    if v3=0 then begin D.Step(10148); goto B10148 end else begin D.Step(10136); goto B10136 end;
  B10136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(10147); goto B10147 end else begin D.Step(10142); goto B10142 end;
  B10142:
    D.ResultWord(27);
    PC := 10147;
    D.Invoke(D.Target(4),5);
    Exit;
  B10147:
    D.ReturnFrame();
    Exit;
  B10148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    PC := 10154;
    D.Invoke(D.Target(4),3);
    Exit;
  B10154:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 10159;
    D.Invoke(D.Target(3),13);
    Exit;
  B10159:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(10180); goto B10180 end else begin D.Step(10171); goto B10171 end;
  B10171:
    PC := 10174;
    D.Invoke(D.Target(4),3);
    Exit;
  B10174:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(10201); goto B10201 end;
  B10180:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(10195); goto B10195 end else begin D.Step(10188); goto B10188 end;
  B10188:
    PC := 10191;
    D.Invoke(D.Target(4),3);
    Exit;
  B10191:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(10201); goto B10201 end;
  B10195:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10357); goto B10357 end else begin D.Step(10201); goto B10201 end;
  B10201:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 10207;
    D.Enter(71,D.Frame^);
    Exit;
  B10207:
    PC := 10210;
    D.Invoke(D.Target(4),3);
    Exit;
  B10210:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 32);
    D.Words[D.Check(D.Frame^+6)] := v2;
    if v2=0 then begin D.Step(10226); goto B10226 end else begin D.Step(10220); goto B10220 end;
  B10220:
    PC := 10223;
    D.Invoke(D.Target(4),3);
    Exit;
  B10223:
    D.ResultWord(58);
    PC := 10226;
    D.Enter(4,D.Frame^);
    Exit;
  B10226:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 10230;
    D.Enter(18,D.Frame^);
    Exit;
  B10230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10234;
    D.Invoke(D.Target(5),18);
    Exit;
  B10234:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10325); goto B10325 end else begin D.Step(10239); goto B10239 end;
  B10239:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10245;
    D.Invoke(D.Target(3),16);
    Exit;
  B10245:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10325); goto B10325 end else begin D.Step(10247); goto B10247 end;
  B10247:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(10279); goto B10279 end else begin D.Step(10250); goto B10250 end;
  B10250:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(10266); goto B10266 end else begin D.Step(10258); goto B10258 end;
  B10258:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(19);
    D.ResultWord(v1);
    PC := 10264;
    D.Invoke(D.Target(4),7);
    Exit;
  B10264:
    begin D.Step(10288); goto B10288 end;
  B10266:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 10272;
    D.Enter(9,D.Frame^);
    Exit;
  B10272:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(10288); goto B10288 end;
  B10279:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 10284;
    D.Enter(9,D.Frame^);
    Exit;
  B10284:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(10288); goto B10288 end;
  B10288:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := v3 and (1);
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(10302); goto B10302 end else begin D.Step(10296); goto B10296 end;
  B10296:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(28);
    D.ResultWord(v1);
    PC := 10302;
    D.Invoke(D.Target(4),7);
    Exit;
  B10302:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(10317); goto B10317 end else begin D.Step(10305); goto B10305 end;
  B10305:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) + (5));
    D.ResultWord(v6);
    PC := 10317;
    D.Invoke(D.Target(8),21);
    Exit;
  B10317:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(10234); goto B10234 end;
  B10325:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(10344); goto B10344 end else begin D.Step(10330); goto B10330 end;
  B10330:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10336;
    D.Invoke(D.Target(3),16);
    Exit;
  B10336:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10344); goto B10344 end else begin D.Step(10338); goto B10338 end;
  B10338:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(27);
    D.ResultWord(v1);
    PC := 10344;
    D.Invoke(D.Target(4),7);
    Exit;
  B10344:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(10159); goto B10159 end else begin D.Step(10352); goto B10352 end;
  B10352:
    D.ResultWord(18);
    PC := 10355;
    D.Enter(4,D.Frame^);
    Exit;
  B10355:
    begin D.Step(10159); goto B10159 end;
  B10357:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 10362;
    D.Invoke(D.Target(3),14);
    Exit;
  B10362:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 69);
    if v2=0 then begin D.Step(10477); goto B10477 end else begin D.Step(10370); goto B10370 end;
  B10370:
    PC := 10373;
    D.Invoke(D.Target(4),3);
    Exit;
  B10373:
    D.Words[D.Check(D.Frame^+9)] := 6;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(10390); goto B10390 end else begin D.Step(10383); goto B10383 end;
  B10383:
    PC := 10386;
    D.Invoke(D.Target(4),3);
    Exit;
  B10386:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 xor (5);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(10390); goto B10390 end;
  B10390:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10403); goto B10403 end else begin D.Step(10396); goto B10396 end;
  B10396:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(10407); goto B10407 end;
  B10403:
    D.ResultWord(0);
    PC := 10407;
    D.Invoke(D.Target(4),6);
    Exit;
  B10407:
    PC := 10410;
    D.Invoke(D.Target(4),3);
    Exit;
  B10410:
    D.ResultWord(21);
    PC := 10413;
    D.Enter(4,D.Frame^);
    Exit;
  B10413:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 10417;
    D.Enter(18,D.Frame^);
    Exit;
  B10417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10421;
    D.Invoke(D.Target(5),18);
    Exit;
  B10421:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(10433); goto B10433 end else begin D.Step(10426); goto B10426 end;
  B10426:
    D.ResultWord(27);
    PC := 10431;
    D.Invoke(D.Target(4),5);
    Exit;
  B10431:
    begin D.Step(10477); goto B10477 end;
  B10433:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 18);
    if v4=0 then begin D.Step(10450); goto B10450 end else begin D.Step(10441); goto B10441 end;
  B10441:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(19);
    D.ResultWord(v2);
    PC := 10448;
    D.Invoke(D.Target(4),7);
    Exit;
  B10448:
    begin D.Step(10461); goto B10461 end;
  B10450:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 10456;
    D.Enter(9,D.Frame^);
    Exit;
  B10456:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(10461); goto B10461 end;
  B10461:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(10474); goto B10474 end else begin D.Step(10467); goto B10467 end;
  B10467:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(28);
    D.ResultWord(v2);
    PC := 10474;
    D.Invoke(D.Target(4),7);
    Exit;
  B10474:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(10477); goto B10477 end;
  B10477:
    D.ResultWord(25);
    PC := 10480;
    D.Enter(4,D.Frame^);
    Exit;
  B10480:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10490); goto B10490 end else begin D.Step(10485); goto B10485 end;
  B10485:
    D.ResultWord(27);
    PC := 10490;
    D.Invoke(D.Target(4),5);
    Exit;
  B10490:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(10531); goto B10531 end else begin D.Step(10498); goto B10498 end;
  B10498:
    PC := 10501;
    D.Invoke(D.Target(4),3);
    Exit;
  B10501:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 10505;
    D.Enter(18,D.Frame^);
    Exit;
  B10505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10509;
    D.Invoke(D.Target(5),18);
    Exit;
  B10509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(10525); goto B10525 end else begin D.Step(10515); goto B10515 end;
  B10515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 10520;
    D.Enter(9,D.Frame^);
    Exit;
  B10520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B10525:
    D.ResultWord(19);
    PC := 10530;
    D.Invoke(D.Target(4),5);
    Exit;
  B10530:
    D.ReturnFrame();
    Exit;
  B10531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 14);
    if v3=0 then begin D.Step(10542); goto B10542 end else begin D.Step(10537); goto B10537 end;
  B10537:
    D.ResultWord(19);
    PC := 10542;
    D.Invoke(D.Target(4),5);
    Exit;
  B10542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B10543, B10559, B10565, B10573, B10577, B10579, B10582, B10587, B10597, B10600, B10606, B10614, B10617, B10621, B10626, B10628, B10634, B10640, B10646, B10649, B10655, B10656, B10662, B10664, B10671, B10680, B10682, B10690, B10693, B10695, B10700, B10708, B10711, B10721, B10724, B10728, B10733, B10737, B10741, B10745, B10748, B10751, B10755, B10759, B10764, B10773, B10780, B10789, B10792, B10795, B10802;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10543: goto B10543;
      10559: goto B10559;
      10565: goto B10565;
      10573: goto B10573;
      10577: goto B10577;
      10579: goto B10579;
      10582: goto B10582;
      10587: goto B10587;
      10597: goto B10597;
      10600: goto B10600;
      10606: goto B10606;
      10614: goto B10614;
      10617: goto B10617;
      10621: goto B10621;
      10626: goto B10626;
      10628: goto B10628;
      10634: goto B10634;
      10640: goto B10640;
      10646: goto B10646;
      10649: goto B10649;
      10655: goto B10655;
      10656: goto B10656;
      10662: goto B10662;
      10664: goto B10664;
      10671: goto B10671;
      10680: goto B10680;
      10682: goto B10682;
      10690: goto B10690;
      10693: goto B10693;
      10695: goto B10695;
      10700: goto B10700;
      10708: goto B10708;
      10711: goto B10711;
      10721: goto B10721;
      10724: goto B10724;
      10728: goto B10728;
      10733: goto B10733;
      10737: goto B10737;
      10741: goto B10741;
      10745: goto B10745;
      10748: goto B10748;
      10751: goto B10751;
      10755: goto B10755;
      10759: goto B10759;
      10764: goto B10764;
      10773: goto B10773;
      10780: goto B10780;
      10789: goto B10789;
      10792: goto B10792;
      10795: goto B10795;
      10802: goto B10802;
    else D.Trap('invalid continuation') end;
  B10543:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    PC := 10559;
    D.Invoke(D.Target(5),33);
    Exit;
  B10559:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10565;
    D.Invoke(D.Target(8),15);
    Exit;
  B10565:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 24);
    if v2=0 then begin D.Step(10579); goto B10579 end else begin D.Step(10573); goto B10573 end;
  B10573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10577;
    D.Invoke(D.Target(5),35);
    Exit;
  B10577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B10579:
    PC := 10582;
    D.Invoke(D.Target(4),3);
    Exit;
  B10582:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 10587;
    D.Invoke(D.Target(3),13);
    Exit;
  B10587:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(10606); goto B10606 end else begin D.Step(10597); goto B10597 end;
  B10597:
    PC := 10600;
    D.Invoke(D.Target(4),3);
    Exit;
  B10600:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 0);
    begin D.Step(10640); goto B10640 end;
  B10606:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(10634); goto B10634 end else begin D.Step(10614); goto B10614 end;
  B10614:
    PC := 10617;
    D.Invoke(D.Target(4),3);
    Exit;
  B10617:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10628); goto B10628 end else begin D.Step(10621); goto B10621 end;
  B10621:
    D.ResultWord(42);
    PC := 10626;
    D.Invoke(D.Target(4),5);
    Exit;
  B10626:
    begin D.Step(10640); goto B10640 end;
  B10628:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(10640); goto B10640 end;
  B10634:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10695); goto B10695 end else begin D.Step(10640); goto B10640 end;
  B10640:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 10646;
    D.Enter(71,D.Frame^);
    Exit;
  B10646:
    PC := 10649;
    D.Invoke(D.Target(4),3);
    Exit;
  B10649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 10655;
    D.Enter(72,D.Frame^);
    Exit;
  B10655:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(10656); goto B10656 end;
  B10656:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10662;
    D.Invoke(D.Target(3),16);
    Exit;
  B10662:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10682); goto B10682 end else begin D.Step(10664); goto B10664 end;
  B10664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10671;
    D.Invoke(D.Target(5),34);
    Exit;
  B10671:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10680;
    D.Invoke(D.Target(8),6);
    Exit;
  B10680:
    begin D.Step(10656); goto B10656 end;
  B10682:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 25);
    if v2=0 then begin D.Step(10587); goto B10587 end else begin D.Step(10690); goto B10690 end;
  B10690:
    D.ResultWord(18);
    PC := 10693;
    D.Enter(4,D.Frame^);
    Exit;
  B10693:
    begin D.Step(10587); goto B10587 end;
  B10695:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 10700;
    D.Invoke(D.Target(3),14);
    Exit;
  B10700:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 69);
    if v2=0 then begin D.Step(10789); goto B10789 end else begin D.Step(10708); goto B10708 end;
  B10708:
    PC := 10711;
    D.Invoke(D.Target(4),3);
    Exit;
  B10711:
    D.Words[D.Check(D.Frame^+7)] := 6;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(10728); goto B10728 end else begin D.Step(10721); goto B10721 end;
  B10721:
    PC := 10724;
    D.Invoke(D.Target(4),3);
    Exit;
  B10724:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 xor (5);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(10728); goto B10728 end;
  B10728:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(10741); goto B10741 end else begin D.Step(10733); goto B10733 end;
  B10733:
    D.ResultWord(0);
    PC := 10737;
    D.Invoke(D.Target(4),6);
    Exit;
  B10737:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(10745); goto B10745 end;
  B10741:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(10745); goto B10745 end;
  B10745:
    PC := 10748;
    D.Invoke(D.Target(4),3);
    Exit;
  B10748:
    D.ResultWord(21);
    PC := 10751;
    D.Enter(4,D.Frame^);
    Exit;
  B10751:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 10755;
    D.Enter(18,D.Frame^);
    Exit;
  B10755:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 10759;
    D.Invoke(D.Target(5),18);
    Exit;
  B10759:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 10764;
    D.Invoke(D.Target(5),24);
    Exit;
  B10764:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10773;
    D.Invoke(D.Target(8),10);
    Exit;
  B10773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10780;
    D.Invoke(D.Target(5),34);
    Exit;
  B10780:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10789;
    D.Invoke(D.Target(8),6);
    Exit;
  B10789:
    D.ResultWord(25);
    PC := 10792;
    D.Enter(4,D.Frame^);
    Exit;
  B10792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10795;
    D.Enter(73,D.Frame^);
    Exit;
  B10795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 10802;
    D.Invoke(D.Target(8),18);
    Exit;
  B10802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B10804, B10816, B10819, B10822, B10827, B10831, B10835, B10839, B10842, B10851, B10853, B10858, B10862, B10868, B10870, B10875, B10882, B10897, B10903, B10906;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      10804: goto B10804;
      10816: goto B10816;
      10819: goto B10819;
      10822: goto B10822;
      10827: goto B10827;
      10831: goto B10831;
      10835: goto B10835;
      10839: goto B10839;
      10842: goto B10842;
      10851: goto B10851;
      10853: goto B10853;
      10858: goto B10858;
      10862: goto B10862;
      10868: goto B10868;
      10870: goto B10870;
      10875: goto B10875;
      10882: goto B10882;
      10897: goto B10897;
      10903: goto B10903;
      10906: goto B10906;
    else D.Trap('invalid continuation') end;
  B10804:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := Ord(v3 <> 62);
    if v4=0 then begin D.Step(10819); goto B10819 end else begin D.Step(10816); goto B10816 end;
  B10816:
    D.Trap('TRAP 72');
    Exit;
  B10819:
    PC := 10822;
    D.Invoke(D.Target(4),3);
    Exit;
  B10822:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(10835); goto B10835 end else begin D.Step(10827); goto B10827 end;
  B10827:
    D.ResultWord(0);
    PC := 10831;
    D.Invoke(D.Target(4),6);
    Exit;
  B10831:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(10839); goto B10839 end;
  B10835:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(10839); goto B10839 end;
  B10839:
    PC := 10842;
    D.Invoke(D.Target(4),3);
    Exit;
  B10842:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10851;
    D.Invoke(D.Target(5),11);
    Exit;
  B10851:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(10858); goto B10858 end end else begin D.Step(10853); goto B10853 end;
  B10853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord((Cardinal(3)<32) and Odd(Cardinal(v3) shr (3 and 31)));
    D.ResultWord(v4);
    begin D.Step(10858); goto B10858 end;
  B10858:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(10870); goto B10870 end else begin D.Step(10862); goto B10862 end;
  B10862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 10868;
    D.Enter(99,v4);
    Exit;
  B10868:
    begin D.Step(10903); goto B10903 end;
  B10870:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 10875;
    D.Invoke(D.Target(5),1);
    Exit;
  B10875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 10882;
    D.Enter(100,v4);
    Exit;
  B10882:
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
    PC := 10897;
    D.Invoke(D.Target(5),6);
    Exit;
  B10897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 10903;
    D.Invoke(D.Target(8),5);
    Exit;
  B10903:
    D.ResultWord(18);
    PC := 10906;
    D.Enter(4,D.Frame^);
    Exit;
  B10906:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B10907, B10915, B10932, B10934, B10941, B10959, B10969, B10981, B10990, B11002, B11016, B11031, B11036, B11060, B11063;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      10907: goto B10907;
      10915: goto B10915;
      10932: goto B10932;
      10934: goto B10934;
      10941: goto B10941;
      10959: goto B10959;
      10969: goto B10969;
      10981: goto B10981;
      10990: goto B10990;
      11002: goto B11002;
      11016: goto B11016;
      11031: goto B11031;
      11036: goto B11036;
      11060: goto B11060;
      11063: goto B11063;
    else D.Trap('invalid continuation') end;
  B10907:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 10915;
    D.Invoke(D.Target(8),2);
    Exit;
  B10915:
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
    PC := 10932;
    D.Invoke(D.Target(3),10);
    Exit;
  B10932:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(10934); goto B10934 end;
  B10934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(10959); goto B10959 end else begin D.Step(10941); goto B10941 end;
  B10941:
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
    PC := 10959;
    D.Invoke(D.Target(3),10);
    Exit;
  B10959:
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
    PC := 10969;
    D.Invoke(D.Target(4),4);
    Exit;
  B10969:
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
    if v12=0 then begin D.Step(10990); goto B10990 end else begin D.Step(10981); goto B10981 end;
  B10981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(30);
    begin D.Step(10990); goto B10990 end;
  B10990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,v4)];
    v8 := Ord(v7 = 68);
    if v8=0 then begin D.Step(11031); goto B11031 end else begin D.Step(11002); goto B11002 end;
  B11002:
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
    if v9=0 then begin D.Step(11031); goto B11031 end else begin D.Step(11016); goto B11016 end;
  B11016:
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
    if v10=0 then begin D.Step(11036); goto B11036 end else begin D.Step(11031); goto B11031 end;
  B11031:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(10934); goto B10934 end;
  B11036:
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
    PC := 11060;
    D.Invoke(D.Target(3),10);
    Exit;
  B11060:
    PC := 11063;
    D.Invoke(D.Target(4),3);
    Exit;
  B11063:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B11064, B11071, B11076, B11082, B11088, B11102, B11117, B11122, B11124, B11129, B11134;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      11064: goto B11064;
      11071: goto B11071;
      11076: goto B11076;
      11082: goto B11082;
      11088: goto B11088;
      11102: goto B11102;
      11117: goto B11117;
      11122: goto B11122;
      11124: goto B11124;
      11129: goto B11129;
      11134: goto B11134;
    else D.Trap('invalid continuation') end;
  B11064:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(11071); goto B11071 end;
  B11071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11134); goto B11134 end else begin D.Step(11076); goto B11076 end;
  B11076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(11134); goto B11134 end else begin D.Step(11082); goto B11082 end;
  B11082:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 11088;
    D.Invoke(D.Target(5),1);
    Exit;
  B11088:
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
    PC := 11102;
    D.Invoke(D.Target(5),6);
    Exit;
  B11102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7 = 27);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(11122); goto B11122 end end else begin D.Step(11117); goto B11117 end;
  B11117:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    D.ResultWord(v3);
    begin D.Step(11122); goto B11122 end;
  B11122:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11129); goto B11129 end else begin D.Step(11124); goto B11124 end;
  B11124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    begin D.Step(11129); goto B11129 end;
  B11129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(11071); goto B11071 end;
  B11134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B11135, B11146, B11150, B11151, B11159, B11162, B11165, B11171, B11176, B11182, B11190, B11196, B11201, B11212, B11224, B11231, B11234, B11240, B11249, B11255, B11261, B11270, B11273, B11279, B11283, B11291, B11298, B11301, B11303, B11307, B11310;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      11135: goto B11135;
      11146: goto B11146;
      11150: goto B11150;
      11151: goto B11151;
      11159: goto B11159;
      11162: goto B11162;
      11165: goto B11165;
      11171: goto B11171;
      11176: goto B11176;
      11182: goto B11182;
      11190: goto B11190;
      11196: goto B11196;
      11201: goto B11201;
      11212: goto B11212;
      11224: goto B11224;
      11231: goto B11231;
      11234: goto B11234;
      11240: goto B11240;
      11249: goto B11249;
      11255: goto B11255;
      11261: goto B11261;
      11270: goto B11270;
      11273: goto B11273;
      11279: goto B11279;
      11283: goto B11283;
      11291: goto B11291;
      11298: goto B11298;
      11301: goto B11301;
      11303: goto B11303;
      11307: goto B11307;
      11310: goto B11310;
    else D.Trap('invalid continuation') end;
  B11135:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11146;
    D.Enter(101,v4);
    Exit;
  B11146:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11151); goto B11151 end else begin D.Step(11150); goto B11150 end;
  B11150:
    D.ReturnFrame();
    Exit;
  B11151:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 48);
    if v2=0 then begin D.Step(11182); goto B11182 end else begin D.Step(11159); goto B11159 end;
  B11159:
    PC := 11162;
    D.Invoke(D.Target(4),3);
    Exit;
  B11162:
    D.ResultWord(18);
    PC := 11165;
    D.Enter(4,D.Frame^);
    Exit;
  B11165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(11176); goto B11176 end else begin D.Step(11171); goto B11171 end;
  B11171:
    D.ResultWord(18);
    PC := 11176;
    D.Invoke(D.Target(4),5);
    Exit;
  B11176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 3);
    D.ReturnFrame();
    Exit;
  B11182:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(11240); goto B11240 end else begin D.Step(11190); goto B11190 end;
  B11190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(11201); goto B11201 end else begin D.Step(11196); goto B11196 end;
  B11196:
    D.ResultWord(16);
    PC := 11201;
    D.Invoke(D.Target(4),5);
    Exit;
  B11201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(71);
    PC := 11212;
    D.Invoke(D.Target(8),2);
    Exit;
  B11212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 11224;
    D.Enter(102,v8);
    Exit;
  B11224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(11234); goto B11234 end else begin D.Step(11231); goto B11231 end;
  B11231:
    D.Trap('TRAP 72');
    Exit;
  B11234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(Int64(v2)+2)] := 5;
    begin D.Step(11273); goto B11273 end;
  B11240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 11249;
    D.Invoke(D.Target(5),3);
    Exit;
  B11249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 11255;
    D.Enter(103,v4);
    Exit;
  B11255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(70);
    PC := 11261;
    D.Invoke(D.Target(8),2);
    Exit;
  B11261:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 11270;
    D.Enter(93,D.Frame^);
    Exit;
  B11270:
    PC := 11273;
    D.Invoke(D.Target(5),4);
    Exit;
  B11273:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11303); goto B11303 end else begin D.Step(11279); goto B11279 end;
  B11279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(11298); goto B11298 end else begin D.Step(11283); goto B11283 end;
  B11283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(4),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(11298); goto B11298 end else begin D.Step(11291); goto B11291 end;
  B11291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(37);
    D.ResultWord(v2);
    PC := 11298;
    D.Invoke(D.Target(4),7);
    Exit;
  B11298:
    PC := 11301;
    D.Invoke(D.Target(4),3);
    Exit;
  B11301:
    begin D.Step(11307); goto B11307 end;
  B11303:
    D.ResultWord(0);
    PC := 11307;
    D.Invoke(D.Target(4),6);
    Exit;
  B11307:
    D.ResultWord(18);
    PC := 11310;
    D.Enter(4,D.Frame^);
    Exit;
  B11310:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B11311, B11321, B11326, B11332, B11342, B11349, B11354;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11311: goto B11311;
      11321: goto B11321;
      11326: goto B11326;
      11332: goto B11332;
      11342: goto B11342;
      11349: goto B11349;
      11354: goto B11354;
    else D.Trap('invalid continuation') end;
  B11311:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(11321); goto B11321 end;
  B11321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11354); goto B11354 end else begin D.Step(11326); goto B11326 end;
  B11326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(11349); goto B11349 end else begin D.Step(11332); goto B11332 end;
  B11332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (264);
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(11349); goto B11349 end else begin D.Step(11342); goto B11342 end;
  B11342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(38);
    D.ResultWord(v2);
    PC := 11349;
    D.Invoke(D.Target(4),7);
    Exit;
  B11349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(11321); goto B11321 end;
  B11354:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B11355, B11371, B11378, B11390, B11393, B11397, B11399, B11404, B11406, B11409, B11414, B11419, B11421, B11425, B11427, B11429, B11433, B11438, B11440, B11442, B11446, B11451, B11453, B11457, B11462, B11469, B11474, B11476, B11478, B11480, B11482, B11483, B11487, B11490, B11492, B11495, B11502, B11510, B11513, B11517, B11522, B11524, B11532, B11538, B11543, B11551, B11556, B11558, B11564, B11569, B11576, B11581, B11584, B11595, B11599;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11355: goto B11355;
      11371: goto B11371;
      11378: goto B11378;
      11390: goto B11390;
      11393: goto B11393;
      11397: goto B11397;
      11399: goto B11399;
      11404: goto B11404;
      11406: goto B11406;
      11409: goto B11409;
      11414: goto B11414;
      11419: goto B11419;
      11421: goto B11421;
      11425: goto B11425;
      11427: goto B11427;
      11429: goto B11429;
      11433: goto B11433;
      11438: goto B11438;
      11440: goto B11440;
      11442: goto B11442;
      11446: goto B11446;
      11451: goto B11451;
      11453: goto B11453;
      11457: goto B11457;
      11462: goto B11462;
      11469: goto B11469;
      11474: goto B11474;
      11476: goto B11476;
      11478: goto B11478;
      11480: goto B11480;
      11482: goto B11482;
      11483: goto B11483;
      11487: goto B11487;
      11490: goto B11490;
      11492: goto B11492;
      11495: goto B11495;
      11502: goto B11502;
      11510: goto B11510;
      11513: goto B11513;
      11517: goto B11517;
      11522: goto B11522;
      11524: goto B11524;
      11532: goto B11532;
      11538: goto B11538;
      11543: goto B11543;
      11551: goto B11551;
      11556: goto B11556;
      11558: goto B11558;
      11564: goto B11564;
      11569: goto B11569;
      11576: goto B11576;
      11581: goto B11581;
      11584: goto B11584;
      11595: goto B11595;
      11599: goto B11599;
    else D.Trap('invalid continuation') end;
  B11355:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+486;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Global(13);
    D.ResultWord(v3);
    PC := 11371;
    D.Invoke(D.Target(3),13);
    Exit;
  B11371:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(12)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(11378); goto B11378 end;
  B11378:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := LongInt(Int64(v1) - (33));
    v3 := Ord((v2>=0) and (v2<=44));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(11482); goto B11482 end else begin D.Step(11390); goto B11390 end;
  B11390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B11393:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11397;
    D.Enter(94,D.Frame^);
    Exit;
  B11397:
    begin D.Step(11378); goto B11378 end;
  B11399:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 11404;
    D.Enter(95,D.Frame^);
    Exit;
  B11404:
    begin D.Step(11378); goto B11378 end;
  B11406:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(11414); goto B11414 end else begin D.Step(11409); goto B11409 end;
  B11409:
    D.ResultWord(43);
    PC := 11414;
    D.Invoke(D.Target(4),5);
    Exit;
  B11414:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 11419;
    D.Enter(95,D.Frame^);
    Exit;
  B11419:
    begin D.Step(11378); goto B11378 end;
  B11421:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11425;
    D.Enter(97,D.Frame^);
    Exit;
  B11425:
    begin D.Step(11378); goto B11378 end;
  B11427:
    PC := 11429;
    D.Enter(70,D.Frame^);
    Exit;
  B11429:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11433;
    D.Enter(98,D.Frame^);
    Exit;
  B11433:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 11438;
    D.Invoke(D.Target(3),13);
    Exit;
  B11438:
    begin D.Step(11378); goto B11378 end;
  B11440:
    PC := 11442;
    D.Enter(70,D.Frame^);
    Exit;
  B11442:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11446;
    D.Enter(104,D.Frame^);
    Exit;
  B11446:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 11451;
    D.Invoke(D.Target(3),13);
    Exit;
  B11451:
    begin D.Step(11378); goto B11378 end;
  B11453:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11462); goto B11462 end else begin D.Step(11457); goto B11457 end;
  B11457:
    D.ResultWord(42);
    PC := 11462;
    D.Invoke(D.Target(4),5);
    Exit;
  B11462:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(11474); goto B11474 end else begin D.Step(11469); goto B11469 end;
  B11469:
    D.ResultWord(44);
    PC := 11474;
    D.Invoke(D.Target(4),5);
    Exit;
  B11474:
    PC := 11476;
    D.Enter(92,D.Frame^);
    Exit;
  B11476:
    begin D.Step(11378); goto B11378 end;
  B11478:
    PC := 11480;
    D.Enter(70,D.Frame^);
    Exit;
  B11480:
    begin D.Step(11492); goto B11492 end;
  B11482:
    v1 := D.Argument();
    begin D.Step(11483); goto B11483 end;
  B11483:
    D.ResultWord(6);
    PC := 11487;
    D.Invoke(D.Target(4),5);
    Exit;
  B11487:
    PC := 11490;
    D.Invoke(D.Target(4),3);
    Exit;
  B11490:
    begin D.Step(11378); goto B11378 end;
  B11492:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(11502); goto B11502 end else begin D.Step(11495); goto B11495 end;
  B11495:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(72);
    PC := 11502;
    D.Invoke(D.Target(8),2);
    Exit;
  B11502:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(11538); goto B11538 end else begin D.Step(11510); goto B11510 end;
  B11510:
    PC := 11513;
    D.Invoke(D.Target(4),3);
    Exit;
  B11513:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11524); goto B11524 end else begin D.Step(11517); goto B11517 end;
  B11517:
    D.ResultWord(42);
    PC := 11522;
    D.Invoke(D.Target(4),5);
    Exit;
  B11522:
    begin D.Step(11538); goto B11538 end;
  B11524:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 44);
    if v2=0 then begin D.Step(11538); goto B11538 end else begin D.Step(11532); goto B11532 end;
  B11532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    PC := 11538;
    D.Enter(60,D.Frame^);
    Exit;
  B11538:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 11543;
    D.Invoke(D.Target(8),18);
    Exit;
  B11543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(11576); goto B11576 end else begin D.Step(11551); goto B11551 end;
  B11551:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 11556;
    D.Invoke(D.Target(8),18);
    Exit;
  B11556:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(11558); goto B11558 end;
  B11558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(11569); goto B11569 end else begin D.Step(11564); goto B11564 end;
  B11564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(11558); goto B11558 end;
  B11569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    begin D.Step(11576); goto B11576 end;
  B11576:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(12)] := v1;
    D.ResultWord(44);
    PC := 11581;
    D.Enter(4,D.Frame^);
    Exit;
  B11581:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(11599); goto B11599 end else begin D.Step(11584); goto B11584 end;
  B11584:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalAddress(D.Target(4),3);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    PC := 11595;
    D.Enter(105,D.Frame^);
    Exit;
  B11595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v1;
    begin D.Step(11599); goto B11599 end;
  B11599:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B11600, B11615, B11617, B11623, B11625, B11630, B11638, B11645;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11600: goto B11600;
      11615: goto B11615;
      11617: goto B11617;
      11623: goto B11623;
      11625: goto B11625;
      11630: goto B11630;
      11638: goto B11638;
      11645: goto B11645;
    else D.Trap('invalid continuation') end;
  B11600:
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
    PC := 11615;
    D.Invoke(D.Target(5),11);
    Exit;
  B11615:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11625); goto B11625 end else begin D.Step(11617); goto B11617 end;
  B11617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(9)<32) and Odd(Cardinal(v2) shr (9 and 31)));
    if v3=0 then begin D.Step(11625); goto B11625 end else begin D.Step(11623); goto B11623 end;
  B11623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B11625:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11630;
    D.Invoke(D.Target(7),1);
    Exit;
  B11630:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11638;
    D.Invoke(D.Target(5),12);
    Exit;
  B11638:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 11645;
    D.Invoke(D.Target(8),18);
    Exit;
  B11645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B11647, B11657, B11660, B11664, B11672, B11675, B11679, B11681, B11689, B11700, B11701, B11704, B11709, B11720, B11721, B11734, B11737, B11747, B11750, B11757, B11764, B11767, B11770, B11775, B11781, B11789, B11797, B11805, B11808, B11817, B11822, B11830, B11835, B11841, B11846, B11856, B11861, B11867, B11869, B11874, B11876, B11879, B11887, B11892, B11900, B11905, B11911, B11915, B11923, B11925, B11936, B11942, B11948, B11955;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11647: goto B11647;
      11657: goto B11657;
      11660: goto B11660;
      11664: goto B11664;
      11672: goto B11672;
      11675: goto B11675;
      11679: goto B11679;
      11681: goto B11681;
      11689: goto B11689;
      11700: goto B11700;
      11701: goto B11701;
      11704: goto B11704;
      11709: goto B11709;
      11720: goto B11720;
      11721: goto B11721;
      11734: goto B11734;
      11737: goto B11737;
      11747: goto B11747;
      11750: goto B11750;
      11757: goto B11757;
      11764: goto B11764;
      11767: goto B11767;
      11770: goto B11770;
      11775: goto B11775;
      11781: goto B11781;
      11789: goto B11789;
      11797: goto B11797;
      11805: goto B11805;
      11808: goto B11808;
      11817: goto B11817;
      11822: goto B11822;
      11830: goto B11830;
      11835: goto B11835;
      11841: goto B11841;
      11846: goto B11846;
      11856: goto B11856;
      11861: goto B11861;
      11867: goto B11867;
      11869: goto B11869;
      11874: goto B11874;
      11876: goto B11876;
      11879: goto B11879;
      11887: goto B11887;
      11892: goto B11892;
      11900: goto B11900;
      11905: goto B11905;
      11911: goto B11911;
      11915: goto B11915;
      11923: goto B11923;
      11925: goto B11925;
      11936: goto B11936;
      11942: goto B11942;
      11948: goto B11948;
      11955: goto B11955;
    else D.Trap('invalid continuation') end;
  B11647:
    D.Reserve(4);
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 38);
    if v2=0 then begin D.Step(11664); goto B11664 end else begin D.Step(11657); goto B11657 end;
  B11657:
    PC := 11660;
    D.Invoke(D.Target(4),3);
    Exit;
  B11660:
    D.Words[D.Global(6)] := 0;
    begin D.Step(11681); goto B11681 end;
  B11664:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(11679); goto B11679 end else begin D.Step(11672); goto B11672 end;
  B11672:
    PC := 11675;
    D.Invoke(D.Target(4),3);
    Exit;
  B11675:
    D.Words[D.Global(6)] := 1;
    begin D.Step(11681); goto B11681 end;
  B11679:
    D.Words[D.Global(6)] := 2;
    begin D.Step(11681); goto B11681 end;
  B11681:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 56);
    if v2=0 then begin D.Step(11701); goto B11701 end else begin D.Step(11689); goto B11689 end;
  B11689:
    v1 := D.Pool()+531;
    v2 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11700;
    D.Invoke(D.Target(4),9);
    Exit;
  B11700:
    D.ReturnFrame();
    Exit;
  B11701:
    PC := 11704;
    D.Invoke(D.Target(4),3);
    Exit;
  B11704:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(11721); goto B11721 end else begin D.Step(11709); goto B11709 end;
  B11709:
    v1 := D.Pool()+532;
    v2 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11720;
    D.Invoke(D.Target(4),9);
    Exit;
  B11720:
    D.ReturnFrame();
    Exit;
  B11721:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 11734;
    D.Invoke(D.Target(4),2);
    Exit;
  B11734:
    PC := 11737;
    D.Invoke(D.Target(4),3);
    Exit;
  B11737:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 22);
    if v2=0 then begin D.Step(11767); goto B11767 end else begin D.Step(11747); goto B11747 end;
  B11747:
    PC := 11750;
    D.Invoke(D.Target(4),3);
    Exit;
  B11750:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(11764); goto B11764 end else begin D.Step(11757); goto B11757 end;
  B11757:
    v1 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 11764;
    D.Invoke(D.Target(4),3);
    Exit;
  B11764:
    D.ResultWord(23);
    PC := 11767;
    D.Enter(4,D.Frame^);
    Exit;
  B11767:
    D.ResultWord(18);
    PC := 11770;
    D.Enter(4,D.Frame^);
    Exit;
  B11770:
    v1 := D.ExternalWord(D.Target(6),2);
    D.Store(v1);
    PC := 11775;
    D.IndirectCall();
    Exit;
  B11775:
    v1 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 11781;
    D.Invoke(D.Target(5),1);
    Exit;
  B11781:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11789;
    D.Invoke(D.Target(5),6);
    Exit;
  B11789:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(69);
    PC := 11797;
    D.Invoke(D.Target(8),1);
    Exit;
  B11797:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v4);
    PC := 11805;
    D.Invoke(D.Target(5),3);
    Exit;
  B11805:
    PC := 11808;
    D.Invoke(D.Target(3),6);
    Exit;
  B11808:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(11830); goto B11830 end else begin D.Step(11817); goto B11817 end;
  B11817:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11822;
    D.Invoke(D.Target(7),1);
    Exit;
  B11822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(11841); goto B11841 end;
  B11830:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(11841); goto B11841 end else begin D.Step(11835); goto B11835 end;
  B11835:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(11841); goto B11841 end;
  B11841:
    v1 := D.Token(0,106);
    D.ResultWord(v1);
    PC := 11846;
    D.Enter(85,D.Frame^);
    Exit;
  B11846:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    D.Words[D.Global(12)] := 2147483520;
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.ResultWord(v5);
    PC := 11856;
    D.Enter(93,D.Frame^);
    Exit;
  B11856:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(11867); goto B11867 end end else begin D.Step(11861); goto B11861 end;
  B11861:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(11867); goto B11867 end;
  B11867:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11876); goto B11876 end else begin D.Step(11869); goto B11869 end;
  B11869:
    D.ResultWord(37);
    PC := 11874;
    D.Invoke(D.Target(4),5);
    Exit;
  B11874:
    begin D.Step(11892); goto B11892 end;
  B11876:
    PC := 11879;
    D.Invoke(D.Target(4),3);
    Exit;
  B11879:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 20);
    if v2=0 then begin D.Step(11892); goto B11892 end else begin D.Step(11887); goto B11887 end;
  B11887:
    D.ResultWord(20);
    PC := 11892;
    D.Invoke(D.Target(4),6);
    Exit;
  B11892:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    if v2=0 then begin D.Step(11905); goto B11905 end else begin D.Step(11900); goto B11900 end;
  B11900:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 11905;
    D.Invoke(D.Target(9),1);
    Exit;
  B11905:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11936); goto B11936 end else begin D.Step(11911); goto B11911 end;
  B11911:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11925); goto B11925 end else begin D.Step(11915); goto B11915 end;
  B11915:
    v1 := D.ExternalWord(D.Target(6),3);
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11923;
    D.IndirectCall();
    Exit;
  B11923:
    begin D.Step(11936); goto B11936 end;
  B11925:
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
    PC := 11936;
    D.IndirectCall();
    Exit;
  B11936:
    v1 := D.Token(0,86);
    D.ResultWord(v1);
    PC := 11942;
    D.Invoke(D.Target(5),5);
    Exit;
  B11942:
    v1 := D.ExternalWord(D.Target(4),11);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11955); goto B11955 end else begin D.Step(11948); goto B11948 end;
  B11948:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11955;
    D.Invoke(D.Target(7),2);
    Exit;
  B11955:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B11956, B11969, B11980, B11984, B11991, B11995, B12004, B12009;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11956: goto B11956;
      11969: goto B11969;
      11980: goto B11980;
      11984: goto B11984;
      11991: goto B11991;
      11995: goto B11995;
      12004: goto B12004;
      12009: goto B12009;
    else D.Trap('invalid continuation') end;
  B11956:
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
    PC := 11969;
    D.Invoke(D.Target(5),1);
    Exit;
  B11969:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11980;
    D.Invoke(D.Target(4),1);
    Exit;
  B11980:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 11984;
    D.Invoke(D.Target(5),6);
    Exit;
  B11984:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(11995); goto B11995 end else begin D.Step(11991); goto B11991 end;
  B11991:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    begin D.Step(11995); goto B11995 end;
  B11995:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=0 then begin D.Step(12009); goto B12009 end else begin D.Step(12004); goto B12004 end;
  B12004:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 6);
    begin D.Step(12009); goto B12009 end;
  B12009:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine110;
  label B12010, B12016, B12022, B12033;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      12010: goto B12010;
      12016: goto B12016;
      12022: goto B12022;
      12033: goto B12033;
    else D.Trap('invalid continuation') end;
  B12010:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12016;
    D.Invoke(D.Target(5),2);
    Exit;
  B12016:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12022;
    D.Invoke(D.Target(8),2);
    Exit;
  B12022:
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
    PC := 12033;
    D.Enter(109,v8);
    Exit;
  B12033:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B12034, B12047, B12059, B12064, B12069, B12073;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12034: goto B12034;
      12047: goto B12047;
      12059: goto B12059;
      12064: goto B12064;
      12069: goto B12069;
      12073: goto B12073;
    else D.Trap('invalid continuation') end;
  B12034:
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
    PC := 12047;
    D.Invoke(D.Target(5),1);
    Exit;
  B12047:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if v6=0 then begin D.Step(12064); goto B12064 end else begin D.Step(12059); goto B12059 end;
  B12059:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 6);
    begin D.Step(12064); goto B12064 end;
  B12064:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12069;
    D.Invoke(D.Target(4),1);
    Exit;
  B12069:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 12073;
    D.Invoke(D.Target(5),6);
    Exit;
  B12073:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine112;
  label B12074, B12081, B12091, B12103, B12107, B12114, B12121;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12074: goto B12074;
      12081: goto B12081;
      12091: goto B12091;
      12103: goto B12103;
      12107: goto B12107;
      12114: goto B12114;
      12121: goto B12121;
    else D.Trap('invalid continuation') end;
  B12074:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    begin D.Step(12081); goto B12081 end;
  B12081:
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 12091;
    D.Invoke(D.Target(5),1);
    Exit;
  B12091:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+4)] := 64;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12103;
    D.Invoke(D.Target(4),1);
    Exit;
  B12103:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 12107;
    D.Invoke(D.Target(5),6);
    Exit;
  B12107:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12114;
    D.Invoke(D.Target(8),19);
    Exit;
  B12114:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12121;
    D.Invoke(D.Target(8),3);
    Exit;
  B12121:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine113;
  label B12123, B12135, B12147, B12151, B12155, B12167, B12180, B12188, B12192, B12197, B12202, B12207, B12213;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      12123: goto B12123;
      12135: goto B12135;
      12147: goto B12147;
      12151: goto B12151;
      12155: goto B12155;
      12167: goto B12167;
      12180: goto B12180;
      12188: goto B12188;
      12192: goto B12192;
      12197: goto B12197;
      12202: goto B12202;
      12207: goto B12207;
      12213: goto B12213;
    else D.Trap('invalid continuation') end;
  B12123:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 12135;
    D.Invoke(D.Target(5),1);
    Exit;
  B12135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 528;
    v2 := D.Pool()+533;
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 12147;
    D.Invoke(D.Target(4),1);
    Exit;
  B12147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12151;
    D.Invoke(D.Target(5),6);
    Exit;
  B12151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12155;
    D.Invoke(D.Target(5),3);
    Exit;
  B12155:
    v1 := D.ExternalAddress(D.Target(5),16);
    v2 := D.Pool()+535;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(13);
    PC := 12167;
    D.Enter(110,v3);
    Exit;
  B12167:
    v1 := D.ExternalAddress(D.Target(5),15);
    v2 := D.Pool()+537;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(25);
    PC := 12180;
    D.Enter(110,v3);
    Exit;
  B12180:
    v1 := D.Pool()+539;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 12188;
    D.Enter(111,v2);
    Exit;
  B12188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(12192); goto B12192 end;
  B12192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12207); goto B12207 end else begin D.Step(12197); goto B12197 end;
  B12197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 12202;
    D.Invoke(D.Target(5),16);
    Exit;
  B12202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(12192); goto B12192 end;
  B12207:
    v1 := D.Token(0,86);
    D.ResultWord(v1);
    PC := 12213;
    D.Invoke(D.Target(5),5);
    Exit;
  B12213:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B12214, B12222, B12235, B12246, B12257, B12269, B12290, B12301, B12311, B12322, B12330, B12341, B12351, B12360, B12367, B12378, B12387, B12397, B12410, B12417, B12424, B12431, B12438, B12445, B12452, B12459, B12466, B12473, B12480, B12487, B12494, B12501, B12509, B12516, B12524, B12532, B12540, B12548, B12556, B12564;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12214: goto B12214;
      12222: goto B12222;
      12235: goto B12235;
      12246: goto B12246;
      12257: goto B12257;
      12269: goto B12269;
      12290: goto B12290;
      12301: goto B12301;
      12311: goto B12311;
      12322: goto B12322;
      12330: goto B12330;
      12341: goto B12341;
      12351: goto B12351;
      12360: goto B12360;
      12367: goto B12367;
      12378: goto B12378;
      12387: goto B12387;
      12397: goto B12397;
      12410: goto B12410;
      12417: goto B12417;
      12424: goto B12424;
      12431: goto B12431;
      12438: goto B12438;
      12445: goto B12445;
      12452: goto B12452;
      12459: goto B12459;
      12466: goto B12466;
      12473: goto B12473;
      12480: goto B12480;
      12487: goto B12487;
      12494: goto B12494;
      12501: goto B12501;
      12509: goto B12509;
      12516: goto B12516;
      12524: goto B12524;
      12532: goto B12532;
      12540: goto B12540;
      12548: goto B12548;
      12556: goto B12556;
      12564: goto B12564;
    else D.Trap('invalid continuation') end;
  B12214:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    PC := 12222;
    D.Enter(113,D.Frame^);
    Exit;
  B12222:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.ExternalAddress(D.Target(5),7);
    v2 := D.Pool()+540;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(13);
    PC := 12235;
    D.Enter(110,D.Frame^);
    Exit;
  B12235:
    v1 := D.ExternalAddress(D.Target(5),8);
    v2 := D.Pool()+542;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(13);
    PC := 12246;
    D.Enter(110,D.Frame^);
    Exit;
  B12246:
    v1 := D.ExternalAddress(D.Target(5),9);
    v2 := D.Pool()+545;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(10);
    PC := 12257;
    D.Enter(110,D.Frame^);
    Exit;
  B12257:
    v1 := D.ExternalAddress(D.Target(5),11);
    v2 := D.Pool()+547;
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(26);
    PC := 12269;
    D.Enter(110,D.Frame^);
    Exit;
  B12269:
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
    PC := 12290;
    D.Enter(110,D.Frame^);
    Exit;
  B12290:
    v1 := D.ExternalAddress(D.Target(5),10);
    v2 := D.Pool()+551;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(9);
    PC := 12301;
    D.Enter(110,D.Frame^);
    Exit;
  B12301:
    v1 := D.Pool()+553;
    v2 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 12311;
    D.Enter(112,D.Frame^);
    Exit;
  B12311:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+555;
    v3 := D.ExternalWord(D.Target(5),10);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 12322;
    D.Enter(112,D.Frame^);
    Exit;
  B12322:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalAddress(D.Target(5),13);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 12330;
    D.Invoke(D.Target(5),2);
    Exit;
  B12330:
    v1 := D.ExternalWord(D.Target(5),13);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(5),7);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 12341;
    D.Invoke(D.Target(5),27);
    Exit;
  B12341:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Global(12);
    v5 := D.ExternalWord(D.Target(5),13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12351;
    D.Invoke(D.Target(8),17);
    Exit;
  B12351:
    v1 := D.ExternalWord(D.Target(5),13);
    v2 := D.Pool()+557;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 12360;
    D.Enter(109,D.Frame^);
    Exit;
  B12360:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 12367;
    D.Invoke(D.Target(5),22);
    Exit;
  B12367:
    v1 := D.Argument();
    D.Words[D.ExternalAddress(D.Target(5),14)] := v1;
    v2 := D.Global(12);
    v3 := D.ExternalWord(D.Target(5),14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12378;
    D.Invoke(D.Target(8),9);
    Exit;
  B12378:
    v1 := D.ExternalWord(D.Target(5),14);
    v2 := D.Pool()+559;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 12387;
    D.Enter(109,D.Frame^);
    Exit;
  B12387:
    v1 := D.Pool()+561;
    v2 := D.ExternalWord(D.Target(5),15);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 12397;
    D.Enter(112,D.Frame^);
    Exit;
  B12397:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Pool()+562;
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(13);
    PC := 12410;
    D.Enter(111,D.Frame^);
    Exit;
  B12410:
    v1 := D.Pool()+563;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 12417;
    D.Enter(111,D.Frame^);
    Exit;
  B12417:
    v1 := D.Pool()+564;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2);
    PC := 12424;
    D.Enter(111,D.Frame^);
    Exit;
  B12424:
    v1 := D.Pool()+565;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(9);
    PC := 12431;
    D.Enter(111,D.Frame^);
    Exit;
  B12431:
    v1 := D.Pool()+567;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(11);
    PC := 12438;
    D.Enter(111,D.Frame^);
    Exit;
  B12438:
    v1 := D.Pool()+569;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(10);
    PC := 12445;
    D.Enter(111,D.Frame^);
    Exit;
  B12445:
    v1 := D.Pool()+571;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(7);
    PC := 12452;
    D.Enter(111,D.Frame^);
    Exit;
  B12452:
    v1 := D.Pool()+573;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(4);
    PC := 12459;
    D.Enter(111,D.Frame^);
    Exit;
  B12459:
    v1 := D.Pool()+575;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(5);
    PC := 12466;
    D.Enter(111,D.Frame^);
    Exit;
  B12466:
    v1 := D.Pool()+576;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(8);
    PC := 12473;
    D.Enter(111,D.Frame^);
    Exit;
  B12473:
    v1 := D.Pool()+577;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 12480;
    D.Enter(111,D.Frame^);
    Exit;
  B12480:
    v1 := D.Pool()+578;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(6);
    PC := 12487;
    D.Enter(111,D.Frame^);
    Exit;
  B12487:
    v1 := D.Pool()+579;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(12);
    PC := 12494;
    D.Enter(111,D.Frame^);
    Exit;
  B12494:
    v1 := D.Pool()+581;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(14);
    PC := 12501;
    D.Enter(111,D.Frame^);
    Exit;
  B12501:
    v1 := D.Pool()+582;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 12509;
    D.Enter(111,D.Frame^);
    Exit;
  B12509:
    v1 := D.Pool()+583;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(15);
    PC := 12516;
    D.Enter(111,D.Frame^);
    Exit;
  B12516:
    v1 := D.Pool()+584;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 12524;
    D.Enter(111,D.Frame^);
    Exit;
  B12524:
    v1 := D.Pool()+585;
    v2 := -(4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 12532;
    D.Enter(111,D.Frame^);
    Exit;
  B12532:
    v1 := D.Pool()+586;
    v2 := -(2);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 12540;
    D.Enter(111,D.Frame^);
    Exit;
  B12540:
    v1 := D.Pool()+588;
    v2 := -(5);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 12548;
    D.Enter(111,D.Frame^);
    Exit;
  B12548:
    v1 := D.Pool()+590;
    v2 := -(3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 12556;
    D.Enter(111,D.Frame^);
    Exit;
  B12556:
    v1 := D.Pool()+592;
    v2 := -(6);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 12564;
    D.Enter(111,D.Frame^);
    Exit;
  B12564:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B12565, B12591, B12594, B12596, B12598, B12601, B12617, B12622, B12625, B12628;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12565: goto B12565;
      12591: goto B12591;
      12594: goto B12594;
      12596: goto B12596;
      12598: goto B12598;
      12601: goto B12601;
      12617: goto B12617;
      12622: goto B12622;
      12625: goto B12625;
      12628: goto B12628;
    else D.Trap('invalid continuation') end;
  B12565:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v3;
    v4 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v4,0)] := Byte(0);
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(9)] := 1;
    D.Words[D.Global(10)] := 1;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 12591;
    D.Invoke(D.Target(4),12);
    Exit;
  B12591:
    PC := 12594;
    D.Invoke(D.Target(5),37);
    Exit;
  B12594:
    PC := 12596;
    D.Enter(108,D.Frame^);
    Exit;
  B12596:
    PC := 12598;
    D.Enter(87,D.Frame^);
    Exit;
  B12598:
    PC := 12601;
    D.Invoke(D.Target(7),3);
    Exit;
  B12601:
    v1 := D.Token(4,2);
    D.Words[D.ExternalAddress(D.Target(6),8)] := v1;
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := 40 and (v2);
    v4 := Ord(v3=0);
    D.Words[D.Global(14)] := v4;
    PC := 12617;
    D.Enter(107,D.Frame^);
    Exit;
  B12617:
    D.Words[D.Global(14)] := 1;
    PC := 12622;
    D.Invoke(D.Target(7),4);
    Exit;
  B12622:
    PC := 12625;
    D.Invoke(D.Target(5),38);
    Exit;
  B12625:
    PC := 12628;
    D.Invoke(D.Target(4),13);
    Exit;
  B12628:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B12629, B12651, B12659, B12664, B12666, B12674, B12679, B12681, B12683, B12691, B12702, B12703, B12706, B12711, B12722, B12723, B12732, B12735, B12743, B12746, B12753, B12756, B12759, B12762, B12770, B12776, B12778, B12788, B12791, B12796, B12800, B12802, B12811, B12817, B12820, B12823, B12829, B12836, B12840, B12848, B12851, B12857, B12866, B12872, B12874, B12876, B12883, B12889, B12891, B12893, B12902, B12905, B12907, B12910, B12912, B12915, B12918;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12629: goto B12629;
      12651: goto B12651;
      12659: goto B12659;
      12664: goto B12664;
      12666: goto B12666;
      12674: goto B12674;
      12679: goto B12679;
      12681: goto B12681;
      12683: goto B12683;
      12691: goto B12691;
      12702: goto B12702;
      12703: goto B12703;
      12706: goto B12706;
      12711: goto B12711;
      12722: goto B12722;
      12723: goto B12723;
      12732: goto B12732;
      12735: goto B12735;
      12743: goto B12743;
      12746: goto B12746;
      12753: goto B12753;
      12756: goto B12756;
      12759: goto B12759;
      12762: goto B12762;
      12770: goto B12770;
      12776: goto B12776;
      12778: goto B12778;
      12788: goto B12788;
      12791: goto B12791;
      12796: goto B12796;
      12800: goto B12800;
      12802: goto B12802;
      12811: goto B12811;
      12817: goto B12817;
      12820: goto B12820;
      12823: goto B12823;
      12829: goto B12829;
      12836: goto B12836;
      12840: goto B12840;
      12848: goto B12848;
      12851: goto B12851;
      12857: goto B12857;
      12866: goto B12866;
      12872: goto B12872;
      12874: goto B12874;
      12876: goto B12876;
      12883: goto B12883;
      12889: goto B12889;
      12891: goto B12891;
      12893: goto B12893;
      12902: goto B12902;
      12905: goto B12905;
      12907: goto B12907;
      12910: goto B12910;
      12912: goto B12912;
      12915: goto B12915;
      12918: goto B12918;
    else D.Trap('invalid continuation') end;
  B12629:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v5,0)] := Byte(0);
    D.Words[D.Global(7)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 12651;
    D.Invoke(D.Target(4),12);
    Exit;
  B12651:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 38);
    if v2=0 then begin D.Step(12666); goto B12666 end else begin D.Step(12659); goto B12659 end;
  B12659:
    D.Words[D.Global(6)] := 0;
    PC := 12664;
    D.Invoke(D.Target(4),3);
    Exit;
  B12664:
    begin D.Step(12683); goto B12683 end;
  B12666:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(12681); goto B12681 end else begin D.Step(12674); goto B12674 end;
  B12674:
    D.Words[D.Global(6)] := 1;
    PC := 12679;
    D.Invoke(D.Target(4),3);
    Exit;
  B12679:
    begin D.Step(12683); goto B12683 end;
  B12681:
    D.Words[D.Global(6)] := 2;
    begin D.Step(12683); goto B12683 end;
  B12683:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 56);
    if v2=0 then begin D.Step(12703); goto B12703 end else begin D.Step(12691); goto B12691 end;
  B12691:
    v1 := D.Pool()+594;
    v2 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12702;
    D.Invoke(D.Target(4),9);
    Exit;
  B12702:
    D.ReturnFrame();
    Exit;
  B12703:
    PC := 12706;
    D.Invoke(D.Target(4),3);
    Exit;
  B12706:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(12723); goto B12723 end else begin D.Step(12711); goto B12711 end;
  B12711:
    v1 := D.Pool()+595;
    v2 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12722;
    D.Invoke(D.Target(4),9);
    Exit;
  B12722:
    D.ReturnFrame();
    Exit;
  B12723:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12732;
    D.Invoke(D.Target(4),2);
    Exit;
  B12732:
    PC := 12735;
    D.Invoke(D.Target(4),3);
    Exit;
  B12735:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 22);
    if v2=0 then begin D.Step(12759); goto B12759 end else begin D.Step(12743); goto B12743 end;
  B12743:
    PC := 12746;
    D.Invoke(D.Target(4),3);
    Exit;
  B12746:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(12756); goto B12756 end else begin D.Step(12753); goto B12753 end;
  B12753:
    PC := 12756;
    D.Invoke(D.Target(4),3);
    Exit;
  B12756:
    D.ResultWord(23);
    PC := 12759;
    D.Enter(4,D.Frame^);
    Exit;
  B12759:
    D.ResultWord(18);
    PC := 12762;
    D.Enter(4,D.Frame^);
    Exit;
  B12762:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 52);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(12776); goto B12776 end end else begin D.Step(12770); goto B12770 end;
  B12770:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 49);
    D.ResultWord(v2);
    begin D.Step(12776); goto B12776 end;
  B12776:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12912); goto B12912 end else begin D.Step(12778); goto B12778 end;
  B12778:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 49);
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=0 then begin D.Step(12820); goto B12820 end else begin D.Step(12788); goto B12788 end;
  B12788:
    PC := 12791;
    D.Invoke(D.Target(4),3);
    Exit;
  B12791:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=0 then begin D.Step(12802); goto B12802 end else begin D.Step(12796); goto B12796 end;
  B12796:
    D.ResultWord(0);
    PC := 12800;
    D.Invoke(D.Target(4),6);
    Exit;
  B12800:
    begin D.Step(12820); goto B12820 end;
  B12802:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12811;
    D.Invoke(D.Target(4),2);
    Exit;
  B12811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12817;
    D.IndirectCall();
    Exit;
  B12817:
    PC := 12820;
    D.Invoke(D.Target(4),3);
    Exit;
  B12820:
    D.ResultWord(52);
    PC := 12823;
    D.Enter(4,D.Frame^);
    Exit;
  B12823:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12891); goto B12891 end else begin D.Step(12829); goto B12829 end;
  B12829:
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 12836;
    D.Invoke(D.Target(4),3);
    Exit;
  B12836:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12893); goto B12893 end else begin D.Step(12840); goto B12840 end;
  B12840:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(12876); goto B12876 end else begin D.Step(12848); goto B12848 end;
  B12848:
    PC := 12851;
    D.Invoke(D.Target(4),3);
    Exit;
  B12851:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12872); goto B12872 end else begin D.Step(12857); goto B12857 end;
  B12857:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12866;
    D.Invoke(D.Target(4),2);
    Exit;
  B12866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12872;
    D.IndirectCall();
    Exit;
  B12872:
    D.ResultWord(0);
    PC := 12874;
    D.Enter(4,D.Frame^);
    Exit;
  B12874:
    begin D.Step(12893); goto B12893 end;
  B12876:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12883;
    D.Invoke(D.Target(4),2);
    Exit;
  B12883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 12889;
    D.IndirectCall();
    Exit;
  B12889:
    begin D.Step(12893); goto B12893 end;
  B12891:
    D.ResultWord(0);
    PC := 12893;
    D.Enter(4,D.Frame^);
    Exit;
  B12893:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1 <> 28);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12907); goto B12907 end else begin D.Step(12902); goto B12902 end;
  B12902:
    PC := 12905;
    D.Invoke(D.Target(4),3);
    Exit;
  B12905:
    begin D.Step(12823); goto B12823 end;
  B12907:
    D.ResultWord(18);
    PC := 12910;
    D.Enter(4,D.Frame^);
    Exit;
  B12910:
    begin D.Step(12762); goto B12762 end;
  B12912:
    PC := 12915;
    D.Invoke(D.Target(4),13);
    Exit;
  B12915:
    PC := 12918;
    D.Invoke(D.Target(3),11);
    Exit;
  B12918:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B12919, B12928;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12919: goto B12919;
      12928: goto B12928;
    else D.Trap('invalid continuation') end;
  B12919:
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
    PC := 12928;
    D.Invoke(D.Target(4),9);
    Exit;
  B12928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine114;
  label B12929, B12938, B12939, B12950, B12969, B12977, B12986, B12998, B13002, B13011, B13027, B13029, B13040;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12929: goto B12929;
      12938: goto B12938;
      12939: goto B12939;
      12950: goto B12950;
      12969: goto B12969;
      12977: goto B12977;
      12986: goto B12986;
      12998: goto B12998;
      13002: goto B13002;
      13011: goto B13011;
      13027: goto B13027;
      13029: goto B13029;
      13040: goto B13040;
    else D.Trap('invalid continuation') end;
  B12929:
    D.Reserve(1);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    if v2=0 then begin D.Step(12939); goto B12939 end else begin D.Step(12938); goto B12938 end;
  B12938:
    D.ReturnFrame();
    Exit;
  B12939:
    v1 := D.Pool()+596;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12950;
    D.Invoke(D.Target(3),1);
    Exit;
  B12950:
    v1 := D.Pool()+604;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),9);
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(4),10);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 12969;
    D.Invoke(D.Target(3),1);
    Exit;
  B12969:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13002); goto B13002 end else begin D.Step(12977); goto B12977 end;
  B12977:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 12986;
    D.Invoke(D.Target(4),2);
    Exit;
  B12986:
    v1 := D.Pool()+609;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 12998;
    D.Invoke(D.Target(3),1);
    Exit;
  B12998:
    D.Release(1);
    begin D.Step(13029); goto B13029 end;
  B13002:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 13011;
    D.Invoke(D.Target(4),11);
    Exit;
  B13011:
    v1 := D.Pool()+611;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(4),2);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 13027;
    D.Invoke(D.Target(3),1);
    Exit;
  B13027:
    D.Release(2);
    begin D.Step(13029); goto B13029 end;
  B13029:
    v1 := D.Pool()+614;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 13040;
    D.Invoke(D.Target(3),1);
    Exit;
  B13040:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B13041, B13078;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      13041: goto B13041;
      13078: goto B13078;
    else D.Trap('invalid continuation') end;
  B13041:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+623;
    D.ForwardWords(v1,v2,7);
    D.Words[D.Global(2)] := 663808;
    D.Words[D.Global(4)] := 663808;
    v3 := -(1);
    D.Words[D.Global(6)] := v3;
    D.Words[D.Global(7)] := 0;
    v4 := D.Token(0,114);
    D.ResultWord(v4);
    PC := 13078;
    D.Invoke(D.Target(3),7);
    Exit;
  B13078:
    D.Words[D.Global(14)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    460..475: Routine4;
    476..521: Routine5;
    523..540: Routine6;
    541..554: Routine7;
    559..656: Routine8;
    657..679: Routine9;
    680..742: Routine10;
    743..808: Routine12;
    809..958: Routine11;
    960..978: Routine13;
    979..1094: Routine14;
    1095..1107: Routine16;
    1111..1123: Routine17;
    1139..1214: Routine18;
    1215..1268: Routine20;
    1270..1329: Routine21;
    1342..1511: Routine22;
    1518..1788: Routine23;
    1805..2047: Routine19;
    2048..2060: Routine24;
    2061..2120: Routine26;
    2121..2212: Routine27;
    2213..2243: Routine28;
    2249..2290: Routine29;
    2291..2633: Routine25;
    2634..2704: Routine30;
    2705..2744: Routine31;
    2757..2783: Routine33;
    2784..2972: Routine34;
    2973..3030: Routine35;
    3031..3255: Routine36;
    3276..3302: Routine37;
    3303..3485: Routine32;
    3486..3530: Routine38;
    3531..3633: Routine39;
    3634..3714: Routine40;
    3735..3786: Routine42;
    3787..3857: Routine43;
    3858..3928: Routine44;
    3929..4312: Routine41;
    4313..4482: Routine45;
    4487..4579: Routine46;
    4596..4608: Routine47;
    4621..4655: Routine48;
    4668..4822: Routine49;
    4823..4849: Routine50;
    4850..4935: Routine51;
    4936..5101: Routine52;
    5118..5152: Routine53;
    5172..5217: Routine54;
    5218..5436: Routine55;
    5437..5487: Routine56;
    5489..5702: Routine57;
    5704..5989: Routine58;
    5990..6039: Routine15;
    6041..6055: Routine59;
    6056..6092: Routine61;
    6093..6176: Routine62;
    6189..6227: Routine63;
    6228..6296: Routine64;
    6297..6353: Routine65;
    6354..6512: Routine66;
    6516..6731: Routine67;
    6737..6869: Routine69;
    6870..7004: Routine68;
    7005..7228: Routine60;
    7229..7298: Routine70;
    7299..7379: Routine71;
    7380..7427: Routine72;
    7430..7471: Routine73;
    7472..7549: Routine75;
    7550..7697: Routine76;
    7698..7751: Routine77;
    7752..7836: Routine78;
    7837..7896: Routine81;
    7897..8017: Routine83;
    8018..8142: Routine82;
    8143..8256: Routine80;
    8257..8315: Routine79;
    8316..8530: Routine84;
    8531..8676: Routine74;
    8677..8862: Routine85;
    8863..8966: Routine86;
    8967..9001: Routine88;
    9002..9111: Routine87;
    9112..9174: Routine89;
    9184..9236: Routine91;
    9237..9280: Routine90;
    9281..9458: Routine92;
    9459..9582: Routine94;
    9583..9667: Routine96;
    9668..9688: Routine95;
    9689..9925: Routine97;
    9926..10118: Routine98;
    10119..10542: Routine99;
    10543..10802: Routine100;
    10804..10906: Routine101;
    10907..11063: Routine102;
    11064..11134: Routine103;
    11135..11310: Routine104;
    11311..11354: Routine105;
    11355..11599: Routine93;
    11600..11645: Routine106;
    11647..11955: Routine107;
    11956..12009: Routine109;
    12010..12033: Routine110;
    12034..12073: Routine111;
    12074..12121: Routine112;
    12123..12213: Routine113;
    12214..12564: Routine108;
    12565..12628: Routine1;
    12629..12918: Routine2;
    12919..12928: Routine3;
    12929..13040: Routine114;
    13041..13078: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
