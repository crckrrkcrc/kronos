unit ExAot469_bcPM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bcad/bcPM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init469(var Image: TCodeModule);
procedure Run469(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init469(var Image: TCodeModule);
  const DataBytes: array[0..2655] of Byte = (
    98,99,80,77,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,37,115,0,0,37,99,0,0,37,99,0,0,
    0,0,0,0,37,99,0,0,0,0,0,0,37,115,0,0,37,115,0,0,37,115,0,0,37,115,0,0,37,115,0,0,
    37,115,0,0,52,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,54,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,
    216,34,0,0,216,34,0,0,216,34,0,0,216,34,0,0,60,34,0,0,91,34,0,0,124,34,0,0,138,34,0,0,
    152,34,0,0,158,34,0,0,165,34,0,0,184,34,0,0,46,46,0,0,103,101,116,95,97,116,116,114,32,37,37,115,
    0,0,0,0,0,0,0,0,100,105,114,95,119,97,108,107,32,37,37,115,0,0,0,0,103,101,116,95,101,110,116,114,
    121,32,37,37,115,0,0,0,101,110,100,95,119,97,108,107,32,37,37,115,0,0,0,0,100,105,114,95,119,97,108,107,
    32,37,37,115,0,0,0,0,46,0,0,0,103,101,116,95,101,110,116,114,121,32,37,37,115,0,0,0,101,110,100,95,
    119,97,108,107,32,37,37,115,0,0,0,0,32,32,0,0,0,0,0,0,0,0,0,0,114,120,0,0,34,37,115,34,
    32,37,37,115,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,37,115,0,0,37,115,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,114,120,0,0,102,110,97,109,101,32,37,37,115,0,0,0,47,0,0,0,47,37,115,0,
    37,115,0,0,102,110,97,109,101,32,37,37,115,0,0,0,47,0,0,0,47,37,115,0,37,115,0,0,111,112,101,110,
    40,34,37,115,34,44,34,37,115,34,41,32,37,37,115,0,111,112,101,110,40,34,37,115,34,44,34,37,115,34,41,32,
    37,37,115,0,200,46,0,0,206,46,0,0,221,46,0,0,213,46,0,0,37,99,37,99,0,0,0,0,37,99,37,115,
    0,0,0,0,32,32,0,0,37,115,37,99,0,0,0,0,236,48,0,0,7,49,0,0,7,49,0,0,7,49,0,0,
    7,49,0,0,240,48,0,0,7,49,0,0,7,49,0,0,7,49,0,0,7,49,0,0,7,49,0,0,7,49,0,0,
    7,49,0,0,7,49,0,0,7,49,0,0,7,49,0,0,7,49,0,0,7,49,0,0,7,49,0,0,1,49,0,0,
    34,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,31,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,156,54,0,0,150,54,0,0,130,54,0,0,124,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,
    163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,163,54,0,0,136,54,0,0,143,54,0,0,188,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,185,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,227,63,0,0,221,63,0,0,201,63,0,0,195,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,
    234,63,0,0,234,63,0,0,234,63,0,0,234,63,0,0,207,63,0,0,214,63,0,0,98,99,80,77,46,102,110,116,
    0,0,0,0,247,69,0,0,70,9,0,0,82,9,0,0,220,9,0,0,185,9,0,0,169,6,0,0,156,2,0,0,
    88,47,0,0,103,47,0,0,177,5,0,0,198,5,0,0,173,3,0,0,206,3,0,0,230,7,0,0,59,8,0,0,
    162,14,0,0,41,15,0,0,156,19,0,0,201,19,0,0,232,19,0,0,61,21,0,0,14,27,0,0,45,26,0,0,
    238,27,0,0,12,28,0,0,60,28,0,0,251,34,0,0,122,36,0,0,168,27,0,0,144,36,0,0,166,36,0,0,
    11,37,0,0,28,40,0,0,43,41,0,0,178,41,0,0,209,41,0,0,232,41,0,0,56,42,0,0,238,43,0,0,
    4,44,0,0,82,44,0,0,95,45,0,0,0,46,0,0,28,46,0,0,72,46,0,0,203,49,0,0,126,49,0,0,
    102,52,0,0,178,52,0,0,12,53,0,0,84,53,0,0,215,53,0,0,234,54,0,0,19,55,0,0,143,55,0,0,
    84,55,0,0,238,55,0,0,6,56,0,0,128,56,0,0,194,57,0,0,87,58,0,0,249,56,0,0,17,57,0,0,
    41,57,0,0,67,57,0,0,144,57,0,0,59,59,0,0,236,58,0,0,77,62,0,0,148,62,0,0,178,62,0,0,
    208,62,0,0,126,63,0,0,127,64,0,0,162,64,0,0,30,65,0,0,227,64,0,0,95,66,0,0,120,65,0,0,
    236,65,0,0,119,66,0,0,143,66,0,0,167,66,0,0,193,66,0,0,8,67,0,0,58,67,0,0,200,67,0,0,
    86,68,0,0,25,49,0,0,114,49,0,0,133,46,0,0,99,46,0,0,92,2,0,0,98,2,0,0,104,2,0,0,
    111,2,0,0,117,2,0,0,137,2,0,0,247,2,0,0,14,3,0,0,57,3,0,0,75,3,0,0,93,3,0,0,
    129,3,0,0,220,3,0,0,230,3,0,0,60,4,0,0,254,3,0,0,19,4,0,0,88,6,0,0,225,6,0,0,
    12,7,0,0,134,7,0,0,94,8,0,0,98,9,0,0,15,10,0,0,121,10,0,0,151,10,0,0,143,11,0,0,
    254,12,0,0,186,15,0,0,83,17,0,0,237,15,0,0,107,16,0,0,108,21,0,0,221,21,0,0,95,22,0,0,
    121,23,0,0,145,23,0,0,75,24,0,0,97,28,0,0,111,28,0,0,134,29,0,0,45,32,0,0,192,29,0,0,
    131,30,0,0,240,33,0,0,226,32,0,0,37,37,0,0,182,37,0,0,86,37,0,0,225,46,0,0,36,47,0,0,
    74,47,0,0,65,48,0,0,118,47,0,0,217,47,0,0,118,53,0,0,149,53,0,0,232,62,0,0,32,63,0,0);

  begin with Image do begin
    Name := 'bcPM'; Path := Name+'.pas';
    Pool := 513; Procs := 151; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 57; SetLength(Imports,19);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 133;
    Imports[2].Target := 38;
    Imports[3].Target := 131;
    Imports[4].Target := 34;
    Imports[5].Target := 6;
    Imports[6].Target := 129;
    Imports[7].Target := 64;
    Imports[8].Target := 130;
    Imports[9].Target := 37;
    Imports[10].Target := 56;
    Imports[11].Target := 43;
    Imports[12].Target := 55;
    Imports[13].Target := 72;
    Imports[14].Target := 32;
    Imports[15].Target := 36;
    Imports[16].Target := 67;
    Imports[17].Target := 68;
    Imports[18].Target := 134;
  end end;

procedure Run469(var PC: Integer; const D: TDirectContext);
  procedure Routine92;
  label B604;
  begin
    case PC of
      604: goto B604;
    else D.Trap('invalid continuation') end;
  B604:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B610;
  begin
    case PC of
      610: goto B610;
    else D.Trap('invalid continuation') end;
  B610:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B616;
  var v1: LongInt;
  begin
    case PC of
      616: goto B616;
    else D.Trap('invalid continuation') end;
  B616:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(10),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B623;
  begin
    case PC of
      623: goto B623;
    else D.Trap('invalid continuation') end;
  B623:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 144;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B629, B638, B646, B648;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      629: goto B629;
      638: goto B638;
      646: goto B646;
      648: goto B648;
    else D.Trap('invalid continuation') end;
  B629:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 638;
    D.Invoke(D.Target(10),4);
    Exit;
  B638:
    v1 := D.ExternalWord(D.Target(10),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(648); goto B648 end else begin D.Step(646); goto B646 end;
  B646:
    PC := 648;
    D.Enter(94,D.Frame^);
    Exit;
  B648:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B649, B657, B665, B667;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      649: goto B649;
      657: goto B657;
      665: goto B665;
      667: goto B667;
    else D.Trap('invalid continuation') end;
  B649:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 657;
    D.Invoke(D.Target(10),6);
    Exit;
  B657:
    v1 := D.ExternalWord(D.Target(10),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(667); goto B667 end else begin D.Step(665); goto B665 end;
  B665:
    PC := 667;
    D.Enter(94,D.Frame^);
    Exit;
  B667:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B668, B687, B693, B695, B696, B709, B713, B714, B733, B745, B753, B756, B758;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      668: goto B668;
      687: goto B687;
      693: goto B693;
      695: goto B695;
      696: goto B696;
      709: goto B709;
      713: goto B713;
      714: goto B714;
      733: goto B733;
      745: goto B745;
      753: goto B753;
      756: goto B756;
      758: goto B758;
    else D.Trap('invalid continuation') end;
  B668:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(693); goto B693 end end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Argument();
    if v1=0 then begin D.Step(696); goto B696 end else begin D.Step(695); goto B695 end;
  B695:
    D.ReturnFrame();
    Exit;
  B696:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Check(Int64(v5)+32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 709;
    D.Enter(97,D.Frame^);
    Exit;
  B709:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(714); goto B714 end else begin D.Step(713); goto B713 end;
  B713:
    D.ReturnFrame();
    Exit;
  B714:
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
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 733;
    D.Invoke(D.Target(15),4);
    Exit;
  B733:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v3 >= 256);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(756); goto B756 end end else begin D.Step(745); goto B745 end;
  B745:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 753;
    D.Invoke(D.Target(15),1);
    Exit;
  B753:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    D.ResultWord(v4);
    begin D.Step(756); goto B756 end;
  B756:
    v1 := D.Argument();
    if v1=0 then begin D.Step(696); goto B696 end else begin D.Step(758); goto B758 end;
  B758:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B759;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      759: goto B759;
    else D.Trap('invalid continuation') end;
  B759:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(0))] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v6) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v9) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (0));
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v7,v10,v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B782, B789, B791, B800, B809, B814, B823;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      782: goto B782;
      789: goto B789;
      791: goto B791;
      800: goto B800;
      809: goto B809;
      814: goto B814;
      823: goto B823;
    else D.Trap('invalid continuation') end;
  B782:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(791); goto B791 end else begin D.Step(789); goto B789 end;
  B789:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B791:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(823); goto B823 end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(814); goto B814 end else begin D.Step(809); goto B809 end;
  B809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B814:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(800); goto B800 end else begin D.Step(823); goto B823 end;
  B823:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B825, B840;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      825: goto B825;
      840: goto B840;
    else D.Trap('invalid continuation') end;
  B825:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 9+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 840;
    D.Invoke(D.Target(1),34);
    Exit;
  B840:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B843, B858;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      843: goto B843;
      858: goto B858;
    else D.Trap('invalid continuation') end;
  B843:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 9+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 858;
    D.Invoke(D.Target(1),34);
    Exit;
  B858:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B861, B873, B877, B878;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      861: goto B861;
      873: goto B873;
      877: goto B877;
      878: goto B878;
    else D.Trap('invalid continuation') end;
  B861:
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
    D.ResultWord(3);
    PC := 873;
    D.Enter(96,D.Frame^);
    Exit;
  B873:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(878); goto B878 end else begin D.Step(877); goto B877 end;
  B877:
    D.ReturnFrame();
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B897, B910, B912, B913, B938;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      897: goto B897;
      910: goto B910;
      912: goto B912;
      913: goto B913;
      938: goto B938;
    else D.Trap('invalid continuation') end;
  B897:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(913); goto B913 end else begin D.Step(910); goto B910 end;
  B910:
    PC := 912;
    D.Enter(92,D.Frame^);
    Exit;
  B912:
    D.ReturnFrame();
    Exit;
  B913:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    v12 := D.Check(D.Frame^+7);
    D.ResultWord(v12);
    D.ResultWord(3);
    PC := 938;
    D.Invoke(D.Target(10),5);
    Exit;
  B938:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B941, B949, B953, B954, B959, B967, B970;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      941: goto B941;
      949: goto B949;
      953: goto B953;
      954: goto B954;
      959: goto B959;
      967: goto B967;
      970: goto B970;
    else D.Trap('invalid continuation') end;
  B941:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(23);
    v3 := D.Words[D.Global(16)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 949;
    D.Enter(102,D.Frame^);
    Exit;
  B949:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(954); goto B954 end else begin D.Step(953); goto B953 end;
  B953:
    D.ReturnFrame();
    Exit;
  B954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(967); goto B967 end else begin D.Step(959); goto B959 end;
  B959:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(16)] := v2;
    begin D.Step(970); goto B970 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(16)] := v1;
    begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(13)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B974, B984;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      974: goto B974;
      984: goto B984;
    else D.Trap('invalid continuation') end;
  B974:
    D.Reserve(1);
    v1 := D.Global(23);
    v2 := D.Global(16);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 984;
    D.Enter(103,D.Frame^);
    Exit;
  B984:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(13)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B988, B992;
  var v1, v2: LongInt;
  begin
    case PC of
      988: goto B988;
      992: goto B992;
    else D.Trap('invalid continuation') end;
  B988:
    D.ResultWord(2);
    PC := 992;
    D.Invoke(D.Target(8),5);
    Exit;
  B992:
    v1 := D.Argument();
    D.Words[D.Global(31)] := v1;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Global(13)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B998, B1005, B1016, B1018;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      998: goto B998;
      1005: goto B1005;
      1016: goto B1016;
      1018: goto B1018;
    else D.Trap('invalid continuation') end;
  B998:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(2);
    PC := 1005;
    D.Invoke(D.Target(8),5);
    Exit;
  B1005:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(31)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    v6 := LongInt(Int64(v5) - (v4));
    D.Words[D.Global(13)] := v6;
    v7 := Ord(v6 <= 0);
    if v7=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1016); goto B1016 end;
  B1016:
    D.Words[D.Global(13)] := 0;
    begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B1022;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1022: goto B1022;
    else D.Trap('invalid continuation') end;
  B1022:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(18)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := LongInt(Int64(v5) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+18)];
    D.ForwardWords(v10,v11,v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B1043, B1053, B1063, B1073, B1083;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1043: goto B1043;
      1053: goto B1053;
      1063: goto B1063;
      1073: goto B1073;
      1083: goto B1083;
    else D.Trap('invalid continuation') end;
  B1043:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1053;
    D.Enter(97,D.Frame^);
    Exit;
  B1053:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1063;
    D.Enter(97,D.Frame^);
    Exit;
  B1063:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (14));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1073;
    D.Enter(97,D.Frame^);
    Exit;
  B1073:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+16);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1083;
    D.Enter(97,D.Frame^);
    Exit;
  B1083:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B1084, B1123, B1127, B1186, B1198, B1202, B1203, B1214, B1218, B1219, B1230, B1234, B1235, B1241, B1243, B1244, B1256, B1266, B1272, B1276, B1304, B1308, B1312, B1317, B1330, B1343, B1423, B1433, B1438, B1443, B1448, B1454, B1456;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      1084: goto B1084;
      1123: goto B1123;
      1127: goto B1127;
      1186: goto B1186;
      1198: goto B1198;
      1202: goto B1202;
      1203: goto B1203;
      1214: goto B1214;
      1218: goto B1218;
      1219: goto B1219;
      1230: goto B1230;
      1234: goto B1234;
      1235: goto B1235;
      1241: goto B1241;
      1243: goto B1243;
      1244: goto B1244;
      1256: goto B1256;
      1266: goto B1266;
      1272: goto B1272;
      1276: goto B1276;
      1304: goto B1304;
      1308: goto B1308;
      1312: goto B1312;
      1317: goto B1317;
      1330: goto B1330;
      1343: goto B1343;
      1423: goto B1423;
      1433: goto B1433;
      1438: goto B1438;
      1443: goto B1443;
      1448: goto B1448;
      1454: goto B1454;
      1456: goto B1456;
    else D.Trap('invalid continuation') end;
  B1084:
    D.Reserve(21);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Global(17)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+18)] := v6;
    D.Words[D.Global(18)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := Ord(v7 > 31);
    if v8=0 then begin D.Step(1127); goto B1127 end else begin D.Step(1123); goto B1123 end;
  B1123:
    D.Words[D.Check(D.Frame^+18)] := 31;
    begin D.Step(1127); goto B1127 end;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+10);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+12);
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Check(D.Frame^+13);
    v11 := D.Check(D.Frame^+14);
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Check(D.Frame^+15);
    v14 := D.Check(D.Frame^+16);
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.Words[D.Check(Int64(v13)+0)] := 2147483520;
    v16 := D.Check(D.Frame^+9);
    v17 := D.Check(D.Frame^+10);
    v18 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(4);
    PC := 1186;
    D.Enter(97,D.Frame^);
    Exit;
  B1186:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Check(D.Frame^+11);
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1198;
    D.Enter(97,D.Frame^);
    Exit;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(1203); goto B1203 end end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(1203); goto B1203 end;
  B1203:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Check(D.Frame^+13);
    v3 := D.Check(D.Frame^+14);
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1214;
    D.Enter(97,D.Frame^);
    Exit;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(1219); goto B1219 end end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+16);
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1230;
    D.Enter(97,D.Frame^);
    Exit;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(1235); goto B1235 end end else begin D.Step(1234); goto B1234 end;
  B1234:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1241); goto B1241 end;
  B1241:
    PC := 1243;
    D.Enter(108,D.Frame^);
    Exit;
  B1243:
    D.ReturnFrame();
    Exit;
  B1244:
    v1 := D.Global(18);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 1256;
    D.Invoke(D.Target(13),1);
    Exit;
  B1256:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(13),3);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1276); goto B1276 end else begin D.Step(1266); goto B1266 end;
  B1266:
    v1 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Global(3)] := v1;
    PC := 1272;
    D.Enter(108,D.Frame^);
    Exit;
  B1272:
    D.Words[D.Global(18)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(D.Frame^+22)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := KronosDivide(v7,3,kdDiv);
    D.Words[D.Check(D.Frame^+21)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1304;
    D.Enter(98,D.Frame^);
    Exit;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1308;
    D.Enter(98,D.Frame^);
    Exit;
  B1308:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1312;
    D.Enter(98,D.Frame^);
    Exit;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1317;
    D.Enter(98,D.Frame^);
    Exit;
  B1317:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+23)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1433); goto B1433 end else begin D.Step(1330); goto B1330 end;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+24)] := v5;
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1343); goto B1343 end;
  B1343:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := v7 and (1);
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+20)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := LongInt(Int64(v13) + (v14));
    v17 := D.Words[D.Check(D.Frame^+7)];
    if (v17<0) or (v17>31) then D.Trap('range');
    v18 := D.Check(v16);
    if Cardinal(v17)>31 then D.Trap('set element');
    D.Words[v18] := D.Words[v18] or (1 shl v17);
    v19 := D.Words[D.Check(D.Frame^+11)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+12)];
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := LongInt(Int64(v19) + (v20));
    v23 := D.Words[D.Check(D.Frame^+6)];
    if (v23<0) or (v23>31) then D.Trap('range');
    v24 := D.Check(v22);
    if Cardinal(v23)>31 then D.Trap('set element');
    D.Words[v24] := D.Words[v24] or (1 shl v23);
    v25 := D.Words[D.Check(D.Frame^+13)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(D.Frame^+19)];
    v27 := D.Words[D.Check(D.Frame^+6)];
    v28 := LongInt(Int64(v26) - (v27));
    v29 := D.Words[D.Check(D.Frame^+14)];
    if (v28<0) or (v28>v29) then D.Trap('range');
    v30 := LongInt(Int64(v25) + (v28));
    v31 := D.Words[D.Check(D.Frame^+7)];
    if (v31<0) or (v31>31) then D.Trap('range');
    v32 := D.Check(v30);
    if Cardinal(v31)>31 then D.Trap('set element');
    D.Words[v32] := D.Words[v32] or (1 shl v31);
    v33 := D.Words[D.Check(D.Frame^+15)];
    if v33=$7FFFFF80 then D.Trap('NIL');
    v34 := D.Words[D.Check(D.Frame^+7)];
    v35 := D.Words[D.Check(D.Frame^+16)];
    if (v34<0) or (v34>v35) then D.Trap('range');
    v36 := LongInt(Int64(v33) + (v34));
    v37 := D.Words[D.Check(D.Frame^+19)];
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := LongInt(Int64(v37) - (v38));
    if (v39<0) or (v39>31) then D.Trap('range');
    v40 := D.Check(v36);
    if Cardinal(v39)>31 then D.Trap('set element');
    D.Words[v40] := D.Words[v40] or (1 shl v39);
    v41 := D.Words[D.Check(D.Frame^+5)];
    v42 := LongInt(Int64(v41) + (1));
    D.Words[D.Check(D.Frame^+5)] := v42;
    v43 := D.Words[D.Check(D.Frame^+24)];
    v44 := Ord(v42 > v43);
    if v44=0 then begin D.Step(1343); goto B1343 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1433); goto B1433 end;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1438;
    D.Enter(107,D.Frame^);
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1443;
    D.Enter(107,D.Frame^);
    Exit;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1448;
    D.Enter(107,D.Frame^);
    Exit;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1454;
    D.Enter(107,D.Frame^);
    Exit;
  B1454:
    PC := 1456;
    D.Enter(108,D.Frame^);
    Exit;
  B1456:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1457;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1457: goto B1457;
    else D.Trap('invalid continuation') end;
  B1457:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(11)] := v6;
    v7 := D.Words[D.Global(10)];
    v8 := v6 or (v7);
    v9 := D.Words[D.Global(9)];
    v10 := v8 or (v9);
    D.Words[D.Global(22)] := v10;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1478, B1493, B1495, B1496, B1611, B1619, B1623;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55: LongInt;
  begin
    case PC of
      1478: goto B1478;
      1493: goto B1493;
      1495: goto B1495;
      1496: goto B1496;
      1611: goto B1611;
      1619: goto B1619;
      1623: goto B1623;
    else D.Trap('invalid continuation') end;
  B1478:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(11),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1493); goto B1493 end;
  B1493:
    PC := 1495;
    D.Enter(92,D.Frame^);
    Exit;
  B1495:
    D.ReturnFrame();
    Exit;
  B1496:
    v1 := D.ExternalWord(D.Target(11),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Global(8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v12 := D.ExternalWord(D.Target(11),4);
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := LongInt(Int64(v12) + (12));
    v14 := D.Words[D.Global(9)];
    v15 := D.Check(v13);
    if (v14<0) or (v14>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := D.Check(Int64(v16)+Int64(v14)*3);
    D.Words[D.Check(D.Frame^+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+2)] := v22;
    v23 := D.ExternalWord(D.Target(11),4);
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := LongInt(Int64(v23) + (12));
    v25 := D.Words[D.Global(10)];
    v26 := D.Check(v24);
    if (v25<0) or (v25>D.Words[D.Check(v26+1)]) then D.Trap('dynamic array range');
    v27 := D.Words[v26];
    v28 := D.Check(Int64(v27)+Int64(v25)*3);
    D.Words[D.Check(D.Frame^+5)] := v28;
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := LongInt(Int64(v29) + (v29));
    D.Words[D.Check(Int64(v28)+0)] := v30;
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := LongInt(Int64(v32) + (v32));
    D.Words[D.Check(Int64(v31)+1)] := v33;
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := LongInt(Int64(v35) + (v35));
    D.Words[D.Check(Int64(v34)+2)] := v36;
    v37 := D.ExternalWord(D.Target(11),4);
    if v37=$7FFFFF80 then D.Trap('NIL');
    v38 := LongInt(Int64(v37) + (12));
    v39 := D.Words[D.Global(11)];
    v40 := D.Check(v38);
    if (v39<0) or (v39>D.Words[D.Check(v40+1)]) then D.Trap('dynamic array range');
    v41 := D.Words[v40];
    v42 := D.Check(Int64(v41)+Int64(v39)*3);
    D.Words[D.Check(D.Frame^+5)] := v42;
    v43 := D.Words[D.Check(D.Frame^+4)];
    v44 := LongInt(Int64(v43) * (3));
    D.Words[D.Check(Int64(v42)+0)] := v44;
    v45 := D.Words[D.Check(D.Frame^+5)];
    v46 := D.Words[D.Check(D.Frame^+4)];
    v47 := LongInt(Int64(v46) * (3));
    D.Words[D.Check(Int64(v45)+1)] := v47;
    v48 := D.Words[D.Check(D.Frame^+5)];
    v49 := D.Words[D.Check(D.Frame^+4)];
    v50 := LongInt(Int64(v49) * (3));
    D.Words[D.Check(Int64(v48)+2)] := v50;
    v51 := D.ExternalWord(D.Target(11),4);
    if v51=$7FFFFF80 then D.Trap('NIL');
    v52 := LongInt(Int64(v51) + (12));
    v53 := D.ExternalWord(D.Target(11),4);
    if v53=$7FFFFF80 then D.Trap('NIL');
    v54 := D.Words[D.Check(Int64(v53)+13)];
    v55 := LongInt(Int64(v54) + (1));
    D.ResultWord(v52);
    D.ResultWord(0);
    D.ResultWord(v55);
    PC := 1611;
    D.Invoke(D.Target(11),4);
    Exit;
  B1611:
    v1 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1619); goto B1619 end;
  B1619:
    v1 := D.ExternalWord(D.Target(11),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(1623); goto B1623 end;
  B1623:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B1624, B1648, B1654, B1664, B1673, B1680, B1685, B1695, B1704;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1624: goto B1624;
      1648: goto B1648;
      1654: goto B1654;
      1664: goto B1664;
      1673: goto B1673;
      1680: goto B1680;
      1685: goto B1685;
      1695: goto B1695;
      1704: goto B1704;
    else D.Trap('invalid continuation') end;
  B1624:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := Ord(v12 < v14);
    if v15=0 then begin D.Step(1654); goto B1654 end else begin D.Step(1648); goto B1648 end;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1673); goto B1673 end;
  B1654:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    if v8=0 then begin D.Step(1673); goto B1673 end else begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(1685); goto B1685 end else begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    if v8=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1695); goto B1695 end;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1704); goto B1704 end;
  B1704:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1705, B1734, B1745, B1751, B1760;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1705: goto B1705;
      1734: goto B1734;
      1745: goto B1745;
      1751: goto B1751;
      1760: goto B1760;
    else D.Trap('invalid continuation') end;
  B1705:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+23)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+24)];
    v14 := LongInt(Int64(v11) - (v13));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := Ord(v16 <= v17);
    if v18=0 then begin D.ResultWord(0); begin D.Step(1760); goto B1760 end end else begin D.Step(1734); goto B1734 end;
  B1734:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    if v8=0 then begin D.ResultWord(0); begin D.Step(1760); goto B1760 end end else begin D.Step(1745); goto B1745 end;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1760); goto B1760 end end else begin D.Step(1751); goto B1751 end;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v1 <= v7);
    D.ResultWord(v8);
    begin D.Step(1760); goto B1760 end;
  B1760:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine110;
  label B1761, B1773, B1788, B1790, B1792, B1801;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1761: goto B1761;
      1773: goto B1773;
      1788: goto B1788;
      1790: goto B1790;
      1792: goto B1792;
      1801: goto B1801;
    else D.Trap('invalid continuation') end;
  B1761:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1801); goto B1801 end else begin D.Step(1773); goto B1773 end;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v9))];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 1788;
    D.Enter(5,D.Frame^);
    Exit;
  B1788:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1801); goto B1801 end;
  B1801:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B1804, B1814, B1817, B1820, B1824, B1827, B1831, B1846, B1853, B1854, B1861, B1865, B1875, B1888, B1895, B1897, B1908, B1913, B1916, B1920, B1925;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1804: goto B1804;
      1814: goto B1814;
      1817: goto B1817;
      1820: goto B1820;
      1824: goto B1824;
      1827: goto B1827;
      1831: goto B1831;
      1846: goto B1846;
      1853: goto B1853;
      1854: goto B1854;
      1861: goto B1861;
      1865: goto B1865;
      1875: goto B1875;
      1888: goto B1888;
      1895: goto B1895;
      1897: goto B1897;
      1908: goto B1908;
      1913: goto B1913;
      1916: goto B1916;
      1920: goto B1920;
      1925: goto B1925;
    else D.Trap('invalid continuation') end;
  B1804:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1814); goto B1814 end;
  B1814:
    PC := 1817;
    D.Invoke(D.Target(14),5);
    Exit;
  B1817:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1820); goto B1820 end;
  B1820:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1824;
    D.Invoke(D.Target(6),3);
    Exit;
  B1824:
    PC := 1827;
    D.Invoke(D.Target(6),2);
    Exit;
  B1827:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1897); goto B1897 end else begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),4);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+9);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1846;
    D.Invoke(D.Target(6),1);
    Exit;
  B1846:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1854); goto B1854 end else begin D.Step(1853); goto B1853 end;
  B1853:
    D.ReturnFrame();
    Exit;
  B1854:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Abs(v3);
    v5 := LongInt(Int64(v2) + (v4));
    if v5=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1861); goto B1861 end;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1865); goto B1865 end;
  B1865:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(14)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(15)] := v6;
    begin D.Step(1913); goto B1913 end;
  B1875:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(14)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(15)] := v6;
    v7 := D.Words[D.Global(14)];
    v8 := D.Words[D.Global(15)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1888;
    D.Invoke(D.Target(16),4);
    Exit;
  B1888:
    D.Words[D.Global(30)] := 1;
    D.ResultWord(1);
    PC := 1895;
    D.Invoke(D.Target(16),5);
    Exit;
  B1895:
    begin D.Step(1913); goto B1913 end;
  B1897:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1 <> -2147483135);
    if v2=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1908); goto B1908 end;
  B1908:
    D.ResultWord(20);
    PC := 1913;
    D.Invoke(D.Target(14),6);
    Exit;
  B1913:
    PC := 1916;
    D.Invoke(D.Target(14),5);
    Exit;
  B1916:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 1925;
    D.Invoke(D.Target(14),1);
    Exit;
  B1925:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine112;
  label B1926, B1935, B1940, B1947, B1951, B1960, B1967, B1974, B1980, B1985, B1992, B1997, B2000, B2002, B2003, B2005, B2009, B2014, B2021;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1926: goto B1926;
      1935: goto B1935;
      1940: goto B1940;
      1947: goto B1947;
      1951: goto B1951;
      1960: goto B1960;
      1967: goto B1967;
      1974: goto B1974;
      1980: goto B1980;
      1985: goto B1985;
      1992: goto B1992;
      1997: goto B1997;
      2000: goto B2000;
      2002: goto B2002;
      2003: goto B2003;
      2005: goto B2005;
      2009: goto B2009;
      2014: goto B2014;
      2021: goto B2021;
    else D.Trap('invalid continuation') end;
  B1926:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(30)];
    if v4=0 then begin D.Step(1947); goto B1947 end else begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1940;
    D.Invoke(D.Target(16),4);
    Exit;
  B1940:
    v1 := D.ExternalWord(D.Target(16),4);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    PC := 1947;
    D.Invoke(D.Target(16),5);
    Exit;
  B1947:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1951); goto B1951 end;
  B1951:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1960;
    D.Enter(111,D.Frame^);
    Exit;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(20)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1967); goto B1967 end;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(20)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2005); goto B2005 end else begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1997); goto B1997 end else begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1997); goto B1997 end else begin D.Step(1985); goto B1985 end;
  B1985:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1992;
    D.Enter(110,D.Frame^);
    Exit;
  B1992:
    v1 := D.Argument();
    v2 := Ord(v1 >= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2005); goto B2005 end else begin D.Step(1997); goto B1997 end;
  B1997:
    v1 := D.Words[D.Global(12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2003); goto B2003 end end else begin D.Step(2000); goto B2000 end;
  B2000:
    PC := 2002;
    D.Enter(105,D.Frame^);
    Exit;
  B2002:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1951); goto B1951 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Words[D.Global(30)];
    if v1=0 then begin D.Step(2021); goto B2021 end else begin D.Step(2009); goto B2009 end;
  B2009:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2014;
    D.Invoke(D.Target(16),4);
    Exit;
  B2014:
    v1 := D.ExternalWord(D.Target(16),4);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    PC := 2021;
    D.Invoke(D.Target(16),5);
    Exit;
  B2021:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2022, B2029, B2037, B2046, B2049, B2054, B2058, B2060, B2065, B2066, B2070, B2078, B2079, B2086, B2088, B2089, B2095, B2100, B2101, B2103, B2106;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2022: goto B2022;
      2029: goto B2029;
      2037: goto B2037;
      2046: goto B2046;
      2049: goto B2049;
      2054: goto B2054;
      2058: goto B2058;
      2060: goto B2060;
      2065: goto B2065;
      2066: goto B2066;
      2070: goto B2070;
      2078: goto B2078;
      2079: goto B2079;
      2086: goto B2086;
      2088: goto B2088;
      2089: goto B2089;
      2095: goto B2095;
      2100: goto B2100;
      2101: goto B2101;
      2103: goto B2103;
      2106: goto B2106;
    else D.Trap('invalid continuation') end;
  B2022:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 2029;
    D.Enter(104,D.Frame^);
    Exit;
  B2029:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(2037); goto B2037 end;
  B2037:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2046;
    D.Enter(111,D.Frame^);
    Exit;
  B2046:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2089); goto B2089 end else begin D.Step(2049); goto B2049 end;
  B2049:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2058); goto B2058 end end else begin D.Step(2054); goto B2054 end;
  B2054:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 27);
    D.ResultWord(v2);
    begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2066); goto B2066 end else begin D.Step(2060); goto B2060 end;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2066); goto B2066 end else begin D.Step(2065); goto B2065 end;
  B2065:
    D.ReturnFrame();
    Exit;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2079); goto B2079 end else begin D.Step(2070); goto B2070 end;
  B2070:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2079); goto B2079 end else begin D.Step(2078); goto B2078 end;
  B2078:
    D.ReturnFrame();
    Exit;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2086;
    D.Enter(99,D.Frame^);
    Exit;
  B2086:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2089); goto B2089 end else begin D.Step(2088); goto B2088 end;
  B2088:
    D.ReturnFrame();
    Exit;
  B2089:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2101); goto B2101 end else begin D.Step(2095); goto B2095 end;
  B2095:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(2101); goto B2101 end else begin D.Step(2100); goto B2100 end;
  B2100:
    D.ReturnFrame();
    Exit;
  B2101:
    PC := 2103;
    D.Enter(105,D.Frame^);
    Exit;
  B2103:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2106); goto B2106 end;
  B2106:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2107, B2141;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2107: goto B2107;
      2141: goto B2141;
    else D.Trap('invalid continuation') end;
  B2107:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(6),4);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>31) then D.Trap('range');
    D.Store(v5);
    v6 := LongInt(Int64(v5) - (0));
    v7 := Ord(v6 >= 0);
    v8 := LongInt(RorDWord(Cardinal(v7),1 and 31));
    v9 := SarLongInt(v8,v6 and 31);
    v10 := D.Take();
    v11 := LongInt(Int64(31) - (v10));
    v12 := LongInt(RorDWord(Cardinal(v9),v11 and 31));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 2141;
    D.Enter(13,D.Frame^);
    Exit;
  B2141:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine113;
  label B2142, B2180, B2201, B2234, B2236, B2242, B2247, B2250, B2269, B2294, B2299, B2304, B2307, B2326, B2353;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2142: goto B2142;
      2180: goto B2180;
      2201: goto B2201;
      2234: goto B2234;
      2236: goto B2236;
      2242: goto B2242;
      2247: goto B2247;
      2250: goto B2250;
      2269: goto B2269;
      2294: goto B2294;
      2299: goto B2299;
      2304: goto B2304;
      2307: goto B2307;
      2326: goto B2326;
      2353: goto B2353;
    else D.Trap('invalid continuation') end;
  B2142:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := LongInt(Int64(v19) + (v21));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v17);
    D.ResultWord(v22);
    PC := 2180;
    D.Invoke(D.Target(1),39);
    Exit;
  B2180:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (3));
    Dec(D.Words[D.Check(v4)],2);
    v5 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=0 then begin D.Step(2236); goto B2236 end else begin D.Step(2201); goto B2201 end;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v23);
    PC := 2234;
    D.Invoke(D.Target(1),38);
    Exit;
  B2234:
    D.Release(1);
    begin D.Step(2236); goto B2236 end;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(2247); goto B2247 end else begin D.Step(2242); goto B2242 end;
  B2242:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2250); goto B2250 end;
  B2247:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2250); goto B2250 end;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(Int64(v11) + (v13));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v14);
    PC := 2269;
    D.Invoke(D.Target(1),34);
    Exit;
  B2269:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(v14);
    D.ResultWord(v19);
    PC := 2294;
    D.Invoke(D.Target(1),34);
    Exit;
  B2294:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2304); goto B2304 end else begin D.Step(2299); goto B2299 end;
  B2299:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2307); goto B2307 end;
  B2304:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2307); goto B2307 end;
  B2307:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 2326;
    D.Invoke(D.Target(1),34);
    Exit;
  B2326:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (1));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v14);
    D.ResultWord(v20);
    PC := 2353;
    D.Invoke(D.Target(1),34);
    Exit;
  B2353:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (2));
    Dec(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (3));
    Dec(D.Words[D.Check(v7)],2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2374, B2385;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2374: goto B2374;
      2385: goto B2385;
    else D.Trap('invalid continuation') end;
  B2374:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2385;
    D.Enter(113,D.Frame^);
    Exit;
  B2385:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2386, B2401;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2386: goto B2386;
      2401: goto B2401;
    else D.Trap('invalid continuation') end;
  B2386:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 2401;
    D.Enter(113,D.Frame^);
    Exit;
  B2401:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine114;
  label B2402, B2423, B2427, B2429, B2430, B2488;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      2402: goto B2402;
      2423: goto B2423;
      2427: goto B2427;
      2429: goto B2429;
      2430: goto B2430;
      2488: goto B2488;
    else D.Trap('invalid continuation') end;
  B2402:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := Ord(v10 <= 4);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(2427); goto B2427 end end else begin D.Step(2423); goto B2423 end;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 4);
    D.ResultWord(v3);
    begin D.Step(2427); goto B2427 end;
  B2427:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2429); goto B2429 end;
  B2429:
    D.ReturnFrame();
    Exit;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := KronosDivide(v3,3,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := KronosDivide(v7,3,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(Int64(v9)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Check(Int64(v14)+1)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := LongInt(Int64(v19) + (2));
    D.Words[D.Check(Int64(v18)+2)] := v20;
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v21)+3)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := LongInt(Int64(v24) + (15));
    D.ForwardWords(v23,v25,10);
    v26 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v26)+1)] := 15;
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v27)+2)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := Ord(v31=0);
    v33 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v29);
    D.ResultWord(v30);
    D.ResultWord(v32);
    D.ResultWord(v33);
    PC := 2488;
    D.Enter(113,D.Frame^);
    Exit;
  B2488:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2489, B2523;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2489: goto B2489;
      2523: goto B2523;
    else D.Trap('invalid continuation') end;
  B2489:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    Inc(D.Words[D.Check(v7)],2);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    Inc(D.Words[D.Check(v9)],2);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (2));
    Dec(D.Words[D.Check(v11)],4);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (3));
    Dec(D.Words[D.Check(v13)],4);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 2523;
    D.Enter(114,D.Frame^);
    Exit;
  B2523:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2524, B2535, B2539, B2541, B2542, B2548, B2554;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2524: goto B2524;
      2535: goto B2535;
      2539: goto B2539;
      2541: goto B2541;
      2542: goto B2542;
      2548: goto B2548;
      2554: goto B2554;
    else D.Trap('invalid continuation') end;
  B2524:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <= 4);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2539); goto B2539 end end else begin D.Step(2535); goto B2535 end;
  B2535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 4);
    D.ResultWord(v3);
    begin D.Step(2539); goto B2539 end;
  B2539:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2542); goto B2542 end else begin D.Step(2541); goto B2541 end;
  B2541:
    D.ReturnFrame();
    Exit;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2548;
    D.Enter(113,D.Frame^);
    Exit;
  B2548:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2554;
    D.Enter(113,D.Frame^);
    Exit;
  B2554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v3)],2);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (2));
    Dec(D.Words[D.Check(v5)],4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (3));
    Dec(D.Words[D.Check(v7)],4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine115;
  label B2575, B2642, B2660, B2678;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      2575: goto B2575;
      2642: goto B2642;
      2660: goto B2660;
      2678: goto B2678;
    else D.Trap('invalid continuation') end;
  B2575:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (15));
    D.ForwardWords(v6,v8,10);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (4));
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v12,v13,4);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v14) + (4));
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v16)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := LongInt(Int64(v19) + (1));
    Dec(D.Words[D.Check(v20)],1);
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v21) + (2));
    Inc(D.Words[D.Check(v22)],2);
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := LongInt(Int64(v23) + (3));
    Inc(D.Words[D.Check(v24)],2);
    v25 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v25);
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := D.Words[D.Check(Int64(v27)+2)];
    v29 := LongInt(Int64(v28) - (1));
    v30 := D.Words[D.Check(D.Frame^+7)];
    v31 := D.Words[D.Check(Int64(v30)+3)];
    v32 := LongInt(Int64(v31) - (1));
    D.ResultWord(v26);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v29);
    D.ResultWord(v32);
    PC := 2642;
    D.Invoke(D.Target(1),39);
    Exit;
  B2642:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) - (2));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 2660;
    D.Invoke(D.Target(1),39);
    Exit;
  B2660:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (3));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) - (3));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 2678;
    D.Invoke(D.Target(1),39);
    Exit;
  B2678:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine116;
  label B2681, B2695, B2699, B2701, B2703, B2704, B2708;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2681: goto B2681;
      2695: goto B2695;
      2699: goto B2699;
      2701: goto B2701;
      2703: goto B2703;
      2704: goto B2704;
      2708: goto B2708;
    else D.Trap('invalid continuation') end;
  B2681:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7 < 4);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(2699); goto B2699 end end else begin D.Step(2695); goto B2695 end;
  B2695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 4);
    D.ResultWord(v3);
    begin D.Step(2699); goto B2699 end;
  B2699:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2704); goto B2704 end else begin D.Step(2701); goto B2701 end;
  B2701:
    PC := 2703;
    D.Enter(92,D.Frame^);
    Exit;
  B2703:
    D.ReturnFrame();
    Exit;
  B2704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2708;
    D.Enter(115,D.Frame^);
    Exit;
  B2708:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine117;
  label B2711, B2734, B2746, B2748, B2750, B2751, B2758, B2841, B2848, B2855, B2860, B2866, B2868, B2869, B2915, B2956;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      2711: goto B2711;
      2734: goto B2734;
      2746: goto B2746;
      2748: goto B2748;
      2750: goto B2750;
      2751: goto B2751;
      2758: goto B2758;
      2841: goto B2841;
      2848: goto B2848;
      2855: goto B2855;
      2860: goto B2860;
      2866: goto B2866;
      2868: goto B2868;
      2869: goto B2869;
      2915: goto B2915;
      2956: goto B2956;
    else D.Trap('invalid continuation') end;
  B2711:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^-3)] := v2;
    D.ForwardWords(v2,v1,4);
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <= 4);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2746); goto B2746 end end else begin D.Step(2734); goto B2734 end;
  B2734:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(17)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(4) + (v4));
    v6 := LongInt(Int64(v5) + (4));
    v7 := Ord(v2 <= v6);
    D.ResultWord(v7);
    begin D.Step(2746); goto B2746 end;
  B2746:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2751); goto B2751 end else begin D.Step(2748); goto B2748 end;
  B2748:
    PC := 2750;
    D.Enter(92,D.Frame^);
    Exit;
  B2750:
    D.ReturnFrame();
    Exit;
  B2751:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 2758;
    D.Enter(1,D.Frame^);
    Exit;
  B2758:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Global(17)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (4));
    D.Words[D.Check(Int64(v2)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^-3)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Check(Int64(v6)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^-1)];
    D.ForwardWords(v14,v15,4);
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^-1)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := LongInt(Int64(v17) + (v19));
    D.Words[D.Check(Int64(v16)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(D.Frame^-3)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    v24 := D.Words[D.Check(D.Frame^-1)];
    v25 := D.Words[D.Check(Int64(v24)+2)];
    v26 := LongInt(Int64(v23) - (v25));
    D.Words[D.Check(Int64(v21)+2)] := v26;
    v27 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+10)] := v27;
    D.Words[D.Check(Int64(v27)+0)] := 2;
    v28 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v28)+1)] := 2;
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(D.Frame^-3)];
    v31 := D.Words[D.Check(Int64(v30)+2)];
    v32 := LongInt(Int64(v31) - (4));
    D.Words[D.Check(Int64(v29)+2)] := v32;
    v33 := D.Words[D.Check(D.Frame^+10)];
    v34 := D.Words[D.Check(D.Frame^-3)];
    v35 := D.Words[D.Check(Int64(v34)+3)];
    v36 := D.Words[D.Check(D.Frame^+8)];
    v37 := D.Words[D.Check(Int64(v36)+3)];
    v38 := LongInt(Int64(v35) - (v37));
    v39 := LongInt(Int64(v38) - (2));
    D.Words[D.Check(Int64(v33)+3)] := v39;
    v40 := D.Words[D.Check(D.Frame^-4)];
    v41 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v40);
    D.ResultWord(v41);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2841;
    D.Enter(1,D.Frame^);
    Exit;
  B2841:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2848;
    D.Enter(113,D.Frame^);
    Exit;
  B2848:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2855;
    D.Enter(114,D.Frame^);
    Exit;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2866); goto B2866 end end else begin D.Step(2860); goto B2860 end;
  B2860:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+3;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(2866); goto B2866 end;
  B2866:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2869); goto B2869 end else begin D.Step(2868); goto B2868 end;
  B2868:
    D.ReturnFrame();
    Exit;
  B2869:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^-2)];
    D.ForwardWords(v7,v8,4);
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+0)] := 0;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^-4)];
    D.Store(v12);
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(D.Frame^-2)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v15) + (1));
    v17 := D.Words[D.Check(D.Frame^-3)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := D.Words[D.Check(D.Frame^-2)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := LongInt(Int64(v20) + (1));
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v21);
    PC := 2915;
    D.Invoke(D.Target(1),34);
    Exit;
  B2915:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(10)];
    v7 := D.Words[D.Global(8)];
    v8 := v6 xor (v7);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Reserve(4);
    v10 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v9)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(Int64(v9)+3)] := v15;
    v16 := D.Words[D.Global(17)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 2956;
    D.Invoke(D.Target(1),47);
    Exit;
  B2956:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine118;
  label B2959, B2989, B3001, B3003, B3005, B3006, B3013, B3159, B3165, B3173, B3181, B3188, B3196, B3201, B3207, B3209, B3210, B3247, B3275, B3323;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70: LongInt;
  begin
    case PC of
      2959: goto B2959;
      2989: goto B2989;
      3001: goto B3001;
      3003: goto B3003;
      3005: goto B3005;
      3006: goto B3006;
      3013: goto B3013;
      3159: goto B3159;
      3165: goto B3165;
      3173: goto B3173;
      3181: goto B3181;
      3188: goto B3188;
      3196: goto B3196;
      3201: goto B3201;
      3207: goto B3207;
      3209: goto B3209;
      3210: goto B3210;
      3247: goto B3247;
      3275: goto B3275;
      3323: goto B3323;
    else D.Trap('invalid continuation') end;
  B2959:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^-6)] := v2;
    D.ForwardWords(v2,v1,4);
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^-6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Global(17)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(4) + (v7));
    v9 := LongInt(Int64(v8) + (4));
    v10 := Ord(v5 <= v9);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(3001); goto B3001 end end else begin D.Step(2989); goto B2989 end;
  B2989:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(17)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(4) + (v4));
    v6 := LongInt(Int64(v5) + (4));
    v7 := Ord(v2 <= v6);
    D.ResultWord(v7);
    begin D.Step(3001); goto B3001 end;
  B3001:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3006); goto B3006 end else begin D.Step(3003); goto B3003 end;
  B3003:
    PC := 3005;
    D.Enter(92,D.Frame^);
    Exit;
  B3005:
    D.ReturnFrame();
    Exit;
  B3006:
    v1 := D.Words[D.Check(D.Frame^-7)];
    v2 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3013;
    D.Enter(1,D.Frame^);
    Exit;
  B3013:
    v1 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Global(17)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (4));
    D.Words[D.Check(Int64(v2)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^-6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Check(Int64(v6)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^-2)];
    v15 := D.Words[D.Check(D.Frame^-4)];
    D.ForwardWords(v14,v15,4);
    v16 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^-6)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := LongInt(Int64(v18) - (v20));
    D.Words[D.Check(Int64(v16)+0)] := v21;
    v22 := D.Words[D.Check(D.Frame^-3)];
    v23 := D.Words[D.Check(D.Frame^-4)];
    D.ForwardWords(v22,v23,4);
    v24 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+10)] := v24;
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(D.Frame^-4)];
    v27 := D.Words[D.Check(Int64(v26)+2)];
    v28 := LongInt(Int64(v25) + (v27));
    D.Words[D.Check(Int64(v24)+0)] := v28;
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(D.Frame^-6)];
    v31 := D.Words[D.Check(Int64(v30)+2)];
    v32 := D.Words[D.Check(D.Frame^-4)];
    v33 := D.Words[D.Check(Int64(v32)+2)];
    v34 := LongInt(Int64(v31) - (v33));
    v35 := D.Words[D.Check(D.Frame^-2)];
    v36 := D.Words[D.Check(Int64(v35)+2)];
    v37 := LongInt(Int64(v34) - (v36));
    D.Words[D.Check(Int64(v29)+2)] := v37;
    v38 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(D.Frame^+10)] := v38;
    D.Words[D.Check(Int64(v38)+0)] := 2;
    v39 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v39)+1)] := 2;
    v40 := D.Words[D.Check(D.Frame^+10)];
    v41 := D.Words[D.Check(D.Frame^-6)];
    v42 := D.Words[D.Check(Int64(v41)+2)];
    v43 := LongInt(Int64(v42) - (4));
    v44 := D.Words[D.Check(D.Frame^-2)];
    v45 := D.Words[D.Check(Int64(v44)+2)];
    v46 := LongInt(Int64(v43) - (v45));
    D.Words[D.Check(Int64(v40)+2)] := v46;
    v47 := D.Words[D.Check(D.Frame^+10)];
    v48 := D.Words[D.Check(D.Frame^-6)];
    v49 := D.Words[D.Check(Int64(v48)+3)];
    v50 := D.Words[D.Check(D.Frame^-3)];
    v51 := D.Words[D.Check(Int64(v50)+3)];
    v52 := LongInt(Int64(v49) - (v51));
    v53 := LongInt(Int64(v52) - (2));
    D.Words[D.Check(Int64(v47)+3)] := v53;
    v54 := D.Words[D.Check(D.Frame^-1)];
    v55 := D.Words[D.Check(D.Frame^-2)];
    D.ForwardWords(v54,v55,4);
    v56 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+10)] := v56;
    v57 := D.Words[D.Check(D.Frame^-2)];
    v58 := D.Words[D.Check(Int64(v57)+3)];
    D.Words[D.Check(Int64(v56)+1)] := v58;
    v59 := D.Words[D.Check(D.Frame^+10)];
    v60 := D.Words[D.Check(D.Frame^-6)];
    v61 := D.Words[D.Check(Int64(v60)+3)];
    v62 := D.Words[D.Check(D.Frame^-2)];
    v63 := D.Words[D.Check(Int64(v62)+3)];
    v64 := LongInt(Int64(2) * (v63));
    v65 := LongInt(Int64(v61) - (v64));
    D.Words[D.Check(Int64(v59)+3)] := v65;
    v66 := D.Words[D.Check(D.Frame^+8)];
    v67 := D.Words[D.Check(D.Frame^-2)];
    D.ForwardWords(v66,v67,4);
    v68 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v68;
    D.Words[D.Check(Int64(v68)+1)] := 0;
    v69 := D.Words[D.Check(D.Frame^-7)];
    v70 := D.Words[D.Check(D.Frame^-4)];
    D.ResultWord(v69);
    D.ResultWord(v70);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3159;
    D.Enter(1,D.Frame^);
    Exit;
  B3159:
    v1 := D.Words[D.Check(D.Frame^-7)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3165;
    D.Enter(4,D.Frame^);
    Exit;
  B3165:
    v1 := D.Words[D.Check(D.Frame^-7)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3173;
    D.Enter(113,D.Frame^);
    Exit;
  B3173:
    v1 := D.Words[D.Check(D.Frame^-7)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3181;
    D.Enter(113,D.Frame^);
    Exit;
  B3181:
    v1 := D.Words[D.Check(D.Frame^-7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3188;
    D.Enter(113,D.Frame^);
    Exit;
  B3188:
    v1 := D.Words[D.Check(D.Frame^-7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3196;
    D.Enter(113,D.Frame^);
    Exit;
  B3196:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3207); goto B3207 end end else begin D.Step(3201); goto B3201 end;
  B3201:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+4;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(3207); goto B3207 end;
  B3207:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3210); goto B3210 end else begin D.Step(3209); goto B3209 end;
  B3209:
    D.ReturnFrame();
    Exit;
  B3210:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^-7)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^-5)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^-5)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v13) + (3));
    v15 := D.Words[D.Check(D.Frame^-5)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v16) + (1));
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    PC := 3247;
    D.Invoke(D.Target(1),34);
    Exit;
  B3247:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^-7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^-5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Words[D.Check(D.Frame^-5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.Words[D.Check(D.Frame^-5)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 3275;
    D.Invoke(D.Target(1),34);
    Exit;
  B3275:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^-3)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Global(10)];
    v9 := D.Words[D.Global(8)];
    v10 := v8 xor (v9);
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Reserve(4);
    v12 := D.Words[D.Check(D.Frame^-7)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^-3)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v11)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^-3)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    D.Words[D.Check(Int64(v11)+3)] := v17;
    v18 := D.Words[D.Global(17)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    PC := 3323;
    D.Invoke(D.Target(1),47);
    Exit;
  B3323:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine119;
  label B3326, B3348, B3391, B3399, B3404, B3416, B3424, B3429, B3434, B3446, B3454, B3456, B3470, B3484, B3486, B3508, B3520, B3532, B3534, B3548, B3566, B3568, B3587, B3605, B3611, B3617, B3651, B3708, B3739, B3745;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      3326: goto B3326;
      3348: goto B3348;
      3391: goto B3391;
      3399: goto B3399;
      3404: goto B3404;
      3416: goto B3416;
      3424: goto B3424;
      3429: goto B3429;
      3434: goto B3434;
      3446: goto B3446;
      3454: goto B3454;
      3456: goto B3456;
      3470: goto B3470;
      3484: goto B3484;
      3486: goto B3486;
      3508: goto B3508;
      3520: goto B3520;
      3532: goto B3532;
      3534: goto B3534;
      3548: goto B3548;
      3566: goto B3566;
      3568: goto B3568;
      3587: goto B3587;
      3605: goto B3605;
      3611: goto B3611;
      3617: goto B3617;
      3651: goto B3651;
      3708: goto B3708;
      3739: goto B3739;
      3745: goto B3745;
    else D.Trap('invalid continuation') end;
  B3326:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(17)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3348;
    D.Invoke(D.Target(1),52);
    Exit;
  B3348:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Global(17)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) + (4));
    v9 := D.Words[D.Global(18)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) + (4));
    v13 := D.Argument();
    D.Words[D.Check(Int64(v13)+2)] := v12;
    v14 := D.Words[D.Check(D.Frame^-1)];
    v15 := D.Words[D.Global(17)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v16) + (4));
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(Int64(v14)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v19)+0)] := 0;
    v20 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v20)+1)] := 0;
    v21 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v21);
    PC := 3391;
    D.Invoke(D.Target(1),1);
    Exit;
  B3391:
    v1 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3404); goto B3404 end else begin D.Step(3399); goto B3399 end;
  B3399:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B3404:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3416;
    D.Invoke(D.Target(1),6);
    Exit;
  B3416:
    v1 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3434); goto B3434 end else begin D.Step(3424); goto B3424 end;
  B3424:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 3429;
    D.Invoke(D.Target(1),2);
    Exit;
  B3429:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B3434:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v1) - (v4));
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(3456); goto B3456 end else begin D.Step(3446); goto B3446 end;
  B3446:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3454;
    D.Invoke(D.Target(1),5);
    Exit;
  B3454:
    begin D.Step(3508); goto B3508 end;
  B3456:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.ExternalWord(D.Target(1),4);
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(3486); goto B3486 end else begin D.Step(3470); goto B3470 end;
  B3470:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(1),4);
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) - (v5));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 3484;
    D.Invoke(D.Target(1),5);
    Exit;
  B3484:
    begin D.Step(3508); goto B3508 end;
  B3486:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := SarLongInt(v5,1 and 31);
    v7 := LongInt(Int64(v3) - (v6));
    v8 := D.Words[D.Check(D.Frame^-3)];
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := SarLongInt(v10,1 and 31);
    v12 := LongInt(Int64(v8) - (v11));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v12);
    PC := 3508;
    D.Invoke(D.Target(1),5);
    Exit;
  B3508:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v1) - (v4));
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(3534); goto B3534 end else begin D.Step(3520); goto B3520 end;
  B3520:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 3532;
    D.Invoke(D.Target(1),5);
    Exit;
  B3532:
    begin D.Step(3587); goto B3587 end;
  B3534:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.ExternalWord(D.Target(1),5);
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(3568); goto B3568 end else begin D.Step(3548); goto B3548 end;
  B3548:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.ExternalWord(D.Target(1),5);
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 3566;
    D.Invoke(D.Target(1),5);
    Exit;
  B3566:
    begin D.Step(3587); goto B3587 end;
  B3568:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := SarLongInt(v8,1 and 31);
    v10 := LongInt(Int64(v6) - (v9));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v10);
    PC := 3587;
    D.Invoke(D.Target(1),5);
    Exit;
  B3587:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3605;
    D.Enter(113,D.Frame^);
    Exit;
  B3605:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3611;
    D.Enter(2,D.Frame^);
    Exit;
  B3611:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3617;
    D.Enter(4,D.Frame^);
    Exit;
  B3617:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^-5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+25);
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^-5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v15) + (1));
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(2);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 3651;
    D.Invoke(D.Target(1),34);
    Exit;
  B3651:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(8)];
    v7 := v5 xor (v6);
    D.Words[D.Check(Int64(v4)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v8)+0)] := 2;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) + (3));
    v14 := D.Words[D.Global(17)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := SarLongInt(v15,1 and 31);
    v17 := LongInt(Int64(v13) + (v16));
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := D.Reserve(4);
    v19 := D.Words[D.Check(D.Frame^-5)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    D.Words[D.Check(Int64(v18)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v18)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v18)+2)] := v22;
    D.Words[D.Check(Int64(v18)+3)] := 3;
    v23 := D.Words[D.Global(17)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(v26);
    D.ResultWord(v27);
    PC := 3708;
    D.Invoke(D.Target(1),47);
    Exit;
  B3708:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (4));
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := LongInt(Int64(v9) + (1));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^-5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.ResultWord(v12);
    PC := 3739;
    D.Invoke(D.Target(1),10);
    Exit;
  B3739:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3745;
    D.Invoke(D.Target(1),3);
    Exit;
  B3745:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B3746, B3782, B3788, B3789, B3791, B3810, B3819, B3832, B3838, B3840, B3841, B3843, B3848, B3849, B3852, B3857, B3860, B3869, B3875, B3880;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3746: goto B3746;
      3782: goto B3782;
      3788: goto B3788;
      3789: goto B3789;
      3791: goto B3791;
      3810: goto B3810;
      3819: goto B3819;
      3832: goto B3832;
      3838: goto B3838;
      3840: goto B3840;
      3841: goto B3841;
      3843: goto B3843;
      3848: goto B3848;
      3849: goto B3849;
      3852: goto B3852;
      3857: goto B3857;
      3860: goto B3860;
      3869: goto B3869;
      3875: goto B3875;
      3880: goto B3880;
    else D.Trap('invalid continuation') end;
  B3746:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(5);
    v4 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 3782;
    D.Enter(119,D.Frame^);
    Exit;
  B3782:
    D.Release(5);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3789); goto B3789 end else begin D.Step(3788); goto B3788 end;
  B3788:
    D.ReturnFrame();
    Exit;
  B3789:
    PC := 3791;
    D.Enter(104,D.Frame^);
    Exit;
  B3791:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Global(14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Global(15)] := v9;
    v10 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+14)] := v10;
    D.Words[D.Global(30)] := 1;
    begin D.Step(3810); goto B3810 end;
  B3810:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3819;
    D.Enter(112,D.Frame^);
    Exit;
  B3819:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v3 = 13);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3841); goto B3841 end end else begin D.Step(3832); goto B3832 end;
  B3832:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3841); goto B3841 end end else begin D.Step(3838); goto B3838 end;
  B3838:
    PC := 3840;
    D.Enter(105,D.Frame^);
    Exit;
  B3840:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(3841); goto B3841 end;
  B3841:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3849); goto B3849 end else begin D.Step(3843); goto B3843 end;
  B3843:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3848;
    D.Invoke(D.Target(1),2);
    Exit;
  B3848:
    D.ReturnFrame();
    Exit;
  B3849:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(3810); goto B3810 end else begin D.Step(3852); goto B3852 end;
  B3852:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3857;
    D.Enter(114,D.Frame^);
    Exit;
  B3857:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Global(30)] := v1;
    begin D.Step(3860); goto B3860 end;
  B3860:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3869;
    D.Invoke(D.Target(6),1);
    Exit;
  B3869:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3860); goto B3860 end else begin D.Step(3875); goto B3875 end;
  B3875:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3880;
    D.Invoke(D.Target(1),2);
    Exit;
  B3880:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B3881, B3904, B3916, B3920, B3921, B3937, B3948, B3953, B3955, B3957, B3959, B3964, B3972, B3983, B3991, B3996, B4015, B4025;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3881: goto B3881;
      3904: goto B3904;
      3916: goto B3916;
      3920: goto B3920;
      3921: goto B3921;
      3937: goto B3937;
      3948: goto B3948;
      3953: goto B3953;
      3955: goto B3955;
      3957: goto B3957;
      3959: goto B3959;
      3964: goto B3964;
      3972: goto B3972;
      3983: goto B3983;
      3991: goto B3991;
      3996: goto B3996;
      4015: goto B4015;
      4025: goto B4025;
    else D.Trap('invalid continuation') end;
  B3881:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    begin D.Step(3904); goto B3904 end;
  B3904:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(Int64(v4)+64);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3916;
    D.Enter(97,D.Frame^);
    Exit;
  B3916:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3921); goto B3921 end else begin D.Step(3920); goto B3920 end;
  B3920:
    D.ReturnFrame();
    Exit;
  B3921:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3937;
    D.Invoke(D.Target(17),6);
    Exit;
  B3937:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := Ord(v2 >= 256);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3955); goto B3955 end end else begin D.Step(3948); goto B3948 end;
  B3948:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3953;
    D.Invoke(D.Target(15),1);
    Exit;
  B3953:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(3955); goto B3955 end;
  B3955:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3957); goto B3957 end;
  B3957:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3959); goto B3959 end;
  B3959:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3996); goto B3996 end else begin D.Step(3964); goto B3964 end;
  B3964:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3996); goto B3996 end else begin D.Step(3972); goto B3972 end;
  B3972:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 < 32);
    if v5=0 then begin D.Step(3991); goto B3991 end else begin D.Step(3983); goto B3983 end;
  B3983:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    begin D.Step(3991); goto B3991 end;
  B3991:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3959); goto B3959 end;
  B3996:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+5;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4015;
    D.Enter(15,D.Frame^);
    Exit;
  B4015:
    D.Release(2);
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4025;
    D.Enter(97,D.Frame^);
    Exit;
  B4025:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine120;
  label B4026, B4032, B4038, B4043, B4048, B4051, B4053, B4055, B4060, B4064, B4066, B4072, B4076;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4026: goto B4026;
      4032: goto B4032;
      4038: goto B4038;
      4043: goto B4043;
      4048: goto B4048;
      4051: goto B4051;
      4053: goto B4053;
      4055: goto B4055;
      4060: goto B4060;
      4064: goto B4064;
      4066: goto B4066;
      4072: goto B4072;
      4076: goto B4076;
    else D.Trap('invalid continuation') end;
  B4026:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 13);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4051); goto B4051 end end else begin D.Step(4032); goto B4032 end;
  B4032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4051); goto B4051 end end else begin D.Step(4038); goto B4038 end;
  B4038:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4051); goto B4051 end end else begin D.Step(4043); goto B4043 end;
  B4043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 14);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4051); goto B4051 end end else begin D.Step(4048); goto B4048 end;
  B4048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 15);
    D.ResultWord(v2);
    begin D.Step(4051); goto B4051 end;
  B4051:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4055); goto B4055 end else begin D.Step(4053); goto B4053 end;
  B4053:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 < v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(4064); goto B4064 end end else begin D.Step(4060); goto B4060 end;
  B4060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 127);
    D.ResultWord(v2);
    begin D.Step(4064); goto B4064 end;
  B4064:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4076); goto B4076 end end else begin D.Step(4066); goto B4066 end;
  B4066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 172);
    if v2=0 then begin D.ResultWord(0); begin D.Step(4076); goto B4076 end end else begin D.Step(4072); goto B4072 end;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    D.ResultWord(v2);
    begin D.Step(4076); goto B4076 end;
  B4076:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine122;
  label B4077, B4103, B4113, B4127, B4151, B4161, B4165, B4193, B4195;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      4077: goto B4077;
      4103: goto B4103;
      4113: goto B4113;
      4127: goto B4127;
      4151: goto B4151;
      4161: goto B4161;
      4165: goto B4165;
      4193: goto B4193;
      4195: goto B4195;
    else D.Trap('invalid continuation') end;
  B4077:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    v11 := D.Words[D.Global(18)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := Ord(v13 > v16);
    if v17=0 then begin D.Step(4113); goto B4113 end else begin D.Step(4103); goto B4103 end;
  B4103:
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(4113); goto B4113 end;
  B4113:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := D.Words[D.Global(18)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(3);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 4127;
    D.Invoke(D.Target(1),51);
    Exit;
  B4127:
    D.Release(1);
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := D.Words[D.Global(18)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := Ord(v9 > v12);
    if v13=0 then begin D.Step(4161); goto B4161 end else begin D.Step(4151); goto B4151 end;
  B4151:
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(4161); goto B4161 end;
  B4161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4195); goto B4195 end else begin D.Step(4165); goto B4165 end;
  B4165:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(11)];
    v5 := v3 xor (v4);
    D.Words[D.Check(Int64(v2)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    D.Words[D.Check(Int64(v9)+0)] := 2;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+14)];
    v16 := D.Words[D.Global(18)];
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(3);
    D.ResultWord(v16);
    D.ResultWord(0);
    PC := 4193;
    D.Invoke(D.Target(1),51);
    Exit;
  B4193:
    D.Release(1);
    begin D.Step(4195); goto B4195 end;
  B4195:
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine123;
  label B4203, B4212, B4216, B4235, B4268, B4278, B4311, B4324, B4357, B4394, B4432;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      4203: goto B4203;
      4212: goto B4212;
      4216: goto B4216;
      4235: goto B4235;
      4268: goto B4268;
      4278: goto B4278;
      4311: goto B4311;
      4324: goto B4324;
      4357: goto B4357;
      4394: goto B4394;
      4432: goto B4432;
    else D.Trap('invalid continuation') end;
  B4203:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(4324); goto B4324 end else begin D.Step(4212); goto B4212 end;
  B4212:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4216); goto B4216 end;
  B4216:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Global(17)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := LongInt(Int64(v10) + (v13));
    v15 := Ord(v7 > v14);
    if v15=0 then begin D.Step(4278); goto B4278 end else begin D.Step(4235); goto B4235 end;
  B4235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(17)];
    v3 := D.Pool()+6;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (2));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if (v12<0) or (v12>v15) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v8,v12)];
    D.Words[D.Check(Int64(v5)+0)] := v16;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4268;
    D.Invoke(D.Target(1),52);
    Exit;
  B4268:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(4216); goto B4216 end;
  B4278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(Int64(v7)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+14)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(Int64(v12)+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+9)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(0);
    PC := 4311;
    D.Invoke(D.Target(1),40);
    Exit;
  B4311:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(Int64(v6)+14)] := v10;
    D.ReturnFrame();
    Exit;
  B4324:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(17)];
    v4 := D.Pool()+7;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+15)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) - (2));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if (v11<0) or (v11>v14) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v9,v11)];
    D.Words[D.Check(Int64(v6)+0)] := v15;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 4357;
    D.Invoke(D.Target(1),52);
    Exit;
  B4357:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ForwardWords(v2,v4,10);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+14)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(Int64(v8)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+14)];
    v17 := LongInt(Int64(v14) - (v16));
    D.Words[D.Check(Int64(v13)+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+9)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := -(v21);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v22);
    D.ResultWord(0);
    PC := 4394;
    D.Invoke(D.Target(1),40);
    Exit;
  B4394:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+14)] := v5;
    v6 := D.Reserve(4);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(Int64(v6)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+14)];
    D.Words[D.Check(Int64(v6)+2)] := v12;
    D.Words[D.Check(Int64(v6)+3)] := 3;
    v13 := D.Words[D.Global(17)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := LongInt(Int64(v17) - (2));
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+15)];
    D.ResultWord(v13);
    D.ResultWord(v16);
    D.ResultWord(v19);
    D.ResultWord(v21);
    D.ResultWord(1);
    PC := 4432;
    D.Invoke(D.Target(1),49);
    Exit;
  B4432:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine121;
  label B4435, B4458, B4460, B4461, B4472, B4480, B4507, B4513, B4514, B4542, B4544, B4545, B4577, B4613, B4619, B4628, B4652, B4672, B4675, B4677, B4679, B4689, B4692, B4706, B4720, B4727, B4730, B4737, B4742, B4748, B4753, B4755, B4760, B4765, B4770, B4774, B4776, B4779, B4809, B4813, B4818, B4834, B4837, B4839, B4844, B4847, B4849, B4855, B4858, B4890, B4910, B4913, B4918, B4924, B4930, B4932, B4933, B4935, B4940, B4951, B4959, B4972, B4976, B4983, B4992, B4994, B5017;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      4435: goto B4435;
      4458: goto B4458;
      4460: goto B4460;
      4461: goto B4461;
      4472: goto B4472;
      4480: goto B4480;
      4507: goto B4507;
      4513: goto B4513;
      4514: goto B4514;
      4542: goto B4542;
      4544: goto B4544;
      4545: goto B4545;
      4577: goto B4577;
      4613: goto B4613;
      4619: goto B4619;
      4628: goto B4628;
      4652: goto B4652;
      4672: goto B4672;
      4675: goto B4675;
      4677: goto B4677;
      4679: goto B4679;
      4689: goto B4689;
      4692: goto B4692;
      4706: goto B4706;
      4720: goto B4720;
      4727: goto B4727;
      4730: goto B4730;
      4737: goto B4737;
      4742: goto B4742;
      4748: goto B4748;
      4753: goto B4753;
      4755: goto B4755;
      4760: goto B4760;
      4765: goto B4765;
      4770: goto B4770;
      4774: goto B4774;
      4776: goto B4776;
      4779: goto B4779;
      4809: goto B4809;
      4813: goto B4813;
      4818: goto B4818;
      4834: goto B4834;
      4837: goto B4837;
      4839: goto B4839;
      4844: goto B4844;
      4847: goto B4847;
      4849: goto B4849;
      4855: goto B4855;
      4858: goto B4858;
      4890: goto B4890;
      4910: goto B4910;
      4913: goto B4913;
      4918: goto B4918;
      4924: goto B4924;
      4930: goto B4930;
      4932: goto B4932;
      4933: goto B4933;
      4935: goto B4935;
      4940: goto B4940;
      4951: goto B4951;
      4959: goto B4959;
      4972: goto B4972;
      4976: goto B4976;
      4983: goto B4983;
      4992: goto B4992;
      4994: goto B4994;
      5017: goto B5017;
    else D.Trap('invalid continuation') end;
  B4435:
    D.SaveValues();
    D.Reserve(12);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(4461); goto B4461 end else begin D.Step(4458); goto B4458 end;
  B4458:
    PC := 4460;
    D.Enter(92,D.Frame^);
    Exit;
  B4460:
    D.ReturnFrame();
    Exit;
  B4461:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Global(17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(4480); goto B4480 end else begin D.Step(4472); goto B4472 end;
  B4472:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(D.Frame^-3)] := v3;
    begin D.Step(4480); goto B4480 end;
  B4480:
    v1 := D.Reserve(5);
    v2 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 4507;
    D.Enter(119,D.Frame^);
    Exit;
  B4507:
    D.Release(5);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4514); goto B4514 end else begin D.Step(4513); goto B4513 end;
  B4513:
    D.ReturnFrame();
    Exit;
  B4514:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+25);
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v7,v8,4);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Global(17)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := Ord(v10 < v13);
    if v14=0 then begin D.Step(4545); goto B4545 end else begin D.Step(4542); goto B4542 end;
  B4542:
    PC := 4544;
    D.Enter(92,D.Frame^);
    Exit;
  B4544:
    D.ReturnFrame();
    Exit;
  B4545:
    v1 := D.Words[D.Global(18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Global(8)];
    v6 := v4 xor (v5);
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := 2;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v8,v9,10);
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v11) + (8));
    D.ResultWord(v12);
    D.SaveValues();
    v13 := D.Words[D.Global(17)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 4577;
    D.Invoke(D.Target(1),52);
    Exit;
  B4577:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) - (4));
    D.Words[D.Check(Int64(v7)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Global(14)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Global(15)] := v16;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    v17 := D.Words[D.Check(D.Frame^-1)];
    v18 := D.Pool()+8;
    D.CompareText(v17,v18,v19,v20);
    v21 := Ord(v19 <> v20);
    if v21=0 then begin D.Step(4677); goto B4677 end else begin D.Step(4613); goto B4613 end;
  B4613:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4677); goto B4677 end else begin D.Step(4619); goto B4619 end;
  B4619:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4677); goto B4677 end else begin D.Step(4628); goto B4628 end;
  B4628:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.Words[D.Check(Int64(v1)+3)] := 3;
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 4652;
    D.Invoke(D.Target(1),50);
    Exit;
  B4652:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := Ord(v6 > v11);
    if v12=0 then begin D.Step(4613); goto B4613 end else begin D.Step(4672); goto B4672 end;
  B4672:
    D.ResultWord(1);
    PC := 4675;
    D.Enter(123,D.Frame^);
    Exit;
  B4675:
    begin D.Step(4613); goto B4613 end;
  B4677:
    PC := 4679;
    D.Enter(104,D.Frame^);
    Exit;
  B4679:
    v1 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    D.Words[D.Global(30)] := 0;
    D.Words[D.Check(D.Frame^+20)] := 0;
    begin D.Step(4689); goto B4689 end;
  B4689:
    D.ResultWord(0);
    PC := 4692;
    D.Enter(122,D.Frame^);
    Exit;
  B4692:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (4));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4706;
    D.Enter(112,D.Frame^);
    Exit;
  B4706:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(6),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := v2 and (1);
    if v3=0 then begin D.Step(4730); goto B4730 end else begin D.Step(4720); goto B4720 end;
  B4720:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4727;
    D.Enter(5,D.Frame^);
    Exit;
  B4727:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4951); goto B4951 end else begin D.Step(4730); goto B4730 end;
  B4730:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Global(20)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(4742); goto B4742 end else begin D.Step(4737); goto B4737 end;
  B4737:
    D.Words[D.Check(D.Frame^+20)] := 1;
    begin D.Step(4951); goto B4951 end;
  B4742:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(4760); goto B4760 end else begin D.Step(4748); goto B4748 end;
  B4748:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4753;
    D.Enter(5,D.Frame^);
    Exit;
  B4753:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4760); goto B4760 end else begin D.Step(4755); goto B4755 end;
  B4755:
    D.Words[D.Check(D.Frame^+20)] := 1;
    begin D.Step(4951); goto B4951 end;
  B4760:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4844); goto B4844 end else begin D.Step(4765); goto B4765 end;
  B4765:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 8);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4774); goto B4774 end end else begin D.Step(4770); goto B4770 end;
  B4770:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 131);
    D.ResultWord(v2);
    begin D.Step(4774); goto B4774 end;
  B4774:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4844); goto B4844 end else begin D.Step(4776); goto B4776 end;
  B4776:
    D.ResultWord(1);
    PC := 4779;
    D.Enter(122,D.Frame^);
    Exit;
  B4779:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+14);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(17)];
    v4 := D.Pool()+9;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 4809;
    D.Invoke(D.Target(1),52);
    Exit;
  B4809:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    begin D.Step(4813); goto B4813 end;
  B4813:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4839); goto B4839 end else begin D.Step(4818); goto B4818 end;
  B4818:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := Ord(v5 < v10);
    if v11=0 then begin D.Step(4839); goto B4839 end else begin D.Step(4834); goto B4834 end;
  B4834:
    D.ResultWord(0);
    PC := 4837;
    D.Enter(123,D.Frame^);
    Exit;
  B4837:
    begin D.Step(4813); goto B4813 end;
  B4839:
    D.Words[D.Global(30)] := 0;
    begin D.Step(4940); goto B4940 end;
  B4844:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 4847;
    D.Enter(120,D.Frame^);
    Exit;
  B4847:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4918); goto B4918 end else begin D.Step(4849); goto B4849 end;
  B4849:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4918); goto B4918 end else begin D.Step(4855); goto B4855 end;
  B4855:
    D.ResultWord(1);
    PC := 4858;
    D.Enter(122,D.Frame^);
    Exit;
  B4858:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.Words[D.Check(Int64(v5)+3)] := 3;
    v9 := D.Words[D.Global(17)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := D.Words[D.Check(D.Frame^-2)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 4890;
    D.Invoke(D.Target(1),50);
    Exit;
  B4890:
    D.Release(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := Ord(v6 > v11);
    if v12=0 then begin D.Step(4913); goto B4913 end else begin D.Step(4910); goto B4910 end;
  B4910:
    D.ResultWord(1);
    PC := 4913;
    D.Enter(123,D.Frame^);
    Exit;
  B4913:
    D.Words[D.Global(30)] := 0;
    begin D.Step(4940); goto B4940 end;
  B4918:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 13);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4951); goto B4951 end else begin D.Step(4924); goto B4924 end;
  B4924:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4933); goto B4933 end end else begin D.Step(4930); goto B4930 end;
  B4930:
    PC := 4932;
    D.Enter(105,D.Frame^);
    Exit;
  B4932:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(4933); goto B4933 end;
  B4933:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4940); goto B4940 end else begin D.Step(4935); goto B4935 end;
  B4935:
    D.Words[D.Check(D.Frame^+20)] := 1;
    begin D.Step(4951); goto B4951 end;
  B4940:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(4689); goto B4689 end;
  B4951:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Global(30)] := v1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    if v2=0 then begin D.Step(4972); goto B4972 end else begin D.Step(4959); goto B4959 end;
  B4959:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4972;
    D.Enter(114,D.Frame^);
    Exit;
  B4972:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(4976); goto B4976 end;
  B4976:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(4994); goto B4994 end else begin D.Step(4983); goto B4983 end;
  B4983:
    v1 := D.Global(14);
    v2 := D.Global(15);
    v3 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4992;
    D.Invoke(D.Target(6),1);
    Exit;
  B4992:
    begin D.Step(4976); goto B4976 end;
  B4994:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Global(14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := SarLongInt(v10,1 and 31);
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Global(15)] := v12;
    v13 := D.Check(D.Frame^+9);
    D.ResultWord(v13);
    PC := 5017;
    D.Invoke(D.Target(1),2);
    Exit;
  B5017:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B5020, B5062;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      5020: goto B5020;
      5062: goto B5062;
    else D.Trap('invalid continuation') end;
  B5020:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Pool()+10;
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Reserve(5);
    v7 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v6)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v6)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 5062;
    D.Enter(121,D.Frame^);
    Exit;
  B5062:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B5065, B5093;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5065: goto B5065;
      5093: goto B5093;
    else D.Trap('invalid continuation') end;
  B5065:
    D.SaveValues();
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 5093;
    D.Enter(121,D.Frame^);
    Exit;
  B5093:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B5096, B5105, B5109, B5110, B5125, B5133, B5141, B5142, B5151, B5159, B5167, B5168, B5177, B5212, B5216, B5217, B5234, B5238, B5239, B5256, B5260, B5261, B5278, B5282, B5283, B5361, B5365, B5369, B5370, B5395, B5414, B5416, B5418, B5422, B5423;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      5096: goto B5096;
      5105: goto B5105;
      5109: goto B5109;
      5110: goto B5110;
      5125: goto B5125;
      5133: goto B5133;
      5141: goto B5141;
      5142: goto B5142;
      5151: goto B5151;
      5159: goto B5159;
      5167: goto B5167;
      5168: goto B5168;
      5177: goto B5177;
      5212: goto B5212;
      5216: goto B5216;
      5217: goto B5217;
      5234: goto B5234;
      5238: goto B5238;
      5239: goto B5239;
      5256: goto B5256;
      5260: goto B5260;
      5261: goto B5261;
      5278: goto B5278;
      5282: goto B5282;
      5283: goto B5283;
      5361: goto B5361;
      5365: goto B5365;
      5369: goto B5369;
      5370: goto B5370;
      5395: goto B5395;
      5414: goto B5414;
      5416: goto B5416;
      5418: goto B5418;
      5422: goto B5422;
      5423: goto B5423;
    else D.Trap('invalid continuation') end;
  B5096:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    D.ResultWord(51);
    PC := 5105;
    D.Enter(96,D.Frame^);
    Exit;
  B5105:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5110); goto B5110 end else begin D.Step(5109); goto B5109 end;
  B5109:
    D.ReturnFrame();
    Exit;
  B5110:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v2)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (7));
    D.ResultWord(v5);
    PC := 5125;
    D.Invoke(D.Target(1),1);
    Exit;
  B5125:
    v1 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5142); goto B5142 end else begin D.Step(5133); goto B5133 end;
  B5133:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v2);
    PC := 5141;
    D.Enter(20,D.Frame^);
    Exit;
  B5141:
    D.ReturnFrame();
    Exit;
  B5142:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5151;
    D.Invoke(D.Target(1),6);
    Exit;
  B5151:
    v1 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5168); goto B5168 end else begin D.Step(5159); goto B5159 end;
  B5159:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v2);
    PC := 5167;
    D.Enter(20,D.Frame^);
    Exit;
  B5167:
    D.ReturnFrame();
    Exit;
  B5168:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5177;
    D.Invoke(D.Target(1),5);
    Exit;
  B5177:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+25);
    D.ForwardWords(v2,v5,10);
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+46)] := 0;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+47)] := 0;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v9) + (1));
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.Words[D.Check(Int64(v9)+0)] := 2147483520;
    v12 := D.Words[D.Global(2)];
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(5217); goto B5217 end else begin D.Step(5212); goto B5212 end;
  B5212:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 5216;
    D.Enter(20,D.Frame^);
    Exit;
  B5216:
    D.ReturnFrame();
    Exit;
  B5217:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(5239); goto B5239 end else begin D.Step(5234); goto B5234 end;
  B5234:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 5238;
    D.Enter(20,D.Frame^);
    Exit;
  B5238:
    D.ReturnFrame();
    Exit;
  B5239:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(5261); goto B5261 end else begin D.Step(5256); goto B5256 end;
  B5256:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 5260;
    D.Enter(20,D.Frame^);
    Exit;
  B5260:
    D.ReturnFrame();
    Exit;
  B5261:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(5283); goto B5283 end else begin D.Step(5278); goto B5278 end;
  B5278:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 5282;
    D.Enter(20,D.Frame^);
    Exit;
  B5282:
    D.ReturnFrame();
    Exit;
  B5283:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v3)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+49)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+50)] := 1;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Check(Int64(v8)+34);
    D.Words[D.Check(D.Frame^+10)] := v9;
    D.Words[D.Check(Int64(v9)+2)] := 0;
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v10)+3)] := 0;
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v12)+1)] := 0;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Check(Int64(v13)+26);
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Check(Int64(v15)+34);
    D.ForwardWords(v14,v16,4);
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Check(Int64(v17)+42);
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Check(Int64(v19)+34);
    D.ForwardWords(v18,v20,4);
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Check(Int64(v21)+38);
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Check(Int64(v23)+34);
    D.ForwardWords(v22,v24,4);
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Check(Int64(v25)+22);
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(Int64(v27)+7)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Check(Int64(v28)+29);
    D.ForwardWords(v26,v29,4);
    v30 := D.Words[D.Check(D.Frame^+9)];
    v31 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v30)+0)] := v31;
    v32 := D.Words[D.Check(D.Frame^+9)];
    v33 := LongInt(Int64(v32) + (1));
    v34 := D.Words[D.Check(D.Frame^+7)];
    v35 := D.Words[D.Check(D.Frame^+6)];
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v33);
    D.ResultWord(v34);
    D.ResultWord(v35);
    D.ResultWord(v36);
    D.ResultWord(v37);
    PC := 5361;
    D.Enter(6,D.Frame^);
    Exit;
  B5361:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5370); goto B5370 end else begin D.Step(5365); goto B5365 end;
  B5365:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 5369;
    D.Enter(20,D.Frame^);
    Exit;
  B5369:
    D.ReturnFrame();
    Exit;
  B5370:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := LongInt(Int64(v2) - (8));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v3) - (v6));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v7,v10,kdDiv);
    D.Words[D.Check(Int64(v1)+48)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+48)];
    v14 := Ord(v13 < 2);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(5414); goto B5414 end end else begin D.Step(5395); goto B5395 end;
  B5395:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) + (4));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v8,v11,kdDiv);
    v13 := Ord(v12 < 2);
    D.ResultWord(v13);
    begin D.Step(5414); goto B5414 end;
  B5414:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5423); goto B5423 end else begin D.Step(5416); goto B5416 end;
  B5416:
    PC := 5418;
    D.Enter(92,D.Frame^);
    Exit;
  B5418:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 5422;
    D.Enter(20,D.Frame^);
    Exit;
  B5422:
    D.ReturnFrame();
    Exit;
  B5423:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (12));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+0)] := 3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B5437, B5446, B5453, B5455, B5456, B5468, B5479;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5437: goto B5437;
      5446: goto B5446;
      5453: goto B5453;
      5455: goto B5455;
      5456: goto B5456;
      5468: goto B5468;
      5479: goto B5479;
    else D.Trap('invalid continuation') end;
  B5437:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5453); goto B5453 end end else begin D.Step(5446); goto B5446 end;
  B5446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(25)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(5453); goto B5453 end;
  B5453:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5456); goto B5456 end else begin D.Step(5455); goto B5455 end;
  B5455:
    D.ReturnFrame();
    Exit;
  B5456:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (7));
    D.ResultWord(v5);
    PC := 5468;
    D.Invoke(D.Target(1),2);
    Exit;
  B5468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(51);
    PC := 5479;
    D.Invoke(D.Target(10),5);
    Exit;
  B5479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine124;
  label B5484, B5494, B5500, B5503, B5506, B5521, B5524, B5559, B5564;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      5484: goto B5484;
      5494: goto B5494;
      5500: goto B5500;
      5503: goto B5503;
      5506: goto B5506;
      5521: goto B5521;
      5524: goto B5524;
      5559: goto B5559;
      5564: goto B5564;
    else D.Trap('invalid continuation') end;
  B5484:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(5500); goto B5500 end end else begin D.Step(5494); goto B5494 end;
  B5494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(5500); goto B5500 end;
  B5500:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5506); goto B5506 end else begin D.Step(5503); goto B5503 end;
  B5503:
    D.Trap('TRAP 72');
    Exit;
  B5506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+48)];
    v8 := Ord(v5 <= v7);
    if v8=0 then begin D.Step(5524); goto B5524 end else begin D.Step(5521); goto B5521 end;
  B5521:
    D.Trap('TRAP 72');
    Exit;
  B5524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+38);
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+48)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v11,v12,kdDiv);
    D.Words[D.Check(Int64(v6)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v15) + (2));
    Dec(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := Ord(v18 < v19);
    if v20=0 then begin D.Step(5564); goto B5564 end else begin D.Step(5559); goto B5559 end;
  B5559:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(5564); goto B5564 end;
  B5564:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+41)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) - (4));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+41)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+48)];
    v22 := LongInt(Int64(v19) - (v21));
    if v22=0 then D.Trap('division by zero');
    v23 := KronosDivide(v18,v22,kdDiv);
    v24 := LongInt(Int64(v15) - (v23));
    D.Words[D.Check(Int64(v7)+1)] := v24;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine125;
  label B5597, B5632, B5665, B5691, B5724;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      5597: goto B5597;
      5632: goto B5632;
      5665: goto B5665;
      5691: goto B5691;
      5724: goto B5724;
    else D.Trap('invalid continuation') end;
  B5597:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := 9+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(10)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := v7 xor (v8);
    D.Words[D.Check(Int64(v6)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) + (1));
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v24);
    PC := 5632;
    D.Invoke(D.Target(1),34);
    Exit;
  B5632:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (2));
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v23);
    PC := 5665;
    D.Invoke(D.Target(1),34);
    Exit;
  B5665:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v2 xor (v3);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 5691;
    D.Invoke(D.Target(1),34);
    Exit;
  B5691:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v23);
    PC := 5724;
    D.Invoke(D.Target(1),34);
    Exit;
  B5724:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine126;
  label B5727, B5745, B5751, B5754, B5757, B5772, B5773, B5782, B5794, B5801, B5808, B5821, B5834, B5838, B5849, B5851, B5874, B5887, B5898, B5912, B5914, B5918, B5939, B5941, B5968, B5981, B5992, B6006, B6008;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      5727: goto B5727;
      5745: goto B5745;
      5751: goto B5751;
      5754: goto B5754;
      5757: goto B5757;
      5772: goto B5772;
      5773: goto B5773;
      5782: goto B5782;
      5794: goto B5794;
      5801: goto B5801;
      5808: goto B5808;
      5821: goto B5821;
      5834: goto B5834;
      5838: goto B5838;
      5849: goto B5849;
      5851: goto B5851;
      5874: goto B5874;
      5887: goto B5887;
      5898: goto B5898;
      5912: goto B5912;
      5914: goto B5914;
      5918: goto B5918;
      5939: goto B5939;
      5941: goto B5941;
      5968: goto B5968;
      5981: goto B5981;
      5992: goto B5992;
      6006: goto B6006;
      6008: goto B6008;
    else D.Trap('invalid continuation') end;
  B5727:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.ResultWord(0); begin D.Step(5751); goto B5751 end end else begin D.Step(5745); goto B5745 end;
  B5745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(5751); goto B5751 end;
  B5751:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5757); goto B5757 end else begin D.Step(5754); goto B5754 end;
  B5754:
    D.Trap('TRAP 72');
    Exit;
  B5757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(5773); goto B5773 end else begin D.Step(5772); goto B5772 end;
  B5772:
    D.ReturnFrame();
    Exit;
  B5773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5782;
    D.Enter(124,D.Frame^);
    Exit;
  B5782:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (12));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=0 then begin D.Step(5821); goto B5821 end else begin D.Step(5794); goto B5794 end;
  B5794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5801;
    D.Enter(124,D.Frame^);
    Exit;
  B5801:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(5821); goto B5821 end else begin D.Step(5808); goto B5808 end;
  B5808:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(11)];
    v8 := D.Words[D.Global(9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5821;
    D.Enter(125,D.Frame^);
    Exit;
  B5821:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(11)];
    v8 := D.Words[D.Global(9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5834;
    D.Enter(125,D.Frame^);
    Exit;
  B5834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5849); goto B5849 end end else begin D.Step(5838); goto B5838 end;
  B5838:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := Ord(v2=0);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+46)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := Ord(v7=0);
    v9 := Ord(v3 <> v8);
    D.ResultWord(v9);
    begin D.Step(5849); goto B5849 end;
  B5849:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5914); goto B5914 end else begin D.Step(5851); goto B5851 end;
  B5851:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (12));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Check(Int64(v6)+34);
    D.ForwardWords(v5,v7,4);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+46)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := Ord(v11 > 0);
    if v12=0 then begin D.Step(5887); goto B5887 end else begin D.Step(5874); goto B5874 end;
  B5874:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(5898); goto B5898 end;
  B5887:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(5898); goto B5898 end;
  B5898:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5912;
    D.Invoke(D.Target(1),51);
    Exit;
  B5912:
    D.Release(1);
    begin D.Step(5914); goto B5914 end;
  B5914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5939); goto B5939 end end else begin D.Step(5918); goto B5918 end;
  B5918:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 <> v6);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+46)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+48)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 <> v15);
    v17 := Ord(v7 <> v16);
    D.ResultWord(v17);
    begin D.Step(5939); goto B5939 end;
  B5939:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6008); goto B6008 end else begin D.Step(5941); goto B5941 end;
  B5941:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (12));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Check(Int64(v6)+42);
    D.ForwardWords(v5,v7,4);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+46)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+48)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 < v15);
    if v16=0 then begin D.Step(5981); goto B5981 end else begin D.Step(5968); goto B5968 end;
  B5968:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(5992); goto B5992 end;
  B5981:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(5992); goto B5992 end;
  B5992:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 6006;
    D.Invoke(D.Target(1),51);
    Exit;
  B6006:
    D.Release(1);
    begin D.Step(6008); goto B6008 end;
  B6008:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine127;
  label B6009;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      6009: goto B6009;
    else D.Trap('invalid continuation') end;
  B6009:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v4) - (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+17)];
    v14 := LongInt(Int64(v11) + (v13));
    D.ResultWord(v14);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine128;
  label B6033, B6090, B6121, B6155, B6182, B6216;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      6033: goto B6033;
      6090: goto B6090;
      6121: goto B6121;
      6155: goto B6155;
      6182: goto B6182;
      6216: goto B6216;
    else D.Trap('invalid continuation') end;
  B6033:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (12));
    D.ForwardWords(v5,v7,10);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 2;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (4));
    D.Words[D.Check(D.Frame^+9)] := v12;
    Dec(D.Words[D.Check(v12)],2);
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v13) + (2));
    Inc(D.Words[D.Check(v14)],4);
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v15)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v20);
    D.SaveValues();
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+47)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+46)];
    v26 := LongInt(Int64(v23) - (v25));
    D.ResultWord(v21);
    D.ResultWord(v26);
    PC := 6090;
    D.Enter(127,D.Frame^);
    Exit;
  B6090:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+1)] := v3;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(10)];
    v7 := D.Words[D.Global(11)];
    v8 := v6 xor (v7);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := LongInt(Int64(v18) + (v20));
    v22 := LongInt(Int64(v21) - (1));
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v22);
    D.ResultWord(v24);
    PC := 6121;
    D.Invoke(D.Target(1),34);
    Exit;
  B6121:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v18);
    D.ResultWord(v24);
    PC := 6155;
    D.Invoke(D.Target(1),34);
    Exit;
  B6155:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(9)];
    v4 := v2 xor (v3);
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v19);
    PC := 6182;
    D.Invoke(D.Target(1),34);
    Exit;
  B6182:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := LongInt(Int64(v17) - (1));
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v18);
    D.ResultWord(v24);
    PC := 6216;
    D.Invoke(D.Target(1),34);
    Exit;
  B6216:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine129;
  label B6219, B6233, B6275, B6317, B6321, B6378, B6380, B6384, B6385, B6409, B6414, B6444, B6501, B6511, B6527, B6536, B6547, B6551, B6555, B6580, B6582, B6631, B6642, B6645, B6652, B6656, B6665, B6691, B6693, B6700;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      6219: goto B6219;
      6233: goto B6233;
      6275: goto B6275;
      6317: goto B6317;
      6321: goto B6321;
      6378: goto B6378;
      6380: goto B6380;
      6384: goto B6384;
      6385: goto B6385;
      6409: goto B6409;
      6414: goto B6414;
      6444: goto B6444;
      6501: goto B6501;
      6511: goto B6511;
      6527: goto B6527;
      6536: goto B6536;
      6547: goto B6547;
      6551: goto B6551;
      6555: goto B6555;
      6580: goto B6580;
      6582: goto B6582;
      6631: goto B6631;
      6642: goto B6642;
      6645: goto B6645;
      6652: goto B6652;
      6656: goto B6656;
      6665: goto B6665;
      6691: goto B6691;
      6693: goto B6693;
      6700: goto B6700;
    else D.Trap('invalid continuation') end;
  B6219:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(6385); goto B6385 end else begin D.Step(6233); goto B6233 end;
  B6233:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+34);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(Int64(v6)+42);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Check(Int64(v8)+34);
    D.ForwardWords(v7,v9,4);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Check(Int64(v10)+38);
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(Int64(v12)+34);
    D.ForwardWords(v11,v13,4);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+11)];
    v16 := LongInt(Int64(v15) + (1));
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+48)];
    v19 := Ord(v16 <= v18);
    if v19=0 then begin D.Step(6321); goto B6321 end else begin D.Step(6275); goto B6275 end;
  B6275:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Check(Int64(v6)+29);
    D.Words[D.Check(Int64(v2)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Check(Int64(v8)+22);
    D.Words[D.Check(Int64(v2)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Check(Int64(v10)+30);
    D.Words[D.Check(Int64(v2)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(Int64(v12)+26);
    v14 := D.Pool()+11;
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(2);
    D.SaveValues();
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    D.Words[D.Check(Int64(v15)+0)] := v17;
    D.RestoreValues(v15);
    D.ResultWord(0);
    PC := 6317;
    D.Enter(117,D.Frame^);
    Exit;
  B6317:
    D.Release(5);
    begin D.Step(6380); goto B6380 end;
  B6321:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(7);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Check(Int64(v6)+29);
    D.Words[D.Check(Int64(v2)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Check(Int64(v8)+22);
    D.Words[D.Check(Int64(v2)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Check(Int64(v10)+30);
    D.Words[D.Check(Int64(v2)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(Int64(v12)+26);
    D.Words[D.Check(Int64(v2)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Check(Int64(v14)+34);
    D.Words[D.Check(Int64(v2)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Check(Int64(v16)+38);
    D.Words[D.Check(Int64(v2)+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Check(Int64(v18)+42);
    v20 := D.Pool()+12;
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(2);
    D.SaveValues();
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    D.Words[D.Check(Int64(v21)+0)] := v23;
    D.RestoreValues(v21);
    D.ResultWord(0);
    PC := 6378;
    D.Enter(118,D.Frame^);
    Exit;
  B6378:
    D.Release(8);
    begin D.Step(6380); goto B6380 end;
  B6380:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6385); goto B6385 end else begin D.Step(6384); goto B6384 end;
  B6384:
    D.ReturnFrame();
    Exit;
  B6385:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(Int64(v3)+22);
    D.ForwardWords(v2,v4,4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Check(Int64(v5)+16);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v7,v10,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(6414); goto B6414 end else begin D.Step(6409); goto B6409 end;
  B6409:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(6414); goto B6414 end;
  B6414:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := SarLongInt(v3,1 and 31);
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := SarLongInt(v12,1 and 31);
    Inc(D.Words[D.Check(v11)],v13);
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := LongInt(Int64(v14) + (2));
    v16 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v15)],v16);
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=0 then begin D.Step(6511); goto B6511 end else begin D.Step(6444); goto B6444 end;
  B6444:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+25);
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Check(Int64(v12)+38);
    D.ForwardWords(v11,v13,4);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    D.Store(v15);
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+38)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+39)];
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(Int64(v21)+38)];
    v23 := D.Words[D.Check(D.Frame^+10)];
    v24 := D.Words[D.Check(Int64(v23)+40)];
    v25 := LongInt(Int64(v22) + (v24));
    v26 := LongInt(Int64(v25) - (1));
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(Int64(v27)+39)];
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(Int64(v29)+41)];
    v31 := LongInt(Int64(v28) + (v30));
    v32 := LongInt(Int64(v31) - (1));
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v20);
    D.ResultWord(v26);
    D.ResultWord(v32);
    PC := 6501;
    D.Invoke(D.Target(1),38);
    Exit;
  B6501:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(Int64(v3)+16);
    D.ForwardWords(v2,v4,4);
    begin D.Step(6511); goto B6511 end;
  B6511:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+48)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := Ord(v6 > v9);
    if v10=0 then begin D.Step(6536); goto B6536 end else begin D.Step(6527); goto B6527 end;
  B6527:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+46)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(6536); goto B6536 end;
  B6536:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6642); goto B6642 end else begin D.Step(6547); goto B6547 end;
  B6547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6551;
    D.Enter(127,D.Frame^);
    Exit;
  B6551:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(6582); goto B6582 end else begin D.Step(6555); goto B6555 end;
  B6555:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := LongInt(Int64(v15) + (v16));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    PC := 6580;
    D.Invoke(D.Target(1),38);
    Exit;
  B6580:
    D.Release(1);
    begin D.Step(6582); goto B6582 end;
  B6582:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (12));
    D.Words[D.Check(Int64(v2)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+16)];
    D.Words[D.Check(Int64(v2)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Pool()+13;
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(2);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := LongInt(Int64(v14) + (10));
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+46)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Check(v15);
    if (v19<0) or (v19>D.Words[D.Check(v20+1)]) then D.Trap('dynamic array range');
    v21 := D.Words[v20];
    v22 := LongInt(Int64(v19) + (v19));
    v23 := LongInt(Int64(v21) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+0)];
    D.Words[D.Check(Int64(v13)+0)] := v24;
    D.RestoreValues(v13);
    D.ResultWord(0);
    PC := 6631;
    D.Invoke(D.Target(1),47);
    Exit;
  B6631:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6547); goto B6547 end else begin D.Step(6642); goto B6642 end;
  B6642:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6693); goto B6693 end else begin D.Step(6645); goto B6645 end;
  B6645:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+48)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(6693); goto B6693 end else begin D.Step(6652); goto B6652 end;
  B6652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6656;
    D.Enter(127,D.Frame^);
    Exit;
  B6656:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 6665;
    D.Enter(127,D.Frame^);
    Exit;
  B6665:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) + (v17));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v18);
    PC := 6691;
    D.Invoke(D.Target(1),38);
    Exit;
  B6691:
    D.Release(1);
    begin D.Step(6693); goto B6693 end;
  B6693:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+12)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6700;
    D.Enter(126,D.Frame^);
    Exit;
  B6700:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B6701, B6713, B6720, B6722, B6724, B6725, B6730, B6736, B6738, B6740, B6741, B6758, B6759, B6787, B6798, B6811, B6813, B6814, B6825, B6873, B6923;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      6701: goto B6701;
      6713: goto B6713;
      6720: goto B6720;
      6722: goto B6722;
      6724: goto B6724;
      6725: goto B6725;
      6730: goto B6730;
      6736: goto B6736;
      6738: goto B6738;
      6740: goto B6740;
      6741: goto B6741;
      6758: goto B6758;
      6759: goto B6759;
      6787: goto B6787;
      6798: goto B6798;
      6811: goto B6811;
      6813: goto B6813;
      6814: goto B6814;
      6825: goto B6825;
      6873: goto B6873;
      6923: goto B6923;
    else D.Trap('invalid continuation') end;
  B6701:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6720); goto B6720 end end else begin D.Step(6713); goto B6713 end;
  B6713:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6720); goto B6720 end;
  B6720:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6725); goto B6725 end else begin D.Step(6722); goto B6722 end;
  B6722:
    PC := 6724;
    D.Enter(93,D.Frame^);
    Exit;
  B6724:
    D.ReturnFrame();
    Exit;
  B6725:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6736); goto B6736 end end else begin D.Step(6730); goto B6730 end;
  B6730:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(6736); goto B6736 end;
  B6736:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6741); goto B6741 end else begin D.Step(6738); goto B6738 end;
  B6738:
    PC := 6740;
    D.Enter(92,D.Frame^);
    Exit;
  B6740:
    D.ReturnFrame();
    Exit;
  B6741:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(6759); goto B6759 end else begin D.Step(6758); goto B6758 end;
  B6758:
    D.ReturnFrame();
    Exit;
  B6759:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v8)+1)];
    D.Store(v10);
    D.Words[D.Check(Int64(v1)+1)] := v9;
    v11 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 6787;
    D.Invoke(D.Target(15),4);
    Exit;
  B6787:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := Ord(v1 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(6811); goto B6811 end end else begin D.Step(6798); goto B6798 end;
  B6798:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(6811); goto B6811 end;
  B6811:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6814); goto B6814 end else begin D.Step(6813); goto B6813 end;
  B6813:
    D.ReturnFrame();
    Exit;
  B6814:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := LongInt(Int64(v2) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 6825;
    D.Enter(127,D.Frame^);
    Exit;
  B6825:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (12));
    D.ForwardWords(v2,v4,10);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) + (4));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^-1)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := LongInt(Int64(v17) + (v19));
    v21 := LongInt(Int64(v20) - (1));
    v22 := D.Words[D.Check(D.Frame^-1)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+8)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(Int64(v24) - (1));
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := LongInt(Int64(v25) + (v26));
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v21);
    D.ResultWord(v27);
    PC := 6873;
    D.Invoke(D.Target(1),38);
    Exit;
  B6873:
    D.Release(1);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^-1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v2)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := D.Pool()+14;
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(2);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := LongInt(Int64(v13) + (10));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Check(v14);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    v18 := LongInt(Int64(v15) + (v15));
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    D.Words[D.Check(Int64(v12)+0)] := v20;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 6923;
    D.Invoke(D.Target(1),47);
    Exit;
  B6923:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B6926, B6938, B6944, B6946, B6948, B6949, B6971, B6975, B6980, B6984, B6992, B6997, B7010, B7017, B7019, B7031, B7043, B7054, B7061, B7065, B7079;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6926: goto B6926;
      6938: goto B6938;
      6944: goto B6944;
      6946: goto B6946;
      6948: goto B6948;
      6949: goto B6949;
      6971: goto B6971;
      6975: goto B6975;
      6980: goto B6980;
      6984: goto B6984;
      6992: goto B6992;
      6997: goto B6997;
      7010: goto B7010;
      7017: goto B7017;
      7019: goto B7019;
      7031: goto B7031;
      7043: goto B7043;
      7054: goto B7054;
      7061: goto B7061;
      7065: goto B7065;
      7079: goto B7079;
    else D.Trap('invalid continuation') end;
  B6926:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := 1+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(6944); goto B6944 end end else begin D.Step(6938); goto B6938 end;
  B6938:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(6944); goto B6944 end;
  B6944:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6949); goto B6949 end else begin D.Step(6946); goto B6946 end;
  B6946:
    PC := 6948;
    D.Enter(93,D.Frame^);
    Exit;
  B6948:
    D.ReturnFrame();
    Exit;
  B6949:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (10));
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v7,v8,2);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(6975); goto B6975 end else begin D.Step(6971); goto B6971 end;
  B6971:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+46)] := v2;
    begin D.Step(6975); goto B6975 end;
  B6975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6984); goto B6984 end else begin D.Step(6980); goto B6980 end;
  B6980:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+47)] := v2;
    begin D.Step(6984); goto B6984 end;
  B6984:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(6997); goto B6997 end else begin D.Step(6992); goto B6992 end;
  B6992:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+47)] := v3;
    begin D.Step(6997); goto B6997 end;
  B6997:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+47)];
    v8 := Ord(v5 <= v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(7017); goto B7017 end end else begin D.Step(7010); goto B7010 end;
  B7010:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(7017); goto B7017 end;
  B7017:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7031); goto B7031 end else begin D.Step(7019); goto B7019 end;
  B7019:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) - (v5));
    D.Words[D.Check(Int64(v1)+46)] := v6;
    begin D.Step(7031); goto B7031 end;
  B7031:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(7054); goto B7054 end else begin D.Step(7043); goto B7043 end;
  B7043:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v1)+46)] := v7;
    begin D.Step(7054); goto B7054 end;
  B7054:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(7065); goto B7065 end else begin D.Step(7061); goto B7061 end;
  B7061:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+46)] := 0;
    begin D.Step(7065); goto B7065 end;
  B7065:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := Ord(v2 <= v4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+48)];
    v9 := Ord(v6 <= v8);
    v10 := Ord(v5 = v9);
    D.ResultWord(v1);
    D.ResultWord(v10);
    PC := 7079;
    D.Enter(129,D.Frame^);
    Exit;
  B7079:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B7080, B7089, B7095, B7097, B7099, B7100, B7108, B7112, B7114, B7116, B7117, B7124, B7135, B7140, B7149;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7080: goto B7080;
      7089: goto B7089;
      7095: goto B7095;
      7097: goto B7097;
      7099: goto B7099;
      7100: goto B7100;
      7108: goto B7108;
      7112: goto B7112;
      7114: goto B7114;
      7116: goto B7116;
      7117: goto B7117;
      7124: goto B7124;
      7135: goto B7135;
      7140: goto B7140;
      7149: goto B7149;
    else D.Trap('invalid continuation') end;
  B7080:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7095); goto B7095 end end else begin D.Step(7089); goto B7089 end;
  B7089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7095); goto B7095 end;
  B7095:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7100); goto B7100 end else begin D.Step(7097); goto B7097 end;
  B7097:
    PC := 7099;
    D.Enter(93,D.Frame^);
    Exit;
  B7099:
    D.ReturnFrame();
    Exit;
  B7100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7112); goto B7112 end end else begin D.Step(7108); goto B7108 end;
  B7108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(7112); goto B7112 end;
  B7112:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7117); goto B7117 end else begin D.Step(7114); goto B7114 end;
  B7114:
    PC := 7116;
    D.Enter(92,D.Frame^);
    Exit;
  B7116:
    D.ReturnFrame();
    Exit;
  B7117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(7140); goto B7140 end else begin D.Step(7124); goto B7124 end;
  B7124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(7140); goto B7140 end else begin D.Step(7135); goto B7135 end;
  B7135:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+47)] := v2;
    D.ReturnFrame();
    Exit;
  B7140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := -(1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7149;
    D.Enter(21,D.Frame^);
    Exit;
  B7149:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B7150, B7159, B7165, B7167, B7169, B7170;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7150: goto B7150;
      7159: goto B7159;
      7165: goto B7165;
      7167: goto B7167;
      7169: goto B7169;
      7170: goto B7170;
    else D.Trap('invalid continuation') end;
  B7150:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7165); goto B7165 end end else begin D.Step(7159); goto B7159 end;
  B7159:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7165); goto B7165 end;
  B7165:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7170); goto B7170 end else begin D.Step(7167); goto B7167 end;
  B7167:
    PC := 7169;
    D.Enter(93,D.Frame^);
    Exit;
  B7169:
    D.ReturnFrame();
    Exit;
  B7170:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    D.ForwardWords(v1,v3,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B7180, B7186, B7192, B7194, B7196, B7197, B7205, B7211, B7217, B7221, B7227;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7180: goto B7180;
      7186: goto B7186;
      7192: goto B7192;
      7194: goto B7194;
      7196: goto B7196;
      7197: goto B7197;
      7205: goto B7205;
      7211: goto B7211;
      7217: goto B7217;
      7221: goto B7221;
      7227: goto B7227;
    else D.Trap('invalid continuation') end;
  B7180:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7192); goto B7192 end end else begin D.Step(7186); goto B7186 end;
  B7186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7192); goto B7192 end;
  B7192:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7197); goto B7197 end else begin D.Step(7194); goto B7194 end;
  B7194:
    PC := 7196;
    D.Enter(93,D.Frame^);
    Exit;
  B7196:
    D.ReturnFrame();
    Exit;
  B7197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(7211); goto B7211 end else begin D.Step(7205); goto B7205 end;
  B7205:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B7211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 7217;
    D.Invoke(D.Target(1),10);
    Exit;
  B7217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7221;
    D.Enter(129,D.Frame^);
    Exit;
  B7221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 7227;
    D.Invoke(D.Target(1),3);
    Exit;
  B7227:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B7228, B7234, B7240, B7242, B7244, B7245, B7252, B7258, B7264;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7228: goto B7228;
      7234: goto B7234;
      7240: goto B7240;
      7242: goto B7242;
      7244: goto B7244;
      7245: goto B7245;
      7252: goto B7252;
      7258: goto B7258;
      7264: goto B7264;
    else D.Trap('invalid continuation') end;
  B7228:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7240); goto B7240 end end else begin D.Step(7234); goto B7234 end;
  B7234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7240); goto B7240 end;
  B7240:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7245); goto B7245 end else begin D.Step(7242); goto B7242 end;
  B7242:
    PC := 7244;
    D.Enter(93,D.Frame^);
    Exit;
  B7244:
    D.ReturnFrame();
    Exit;
  B7245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    if v3=0 then begin D.Step(7258); goto B7258 end else begin D.Step(7252); goto B7252 end;
  B7252:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B7258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 7264;
    D.Invoke(D.Target(1),4);
    Exit;
  B7264:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine130;
  label B7265, B7278;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7265: goto B7265;
      7278: goto B7278;
    else D.Trap('invalid continuation') end;
  B7265:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 3+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 7278;
    D.Enter(5,D.Frame^);
    Exit;
  B7278:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine131;
  label B7279, B7295, B7301, B7306, B7308, B7309, B7312, B7319, B7336, B7345, B7348, B7365, B7371, B7404, B7430, B7434, B7445, B7456, B7459, B7477, B7482, B7515, B7541, B7543, B7550, B7557;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      7279: goto B7279;
      7295: goto B7295;
      7301: goto B7301;
      7306: goto B7306;
      7308: goto B7308;
      7309: goto B7309;
      7312: goto B7312;
      7319: goto B7319;
      7336: goto B7336;
      7345: goto B7345;
      7348: goto B7348;
      7365: goto B7365;
      7371: goto B7371;
      7404: goto B7404;
      7430: goto B7430;
      7434: goto B7434;
      7445: goto B7445;
      7456: goto B7456;
      7459: goto B7459;
      7477: goto B7477;
      7482: goto B7482;
      7515: goto B7515;
      7541: goto B7541;
      7543: goto B7543;
      7550: goto B7550;
      7557: goto B7557;
    else D.Trap('invalid continuation') end;
  B7279:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6 < 0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(7306); goto B7306 end end else begin D.Step(7295); goto B7295 end;
  B7295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7306); goto B7306 end end else begin D.Step(7301); goto B7301 end;
  B7301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+47)];
    v4 := Ord(v1 = v3);
    D.ResultWord(v4);
    begin D.Step(7306); goto B7306 end;
  B7306:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7309); goto B7309 end else begin D.Step(7308); goto B7308 end;
  B7308:
    D.ReturnFrame();
    Exit;
  B7309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7319); goto B7319 end else begin D.Step(7312); goto B7312 end;
  B7312:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7319;
    D.Enter(128,D.Frame^);
    Exit;
  B7319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (12));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+46)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(7434); goto B7434 end else begin D.Step(7336); goto B7336 end;
  B7336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(7348); goto B7348 end else begin D.Step(7345); goto B7345 end;
  B7345:
    D.Trap('TRAP 72');
    Exit;
  B7348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 7365;
    D.Invoke(D.Target(1),40);
    Exit;
  B7365:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7371;
    D.Enter(126,D.Frame^);
    Exit;
  B7371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+46);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (12));
    D.Words[D.Check(Int64(v4)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+16)];
    D.Words[D.Check(Int64(v4)+2)] := v10;
    D.ResultWord(v4);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+46)];
    v16 := LongInt(Int64(v13) - (v15));
    D.ResultWord(v12);
    D.ResultWord(v16);
    PC := 7404;
    D.Enter(127,D.Frame^);
    Exit;
  B7404:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Pool()+15;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (10));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Int64(v10) + (v10));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v15;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 7430;
    D.Invoke(D.Target(1),47);
    Exit;
  B7430:
    D.Release(5);
    begin D.Step(7543); goto B7543 end;
  B7434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(7543); goto B7543 end else begin D.Step(7445); goto B7445 end;
  B7445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 <> v6);
    if v7=0 then begin D.Step(7459); goto B7459 end else begin D.Step(7456); goto B7456 end;
  B7456:
    D.Trap('TRAP 72');
    Exit;
  B7459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := -(v9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v10);
    PC := 7477;
    D.Invoke(D.Target(1),40);
    Exit;
  B7477:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 7482;
    D.Enter(126,D.Frame^);
    Exit;
  B7482:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+46);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (12));
    D.Words[D.Check(Int64(v4)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+16)];
    D.Words[D.Check(Int64(v4)+2)] := v10;
    D.ResultWord(v4);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+46)];
    v16 := LongInt(Int64(v13) - (v15));
    D.ResultWord(v12);
    D.ResultWord(v16);
    PC := 7515;
    D.Enter(127,D.Frame^);
    Exit;
  B7515:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Pool()+16;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (10));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := LongInt(Int64(v10) + (v10));
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v15;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 7541;
    D.Invoke(D.Target(1),47);
    Exit;
  B7541:
    D.Release(5);
    begin D.Step(7543); goto B7543 end;
  B7543:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+47)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(7557); goto B7557 end else begin D.Step(7550); goto B7550 end;
  B7550:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7557;
    D.Enter(128,D.Frame^);
    Exit;
  B7557:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine132;
  label B7558, B7574, B7585, B7590, B7591, B7598, B7608, B7615;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7558: goto B7558;
      7574: goto B7574;
      7585: goto B7585;
      7590: goto B7590;
      7591: goto B7591;
      7598: goto B7598;
      7608: goto B7608;
      7615: goto B7615;
    else D.Trap('invalid continuation') end;
  B7558:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+46)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v4 >= v7);
    if v8=0 then begin D.Step(7591); goto B7591 end else begin D.Step(7574); goto B7574 end;
  B7574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 <= v6);
    if v7=0 then begin D.Step(7591); goto B7591 end else begin D.Step(7585); goto B7585 end;
  B7585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7590;
    D.Enter(131,v2);
    Exit;
  B7590:
    D.ReturnFrame();
    Exit;
  B7591:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7598;
    D.Enter(128,D.Frame^);
    Exit;
  B7598:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := -(1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7608;
    D.Enter(21,D.Frame^);
    Exit;
  B7608:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7615;
    D.Enter(128,D.Frame^);
    Exit;
  B7615:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine134;
  label B7616, B7640, B7648, B7680, B7689, B7700, B7705, B7715, B7727, B7738, B7744, B7745, B7748, B7777, B7793, B7798, B7806, B7810;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      7616: goto B7616;
      7640: goto B7640;
      7648: goto B7648;
      7680: goto B7680;
      7689: goto B7689;
      7700: goto B7700;
      7705: goto B7705;
      7715: goto B7715;
      7727: goto B7727;
      7738: goto B7738;
      7744: goto B7744;
      7745: goto B7745;
      7748: goto B7748;
      7777: goto B7777;
      7793: goto B7793;
      7798: goto B7798;
      7806: goto B7806;
      7810: goto B7810;
    else D.Trap('invalid continuation') end;
  B7616:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+47)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+46)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    D.ResultWord(0);
    PC := 7640;
    D.Invoke(D.Target(16),5);
    Exit;
  B7640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7648;
    D.Enter(128,D.Frame^);
    Exit;
  B7648:
    D.Words[D.Check(D.Frame^+7)] := 200;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v3)],2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    Dec(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (2));
    Inc(D.Words[D.Check(v7)],4);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (3));
    Inc(D.Words[D.Check(v9)],4);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7680;
    D.Enter(113,D.Frame^);
    Exit;
  B7680:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(7748); goto B7748 end else begin D.Step(7689); goto B7689 end;
  B7689:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v4 < v7);
    if v8=0 then begin D.Step(7748); goto B7748 end else begin D.Step(7700); goto B7700 end;
  B7700:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then begin D.Step(7748); goto B7748 end else begin D.Step(7705); goto B7705 end;
  B7705:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 7715;
    D.Enter(131,v6);
    Exit;
  B7715:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := LongInt(Int64(v6) + (11));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 7727;
    D.Enter(111,D.Frame^);
    Exit;
  B7727:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := v5 and (1);
    D.ResultWord(v2);
    if v6=0 then begin D.ResultWord(0); begin D.Step(7745); goto B7745 end end else begin D.Step(7738); goto B7738 end;
  B7738:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 7744;
    D.Enter(130,v3);
    Exit;
  B7744:
    v1 := D.Argument();
    D.RestoreValues(v1);
    begin D.Step(7745); goto B7745 end;
  B7745:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+8)] := v1;
    begin D.Step(7680); goto B7680 end;
  B7748:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v3)],2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    Dec(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (2));
    Inc(D.Words[D.Check(v7)],4);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (3));
    Inc(D.Words[D.Check(v9)],4);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 7777;
    D.Enter(113,D.Frame^);
    Exit;
  B7777:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+47)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+47)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(7798); goto B7798 end else begin D.Step(7793); goto B7793 end;
  B7793:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+47)] := v3;
    begin D.Step(7798); goto B7798 end;
  B7798:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7806;
    D.Enter(128,D.Frame^);
    Exit;
  B7806:
    D.ResultWord(1);
    PC := 7810;
    D.Invoke(D.Target(16),5);
    Exit;
  B7810:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine135;
  label B7811, B7831, B7867, B7880, B7906, B7915, B7924, B7936, B7941, B7950, B7980, B7984, B7995, B8003, B8012, B8025, B8029, B8042, B8050, B8053, B8055, B8076, B8085, B8115, B8119, B8130, B8138, B8143, B8152, B8159, B8172, B8174, B8181, B8188, B8195, B8203, B8215, B8223, B8224, B8232, B8236;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      7811: goto B7811;
      7831: goto B7831;
      7867: goto B7867;
      7880: goto B7880;
      7906: goto B7906;
      7915: goto B7915;
      7924: goto B7924;
      7936: goto B7936;
      7941: goto B7941;
      7950: goto B7950;
      7980: goto B7980;
      7984: goto B7984;
      7995: goto B7995;
      8003: goto B8003;
      8012: goto B8012;
      8025: goto B8025;
      8029: goto B8029;
      8042: goto B8042;
      8050: goto B8050;
      8053: goto B8053;
      8055: goto B8055;
      8076: goto B8076;
      8085: goto B8085;
      8115: goto B8115;
      8119: goto B8119;
      8130: goto B8130;
      8138: goto B8138;
      8143: goto B8143;
      8152: goto B8152;
      8159: goto B8159;
      8172: goto B8172;
      8174: goto B8174;
      8181: goto B8181;
      8188: goto B8188;
      8195: goto B8195;
      8203: goto B8203;
      8215: goto B8215;
      8223: goto B8223;
      8224: goto B8224;
      8232: goto B8232;
      8236: goto B8236;
    else D.Trap('invalid continuation') end;
  B7811:
    D.Reserve(12);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+14)] := v6;
    D.ResultWord(0);
    PC := 7831;
    D.Invoke(D.Target(16),5);
    Exit;
  B7831:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+47)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+46)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := LongInt(Int64(v9) + (12));
    D.ForwardWords(v8,v10,10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+0)] := 2;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(v16)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 7867;
    D.Enter(124,D.Frame^);
    Exit;
  B7867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(11)];
    v8 := D.Words[D.Global(9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 7880;
    D.Enter(125,D.Frame^);
    Exit;
  B7880:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Check(Int64(v2)+38);
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+41)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) - (4));
    D.Words[D.Check(Int64(v4)+3)] := v10;
    v11 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Global(15)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := Ord(v13 < v15);
    if v16=0 then begin D.Step(7915); goto B7915 end else begin D.Step(7906); goto B7906 end;
  B7906:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) - (4));
    D.Words[D.Global(15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    begin D.Step(7941); goto B7941 end;
  B7915:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(7936); goto B7936 end else begin D.Step(7924); goto B7924 end;
  B7924:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Global(15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    begin D.Step(7941); goto B7941 end;
  B7936:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (4));
    D.Words[D.Global(15)] := v3;
    begin D.Step(7941); goto B7941 end;
  B7941:
    v1 := D.Global(14);
    v2 := D.Global(15);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7950;
    D.Enter(109,D.Frame^);
    Exit;
  B7950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(15)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := LongInt(Int64(v10) - (v14));
    v16 := LongInt(Int64(v7) * (v15));
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v18) - (1));
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v16,v19,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v20;
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(7984); goto B7984 end else begin D.Step(7980); goto B7980 end;
  B7980:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(8003); goto B8003 end;
  B7984:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Ord(v1 > v7);
    if v8=0 then begin D.Step(8003); goto B8003 end else begin D.Step(7995); goto B7995 end;
  B7995:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(8003); goto B8003 end;
  B8003:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8012;
    D.Enter(124,D.Frame^);
    Exit;
  B8012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(9)];
    v8 := D.Words[D.Global(11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 8025;
    D.Enter(125,D.Frame^);
    Exit;
  B8025:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(8029); goto B8029 end;
  B8029:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := LongInt(Int64(v5) + (11));
    D.ResultWord(20);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 8042;
    D.Enter(111,D.Frame^);
    Exit;
  B8042:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8053); goto B8053 end end else begin D.Step(8050); goto B8050 end;
  B8050:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(8053); goto B8053 end;
  B8053:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8029); goto B8029 end else begin D.Step(8055); goto B8055 end;
  B8055:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) - (v3));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) - (v7));
    Inc(D.Words[D.Check(v5)],v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+11)];
    v12 := v11 and (1);
    v13 := Ord(v12=0);
    v14 := Ord(v13=0);
    if v14=0 then begin D.Step(8174); goto B8174 end else begin D.Step(8076); goto B8076 end;
  B8076:
    v1 := D.Global(14);
    v2 := D.Global(15);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8085;
    D.Enter(109,D.Frame^);
    Exit;
  B8085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(15)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := LongInt(Int64(v10) - (v14));
    v16 := LongInt(Int64(v7) * (v15));
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v18) - (1));
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v16,v19,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v20;
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(8119); goto B8119 end else begin D.Step(8115); goto B8115 end;
  B8115:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(8138); goto B8138 end;
  B8119:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Ord(v1 > v7);
    if v8=0 then begin D.Step(8138); goto B8138 end else begin D.Step(8130); goto B8130 end;
  B8130:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(8138); goto B8138 end;
  B8138:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(8025); goto B8025 end else begin D.Step(8143); goto B8143 end;
  B8143:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8152;
    D.Enter(124,D.Frame^);
    Exit;
  B8152:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8159;
    D.Enter(125,D.Frame^);
    Exit;
  B8159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(9)];
    v8 := D.Words[D.Global(11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 8172;
    D.Enter(125,D.Frame^);
    Exit;
  B8172:
    begin D.Step(8025); goto B8025 end;
  B8174:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8181;
    D.Enter(125,D.Frame^);
    Exit;
  B8181:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8188;
    D.Enter(125,D.Frame^);
    Exit;
  B8188:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+46)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(8223); goto B8223 end else begin D.Step(8195); goto B8195 end;
  B8195:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8203;
    D.Enter(128,D.Frame^);
    Exit;
  B8203:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) + (10));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 8215;
    D.Enter(21,D.Frame^);
    Exit;
  B8215:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8223;
    D.Enter(128,D.Frame^);
    Exit;
  B8223:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(8224); goto B8224 end;
  B8224:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8232;
    D.Invoke(D.Target(16),4);
    Exit;
  B8232:
    D.ResultWord(1);
    PC := 8236;
    D.Invoke(D.Target(16),5);
    Exit;
  B8236:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine133;
  label B8237, B8249, B8251, B8258, B8265, B8267, B8273, B8275, B8287, B8295, B8297, B8303, B8305, B8313, B8315, B8317, B8323, B8325, B8331, B8337, B8339, B8341, B8347, B8349, B8363, B8367, B8369, B8376, B8383, B8385, B8392, B8396, B8398, B8405, B8412;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8237: goto B8237;
      8249: goto B8249;
      8251: goto B8251;
      8258: goto B8258;
      8265: goto B8265;
      8267: goto B8267;
      8273: goto B8273;
      8275: goto B8275;
      8287: goto B8287;
      8295: goto B8295;
      8297: goto B8297;
      8303: goto B8303;
      8305: goto B8305;
      8313: goto B8313;
      8315: goto B8315;
      8317: goto B8317;
      8323: goto B8323;
      8325: goto B8325;
      8331: goto B8331;
      8337: goto B8337;
      8339: goto B8339;
      8341: goto B8341;
      8347: goto B8347;
      8349: goto B8349;
      8363: goto B8363;
      8367: goto B8367;
      8369: goto B8369;
      8376: goto B8376;
      8383: goto B8383;
      8385: goto B8385;
      8392: goto B8392;
      8396: goto B8396;
      8398: goto B8398;
      8405: goto B8405;
      8412: goto B8412;
    else D.Trap('invalid continuation') end;
  B8237:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Check(Int64(v2)+34);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 8249;
    D.Enter(130,v4);
    Exit;
  B8249:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8267); goto B8267 end else begin D.Step(8251); goto B8251 end;
  B8251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(8267); goto B8267 end else begin D.Step(8258); goto B8258 end;
  B8258:
    v1 := -(1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+34);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 8265;
    D.Enter(134,D.Frame^);
    Exit;
  B8265:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+42);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 8273;
    D.Enter(130,v3);
    Exit;
  B8273:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8297); goto B8297 end else begin D.Step(8275); goto B8275 end;
  B8275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(8297); goto B8297 end else begin D.Step(8287); goto B8287 end;
  B8287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+48)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+42);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8295;
    D.Enter(134,D.Frame^);
    Exit;
  B8295:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+38);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 8303;
    D.Enter(130,v3);
    Exit;
  B8303:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8317); goto B8317 end else begin D.Step(8305); goto B8305 end;
  B8305:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(8317); goto B8317 end else begin D.Step(8313); goto B8313 end;
  B8313:
    PC := 8315;
    D.Enter(135,D.Frame^);
    Exit;
  B8315:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+30);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 8323;
    D.Enter(130,v3);
    Exit;
  B8323:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8331); goto B8331 end else begin D.Step(8325); goto B8325 end;
  B8325:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+50)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 8337;
    D.Enter(130,v3);
    Exit;
  B8337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8341); goto B8341 end else begin D.Step(8339); goto B8339 end;
  B8339:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+49)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8349); goto B8349 end else begin D.Step(8347); goto B8347 end;
  B8347:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+29);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+49)];
    v6 := v5 and (4);
    D.ResultWord(v4);
    if v6=0 then begin D.ResultWord(0); begin D.Step(8367); goto B8367 end end else begin D.Step(8363); goto B8363 end;
  B8363:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(8367); goto B8367 end;
  B8367:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8412); goto B8412 end end else begin D.Step(8369); goto B8369 end;
  B8369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+49)];
    v3 := v2 and (8);
    if v3=0 then begin D.ResultWord(0); begin D.Step(8383); goto B8383 end end else begin D.Step(8376); goto B8376 end;
  B8376:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(8383); goto B8383 end;
  B8383:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8412); goto B8412 end end else begin D.Step(8385); goto B8385 end;
  B8385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+49)];
    v3 := v2 and (2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(8396); goto B8396 end end else begin D.Step(8392); goto B8392 end;
  B8392:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(8396); goto B8396 end;
  B8396:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8412); goto B8412 end end else begin D.Step(8398); goto B8398 end;
  B8398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+49)];
    v3 := v2 and (1);
    if v3=0 then begin D.ResultWord(0); begin D.Step(8412); goto B8412 end end else begin D.Step(8405); goto B8405 end;
  B8405:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(8412); goto B8412 end;
  B8412:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+50)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+50)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine137;
  label B8418, B8431, B8435, B8437, B8442, B8451, B8453, B8454, B8463, B8464, B8483, B8485, B8490, B8503, B8513, B8514, B8519, B8534, B8544, B8545, B8553, B8562, B8573, B8578, B8588, B8593, B8598, B8610, B8620, B8629, B8637, B8650, B8662, B8671, B8679, B8687;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8418: goto B8418;
      8431: goto B8431;
      8435: goto B8435;
      8437: goto B8437;
      8442: goto B8442;
      8451: goto B8451;
      8453: goto B8453;
      8454: goto B8454;
      8463: goto B8463;
      8464: goto B8464;
      8483: goto B8483;
      8485: goto B8485;
      8490: goto B8490;
      8503: goto B8503;
      8513: goto B8513;
      8514: goto B8514;
      8519: goto B8519;
      8534: goto B8534;
      8544: goto B8544;
      8545: goto B8545;
      8553: goto B8553;
      8562: goto B8562;
      8573: goto B8573;
      8578: goto B8578;
      8588: goto B8588;
      8593: goto B8593;
      8598: goto B8598;
      8610: goto B8610;
      8620: goto B8620;
      8629: goto B8629;
      8637: goto B8637;
      8650: goto B8650;
      8662: goto B8662;
      8671: goto B8671;
      8679: goto B8679;
      8687: goto B8687;
    else D.Trap('invalid continuation') end;
  B8418:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.ResultWord(0); begin D.Step(8435); goto B8435 end end else begin D.Step(8431); goto B8431 end;
  B8431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(8435); goto B8435 end;
  B8435:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8451); goto B8451 end end else begin D.Step(8437); goto B8437 end;
  B8437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8454); goto B8454 end else begin D.Step(8442); goto B8442 end;
  B8442:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := Ord(v2 = v6);
    D.ResultWord(v7);
    begin D.Step(8451); goto B8451 end;
  B8451:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8454); goto B8454 end else begin D.Step(8453); goto B8453 end;
  B8453:
    D.ReturnFrame();
    Exit;
  B8454:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+48)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(8464); goto B8464 end else begin D.Step(8463); goto B8463 end;
  B8463:
    D.ReturnFrame();
    Exit;
  B8464:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+48)];
    v8 := LongInt(Int64(v7) - (2));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := Ord(v8 <= 0);
    if v9=0 then begin D.Step(8485); goto B8485 end else begin D.Step(8483); goto B8483 end;
  B8483:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(8485); goto B8485 end;
  B8485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8514); goto B8514 end else begin D.Step(8490); goto B8490 end;
  B8490:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+46)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord(v4 >= v7);
    if v8=0 then begin D.Step(8514); goto B8514 end else begin D.Step(8503); goto B8503 end;
  B8503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 8513;
    D.Enter(131,v6);
    Exit;
  B8513:
    D.ReturnFrame();
    Exit;
  B8514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8545); goto B8545 end else begin D.Step(8519); goto B8519 end;
  B8519:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+46)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+48)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := Ord(v4 <= v9);
    if v10=0 then begin D.Step(8545); goto B8545 end else begin D.Step(8534); goto B8534 end;
  B8534:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 8544;
    D.Enter(131,v6);
    Exit;
  B8544:
    D.ReturnFrame();
    Exit;
  B8545:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8553;
    D.Enter(128,D.Frame^);
    Exit;
  B8553:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(8593); goto B8593 end else begin D.Step(8562); goto B8562 end;
  B8562:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v4 < v7);
    if v8=0 then begin D.Step(8593); goto B8593 end else begin D.Step(8573); goto B8573 end;
  B8573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(8593); goto B8593 end else begin D.Step(8578); goto B8578 end;
  B8578:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 8588;
    D.Enter(131,v6);
    Exit;
  B8588:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(8553); goto B8553 end;
  B8593:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8610); goto B8610 end else begin D.Step(8598); goto B8598 end;
  B8598:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v1)+47)] := v6;
    begin D.Step(8620); goto B8620 end;
  B8610:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v1)+47)] := v6;
    begin D.Step(8620); goto B8620 end;
  B8620:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(8637); goto B8637 end else begin D.Step(8629); goto B8629 end;
  B8629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    D.Words[D.Check(Int64(v1)+47)] := v2;
    begin D.Step(8662); goto B8662 end;
  B8637:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+46)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+48)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    if v8=0 then begin D.Step(8662); goto B8662 end else begin D.Step(8650); goto B8650 end;
  B8650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v1)+47)] := v6;
    begin D.Step(8662); goto B8662 end;
  B8662:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v2 >= v5);
    if v6=0 then begin D.Step(8679); goto B8679 end else begin D.Step(8671); goto B8671 end;
  B8671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v1)+47)] := v5;
    begin D.Step(8679); goto B8679 end;
  B8679:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+47)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8687;
    D.Enter(128,D.Frame^);
    Exit;
  B8687:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine136;
  label B8688, B8698, B8715, B8717, B8721, B8723, B8736, B8738, B8742, B8744, B8753, B8756, B8758, B8764, B8770, B8784, B8793, B8795, B8803, B8817, B8826, B8828, B8842, B8856, B8860, B8862, B8867, B8869, B8875, B8880, B8882, B8886, B8888, B8900, B8908, B8910, B8917, B8919, B8920, B8926, B8928, B8943, B8953;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8688: goto B8688;
      8698: goto B8698;
      8715: goto B8715;
      8717: goto B8717;
      8721: goto B8721;
      8723: goto B8723;
      8736: goto B8736;
      8738: goto B8738;
      8742: goto B8742;
      8744: goto B8744;
      8753: goto B8753;
      8756: goto B8756;
      8758: goto B8758;
      8764: goto B8764;
      8770: goto B8770;
      8784: goto B8784;
      8793: goto B8793;
      8795: goto B8795;
      8803: goto B8803;
      8817: goto B8817;
      8826: goto B8826;
      8828: goto B8828;
      8842: goto B8842;
      8856: goto B8856;
      8860: goto B8860;
      8862: goto B8862;
      8867: goto B8867;
      8869: goto B8869;
      8875: goto B8875;
      8880: goto B8880;
      8882: goto B8882;
      8886: goto B8886;
      8888: goto B8888;
      8900: goto B8900;
      8908: goto B8908;
      8910: goto B8910;
      8917: goto B8917;
      8919: goto B8919;
      8920: goto B8920;
      8926: goto B8926;
      8928: goto B8928;
      8943: goto B8943;
      8953: goto B8953;
    else D.Trap('invalid continuation') end;
  B8688:
    D.Reserve(3);
    v1 := D.Pool()+17;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 8698;
    D.Invoke(D.Target(16),5);
    Exit;
  B8698:
    D.Words[D.Global(30)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(Int64(v2)+4)];
    v5 := D.Words[D.Global(12)];
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8715;
    D.Enter(99,D.Frame^);
    Exit;
  B8715:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8723); goto B8723 end else begin D.Step(8717); goto B8717 end;
  B8717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8721;
    D.Enter(132,v2);
    Exit;
  B8721:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8723:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v1)+6)];
    v4 := D.Words[D.Global(12)];
    v5 := v4 and not (32);
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8736;
    D.Enter(99,D.Frame^);
    Exit;
  B8736:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8744); goto B8744 end else begin D.Step(8738); goto B8738 end;
  B8738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8742;
    D.Enter(132,v2);
    Exit;
  B8742:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8744:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=122));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(8919); goto B8919 end else begin D.Step(8753); goto B8753 end;
  B8753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8756:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+50)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8784); goto B8784 end else begin D.Step(8770); goto B8770 end;
  B8770:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := 1 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(Int64(v1)+50)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+50)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B8784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 8793;
    D.Enter(131,v4);
    Exit;
  B8793:
    begin D.Step(8920); goto B8920 end;
  B8795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(8817); goto B8817 end else begin D.Step(8803); goto B8803 end;
  B8803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := 2 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(Int64(v1)+50)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+50)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B8817:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+47)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 8826;
    D.Enter(131,v4);
    Exit;
  B8826:
    begin D.Step(8920); goto B8920 end;
  B8828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := 8 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(Int64(v1)+50)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+50)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B8842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+49)];
    v4 := 4 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(Int64(v1)+50)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+50)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B8856:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 8860;
    D.Enter(137,D.Frame^);
    Exit;
  B8860:
    begin D.Step(8920); goto B8920 end;
  B8862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+48)];
    D.ResultWord(v2);
    PC := 8867;
    D.Enter(137,D.Frame^);
    Exit;
  B8867:
    begin D.Step(8920); goto B8920 end;
  B8869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8882); goto B8882 end else begin D.Step(8875); goto B8875 end;
  B8875:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8880;
    D.Enter(131,v1);
    Exit;
  B8880:
    begin D.Step(8920); goto B8920 end;
  B8882:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 8886;
    D.Enter(132,v1);
    Exit;
  B8886:
    begin D.Step(8920); goto B8920 end;
  B8888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+48)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(8910); goto B8910 end else begin D.Step(8900); goto B8900 end;
  B8900:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 8908;
    D.Enter(131,v4);
    Exit;
  B8908:
    begin D.Step(8920); goto B8920 end;
  B8910:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 8917;
    D.Enter(132,v4);
    Exit;
  B8917:
    begin D.Step(8920); goto B8920 end;
  B8919:
    v1 := D.Argument();
    begin D.Step(8920); goto B8920 end;
  B8920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 8926;
    D.Enter(130,v3);
    Exit;
  B8926:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8953); goto B8953 end else begin D.Step(8928); goto B8928 end;
  B8928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+47)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+46)];
    v9 := LongInt(Int64(v6) - (v8));
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 8943;
    D.Enter(127,D.Frame^);
    Exit;
  B8943:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Global(15)] := v9;
    begin D.Step(8953); goto B8953 end;
  B8953:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B8955, B8963, B8969, B8971, B8973, B8974, B8981, B8983, B8984, B9011, B9014, B9018, B9019, B9055, B9079, B9090, B9098, B9107, B9112, B9117, B9122, B9127, B9130, B9132, B9133, B9135, B9137, B9140, B9147, B9153, B9156, B9164, B9168, B9172, B9179, B9182, B9184, B9187, B9192, B9195, B9197, B9203, B9205, B9244, B9248, B9252, B9257, B9260, B9262, B9264, B9268, B9275, B9281, B9291, B9296, B9301, B9310, B9312, B9318, B9328, B9334, B9337;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      8955: goto B8955;
      8963: goto B8963;
      8969: goto B8969;
      8971: goto B8971;
      8973: goto B8973;
      8974: goto B8974;
      8981: goto B8981;
      8983: goto B8983;
      8984: goto B8984;
      9011: goto B9011;
      9014: goto B9014;
      9018: goto B9018;
      9019: goto B9019;
      9055: goto B9055;
      9079: goto B9079;
      9090: goto B9090;
      9098: goto B9098;
      9107: goto B9107;
      9112: goto B9112;
      9117: goto B9117;
      9122: goto B9122;
      9127: goto B9127;
      9130: goto B9130;
      9132: goto B9132;
      9133: goto B9133;
      9135: goto B9135;
      9137: goto B9137;
      9140: goto B9140;
      9147: goto B9147;
      9153: goto B9153;
      9156: goto B9156;
      9164: goto B9164;
      9168: goto B9168;
      9172: goto B9172;
      9179: goto B9179;
      9182: goto B9182;
      9184: goto B9184;
      9187: goto B9187;
      9192: goto B9192;
      9195: goto B9195;
      9197: goto B9197;
      9203: goto B9203;
      9205: goto B9205;
      9244: goto B9244;
      9248: goto B9248;
      9252: goto B9252;
      9257: goto B9257;
      9260: goto B9260;
      9262: goto B9262;
      9264: goto B9264;
      9268: goto B9268;
      9275: goto B9275;
      9281: goto B9281;
      9291: goto B9291;
      9296: goto B9296;
      9301: goto B9301;
      9310: goto B9310;
      9312: goto B9312;
      9318: goto B9318;
      9328: goto B9328;
      9334: goto B9334;
      9337: goto B9337;
    else D.Trap('invalid continuation') end;
  B8955:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8969); goto B8969 end end else begin D.Step(8963); goto B8963 end;
  B8963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8969); goto B8969 end;
  B8969:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8974); goto B8974 end else begin D.Step(8971); goto B8971 end;
  B8971:
    PC := 8973;
    D.Enter(93,D.Frame^);
    Exit;
  B8973:
    D.ReturnFrame();
    Exit;
  B8974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8984); goto B8984 end else begin D.Step(8981); goto B8981 end;
  B8981:
    PC := 8983;
    D.Enter(95,D.Frame^);
    Exit;
  B8983:
    D.ReturnFrame();
    Exit;
  B8984:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Global(30)] := 0;
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    if v8=0 then begin D.Step(9014); goto B9014 end else begin D.Step(9011); goto B9011 end;
  B9011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9014;
    D.Enter(24,D.Frame^);
    Exit;
  B9014:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9019); goto B9019 end else begin D.Step(9018); goto B9018 end;
  B9018:
    D.ReturnFrame();
    Exit;
  B9019:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := SarLongInt(v5,1 and 31);
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v7) + (v10));
    D.Words[D.Global(14)] := v11;
    v12 := D.Words[D.Check(D.Frame^+16)];
    v13 := D.Words[D.Check(Int64(v12)+17)];
    D.ResultWord(v13);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+16)];
    v16 := D.Words[D.Check(Int64(v15)+47)];
    v17 := D.Words[D.Check(D.Frame^+16)];
    v18 := D.Words[D.Check(Int64(v17)+46)];
    v19 := LongInt(Int64(v16) - (v18));
    D.ResultWord(v14);
    D.ResultWord(v19);
    PC := 9055;
    D.Enter(127,D.Frame^);
    Exit;
  B9055:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v9) + (v12));
    D.Words[D.Global(15)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+16)];
    v16 := D.Words[D.Check(Int64(v15)+47)];
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 9079;
    D.Enter(128,D.Frame^);
    Exit;
  B9079:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+50)] := 0;
    begin D.Step(9090); goto B9090 end;
  B9090:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    PC := 9098;
    D.Enter(104,D.Frame^);
    Exit;
  B9098:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9107;
    D.Enter(111,D.Frame^);
    Exit;
  B9107:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9133); goto B9133 end end else begin D.Step(9112); goto B9112 end;
  B9112:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9133); goto B9133 end end else begin D.Step(9117); goto B9117 end;
  B9117:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9133); goto B9133 end end else begin D.Step(9122); goto B9122 end;
  B9122:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9133); goto B9133 end end else begin D.Step(9127); goto B9127 end;
  B9127:
    v1 := D.Words[D.Global(12)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9133); goto B9133 end end else begin D.Step(9130); goto B9130 end;
  B9130:
    PC := 9132;
    D.Enter(105,D.Frame^);
    Exit;
  B9132:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(9133); goto B9133 end;
  B9133:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9098); goto B9098 end else begin D.Step(9135); goto B9135 end;
  B9135:
    PC := 9137;
    D.Enter(105,D.Frame^);
    Exit;
  B9137:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9147); goto B9147 end else begin D.Step(9140); goto B9140 end;
  B9140:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+50)] := 1;
    begin D.Step(9264); goto B9264 end;
  B9147:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(9156); goto B9156 end end else begin D.Step(9153); goto B9153 end;
  B9153:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 and (1);
    D.ResultWord(v2);
    begin D.Step(9156); goto B9156 end;
  B9156:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Global(20)];
    v4 := v2 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(9168); goto B9168 end end else begin D.Step(9164); goto B9164 end;
  B9164:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(20)];
    v3 := v1 and (v2);
    D.ResultWord(v3);
    begin D.Step(9168); goto B9168 end;
  B9168:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(9179); goto B9179 end else begin D.Step(9172); goto B9172 end;
  B9172:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+50)] := 1;
    begin D.Step(9264); goto B9264 end;
  B9179:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(9187); goto B9187 end else begin D.Step(9182); goto B9182 end;
  B9182:
    PC := 9184;
    D.Enter(133,D.Frame^);
    Exit;
  B9184:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9264); goto B9264 end else begin D.Step(9187); goto B9187 end;
  B9187:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9195); goto B9195 end end else begin D.Step(9192); goto B9192 end;
  B9192:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(9195); goto B9195 end;
  B9195:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9257); goto B9257 end else begin D.Step(9197); goto B9197 end;
  B9197:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    PC := 9203;
    D.Enter(130,D.Frame^);
    Exit;
  B9203:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9257); goto B9257 end else begin D.Step(9205); goto B9205 end;
  B9205:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+46)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+17)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v9) - (v12));
    v14 := LongInt(Int64(v5) - (v13));
    v15 := D.Words[D.Check(D.Frame^+16)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(Int64(v16)+1)];
    if v17=0 then D.Trap('division by zero');
    v18 := KronosDivide(v14,v17,kdDiv);
    v19 := LongInt(Int64(v2) + (v18));
    D.Words[D.Check(D.Frame^+15)] := v19;
    v20 := D.Words[D.Check(D.Frame^+16)];
    v21 := D.Words[D.Check(Int64(v20)+47)];
    v22 := Ord(v19 <> v21);
    if v22=0 then begin D.Step(9257); goto B9257 end else begin D.Step(9244); goto B9244 end;
  B9244:
    D.ResultWord(0);
    PC := 9248;
    D.Invoke(D.Target(16),5);
    Exit;
  B9248:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9252;
    D.Enter(131,D.Frame^);
    Exit;
  B9252:
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    PC := 9257;
    D.Invoke(D.Target(16),5);
    Exit;
  B9257:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(9090); goto B9090 end else begin D.Step(9260); goto B9260 end;
  B9260:
    PC := 9262;
    D.Enter(136,D.Frame^);
    Exit;
  B9262:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9090); goto B9090 end else begin D.Step(9264); goto B9264 end;
  B9264:
    D.ResultWord(0);
    PC := 9268;
    D.Invoke(D.Target(16),5);
    Exit;
  B9268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+47)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 9275;
    D.Enter(128,D.Frame^);
    Exit;
  B9275:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+50)];
    if v2=0 then begin D.Step(9291); goto B9291 end else begin D.Step(9281); goto B9281 end;
  B9281:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Check(Int64(v3)+30);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 9291;
    D.Enter(114,D.Frame^);
    Exit;
  B9291:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Global(30)] := 0;
    begin D.Step(9296); goto B9296 end;
  B9296:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(9312); goto B9312 end else begin D.Step(9301); goto B9301 end;
  B9301:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9310;
    D.Enter(111,D.Frame^);
    Exit;
  B9310:
    begin D.Step(9296); goto B9296 end;
  B9312:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+50)];
    if v2=0 then begin D.Step(9328); goto B9328 end else begin D.Step(9318); goto B9318 end;
  B9318:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Check(Int64(v3)+30);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 9328;
    D.Enter(114,D.Frame^);
    Exit;
  B9328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(30)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=0 then begin D.Step(9337); goto B9337 end else begin D.Step(9334); goto B9334 end;
  B9334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9337;
    D.Enter(25,D.Frame^);
    Exit;
  B9337:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B9338, B9344, B9350, B9352, B9354;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9338: goto B9338;
      9344: goto B9344;
      9350: goto B9350;
      9352: goto B9352;
      9354: goto B9354;
    else D.Trap('invalid continuation') end;
  B9338:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9350); goto B9350 end end else begin D.Step(9344); goto B9344 end;
  B9344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9350); goto B9350 end;
  B9350:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9354); goto B9354 end else begin D.Step(9352); goto B9352 end;
  B9352:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+50)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B9360, B9366, B9372, B9374, B9377;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9360: goto B9360;
      9366: goto B9366;
      9372: goto B9372;
      9374: goto B9374;
      9377: goto B9377;
    else D.Trap('invalid continuation') end;
  B9360:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9372); goto B9372 end end else begin D.Step(9366); goto B9366 end;
  B9366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9372); goto B9372 end;
  B9372:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9377); goto B9377 end else begin D.Step(9374); goto B9374 end;
  B9374:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B9377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+47)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B9382, B9389, B9396, B9398, B9400, B9401, B9410, B9417, B9419, B9421, B9422;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      9382: goto B9382;
      9389: goto B9389;
      9396: goto B9396;
      9398: goto B9398;
      9400: goto B9400;
      9401: goto B9401;
      9410: goto B9410;
      9417: goto B9417;
      9419: goto B9419;
      9421: goto B9421;
      9422: goto B9422;
    else D.Trap('invalid continuation') end;
  B9382:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9396); goto B9396 end end else begin D.Step(9389); goto B9389 end;
  B9389:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9396); goto B9396 end;
  B9396:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9401); goto B9401 end else begin D.Step(9398); goto B9398 end;
  B9398:
    PC := 9400;
    D.Enter(93,D.Frame^);
    Exit;
  B9400:
    D.ReturnFrame();
    Exit;
  B9401:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9417); goto B9417 end end else begin D.Step(9410); goto B9410 end;
  B9410:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+25)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(9417); goto B9417 end;
  B9417:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9422); goto B9422 end else begin D.Step(9419); goto B9419 end;
  B9419:
    PC := 9421;
    D.Enter(95,D.Frame^);
    Exit;
  B9421:
    D.ReturnFrame();
    Exit;
  B9422:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+22);
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^-3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Check(Int64(v5)+34);
    D.ForwardWords(v4,v6,4);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^-3)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Check(Int64(v8)+26);
    D.ForwardWords(v7,v9,4);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^-3)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Check(Int64(v11)+42);
    D.ForwardWords(v10,v12,4);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^-3)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Check(Int64(v14)+30);
    D.ForwardWords(v13,v15,4);
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^-3)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Check(Int64(v17)+38);
    D.ForwardWords(v16,v18,4);
    v19 := D.Words[D.Check(D.Frame^-1)];
    v20 := D.Words[D.Check(D.Frame^-3)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Check(Int64(v20)+16);
    D.ForwardWords(v19,v21,4);
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B9483, B9492, B9498, B9500, B9502, B9503;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9483: goto B9483;
      9492: goto B9492;
      9498: goto B9498;
      9500: goto B9500;
      9502: goto B9502;
      9503: goto B9503;
    else D.Trap('invalid continuation') end;
  B9483:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(9498); goto B9498 end end else begin D.Step(9492); goto B9492 end;
  B9492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(9498); goto B9498 end;
  B9498:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9503); goto B9503 end else begin D.Step(9500); goto B9500 end;
  B9500:
    PC := 9502;
    D.Enter(93,D.Frame^);
    Exit;
  B9502:
    D.ReturnFrame();
    Exit;
  B9503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine138;
  label B9509, B9551;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      9509: goto B9509;
      9551: goto B9551;
    else D.Trap('invalid continuation') end;
  B9509:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+29);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := SarLongInt(v11,1 and 31);
    v13 := LongInt(Int64(v9) + (v12));
    D.Words[D.Check(Int64(v6)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := SarLongInt(v17,2 and 31);
    v19 := LongInt(Int64(v15) + (v18));
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 9551;
    D.Enter(16,D.Frame^);
    Exit;
  B9551:
    D.Release(2);
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine140;
  label B9558, B9571, B9573, B9578, B9586, B9588, B9598, B9601, B9603, B9608, B9617, B9619, B9624, B9633, B9635, B9641, B9650, B9652;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9558: goto B9558;
      9571: goto B9571;
      9573: goto B9573;
      9578: goto B9578;
      9586: goto B9586;
      9588: goto B9588;
      9598: goto B9598;
      9601: goto B9601;
      9603: goto B9603;
      9608: goto B9608;
      9617: goto B9617;
      9619: goto B9619;
      9624: goto B9624;
      9633: goto B9633;
      9635: goto B9635;
      9641: goto B9641;
      9650: goto B9650;
      9652: goto B9652;
    else D.Trap('invalid continuation') end;
  B9558:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+140;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(9573); goto B9573 end else begin D.Step(9571); goto B9571 end;
  B9571:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(9588); goto B9588 end else begin D.Step(9578); goto B9578 end;
  B9578:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (1);
    if v4=0 then begin D.Step(9588); goto B9588 end else begin D.Step(9586); goto B9586 end;
  B9586:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9588:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 9598;
    D.Invoke(D.Target(12),3);
    Exit;
  B9598:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9603); goto B9603 end else begin D.Step(9601); goto B9601 end;
  B9601:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(9619); goto B9619 end else begin D.Step(9608); goto B9608 end;
  B9608:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (4);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(9619); goto B9619 end else begin D.Step(9617); goto B9617 end;
  B9617:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(9635); goto B9635 end else begin D.Step(9624); goto B9624 end;
  B9624:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (8);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(9635); goto B9635 end else begin D.Step(9633); goto B9633 end;
  B9633:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9652); goto B9652 end else begin D.Step(9641); goto B9641 end;
  B9641:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 and (2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(9652); goto B9652 end else begin D.Step(9650); goto B9650 end;
  B9650:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9652:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine139;
  label B9654, B9674, B9680, B9690, B9691, B9697, B9700, B9715, B9725, B9750, B9756, B9762, B9772, B9773, B9782, B9792, B9794, B9800, B9802, B9807, B9813, B9823, B9824, B9829, B9835, B9845, B9846, B9861, B9865, B9866, B9878, B9905, B9917, B9921, B9922, B9934, B9950, B9962, B9978, B9982, B9983, B9992, B9998, B10004, B10014, B10015, B10029, B10060, B10070, B10072, B10078, B10080, B10086, B10120, B10125, B10131, B10141, B10142, B10147, B10153, B10163, B10164, B10171, B10213, B10218, B10220, B10226, B10241, B10246, B10252, B10255, B10265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      9654: goto B9654;
      9674: goto B9674;
      9680: goto B9680;
      9690: goto B9690;
      9691: goto B9691;
      9697: goto B9697;
      9700: goto B9700;
      9715: goto B9715;
      9725: goto B9725;
      9750: goto B9750;
      9756: goto B9756;
      9762: goto B9762;
      9772: goto B9772;
      9773: goto B9773;
      9782: goto B9782;
      9792: goto B9792;
      9794: goto B9794;
      9800: goto B9800;
      9802: goto B9802;
      9807: goto B9807;
      9813: goto B9813;
      9823: goto B9823;
      9824: goto B9824;
      9829: goto B9829;
      9835: goto B9835;
      9845: goto B9845;
      9846: goto B9846;
      9861: goto B9861;
      9865: goto B9865;
      9866: goto B9866;
      9878: goto B9878;
      9905: goto B9905;
      9917: goto B9917;
      9921: goto B9921;
      9922: goto B9922;
      9934: goto B9934;
      9950: goto B9950;
      9962: goto B9962;
      9978: goto B9978;
      9982: goto B9982;
      9983: goto B9983;
      9992: goto B9992;
      9998: goto B9998;
      10004: goto B10004;
      10014: goto B10014;
      10015: goto B10015;
      10029: goto B10029;
      10060: goto B10060;
      10070: goto B10070;
      10072: goto B10072;
      10078: goto B10078;
      10080: goto B10080;
      10086: goto B10086;
      10120: goto B10120;
      10125: goto B10125;
      10131: goto B10131;
      10141: goto B10141;
      10142: goto B10142;
      10147: goto B10147;
      10153: goto B10153;
      10163: goto B10163;
      10164: goto B10164;
      10171: goto B10171;
      10213: goto B10213;
      10218: goto B10218;
      10220: goto B10220;
      10226: goto B10226;
      10241: goto B10241;
      10246: goto B10246;
      10252: goto B10252;
      10255: goto B10255;
      10265: goto B10265;
    else D.Trap('invalid continuation') end;
  B9654:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(v6);
    PC := 9674;
    D.Invoke(D.Target(4),24);
    Exit;
  B9674:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9691); goto B9691 end else begin D.Step(9680); goto B9680 end;
  B9680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+141;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9690;
    D.Enter(138,D.Frame^);
    Exit;
  B9690:
    D.ReturnFrame();
    Exit;
  B9691:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(9700); goto B9700 end else begin D.Step(9697); goto B9697 end;
  B9697:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B9700:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+145;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+47)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(9750); goto B9750 end else begin D.Step(9715); goto B9715 end;
  B9715:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(9750); goto B9750 end else begin D.Step(9725); goto B9725 end;
  B9725:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+47)];
    v7 := D.Check(v3);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(v6) + (v6));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Int64(v12) + (4));
    v14 := SarLongInt(v13,2 and 31);
    D.ForwardWords(v1,v11,v14);
    begin D.Step(9750); goto B9750 end;
  B9750:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9756;
    D.Invoke(D.Target(4),64);
    Exit;
  B9756:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9773); goto B9773 end else begin D.Step(9762); goto B9762 end;
  B9762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+146;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9772;
    D.Enter(138,D.Frame^);
    Exit;
  B9772:
    D.ReturnFrame();
    Exit;
  B9773:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := 1 and (v2);
    v4 := Ord(v3 <> 0);
    v5 := LongInt(Int64(0) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(9782); goto B9782 end;
  B9782:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 9792;
    D.Invoke(D.Target(4),65);
    Exit;
  B9792:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9807); goto B9807 end else begin D.Step(9794); goto B9794 end;
  B9794:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 9800;
    D.Enter(140,D.Frame^);
    Exit;
  B9800:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9782); goto B9782 end else begin D.Step(9802); goto B9802 end;
  B9802:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(9782); goto B9782 end;
  B9807:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9824); goto B9824 end else begin D.Step(9813); goto B9813 end;
  B9813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+150;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9823;
    D.Enter(138,D.Frame^);
    Exit;
  B9823:
    D.ReturnFrame();
    Exit;
  B9824:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 9829;
    D.Invoke(D.Target(4),67);
    Exit;
  B9829:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9846); goto B9846 end else begin D.Step(9835); goto B9835 end;
  B9835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+154;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9845;
    D.Enter(138,D.Frame^);
    Exit;
  B9845:
    D.ReturnFrame();
    Exit;
  B9846:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(8);
    PC := 9861;
    D.Enter(97,D.Frame^);
    Exit;
  B9861:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9866); goto B9866 end else begin D.Step(9865); goto B9865 end;
  B9865:
    D.ReturnFrame();
    Exit;
  B9866:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(9905); goto B9905 end else begin D.Step(9878); goto B9878 end;
  B9878:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(9878); goto B9878 end else begin D.Step(9905); goto B9905 end;
  B9905:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 9917;
    D.Enter(97,D.Frame^);
    Exit;
  B9917:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9922); goto B9922 end else begin D.Step(9921); goto B9921 end;
  B9921:
    D.ReturnFrame();
    Exit;
  B9922:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(9950); goto B9950 end else begin D.Step(9934); goto B9934 end;
  B9934:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(9934); goto B9934 end else begin D.Step(9950); goto B9950 end;
  B9950:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(9992); goto B9992 end else begin D.Step(9962); goto B9962 end;
  B9962:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(32);
    D.ResultWord(1);
    PC := 9978;
    D.Enter(97,D.Frame^);
    Exit;
  B9978:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9983); goto B9983 end else begin D.Step(9982); goto B9982 end;
  B9982:
    D.ReturnFrame();
    Exit;
  B9983:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9962); goto B9962 end else begin D.Step(9992); goto B9992 end;
  B9992:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 9998;
    D.Invoke(D.Target(4),64);
    Exit;
  B9998:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10015); goto B10015 end else begin D.Step(10004); goto B10004 end;
  B10004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+158;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10014;
    D.Enter(138,D.Frame^);
    Exit;
  B10014:
    D.ReturnFrame();
    Exit;
  B10015:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := 1 and (v2);
    v4 := Ord(v3 <> 0);
    v5 := LongInt(Int64(0) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(10060); goto B10060 end else begin D.Step(10029); goto B10029 end;
  B10029:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    v9 := D.Pool()+162;
    if (2<0) or (2>v8) then D.Trap('range');
    v10 := LongInt(Int64(2) + (4));
    v11 := SarLongInt(v10,2 and 31);
    D.ForwardWords(v7,v9,v11);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := LongInt(Int64(v12) + (8));
    v14 := D.Check(v13);
    if (0<0) or (0>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    D.Bytes[D.ByteIndex(v15,0)] := Byte(0);
    begin D.Step(10060); goto B10060 end;
  B10060:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 10070;
    D.Invoke(D.Target(4),65);
    Exit;
  B10070:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10125); goto B10125 end else begin D.Step(10072); goto B10072 end;
  B10072:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 10078;
    D.Enter(140,D.Frame^);
    Exit;
  B10078:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10060); goto B10060 end else begin D.Step(10080); goto B10080 end;
  B10080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(10120); goto B10120 end else begin D.Step(10086); goto B10086 end;
  B10086:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (31<0) or (31>v9) then D.Trap('range');
    v11 := LongInt(Int64(31) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v10,v12);
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := LongInt(Int64(v13) + (8));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Check(v14);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := v18 and (1);
    v20 := Ord(v19 <> 0);
    D.Bytes[D.ByteIndex(v17,v15)] := Byte(v20);
    begin D.Step(10120); goto B10120 end;
  B10120:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(10060); goto B10060 end;
  B10125:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10142); goto B10142 end else begin D.Step(10131); goto B10131 end;
  B10131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+163;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10141;
    D.Enter(138,D.Frame^);
    Exit;
  B10141:
    D.ReturnFrame();
    Exit;
  B10142:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 10147;
    D.Invoke(D.Target(4),67);
    Exit;
  B10147:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10164); goto B10164 end else begin D.Step(10153); goto B10153 end;
  B10153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+167;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10163;
    D.Enter(138,D.Frame^);
    Exit;
  B10163:
    D.ReturnFrame();
    Exit;
  B10164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(9750); goto B9750 end else begin D.Step(10171); goto B10171 end;
  B10171:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.Pool()+171;
    if (2<0) or (2>v9) then D.Trap('range');
    v11 := LongInt(Int64(2) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v10,v12);
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := LongInt(Int64(v13) + (8));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Check(v14);
    if (v15<0) or (v15>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    D.Bytes[D.ByteIndex(v17,v15)] := Byte(0);
    v18 := D.Words[D.Check(D.Frame^+12)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v18)+5)] := v19;
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Pool()+172;
    D.CompareText(v20,v21,v22,v23);
    v24 := Ord(v22 = v23);
    if v24=0 then begin D.Step(10218); goto B10218 end else begin D.Step(10213); goto B10213 end;
  B10213:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(10255); goto B10255 end;
  B10218:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(10220); goto B10220 end;
  B10220:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(10246); goto B10246 end else begin D.Step(10226); goto B10226 end;
  B10226:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v1,v9,v10,v11);
    v12 := Ord(v10 <> v11);
    if v12=0 then begin D.Step(10246); goto B10246 end else begin D.Step(10241); goto B10241 end;
  B10241:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(10220); goto B10220 end;
  B10246:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(10255); goto B10255 end else begin D.Step(10252); goto B10252 end;
  B10252:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(10255); goto B10255 end;
  B10255:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := -(1);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 10265;
    D.Enter(21,D.Frame^);
    Exit;
  B10265:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B10268, B10278, B10282, B10283, B10384, B10392, B10400, B10401, B10437, B10443, B10447, B10448, B10463, B10467, B10471, B10472, B10487, B10493, B10511, B10517, B10518;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      10268: goto B10268;
      10278: goto B10278;
      10282: goto B10282;
      10283: goto B10283;
      10384: goto B10384;
      10392: goto B10392;
      10400: goto B10400;
      10401: goto B10401;
      10437: goto B10437;
      10443: goto B10443;
      10447: goto B10447;
      10448: goto B10448;
      10463: goto B10463;
      10467: goto B10467;
      10471: goto B10471;
      10472: goto B10472;
      10487: goto B10487;
      10493: goto B10493;
      10511: goto B10511;
      10517: goto B10517;
      10518: goto B10518;
    else D.Trap('invalid continuation') end;
  B10268:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 10278;
    D.Enter(96,D.Frame^);
    Exit;
  B10278:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10283); goto B10283 end else begin D.Step(10282); goto B10282 end;
  B10282:
    D.ReturnFrame();
    Exit;
  B10283:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^-6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.ExternalWord(D.Target(12),2);
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^-6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(Int64(v11)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^-6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^-6)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := -(1);
    D.Words[D.Check(Int64(v17)+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^-6)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := LongInt(Int64(v20) + (6));
    v22 := LongInt(Int64(v21) + (1));
    v23 := -(1);
    D.Words[D.Check(Int64(v22)+0)] := v23;
    D.Words[D.Check(Int64(v21)+0)] := 2147483520;
    v24 := D.Words[D.Check(D.Frame^-6)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := LongInt(Int64(v25) + (10));
    v27 := LongInt(Int64(v26) + (1));
    v28 := -(1);
    D.Words[D.Check(Int64(v27)+0)] := v28;
    D.Words[D.Check(Int64(v26)+0)] := 2147483520;
    v29 := D.Words[D.Check(D.Frame^-6)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    if v30=$7FFFFF80 then D.Trap('NIL');
    v31 := LongInt(Int64(v30) + (8));
    v32 := LongInt(Int64(v31) + (1));
    v33 := -(1);
    D.Words[D.Check(Int64(v32)+0)] := v33;
    D.Words[D.Check(Int64(v31)+0)] := 2147483520;
    v34 := D.Words[D.Check(D.Frame^+6)];
    v35 := D.Words[D.Check(D.Frame^+5)];
    v36 := D.Words[D.Check(D.Frame^-6)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    if v37=$7FFFFF80 then D.Trap('NIL');
    v38 := LongInt(Int64(v37) + (3));
    D.ResultWord(v34);
    D.ResultWord(v35);
    D.ResultWord(v38);
    PC := 10384;
    D.Invoke(D.Target(12),1);
    Exit;
  B10384:
    v1 := D.ExternalWord(D.Target(12),3);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10401); goto B10401 end else begin D.Step(10392); goto B10392 end;
  B10392:
    v1 := D.ExternalWord(D.Target(12),5);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v2);
    PC := 10400;
    D.Enter(33,D.Frame^);
    Exit;
  B10400:
    D.ReturnFrame();
    Exit;
  B10401:
    v1 := D.Reserve(5);
    v2 := D.Words[D.Check(D.Frame^-6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Pool()+173;
    v11 := -(1);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 10437;
    D.Enter(19,D.Frame^);
    Exit;
  B10437:
    D.Release(5);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10448); goto B10448 end else begin D.Step(10443); goto B10443 end;
  B10443:
    v1 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v1);
    PC := 10447;
    D.Enter(33,D.Frame^);
    Exit;
  B10447:
    D.ReturnFrame();
    Exit;
  B10448:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 10463;
    D.Enter(97,D.Frame^);
    Exit;
  B10463:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10472); goto B10472 end else begin D.Step(10467); goto B10467 end;
  B10467:
    v1 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v1);
    PC := 10471;
    D.Enter(33,D.Frame^);
    Exit;
  B10471:
    D.ReturnFrame();
    Exit;
  B10472:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Pool()+174;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 10487;
    D.Invoke(D.Target(4),1);
    Exit;
  B10487:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10518); goto B10518 end else begin D.Step(10493); goto B10493 end;
  B10493:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+175;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 10511;
    D.Enter(138,D.Frame^);
    Exit;
  B10511:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-6)];
    D.ResultWord(v1);
    PC := 10517;
    D.Enter(33,D.Frame^);
    Exit;
  B10517:
    D.ReturnFrame();
    Exit;
  B10518:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v2)+7)];
    v5 := D.Pool()+178;
    if (0<0) or (0>v4) then D.Trap('range');
    v6 := LongInt(Int64(0) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ForwardWords(v3,v5,v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B10539, B10548, B10555, B10557, B10558, B10574, B10591, B10600, B10612, B10624, B10636, B10644, B10652, B10659, B10669;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      10539: goto B10539;
      10548: goto B10548;
      10555: goto B10555;
      10557: goto B10557;
      10558: goto B10558;
      10574: goto B10574;
      10591: goto B10591;
      10600: goto B10600;
      10612: goto B10612;
      10624: goto B10624;
      10636: goto B10636;
      10644: goto B10644;
      10652: goto B10652;
      10659: goto B10659;
      10669: goto B10669;
    else D.Trap('invalid continuation') end;
  B10539:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(10555); goto B10555 end end else begin D.Step(10548); goto B10548 end;
  B10548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(27)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(10555); goto B10555 end;
  B10555:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10558); goto B10558 end else begin D.Step(10557); goto B10557 end;
  B10557:
    D.ReturnFrame();
    Exit;
  B10558:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(10600); goto B10600 end else begin D.Step(10574); goto B10574 end;
  B10574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10591;
    D.Enter(97,D.Frame^);
    Exit;
  B10591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(10574); goto B10574 end else begin D.Step(10600); goto B10600 end;
  B10600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 10612;
    D.Enter(97,D.Frame^);
    Exit;
  B10612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (8));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10624;
    D.Enter(97,D.Frame^);
    Exit;
  B10624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10636;
    D.Enter(97,D.Frame^);
    Exit;
  B10636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 10644;
    D.Invoke(D.Target(12),7);
    Exit;
  B10644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 10652;
    D.Invoke(D.Target(4),3);
    Exit;
  B10652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 10659;
    D.Enter(20,D.Frame^);
    Exit;
  B10659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(12);
    PC := 10669;
    D.Invoke(D.Target(10),5);
    Exit;
  B10669:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B10674, B10680, B10686, B10688, B10690, B10691, B10694, B10698, B10699, B10704;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10674: goto B10674;
      10680: goto B10680;
      10686: goto B10686;
      10688: goto B10688;
      10690: goto B10690;
      10691: goto B10691;
      10694: goto B10694;
      10698: goto B10698;
      10699: goto B10699;
      10704: goto B10704;
    else D.Trap('invalid continuation') end;
  B10674:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10686); goto B10686 end end else begin D.Step(10680); goto B10680 end;
  B10680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10686); goto B10686 end;
  B10686:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10691); goto B10691 end else begin D.Step(10688); goto B10688 end;
  B10688:
    PC := 10690;
    D.Enter(93,D.Frame^);
    Exit;
  B10690:
    D.ReturnFrame();
    Exit;
  B10691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10694;
    D.Enter(139,D.Frame^);
    Exit;
  B10694:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10699); goto B10699 end else begin D.Step(10698); goto B10698 end;
  B10698:
    D.ReturnFrame();
    Exit;
  B10699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 10704;
    D.Enter(24,D.Frame^);
    Exit;
  B10704:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B10705, B10711, B10717, B10719, B10721, B10722, B10727;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10705: goto B10705;
      10711: goto B10711;
      10717: goto B10717;
      10719: goto B10719;
      10721: goto B10721;
      10722: goto B10722;
      10727: goto B10727;
    else D.Trap('invalid continuation') end;
  B10705:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10717); goto B10717 end end else begin D.Step(10711); goto B10711 end;
  B10711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10717); goto B10717 end;
  B10717:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10722); goto B10722 end else begin D.Step(10719); goto B10719 end;
  B10719:
    PC := 10721;
    D.Enter(93,D.Frame^);
    Exit;
  B10721:
    D.ReturnFrame();
    Exit;
  B10722:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 10727;
    D.Enter(25,D.Frame^);
    Exit;
  B10727:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B10728, B10738, B10744, B10746, B10748, B10749, B10752, B10756, B10757, B10759, B10766, B10783, B10788, B10795, B10801, B10807;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      10728: goto B10728;
      10738: goto B10738;
      10744: goto B10744;
      10746: goto B10746;
      10748: goto B10748;
      10749: goto B10749;
      10752: goto B10752;
      10756: goto B10756;
      10757: goto B10757;
      10759: goto B10759;
      10766: goto B10766;
      10783: goto B10783;
      10788: goto B10788;
      10795: goto B10795;
      10801: goto B10801;
      10807: goto B10807;
    else D.Trap('invalid continuation') end;
  B10728:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(10744); goto B10744 end end else begin D.Step(10738); goto B10738 end;
  B10738:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10744); goto B10744 end;
  B10744:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10749); goto B10749 end else begin D.Step(10746); goto B10746 end;
  B10746:
    PC := 10748;
    D.Enter(93,D.Frame^);
    Exit;
  B10748:
    D.ReturnFrame();
    Exit;
  B10749:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 10752;
    D.Enter(139,D.Frame^);
    Exit;
  B10752:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10757); goto B10757 end else begin D.Step(10756); goto B10756 end;
  B10756:
    D.ReturnFrame();
    Exit;
  B10757:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(10759); goto B10759 end;
  B10759:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(10788); goto B10788 end else begin D.Step(10766); goto B10766 end;
  B10766:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v7)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 <> v11);
    if v12=0 then begin D.Step(10788); goto B10788 end else begin D.Step(10783); goto B10783 end;
  B10783:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(10759); goto B10759 end;
  B10788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(10801); goto B10801 end else begin D.Step(10795); goto B10795 end;
  B10795:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  B10801:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10807;
    D.Enter(28,D.Frame^);
    Exit;
  B10807:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B10808, B10824, B10830, B10832, B10834, B10835, B10850, B10853, B10857, B10858, B10861, B10865, B10866, B10876, B10881, B10892, B10898, B10904, B10976, B11007, B11055, B11061, B11066, B11070, B11074, B11084, B11154, B11161, B11173, B11175, B11188, B11189, B11198, B11202, B11206, B11211, B11217, B11239, B11242, B11245;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      10808: goto B10808;
      10824: goto B10824;
      10830: goto B10830;
      10832: goto B10832;
      10834: goto B10834;
      10835: goto B10835;
      10850: goto B10850;
      10853: goto B10853;
      10857: goto B10857;
      10858: goto B10858;
      10861: goto B10861;
      10865: goto B10865;
      10866: goto B10866;
      10876: goto B10876;
      10881: goto B10881;
      10892: goto B10892;
      10898: goto B10898;
      10904: goto B10904;
      10976: goto B10976;
      11007: goto B11007;
      11055: goto B11055;
      11061: goto B11061;
      11066: goto B11066;
      11070: goto B11070;
      11074: goto B11074;
      11084: goto B11084;
      11154: goto B11154;
      11161: goto B11161;
      11173: goto B11173;
      11175: goto B11175;
      11188: goto B11188;
      11189: goto B11189;
      11198: goto B11198;
      11202: goto B11202;
      11206: goto B11206;
      11211: goto B11211;
      11217: goto B11217;
      11239: goto B11239;
      11242: goto B11242;
      11245: goto B11245;
    else D.Trap('invalid continuation') end;
  B10808:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(10830); goto B10830 end end else begin D.Step(10824); goto B10824 end;
  B10824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(10830); goto B10830 end;
  B10830:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10835); goto B10835 end else begin D.Step(10832); goto B10832 end;
  B10832:
    PC := 10834;
    D.Enter(93,D.Frame^);
    Exit;
  B10834:
    D.ReturnFrame();
    Exit;
  B10835:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    if v4=0 then begin D.Step(10853); goto B10853 end else begin D.Step(10850); goto B10850 end;
  B10850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10853;
    D.Enter(34,D.Frame^);
    Exit;
  B10853:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10858); goto B10858 end else begin D.Step(10857); goto B10857 end;
  B10857:
    D.ReturnFrame();
    Exit;
  B10858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10861;
    D.Enter(139,D.Frame^);
    Exit;
  B10861:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10866); goto B10866 end else begin D.Step(10865); goto B10865 end;
  B10865:
    D.ReturnFrame();
    Exit;
  B10866:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10876;
    D.Invoke(D.Target(4),11);
    Exit;
  B10876:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(10892); goto B10892 end else begin D.Step(10881); goto B10881 end;
  B10881:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 10892;
    D.Invoke(D.Target(4),55);
    Exit;
  B10892:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10904); goto B10904 end else begin D.Step(10898); goto B10898 end;
  B10898:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+179;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(10904); goto B10904 end;
  B10904:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := D.Pool()+180;
    if (0<0) or (0>v3) then D.Trap('range');
    v5 := LongInt(Int64(0) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v4,v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (12));
    D.ForwardWords(v7,v10,10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (4));
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Check(Int64(v14)+26);
    D.ForwardWords(v12,v15,4);
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v16)+0)] := 0;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v17)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v19) + (4));
    D.Words[D.Check(D.Frame^+11)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+7)];
    D.Store(v23);
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := D.Words[D.Check(Int64(v27)+1)];
    v29 := D.Words[D.Check(D.Frame^+11)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := D.Words[D.Check(D.Frame^+11)];
    v32 := D.Words[D.Check(Int64(v31)+2)];
    v33 := LongInt(Int64(v30) + (v32));
    v34 := LongInt(Int64(v33) - (1));
    v35 := D.Words[D.Check(D.Frame^+11)];
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := D.Words[D.Check(D.Frame^+11)];
    v38 := D.Words[D.Check(Int64(v37)+3)];
    v39 := LongInt(Int64(v36) + (v38));
    v40 := LongInt(Int64(v39) - (1));
    D.ResultWord(v24);
    D.ResultWord(v26);
    D.ResultWord(v28);
    D.ResultWord(v34);
    D.ResultWord(v40);
    PC := 10976;
    D.Invoke(D.Target(1),38);
    Exit;
  B10976:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Pool()+181;
    v10 := D.Reserve(1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v10);
    v11 := D.Take();
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 11007;
    D.Invoke(D.Target(1),52);
    Exit;
  B11007:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Reserve(4);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := SarLongInt(v11,1 and 31);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Check(Int64(v6)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    D.Words[D.Check(Int64(v6)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+8)];
    v21 := D.Pool()+182;
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(2);
    D.SaveValues();
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v22)+0)] := v23;
    D.RestoreValues(v22);
    D.ResultWord(0);
    PC := 11055;
    D.Invoke(D.Target(1),47);
    Exit;
  B11055:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 11061;
    D.Enter(26,D.Frame^);
    Exit;
  B11061:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11239); goto B11239 end else begin D.Step(11066); goto B11066 end;
  B11066:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 11070;
    D.Enter(27,D.Frame^);
    Exit;
  B11070:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11239); goto B11239 end else begin D.Step(11074); goto B11074 end;
  B11074:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(11175); goto B11175 end else begin D.Step(11084); goto B11084 end;
  B11084:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    v4 := D.Pool()+183;
    if (0<0) or (0>v3) then D.Trap('range');
    v5 := LongInt(Int64(0) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v4,v6);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Reserve(5);
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := SarLongInt(v14,1 and 31);
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(Int64(v10)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Global(17)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v18) + (v20));
    v22 := LongInt(Int64(v21) + (4));
    v23 := LongInt(Int64(v22) + (4));
    D.Words[D.Check(Int64(v10)+1)] := v23;
    v24 := D.Words[D.Check(D.Frame^+11)];
    v25 := D.Words[D.Check(Int64(v24)+2)];
    D.Words[D.Check(Int64(v10)+2)] := v25;
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := D.Words[D.Check(Int64(v26)+6)];
    v28 := D.Words[D.Check(Int64(v26)+7)];
    D.Store(v28);
    D.Words[D.Check(Int64(v10)+4)] := v27;
    v29 := D.Take();
    D.Words[D.Check(Int64(v10)+3)] := v29;
    v30 := D.Pool()+184;
    v31 := -(1);
    D.ResultWord(v30);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v31);
    PC := 11154;
    D.Enter(17,D.Frame^);
    Exit;
  B11154:
    D.Release(5);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11239); goto B11239 end else begin D.Step(11161); goto B11161 end;
  B11161:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+185;
    v3 := D.Words[D.Check(Int64(v1)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(10858); goto B10858 end else begin D.Step(11173); goto B11173 end;
  B11173:
    begin D.Step(11239); goto B11239 end;
  B11175:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+47)];
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,v5)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(11189); goto B11189 end else begin D.Step(11188); goto B11188 end;
  B11188:
    D.ReturnFrame();
    Exit;
  B11189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Pool()+186;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 11198;
    D.Enter(41,D.Frame^);
    Exit;
  B11198:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(10858); goto B10858 end else begin D.Step(11202); goto B11202 end;
  B11202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11206;
    D.Invoke(D.Target(4),22);
    Exit;
  B11206:
    v1 := D.Argument();
    v2 := v1 and (2);
    if v2=0 then begin D.Step(10858); goto B10858 end else begin D.Step(11211); goto B11211 end;
  B11211:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 11217;
    D.Invoke(D.Target(4),3);
    Exit;
  B11217:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+46)] := 0;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+47)] := 0;
    begin D.Step(10858); goto B10858 end;
  B11239:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(11245); goto B11245 end else begin D.Step(11242); goto B11242 end;
  B11242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11245;
    D.Enter(35,D.Frame^);
    Exit;
  B11245:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B11246, B11252, B11258, B11260, B11262, B11267;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11246: goto B11246;
      11252: goto B11252;
      11258: goto B11258;
      11260: goto B11260;
      11262: goto B11262;
      11267: goto B11267;
    else D.Trap('invalid continuation') end;
  B11246:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11258); goto B11258 end end else begin D.Step(11252); goto B11252 end;
  B11252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11258); goto B11258 end;
  B11258:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11262); goto B11262 end else begin D.Step(11260); goto B11260 end;
  B11260:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 11267;
    D.Enter(27,D.Frame^);
    Exit;
  B11267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B11268, B11278, B11284, B11286, B11288, B11289, B11292, B11295, B11297, B11298, B11312, B11330, B11332, B11343;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      11268: goto B11268;
      11278: goto B11278;
      11284: goto B11284;
      11286: goto B11286;
      11288: goto B11288;
      11289: goto B11289;
      11292: goto B11292;
      11295: goto B11295;
      11297: goto B11297;
      11298: goto B11298;
      11312: goto B11312;
      11330: goto B11330;
      11332: goto B11332;
      11343: goto B11343;
    else D.Trap('invalid continuation') end;
  B11268:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(11284); goto B11284 end end else begin D.Step(11278); goto B11278 end;
  B11278:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11284); goto B11284 end;
  B11284:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11289); goto B11289 end else begin D.Step(11286); goto B11286 end;
  B11286:
    PC := 11288;
    D.Enter(93,D.Frame^);
    Exit;
  B11288:
    D.ReturnFrame();
    Exit;
  B11289:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11292;
    D.Enter(38,D.Frame^);
    Exit;
  B11292:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11298); goto B11298 end else begin D.Step(11295); goto B11295 end;
  B11295:
    PC := 11297;
    D.Enter(95,D.Frame^);
    Exit;
  B11297:
    D.ReturnFrame();
    Exit;
  B11298:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(11332); goto B11332 end else begin D.Step(11312); goto B11312 end;
  B11312:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Int64(v5) + (v5));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 11330;
    D.Invoke(D.Target(15),3);
    Exit;
  B11330:
    begin D.Step(11343); goto B11343 end;
  B11332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11343;
    D.Invoke(D.Target(15),3);
    Exit;
  B11343:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B11346, B11356, B11362, B11364, B11366, B11367, B11370, B11373, B11375, B11376, B11390, B11398, B11404, B11414, B11415, B11423, B11456, B11460, B11493, B11497, B11509, B11520, B11521, B11529, B11535, B11545, B11546, B11554, B11580, B11584, B11610, B11612;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      11346: goto B11346;
      11356: goto B11356;
      11362: goto B11362;
      11364: goto B11364;
      11366: goto B11366;
      11367: goto B11367;
      11370: goto B11370;
      11373: goto B11373;
      11375: goto B11375;
      11376: goto B11376;
      11390: goto B11390;
      11398: goto B11398;
      11404: goto B11404;
      11414: goto B11414;
      11415: goto B11415;
      11423: goto B11423;
      11456: goto B11456;
      11460: goto B11460;
      11493: goto B11493;
      11497: goto B11497;
      11509: goto B11509;
      11520: goto B11520;
      11521: goto B11521;
      11529: goto B11529;
      11535: goto B11535;
      11545: goto B11545;
      11546: goto B11546;
      11554: goto B11554;
      11580: goto B11580;
      11584: goto B11584;
      11610: goto B11610;
      11612: goto B11612;
    else D.Trap('invalid continuation') end;
  B11346:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(11362); goto B11362 end end else begin D.Step(11356); goto B11356 end;
  B11356:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11362); goto B11362 end;
  B11362:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11367); goto B11367 end else begin D.Step(11364); goto B11364 end;
  B11364:
    PC := 11366;
    D.Enter(93,D.Frame^);
    Exit;
  B11366:
    D.ReturnFrame();
    Exit;
  B11367:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11370;
    D.Enter(38,D.Frame^);
    Exit;
  B11370:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11376); goto B11376 end else begin D.Step(11373); goto B11373 end;
  B11373:
    PC := 11375;
    D.Enter(95,D.Frame^);
    Exit;
  B11375:
    D.ReturnFrame();
    Exit;
  B11376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(11497); goto B11497 end else begin D.Step(11390); goto B11390 end;
  B11390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11398;
    D.Invoke(D.Target(4),11);
    Exit;
  B11398:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11415); goto B11415 end else begin D.Step(11404); goto B11404 end;
  B11404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+187;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11414;
    D.Enter(138,D.Frame^);
    Exit;
  B11414:
    D.ReturnFrame();
    Exit;
  B11415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+190;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(11460); goto B11460 end else begin D.Step(11423); goto B11423 end;
  B11423:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+191;
    D.ResultWord(v5);
    D.ResultWord(3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := LongInt(Int64(v9) + (v9));
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v14;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 11456;
    D.Invoke(D.Target(15),5);
    Exit;
  B11456:
    D.Release(3);
    begin D.Step(11612); goto B11612 end;
  B11460:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+192;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (10));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := LongInt(Int64(v9) + (v9));
    v13 := LongInt(Int64(v11) + (v12));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v14;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 11493;
    D.Invoke(D.Target(15),5);
    Exit;
  B11493:
    D.Release(3);
    begin D.Step(11612); goto B11612 end;
  B11497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 47);
    if v6=0 then begin D.Step(11521); goto B11521 end else begin D.Step(11509); goto B11509 end;
  B11509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11520;
    D.Invoke(D.Target(15),3);
    Exit;
  B11520:
    D.ReturnFrame();
    Exit;
  B11521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11529;
    D.Invoke(D.Target(4),11);
    Exit;
  B11529:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11546); goto B11546 end else begin D.Step(11535); goto B11535 end;
  B11535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+193;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11545;
    D.Enter(138,D.Frame^);
    Exit;
  B11545:
    D.ReturnFrame();
    Exit;
  B11546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+196;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(11584); goto B11584 end else begin D.Step(11554); goto B11554 end;
  B11554:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+197;
    D.ResultWord(v5);
    D.ResultWord(3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 11580;
    D.Invoke(D.Target(15),5);
    Exit;
  B11580:
    D.Release(3);
    begin D.Step(11612); goto B11612 end;
  B11584:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+198;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 11610;
    D.Invoke(D.Target(15),5);
    Exit;
  B11610:
    D.Release(3);
    begin D.Step(11612); goto B11612 end;
  B11612:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B11615, B11625, B11631, B11633, B11635, B11636, B11639, B11642, B11644, B11645, B11659, B11682, B11686, B11702, B11704, B11709, B11712, B11719, B11748, B11751, B11773;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      11615: goto B11615;
      11625: goto B11625;
      11631: goto B11631;
      11633: goto B11633;
      11635: goto B11635;
      11636: goto B11636;
      11639: goto B11639;
      11642: goto B11642;
      11644: goto B11644;
      11645: goto B11645;
      11659: goto B11659;
      11682: goto B11682;
      11686: goto B11686;
      11702: goto B11702;
      11704: goto B11704;
      11709: goto B11709;
      11712: goto B11712;
      11719: goto B11719;
      11748: goto B11748;
      11751: goto B11751;
      11773: goto B11773;
    else D.Trap('invalid continuation') end;
  B11615:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(11631); goto B11631 end end else begin D.Step(11625); goto B11625 end;
  B11625:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11631); goto B11631 end;
  B11631:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11636); goto B11636 end else begin D.Step(11633); goto B11633 end;
  B11633:
    PC := 11635;
    D.Enter(93,D.Frame^);
    Exit;
  B11635:
    D.ReturnFrame();
    Exit;
  B11636:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 11639;
    D.Enter(38,D.Frame^);
    Exit;
  B11639:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11645); goto B11645 end else begin D.Step(11642); goto B11642 end;
  B11642:
    PC := 11644;
    D.Enter(95,D.Frame^);
    Exit;
  B11644:
    D.ReturnFrame();
    Exit;
  B11645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+47)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 < v5);
    if v6=0 then begin D.Step(11686); goto B11686 end else begin D.Step(11659); goto B11659 end;
  B11659:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (10));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Int64(v6) + (v6));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 11682;
    D.Invoke(D.Target(4),46);
    Exit;
  B11682:
    D.Release(1);
    begin D.Step(11704); goto B11704 end;
  B11686:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v4)+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 11702;
    D.Invoke(D.Target(4),46);
    Exit;
  B11702:
    D.Release(1);
    begin D.Step(11704); goto B11704 end;
  B11704:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(11712); goto B11712 end else begin D.Step(11709); goto B11709 end;
  B11709:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B11712:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(11751); goto B11751 end else begin D.Step(11719); goto B11719 end;
  B11719:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+199;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (10));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Int64(v7) + (v7));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v13;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 11748;
    D.Enter(138,D.Frame^);
    Exit;
  B11748:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B11751:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+204;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 11773;
    D.Enter(138,D.Frame^);
    Exit;
  B11773:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B11776, B11785, B11791, B11793, B11795, B11796;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11776: goto B11776;
      11785: goto B11785;
      11791: goto B11791;
      11793: goto B11793;
      11795: goto B11795;
      11796: goto B11796;
    else D.Trap('invalid continuation') end;
  B11776:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(11791); goto B11791 end end else begin D.Step(11785); goto B11785 end;
  B11785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11791); goto B11791 end;
  B11791:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11796); goto B11796 end else begin D.Step(11793); goto B11793 end;
  B11793:
    PC := 11795;
    D.Enter(93,D.Frame^);
    Exit;
  B11795:
    D.ReturnFrame();
    Exit;
  B11796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B11804, B11811, B11818, B11820, B11822, B11823, B11845;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      11804: goto B11804;
      11811: goto B11811;
      11818: goto B11818;
      11820: goto B11820;
      11822: goto B11822;
      11823: goto B11823;
      11845: goto B11845;
    else D.Trap('invalid continuation') end;
  B11804:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(11818); goto B11818 end end else begin D.Step(11811); goto B11811 end;
  B11811:
    v1 := D.Words[D.Check(D.Frame^-3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11818); goto B11818 end;
  B11818:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11823); goto B11823 end else begin D.Step(11820); goto B11820 end;
  B11820:
    PC := 11822;
    D.Enter(93,D.Frame^);
    Exit;
  B11822:
    D.ReturnFrame();
    Exit;
  B11823:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 11845;
    D.Enter(30,D.Frame^);
    Exit;
  B11845:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B11848, B11857, B11863, B11865, B11867, B11868, B11874;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11848: goto B11848;
      11857: goto B11857;
      11863: goto B11863;
      11865: goto B11865;
      11867: goto B11867;
      11868: goto B11868;
      11874: goto B11874;
    else D.Trap('invalid continuation') end;
  B11848:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(11863); goto B11863 end end else begin D.Step(11857); goto B11857 end;
  B11857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(27)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(11863); goto B11863 end;
  B11863:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11868); goto B11868 end else begin D.Step(11865); goto B11865 end;
  B11865:
    PC := 11867;
    D.Enter(93,D.Frame^);
    Exit;
  B11867:
    D.ReturnFrame();
    Exit;
  B11868:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11874;
    D.Enter(31,D.Frame^);
    Exit;
  B11874:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B11875, B11882, B11890, B11899, B11908;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11875: goto B11875;
      11882: goto B11882;
      11890: goto B11890;
      11899: goto B11899;
      11908: goto B11908;
    else D.Trap('invalid continuation') end;
  B11875:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    PC := 11882;
    D.Invoke(D.Target(6),2);
    Exit;
  B11882:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(11908); goto B11908 end else begin D.Step(11890); goto B11890 end;
  B11890:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11899;
    D.Invoke(D.Target(6),1);
    Exit;
  B11899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11890); goto B11890 end else begin D.Step(11908); goto B11908 end;
  B11908:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B11909, B11918, B11921, B11925, B11929, B11936, B11939, B11943, B11950, B11956, B11960, B11973, B11976, B11981, B11982, B11988, B11989, B11995, B11996, B11997;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11909: goto B11909;
      11918: goto B11918;
      11921: goto B11921;
      11925: goto B11925;
      11929: goto B11929;
      11936: goto B11936;
      11939: goto B11939;
      11943: goto B11943;
      11950: goto B11950;
      11956: goto B11956;
      11960: goto B11960;
      11973: goto B11973;
      11976: goto B11976;
      11981: goto B11981;
      11982: goto B11982;
      11988: goto B11988;
      11989: goto B11989;
      11995: goto B11995;
      11996: goto B11996;
      11997: goto B11997;
    else D.Trap('invalid continuation') end;
  B11909:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+209;
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(11918); goto B11918 end;
  B11918:
    PC := 11921;
    D.Invoke(D.Target(14),5);
    Exit;
  B11921:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(11936); goto B11936 end else begin D.Step(11925); goto B11925 end;
  B11925:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11929;
    D.Invoke(D.Target(14),1);
    Exit;
  B11929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B11936:
    PC := 11939;
    D.Invoke(D.Target(6),2);
    Exit;
  B11939:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(11918); goto B11918 end else begin D.Step(11943); goto B11943 end;
  B11943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11950;
    D.Invoke(D.Target(6),1);
    Exit;
  B11950:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(32)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(11960); goto B11960 end else begin D.Step(11956); goto B11956 end;
  B11956:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B11960:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(32)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(11996); goto B11996 end else begin D.Step(11973); goto B11973 end;
  B11973:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B11976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    PC := 11981;
    D.Enter(91,D.Frame^);
    Exit;
  B11981:
    D.ReturnFrame();
    Exit;
  B11982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 144;
    PC := 11988;
    D.Enter(91,D.Frame^);
    Exit;
  B11988:
    D.ReturnFrame();
    Exit;
  B11989:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 27;
    PC := 11995;
    D.Enter(91,D.Frame^);
    Exit;
  B11995:
    D.ReturnFrame();
    Exit;
  B11996:
    v1 := D.Argument();
    begin D.Step(11997); goto B11997 end;
  B11997:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine141;
  label B12001, B12014, B12019, B12021, B12030, B12035, B12037, B12043, B12048, B12050, B12059, B12064, B12066;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      12001: goto B12001;
      12014: goto B12014;
      12019: goto B12019;
      12021: goto B12021;
      12030: goto B12030;
      12035: goto B12035;
      12037: goto B12037;
      12043: goto B12043;
      12048: goto B12048;
      12050: goto B12050;
      12059: goto B12059;
      12064: goto B12064;
      12066: goto B12066;
    else D.Trap('invalid continuation') end;
  B12001:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 < v6);
    if v7=0 then begin D.Step(12021); goto B12021 end else begin D.Step(12014); goto B12014 end;
  B12014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(12021); goto B12021 end else begin D.Step(12019); goto B12019 end;
  B12019:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B12021:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 > v6);
    if v7=0 then begin D.Step(12037); goto B12037 end else begin D.Step(12030); goto B12030 end;
  B12030:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(12037); goto B12037 end else begin D.Step(12035); goto B12035 end;
  B12035:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B12037:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(12050); goto B12050 end else begin D.Step(12043); goto B12043 end;
  B12043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(12050); goto B12050 end else begin D.Step(12048); goto B12048 end;
  B12048:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B12050:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 > v6);
    if v7=0 then begin D.Step(12066); goto B12066 end else begin D.Step(12059); goto B12059 end;
  B12059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(12066); goto B12066 end else begin D.Step(12064); goto B12064 end;
  B12064:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B12066:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine142;
  label B12068, B12074, B12079, B12087, B12096, B12105;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12068: goto B12068;
      12074: goto B12074;
      12079: goto B12079;
      12087: goto B12087;
      12096: goto B12096;
      12105: goto B12105;
    else D.Trap('invalid continuation') end;
  B12068:
    D.Reserve(5);
    D.ResultWord(0);
    PC := 12074;
    D.Invoke(D.Target(16),5);
    Exit;
  B12074:
    D.Words[D.Check(D.Frame^+6)] := 0;
    PC := 12079;
    D.Invoke(D.Target(6),2);
    Exit;
  B12079:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(12105); goto B12105 end else begin D.Step(12087); goto B12087 end;
  B12087:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12096;
    D.Invoke(D.Target(6),1);
    Exit;
  B12096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(12087); goto B12087 end else begin D.Step(12105); goto B12105 end;
  B12105:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine143;
  label B12106, B12119;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12106: goto B12106;
      12119: goto B12119;
    else D.Trap('invalid continuation') end;
  B12106:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 12119;
    D.Enter(5,D.Frame^);
    Exit;
  B12119:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B12120, B12134;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12120: goto B12120;
      12134: goto B12134;
    else D.Trap('invalid continuation') end;
  B12120:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 12134;
    D.Invoke(D.Target(1),52);
    Exit;
  B12134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B12135, B12149;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12135: goto B12135;
      12149: goto B12149;
    else D.Trap('invalid continuation') end;
  B12135:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Global(19)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 12149;
    D.Invoke(D.Target(1),52);
    Exit;
  B12149:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine145;
  label B12150, B12169, B12223, B12241, B12248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      12150: goto B12150;
      12169: goto B12169;
      12223: goto B12223;
      12241: goto B12241;
      12248: goto B12248;
    else D.Trap('invalid continuation') end;
  B12150:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := Ord(v9 < v11);
    if v12=0 then begin D.Step(12248); goto B12248 end else begin D.Step(12169); goto B12169 end;
  B12169:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(0);
    v8 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Reserve(4);
    v10 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(v11)];
    v13 := D.Words[D.Check(Int64(v12)+13)];
    D.Words[D.Check(Int64(v9)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    D.Words[D.Check(Int64(v9)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(v16)];
    v18 := D.Words[D.Check(Int64(v17)+9)];
    D.Words[D.Check(Int64(v9)+3)] := v18;
    v19 := D.Words[D.Global(17)];
    v20 := D.Pool()+213;
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(4);
    D.SaveValues();
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v21)+0)] := v22;
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Words[D.Check(Int64(v23)+9)];
    D.Words[D.Check(Int64(v21)+1)] := v24;
    D.RestoreValues(v21);
    D.ResultWord(1);
    PC := 12223;
    D.Invoke(D.Target(1),47);
    Exit;
  B12223:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(17)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 12241;
    D.Invoke(D.Target(1),52);
    Exit;
  B12241:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+6)] := v4;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (4));
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(12248); goto B12248 end;
  B12248:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine146;
  label B12249, B12257, B12278, B12281, B12287, B12303, B12306, B12350, B12352;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      12249: goto B12249;
      12257: goto B12257;
      12278: goto B12278;
      12281: goto B12281;
      12287: goto B12287;
      12303: goto B12303;
      12306: goto B12306;
      12350: goto B12350;
      12352: goto B12352;
    else D.Trap('invalid continuation') end;
  B12249:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(12352); goto B12352 end else begin D.Step(12257); goto B12257 end;
  B12257:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(0);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+11)];
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 12278;
    D.Invoke(D.Target(15),1);
    Exit;
  B12278:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12287); goto B12287 end else begin D.Step(12281); goto B12281 end;
  B12281:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    begin D.Step(12306); goto B12306 end;
  B12287:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(17)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 12303;
    D.Invoke(D.Target(1),52);
    Exit;
  B12303:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+6)] := v4;
    begin D.Step(12306); goto B12306 end;
  B12306:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(Int64(v2)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Check(Int64(v2)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    D.Words[D.Check(Int64(v2)+3)] := v11;
    v12 := D.Words[D.Global(17)];
    v13 := D.Pool()+215;
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(4);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+9)];
    D.Words[D.Check(Int64(v14)+0)] := v16;
    v17 := D.Pool()+217;
    D.Words[D.Check(Int64(v14)+1)] := v17;
    D.RestoreValues(v14);
    D.ResultWord(1);
    PC := 12350;
    D.Invoke(D.Target(1),47);
    Exit;
  B12350:
    D.Release(6);
    begin D.Step(12352); goto B12352 end;
  B12352:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine144;
  label B12353, B12382, B12405, B12424, B12429, B12433, B12445, B12448, B12486, B12488, B12491, B12495, B12500, B12503, B12507, B12512, B12521, B12524, B12526, B12528, B12545, B12550, B12551, B12554, B12556, B12558, B12560, B12568;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      12353: goto B12353;
      12382: goto B12382;
      12405: goto B12405;
      12424: goto B12424;
      12429: goto B12429;
      12433: goto B12433;
      12445: goto B12445;
      12448: goto B12448;
      12486: goto B12486;
      12488: goto B12488;
      12491: goto B12491;
      12495: goto B12495;
      12500: goto B12500;
      12503: goto B12503;
      12507: goto B12507;
      12512: goto B12512;
      12521: goto B12521;
      12524: goto B12524;
      12526: goto B12526;
      12528: goto B12528;
      12545: goto B12545;
      12550: goto B12550;
      12551: goto B12551;
      12554: goto B12554;
      12556: goto B12556;
      12558: goto B12558;
      12560: goto B12560;
      12568: goto B12568;
    else D.Trap('invalid continuation') end;
  B12353:
    D.Reserve(10);
    v1 := D.Pool()+220;
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Global(17)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := -(1);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 12382;
    D.Invoke(D.Target(1),52);
    Exit;
  B12382:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 173;
    v7 := D.Check(D.Frame^+10);
    v8 := D.Check(D.Frame^+11);
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 12405;
    D.Enter(97,D.Frame^);
    Exit;
  B12405:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v6<0) or (v6>v2) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (4));
    v8 := SarLongInt(v7,2 and 31);
    D.ForwardWords(v1,v4,v8);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 12424;
    D.Invoke(D.Target(15),1);
    Exit;
  B12424:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12433); goto B12433 end else begin D.Step(12429); goto B12429 end;
  B12429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(12448); goto B12448 end;
  B12433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 12445;
    D.Invoke(D.Target(1),52);
    Exit;
  B12445:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(12448); goto B12448 end;
  B12448:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(Int64(v2)+3)] := v8;
    v9 := D.Words[D.Global(17)];
    v10 := D.Pool()+218;
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    D.RestoreValues(v11);
    D.ResultWord(1);
    PC := 12486;
    D.Invoke(D.Target(1),47);
    Exit;
  B12486:
    D.Release(6);
    begin D.Step(12488); goto B12488 end;
  B12488:
    PC := 12491;
    D.Invoke(D.Target(6),2);
    Exit;
  B12491:
    v1 := D.Argument();
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(12500); goto B12500 end else begin D.Step(12495); goto B12495 end;
  B12495:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    begin D.Step(12560); goto B12560 end;
  B12500:
    PC := 12503;
    D.Invoke(D.Target(14),5);
    Exit;
  B12503:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(12488); goto B12488 end else begin D.Step(12507); goto B12507 end;
  B12507:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 12512;
    D.Invoke(D.Target(14),1);
    Exit;
  B12512:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := Ord((v2>=0) and (v2<=19));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(12550); goto B12550 end else begin D.Step(12521); goto B12521 end;
  B12521:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B12524:
    PC := 12526;
    D.Enter(146,D.Frame^);
    Exit;
  B12526:
    begin D.Step(12488); goto B12488 end;
  B12528:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := LongInt(Int64(v4) + (4));
    v8 := SarLongInt(v7,2 and 31);
    D.ForwardWords(v2,v3,v8);
    v9 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v9)+12)] := 1;
    begin D.Step(12560); goto B12560 end;
  B12545:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    begin D.Step(12560); goto B12560 end;
  B12550:
    v1 := D.Argument();
    begin D.Step(12551); goto B12551 end;
  B12551:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 12554;
    D.Enter(120,D.Frame^);
    Exit;
  B12554:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12488); goto B12488 end else begin D.Step(12556); goto B12556 end;
  B12556:
    PC := 12558;
    D.Enter(145,D.Frame^);
    Exit;
  B12558:
    begin D.Step(12488); goto B12488 end;
  B12560:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12568;
    D.Enter(97,D.Frame^);
    Exit;
  B12568:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B12569, B12598, B12603, B12611, B12641, B12645, B12649, B12654, B12656;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      12569: goto B12569;
      12598: goto B12598;
      12603: goto B12603;
      12611: goto B12611;
      12641: goto B12641;
      12645: goto B12645;
      12649: goto B12649;
      12654: goto B12654;
      12656: goto B12656;
    else D.Trap('invalid continuation') end;
  B12569:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Global(33)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (15));
    D.ForwardWords(v6,v8,10);
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v11)+3)] := v12;
    v13 := D.Words[D.Global(33)];
    D.ResultWord(v13);
    PC := 12598;
    D.Invoke(D.Target(1),10);
    Exit;
  B12598:
    v1 := D.Words[D.Global(33)];
    D.ResultWord(v1);
    PC := 12603;
    D.Invoke(D.Target(1),3);
    Exit;
  B12603:
    v1 := D.Words[D.Global(33)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 12611;
    D.Enter(1,D.Frame^);
    Exit;
  B12611:
    D.Words[D.Check(D.Frame^+9)] := 2;
    v1 := D.Reserve(4);
    v2 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+3)] := v7;
    v8 := D.Words[D.Global(17)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 12641;
    D.Invoke(D.Target(15),1);
    Exit;
  B12641:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 12645;
    D.Invoke(D.Target(1),49);
    Exit;
  B12645:
    D.Release(4);
    PC := 12649;
    D.Enter(144,D.Frame^);
    Exit;
  B12649:
    v1 := D.Words[D.Global(33)];
    D.ResultWord(v1);
    PC := 12654;
    D.Invoke(D.Target(1),4);
    Exit;
  B12654:
    PC := 12656;
    D.Enter(91,D.Frame^);
    Exit;
  B12656:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B12658, B12669;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12658: goto B12658;
      12669: goto B12669;
    else D.Trap('invalid continuation') end;
  B12658:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(33)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12669;
    D.Invoke(D.Target(1),5);
    Exit;
  B12669:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B12670, B12679, B12686, B12688, B12689, B12703, B12713, B12723, B12729, B12740, B12746;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12670: goto B12670;
      12679: goto B12679;
      12686: goto B12686;
      12688: goto B12688;
      12689: goto B12689;
      12703: goto B12703;
      12713: goto B12713;
      12723: goto B12723;
      12729: goto B12729;
      12740: goto B12740;
      12746: goto B12746;
    else D.Trap('invalid continuation') end;
  B12670:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(12686); goto B12686 end end else begin D.Step(12679); goto B12679 end;
  B12679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(28)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(12686); goto B12686 end;
  B12686:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12689); goto B12689 end else begin D.Step(12688); goto B12688 end;
  B12688:
    D.ReturnFrame();
    Exit;
  B12689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12703;
    D.Enter(97,D.Frame^);
    Exit;
  B12703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12713;
    D.Enter(97,D.Frame^);
    Exit;
  B12713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12723;
    D.Enter(97,D.Frame^);
    Exit;
  B12723:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 12729;
    D.Invoke(D.Target(1),2);
    Exit;
  B12729:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 12740;
    D.Enter(97,D.Frame^);
    Exit;
  B12740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 12746;
    D.Invoke(D.Target(10),5);
    Exit;
  B12746:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B12747, B12763, B12767, B12768, B12785, B12789, B12793, B12794, B12812, B12816, B12820, B12821, B12839, B12843, B12847, B12848, B12858, B12881, B12887, B12893, B12897, B12902, B12924, B12930, B12934, B12939, B12955, B12968, B12974, B12977, B12993, B13006, B13012, B13015, B13024, B13063, B13084, B13088, B13092, B13093, B13103, B13114, B13182, B13192, B13201, B13219, B13223, B13227, B13228, B13238, B13254, B13287, B13294, B13330, B13388, B13392;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42: LongInt;
  begin
    case PC of
      12747: goto B12747;
      12763: goto B12763;
      12767: goto B12767;
      12768: goto B12768;
      12785: goto B12785;
      12789: goto B12789;
      12793: goto B12793;
      12794: goto B12794;
      12812: goto B12812;
      12816: goto B12816;
      12820: goto B12820;
      12821: goto B12821;
      12839: goto B12839;
      12843: goto B12843;
      12847: goto B12847;
      12848: goto B12848;
      12858: goto B12858;
      12881: goto B12881;
      12887: goto B12887;
      12893: goto B12893;
      12897: goto B12897;
      12902: goto B12902;
      12924: goto B12924;
      12930: goto B12930;
      12934: goto B12934;
      12939: goto B12939;
      12955: goto B12955;
      12968: goto B12968;
      12974: goto B12974;
      12977: goto B12977;
      12993: goto B12993;
      13006: goto B13006;
      13012: goto B13012;
      13015: goto B13015;
      13024: goto B13024;
      13063: goto B13063;
      13084: goto B13084;
      13088: goto B13088;
      13092: goto B13092;
      13093: goto B13093;
      13103: goto B13103;
      13114: goto B13114;
      13182: goto B13182;
      13192: goto B13192;
      13201: goto B13201;
      13219: goto B13219;
      13223: goto B13223;
      13227: goto B13227;
      13228: goto B13228;
      13238: goto B13238;
      13254: goto B13254;
      13287: goto B13287;
      13294: goto B13294;
      13330: goto B13330;
      13388: goto B13388;
      13392: goto B13392;
    else D.Trap('invalid continuation') end;
  B12747:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^-7)];
    D.ResultWord(v6);
    D.ResultWord(24);
    PC := 12763;
    D.Enter(96,D.Frame^);
    Exit;
  B12763:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12768); goto B12768 end else begin D.Step(12767); goto B12767 end;
  B12767:
    D.ReturnFrame();
    Exit;
  B12768:
    v1 := D.Words[D.Check(D.Frame^-7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 12785;
    D.Enter(6,D.Frame^);
    Exit;
  B12785:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12794); goto B12794 end else begin D.Step(12789); goto B12789 end;
  B12789:
    v1 := D.Words[D.Check(D.Frame^-7)];
    D.ResultWord(v1);
    PC := 12793;
    D.Enter(46,D.Frame^);
    Exit;
  B12793:
    D.ReturnFrame();
    Exit;
  B12794:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-5)];
    v6 := D.Words[D.Check(D.Frame^-6)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 12812;
    D.Enter(97,D.Frame^);
    Exit;
  B12812:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12821); goto B12821 end else begin D.Step(12816); goto B12816 end;
  B12816:
    v1 := D.Words[D.Check(D.Frame^-7)];
    D.ResultWord(v1);
    PC := 12820;
    D.Enter(46,D.Frame^);
    Exit;
  B12820:
    D.ReturnFrame();
    Exit;
  B12821:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-5)];
    v6 := D.Words[D.Check(D.Frame^-6)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 12839;
    D.Enter(97,D.Frame^);
    Exit;
  B12839:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12848); goto B12848 end else begin D.Step(12843); goto B12843 end;
  B12843:
    v1 := D.Words[D.Check(D.Frame^-7)];
    D.ResultWord(v1);
    PC := 12847;
    D.Enter(46,D.Frame^);
    Exit;
  B12847:
    D.ReturnFrame();
    Exit;
  B12848:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(12881); goto B12881 end else begin D.Step(12858); goto B12858 end;
  B12858:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    D.Bytes[D.ByteIndex(v10,v8)] := Byte(0);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(12858); goto B12858 end else begin D.Step(12881); goto B12881 end;
  B12881:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 12887;
    D.Invoke(D.Target(1),1);
    Exit;
  B12887:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12902); goto B12902 end else begin D.Step(12893); goto B12893 end;
  B12893:
    v1 := D.Words[D.Check(D.Frame^-7)];
    D.ResultWord(v1);
    PC := 12897;
    D.Enter(46,D.Frame^);
    Exit;
  B12897:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B12902:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^-6)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(D.Frame^-5)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Global(17)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) + (4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v12);
    PC := 12924;
    D.Invoke(D.Target(1),6);
    Exit;
  B12924:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12939); goto B12939 end else begin D.Step(12930); goto B12930 end;
  B12930:
    v1 := D.Words[D.Check(D.Frame^-7)];
    D.ResultWord(v1);
    PC := 12934;
    D.Enter(46,D.Frame^);
    Exit;
  B12934:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B12939:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^-7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.ExternalWord(D.Target(1),4);
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(12968); goto B12968 end else begin D.Step(12955); goto B12955 end;
  B12955:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Words[D.Check(D.Frame^-7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v1) - (v5));
    D.Words[D.Check(D.Frame^-4)] := v6;
    begin D.Step(12968); goto B12968 end;
  B12968:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(12977); goto B12977 end else begin D.Step(12974); goto B12974 end;
  B12974:
    D.Words[D.Check(D.Frame^-4)] := 0;
    begin D.Step(12977); goto B12977 end;
  B12977:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.ExternalWord(D.Target(1),5);
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(13006); goto B13006 end else begin D.Step(12993); goto B12993 end;
  B12993:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := D.Words[D.Check(D.Frame^-7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v1) - (v5));
    D.Words[D.Check(D.Frame^-3)] := v6;
    begin D.Step(13006); goto B13006 end;
  B13006:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(13015); goto B13015 end else begin D.Step(13012); goto B13012 end;
  B13012:
    D.Words[D.Check(D.Frame^-3)] := 0;
    begin D.Step(13015); goto B13015 end;
  B13015:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 13024;
    D.Invoke(D.Target(1),5);
    Exit;
  B13024:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (15));
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^-5)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Global(17)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) + (4));
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    D.Store(v15);
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(D.Frame^-2)];
    v18 := D.Words[D.Check(D.Frame^-6)];
    v19 := LongInt(Int64(v17) * (v18));
    v20 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v16);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 13063;
    D.Invoke(D.Target(1),38);
    Exit;
  B13063:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-6)];
    v6 := D.Words[D.Check(D.Frame^-5)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(16);
    PC := 13084;
    D.Enter(97,D.Frame^);
    Exit;
  B13084:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13093); goto B13093 end else begin D.Step(13088); goto B13088 end;
  B13088:
    v1 := D.Words[D.Check(D.Frame^-7)];
    D.ResultWord(v1);
    PC := 13092;
    D.Enter(46,D.Frame^);
    Exit;
  B13092:
    D.ReturnFrame();
    Exit;
  B13093:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(13201); goto B13201 end else begin D.Step(13103); goto B13103 end;
  B13103:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^-6)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(13192); goto B13192 end else begin D.Step(13114); goto B13114 end;
  B13114:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^-6)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Check(v2);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := LongInt(Cardinal(v9) shl (2 and 31));
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Check(D.Frame^+17)] := v13;
    v14 := D.Words[D.Check(D.Frame^-2)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v15) - (1));
    v17 := LongInt(Int64(v14) * (v16));
    D.Words[D.Check(Int64(v13)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+17)];
    v19 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v18)+2)] := v19;
    v20 := D.Words[D.Check(D.Frame^+17)];
    v21 := D.Words[D.Check(D.Frame^-1)];
    v22 := D.Words[D.Check(D.Frame^-5)];
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := LongInt(Int64(v22) - (v23));
    v25 := LongInt(Int64(v21) * (v24));
    D.Words[D.Check(Int64(v20)+1)] := v25;
    v26 := D.Words[D.Check(D.Frame^+17)];
    v27 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v26)+3)] := v27;
    v28 := D.Words[D.Check(D.Frame^+14)];
    v29 := D.Words[D.Check(Int64(v28)+7)];
    v30 := D.Words[D.Check(D.Frame^+14)];
    v31 := LongInt(Int64(v30) + (8));
    v32 := D.Words[D.Check(D.Frame^+9)];
    v33 := LongInt(Int64(v32) - (1));
    v34 := D.Words[D.Check(D.Frame^-6)];
    v35 := LongInt(Int64(v33) * (v34));
    v36 := D.Words[D.Check(D.Frame^+10)];
    v37 := LongInt(Int64(v36) - (1));
    v38 := LongInt(Int64(v35) + (v37));
    v39 := D.Check(v31);
    if (v38<0) or (v38>D.Words[D.Check(v39+1)]) then D.Trap('dynamic array range');
    v40 := D.Words[v39];
    v41 := LongInt(Cardinal(v38) shl (2 and 31));
    v42 := LongInt(Int64(v40) + (v41));
    D.ResultWord(v29);
    D.ResultWord(v42);
    D.ResultWord(0);
    PC := 13182;
    D.Enter(2,D.Frame^);
    Exit;
  B13182:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(13114); goto B13114 end else begin D.Step(13192); goto B13192 end;
  B13192:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(13103); goto B13103 end else begin D.Step(13201); goto B13201 end;
  B13201:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-6)];
    v6 := D.Words[D.Check(D.Frame^-5)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 13219;
    D.Enter(97,D.Frame^);
    Exit;
  B13219:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13228); goto B13228 end else begin D.Step(13223); goto B13223 end;
  B13223:
    v1 := D.Words[D.Check(D.Frame^-7)];
    D.ResultWord(v1);
    PC := 13227;
    D.Enter(46,D.Frame^);
    Exit;
  B13227:
    D.ReturnFrame();
    Exit;
  B13228:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(13254); goto B13254 end else begin D.Step(13238); goto B13238 end;
  B13238:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Words[D.Check(Int64(v5)+(v3))] := 1;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(13238); goto B13238 end else begin D.Step(13254); goto B13254 end;
  B13254:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (12));
    D.Words[D.Check(D.Frame^+15)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (4));
    D.Words[D.Check(Int64(v3)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := D.Words[D.Check(D.Frame^-5)];
    v12 := LongInt(Int64(v10) * (v11));
    D.Words[D.Check(Int64(v9)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := LongInt(Int64(v15) + (12));
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(0);
    PC := 13287;
    D.Enter(2,D.Frame^);
    Exit;
  B13287:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 13294;
    D.Enter(4,D.Frame^);
    Exit;
  B13294:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v2)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(Int64(v9)+13)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(Int64(v12)+15)];
    D.Words[D.Check(Int64(v11)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(D.Frame^-2)];
    v16 := D.Words[D.Check(D.Frame^-6)];
    v17 := LongInt(Int64(v15) * (v16));
    v18 := D.Words[D.Check(D.Frame^+14)];
    v19 := D.Words[D.Check(Int64(v18)+14)];
    v20 := LongInt(Int64(v17) - (v19));
    D.Words[D.Check(Int64(v14)+2)] := v20;
    v21 := D.Words[D.Check(D.Frame^+14)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := D.Words[D.Check(D.Frame^+14)];
    v24 := D.Check(Int64(v23)+16);
    D.ResultWord(v22);
    D.ResultWord(v24);
    D.ResultWord(0);
    PC := 13330;
    D.Enter(2,D.Frame^);
    Exit;
  B13330:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (15));
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v8)+0)] := 3;
    v9 := D.Reserve(4);
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v9)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Words[D.Check(Int64(v13)+16)];
    v15 := LongInt(Int64(v14) + (3));
    D.Words[D.Check(Int64(v9)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(Int64(v16)+17)];
    v18 := LongInt(Int64(v17) + (3));
    D.Words[D.Check(Int64(v9)+3)] := v18;
    v19 := D.Words[D.Global(17)];
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(Int64(v20)+2)];
    D.ResultWord(v19);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(0);
    D.SaveValues();
    v23 := D.Words[D.Check(D.Frame^+14)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Check(Int64(v23)+2)];
    D.ResultWord(v24);
    D.ResultWord(v25);
    PC := 13388;
    D.Invoke(D.Target(15),1);
    Exit;
  B13388:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 13392;
    D.Invoke(D.Target(1),49);
    Exit;
  B13392:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^-6)];
    D.Words[D.Check(Int64(v3)+21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v5)+22)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+23)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B13414, B13420, B13426, B13428, B13430, B13431, B13439, B13448, B13450, B13452, B13453, B13465, B13475, B13487, B13489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      13414: goto B13414;
      13420: goto B13420;
      13426: goto B13426;
      13428: goto B13428;
      13430: goto B13430;
      13431: goto B13431;
      13439: goto B13439;
      13448: goto B13448;
      13450: goto B13450;
      13452: goto B13452;
      13453: goto B13453;
      13465: goto B13465;
      13475: goto B13475;
      13487: goto B13487;
      13489: goto B13489;
    else D.Trap('invalid continuation') end;
  B13414:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(13426); goto B13426 end end else begin D.Step(13420); goto B13420 end;
  B13420:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13426); goto B13426 end;
  B13426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13431); goto B13431 end else begin D.Step(13428); goto B13428 end;
  B13428:
    PC := 13430;
    D.Enter(93,D.Frame^);
    Exit;
  B13430:
    D.ReturnFrame();
    Exit;
  B13431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13448); goto B13448 end end else begin D.Step(13439); goto B13439 end;
  B13439:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+21)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(13448); goto B13448 end;
  B13448:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13453); goto B13453 end else begin D.Step(13450); goto B13450 end;
  B13450:
    PC := 13452;
    D.Enter(92,D.Frame^);
    Exit;
  B13452:
    D.ReturnFrame();
    Exit;
  B13453:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(v6);
    D.Words[D.Global(2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=0 then begin D.Step(13489); goto B13489 end else begin D.Step(13465); goto B13465 end;
  B13465:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.ResultWord(v5);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 13475;
    D.Invoke(D.Target(5),2);
    Exit;
  B13475:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    D.ResultWord(v9);
    D.ResultWord(v7);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    PC := 13487;
    D.Invoke(D.Target(5),3);
    Exit;
  B13487:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    begin D.Step(13489); goto B13489 end;
  B13489:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B13490, B13500, B13506, B13508, B13510, B13511, B13524, B13534, B13539, B13541, B13554, B13564, B13569, B13571, B13579;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      13490: goto B13490;
      13500: goto B13500;
      13506: goto B13506;
      13508: goto B13508;
      13510: goto B13510;
      13511: goto B13511;
      13524: goto B13524;
      13534: goto B13534;
      13539: goto B13539;
      13541: goto B13541;
      13554: goto B13554;
      13564: goto B13564;
      13569: goto B13569;
      13571: goto B13571;
      13579: goto B13579;
    else D.Trap('invalid continuation') end;
  B13490:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(13506); goto B13506 end end else begin D.Step(13500); goto B13500 end;
  B13500:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13506); goto B13506 end;
  B13506:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13511); goto B13511 end else begin D.Step(13508); goto B13508 end;
  B13508:
    PC := 13510;
    D.Enter(93,D.Frame^);
    Exit;
  B13510:
    D.ReturnFrame();
    Exit;
  B13511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.ExternalWord(D.Target(1),4);
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(13534); goto B13534 end else begin D.Step(13524); goto B13524 end;
  B13524:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(13534); goto B13534 end;
  B13534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(13541); goto B13541 end else begin D.Step(13539); goto B13539 end;
  B13539:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(13541); goto B13541 end;
  B13541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.ExternalWord(D.Target(1),5);
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(13564); goto B13564 end else begin D.Step(13554); goto B13554 end;
  B13554:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(13564); goto B13564 end;
  B13564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(13571); goto B13571 end else begin D.Step(13569); goto B13569 end;
  B13569:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(13571); goto B13571 end;
  B13571:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 13579;
    D.Invoke(D.Target(1),5);
    Exit;
  B13579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B13580, B13586, B13592, B13594, B13596, B13597, B13605, B13611, B13645, B13651;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      13580: goto B13580;
      13586: goto B13586;
      13592: goto B13592;
      13594: goto B13594;
      13596: goto B13596;
      13597: goto B13597;
      13605: goto B13605;
      13611: goto B13611;
      13645: goto B13645;
      13651: goto B13651;
    else D.Trap('invalid continuation') end;
  B13580:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13592); goto B13592 end end else begin D.Step(13586); goto B13586 end;
  B13586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13592); goto B13592 end;
  B13592:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13597); goto B13597 end else begin D.Step(13594); goto B13594 end;
  B13594:
    PC := 13596;
    D.Enter(93,D.Frame^);
    Exit;
  B13596:
    D.ReturnFrame();
    Exit;
  B13597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(13611); goto B13611 end else begin D.Step(13605); goto B13605 end;
  B13605:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 141;
    D.ReturnFrame();
    Exit;
  B13611:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v3) + (v7));
    D.Words[D.Global(14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := SarLongInt(v14,1 and 31);
    v16 := LongInt(Int64(v11) + (v15));
    D.Words[D.Global(15)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+7)];
    D.ResultWord(v18);
    PC := 13645;
    D.Invoke(D.Target(1),10);
    Exit;
  B13645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 13651;
    D.Invoke(D.Target(1),3);
    Exit;
  B13651:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B13652, B13658, B13664, B13666, B13668, B13669, B13676, B13678, B13679, B13685;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      13652: goto B13652;
      13658: goto B13658;
      13664: goto B13664;
      13666: goto B13666;
      13668: goto B13668;
      13669: goto B13669;
      13676: goto B13676;
      13678: goto B13678;
      13679: goto B13679;
      13685: goto B13685;
    else D.Trap('invalid continuation') end;
  B13652:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13664); goto B13664 end end else begin D.Step(13658); goto B13658 end;
  B13658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13664); goto B13664 end;
  B13664:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13669); goto B13669 end else begin D.Step(13666); goto B13666 end;
  B13666:
    PC := 13668;
    D.Enter(93,D.Frame^);
    Exit;
  B13668:
    D.ReturnFrame();
    Exit;
  B13669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    if v3=0 then begin D.Step(13679); goto B13679 end else begin D.Step(13676); goto B13676 end;
  B13676:
    PC := 13678;
    D.Enter(92,D.Frame^);
    Exit;
  B13678:
    D.ReturnFrame();
    Exit;
  B13679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 13685;
    D.Invoke(D.Target(1),4);
    Exit;
  B13685:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine147;
  label B13686, B13688, B13699, B13705, B13716;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      13686: goto B13686;
      13688: goto B13688;
      13699: goto B13699;
      13705: goto B13705;
      13716: goto B13716;
    else D.Trap('invalid continuation') end;
  B13686:
    PC := 13688;
    D.Enter(142,D.Frame^);
    Exit;
  B13688:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (12));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 13699;
    D.Enter(4,D.Frame^);
    Exit;
  B13699:
    D.ResultWord(100);
    D.ResultWord(2);
    PC := 13705;
    D.Invoke(D.Target(8),7);
    Exit;
  B13705:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (12));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 13716;
    D.Enter(4,D.Frame^);
    Exit;
  B13716:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine148;
  label B13717, B13722, B13732, B13752, B13778, B13782;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      13717: goto B13717;
      13722: goto B13722;
      13732: goto B13732;
      13752: goto B13752;
      13778: goto B13778;
      13782: goto B13782;
    else D.Trap('invalid continuation') end;
  B13717:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(0);
    PC := 13722;
    D.Invoke(D.Target(16),5);
    Exit;
  B13722:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := -(1);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(13752); goto B13752 end else begin D.Step(13732); goto B13732 end;
  B13732:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+20)];
    v10 := D.Check(v6);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := LongInt(Cardinal(v9) shl (2 and 31));
    v13 := LongInt(Int64(v11) + (v12));
    D.ResultWord(v3);
    D.ResultWord(v13);
    D.ResultWord(0);
    PC := 13752;
    D.Enter(2,D.Frame^);
    Exit;
  B13752:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+20)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (8));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+20)];
    v13 := D.Check(v9);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := LongInt(Cardinal(v12) shl (2 and 31));
    v16 := LongInt(Int64(v14) + (v15));
    D.ResultWord(v6);
    D.ResultWord(v16);
    D.ResultWord(1);
    PC := 13778;
    D.Enter(2,D.Frame^);
    Exit;
  B13778:
    D.ResultWord(1);
    PC := 13782;
    D.Invoke(D.Target(16),5);
    Exit;
  B13782:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B13783, B13795, B13801, B13803, B13805, B13806, B13813, B13816, B13821, B13825, B13828, B13830, B13833, B13835, B13843, B13852, B13855, B13857, B13858, B13867, B13869, B13871, B13872, B13881, B13883, B13885, B13886, B13897, B13911, B13913, B13922, B13925, B13934, B13936, B13937, B13946, B13948, B13954, B13960, B13967, B13974, B13980, B13986, B13987, B13998, B14000, B14003, B14012, B14014, B14015, B14026, B14028, B14031, B14040, B14042, B14043, B14051, B14056;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      13783: goto B13783;
      13795: goto B13795;
      13801: goto B13801;
      13803: goto B13803;
      13805: goto B13805;
      13806: goto B13806;
      13813: goto B13813;
      13816: goto B13816;
      13821: goto B13821;
      13825: goto B13825;
      13828: goto B13828;
      13830: goto B13830;
      13833: goto B13833;
      13835: goto B13835;
      13843: goto B13843;
      13852: goto B13852;
      13855: goto B13855;
      13857: goto B13857;
      13858: goto B13858;
      13867: goto B13867;
      13869: goto B13869;
      13871: goto B13871;
      13872: goto B13872;
      13881: goto B13881;
      13883: goto B13883;
      13885: goto B13885;
      13886: goto B13886;
      13897: goto B13897;
      13911: goto B13911;
      13913: goto B13913;
      13922: goto B13922;
      13925: goto B13925;
      13934: goto B13934;
      13936: goto B13936;
      13937: goto B13937;
      13946: goto B13946;
      13948: goto B13948;
      13954: goto B13954;
      13960: goto B13960;
      13967: goto B13967;
      13974: goto B13974;
      13980: goto B13980;
      13986: goto B13986;
      13987: goto B13987;
      13998: goto B13998;
      14000: goto B14000;
      14003: goto B14003;
      14012: goto B14012;
      14014: goto B14014;
      14015: goto B14015;
      14026: goto B14026;
      14028: goto B14028;
      14031: goto B14031;
      14040: goto B14040;
      14042: goto B14042;
      14043: goto B14043;
      14051: goto B14051;
      14056: goto B14056;
    else D.Trap('invalid continuation') end;
  B13783:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+240;
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13801); goto B13801 end end else begin D.Step(13795); goto B13795 end;
  B13795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(13801); goto B13801 end;
  B13801:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13806); goto B13806 end else begin D.Step(13803); goto B13803 end;
  B13803:
    PC := 13805;
    D.Enter(93,D.Frame^);
    Exit;
  B13805:
    D.ReturnFrame();
    Exit;
  B13806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    if v3=0 then begin D.Step(13816); goto B13816 end else begin D.Step(13813); goto B13813 end;
  B13813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 13816;
    D.Enter(49,D.Frame^);
    Exit;
  B13816:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13821;
    D.Invoke(D.Target(16),4);
    Exit;
  B13821:
    D.ResultWord(1);
    PC := 13825;
    D.Invoke(D.Target(16),5);
    Exit;
  B13825:
    PC := 13828;
    D.Invoke(D.Target(14),5);
    Exit;
  B13828:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(13833); goto B13833 end end else begin D.Step(13830); goto B13830 end;
  B13830:
    PC := 13833;
    D.Invoke(D.Target(6),2);
    Exit;
  B13833:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13825); goto B13825 end else begin D.Step(13835); goto B13835 end;
  B13835:
    v1 := D.Global(12);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 13843;
    D.Enter(90,D.Frame^);
    Exit;
  B13843:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=134));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(13986); goto B13986 end else begin D.Step(13852); goto B13852 end;
  B13852:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B13855:
    PC := 13857;
    D.Enter(147,D.Frame^);
    Exit;
  B13857:
    D.ReturnFrame();
    Exit;
  B13858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 13867;
    D.Enter(143,D.Frame^);
    Exit;
  B13867:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13872); goto B13872 end else begin D.Step(13869); goto B13869 end;
  B13869:
    PC := 13871;
    D.Enter(147,D.Frame^);
    Exit;
  B13871:
    D.ReturnFrame();
    Exit;
  B13872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+23)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 13881;
    D.Enter(141,D.Frame^);
    Exit;
  B13881:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13886); goto B13886 end else begin D.Step(13883); goto B13883 end;
  B13883:
    PC := 13885;
    D.Enter(147,D.Frame^);
    Exit;
  B13885:
    D.ReturnFrame();
    Exit;
  B13886:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(14051); goto B14051 end else begin D.Step(13897); goto B13897 end;
  B13897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (2 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v2);
    D.ResultWord(v9);
    PC := 13911;
    D.Enter(143,D.Frame^);
    Exit;
  B13911:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13937); goto B13937 end else begin D.Step(13913); goto B13913 end;
  B13913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    if v6=0 then begin D.Step(13937); goto B13937 end else begin D.Step(13922); goto B13922 end;
  B13922:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 13925;
    D.Enter(148,D.Frame^);
    Exit;
  B13925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := 16 and (v2);
    if v3=0 then begin D.Step(13937); goto B13937 end else begin D.Step(13934); goto B13934 end;
  B13934:
    PC := 13936;
    D.Enter(147,D.Frame^);
    Exit;
  B13936:
    D.ReturnFrame();
    Exit;
  B13937:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(13897); goto B13897 end else begin D.Step(13946); goto B13946 end;
  B13946:
    begin D.Step(14051); goto B14051 end;
  B13948:
    v1 := D.Global(14);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(14051); goto B14051 end;
  B13954:
    v1 := D.Global(14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(14051); goto B14051 end;
  B13960:
    v1 := D.Global(14);
    Dec(D.Words[D.Check(v1)],24);
    begin D.Step(14051); goto B14051 end;
  B13967:
    v1 := D.Global(14);
    Inc(D.Words[D.Check(v1)],24);
    begin D.Step(14051); goto B14051 end;
  B13974:
    v1 := D.Global(15);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(14051); goto B14051 end;
  B13980:
    v1 := D.Global(15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(14051); goto B14051 end;
  B13986:
    v1 := D.Argument();
    begin D.Step(13987); goto B13987 end;
  B13987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v1)+4)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 13998;
    D.Enter(99,D.Frame^);
    Exit;
  B13998:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14015); goto B14015 end else begin D.Step(14000); goto B14000 end;
  B14000:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 14003;
    D.Enter(148,D.Frame^);
    Exit;
  B14003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := 16 and (v2);
    if v3=0 then begin D.Step(14051); goto B14051 end else begin D.Step(14012); goto B14012 end;
  B14012:
    PC := 14014;
    D.Enter(147,D.Frame^);
    Exit;
  B14014:
    D.ReturnFrame();
    Exit;
  B14015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v1)+6)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 14026;
    D.Enter(99,D.Frame^);
    Exit;
  B14026:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14043); goto B14043 end else begin D.Step(14028); goto B14028 end;
  B14028:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 14031;
    D.Enter(148,D.Frame^);
    Exit;
  B14031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := 16 and (v2);
    if v3=0 then begin D.Step(14051); goto B14051 end else begin D.Step(14040); goto B14040 end;
  B14040:
    PC := 14042;
    D.Enter(147,D.Frame^);
    Exit;
  B14042:
    D.ReturnFrame();
    Exit;
  B14043:
    v1 := D.Global(14);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(15);
    v4 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(14051); goto B14051 end;
  B14051:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14056;
    D.Invoke(D.Target(16),4);
    Exit;
  B14056:
    begin D.Step(13825); goto B13825 end;
  end;
  procedure Routine52;
  label B14058, B14064, B14070, B14072, B14074, B14076, B14084, B14098;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      14058: goto B14058;
      14064: goto B14064;
      14070: goto B14070;
      14072: goto B14072;
      14074: goto B14074;
      14076: goto B14076;
      14084: goto B14084;
      14098: goto B14098;
    else D.Trap('invalid continuation') end;
  B14058:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14070); goto B14070 end end else begin D.Step(14064); goto B14064 end;
  B14064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14070); goto B14070 end;
  B14070:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14076); goto B14076 end else begin D.Step(14072); goto B14072 end;
  B14072:
    PC := 14074;
    D.Enter(93,D.Frame^);
    Exit;
  B14074:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B14076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(14098); goto B14098 end end else begin D.Step(14084); goto B14084 end;
  B14084:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+21)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := Ord(v2 <= v7);
    D.ResultWord(v8);
    begin D.Step(14098); goto B14098 end;
  B14098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B14099, B14109, B14115, B14117, B14119, B14122, B14133, B14148, B14150, B14152, B14161;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      14099: goto B14099;
      14109: goto B14109;
      14115: goto B14115;
      14117: goto B14117;
      14119: goto B14119;
      14122: goto B14122;
      14133: goto B14133;
      14148: goto B14148;
      14150: goto B14150;
      14152: goto B14152;
      14161: goto B14161;
    else D.Trap('invalid continuation') end;
  B14099:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(14115); goto B14115 end end else begin D.Step(14109); goto B14109 end;
  B14109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14115); goto B14115 end;
  B14115:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14122); goto B14122 end else begin D.Step(14117); goto B14117 end;
  B14117:
    PC := 14119;
    D.Enter(93,D.Frame^);
    Exit;
  B14119:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B14122:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(14161); goto B14161 end else begin D.Step(14133); goto B14133 end;
  B14133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v11);
    PC := 14148;
    D.Enter(5,D.Frame^);
    Exit;
  B14148:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14152); goto B14152 end else begin D.Step(14150); goto B14150 end;
  B14150:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B14152:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(14133); goto B14133 end else begin D.Step(14161); goto B14161 end;
  B14161:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B14164, B14170, B14176, B14178, B14180, B14181, B14189, B14199, B14216;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      14164: goto B14164;
      14170: goto B14170;
      14176: goto B14176;
      14178: goto B14178;
      14180: goto B14180;
      14181: goto B14181;
      14189: goto B14189;
      14199: goto B14199;
      14216: goto B14216;
    else D.Trap('invalid continuation') end;
  B14164:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14176); goto B14176 end end else begin D.Step(14170); goto B14170 end;
  B14170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14176); goto B14176 end;
  B14176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14181); goto B14181 end else begin D.Step(14178); goto B14178 end;
  B14178:
    PC := 14180;
    D.Enter(93,D.Frame^);
    Exit;
  B14180:
    D.ReturnFrame();
    Exit;
  B14181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(14216); goto B14216 end else begin D.Step(14189); goto B14189 end;
  B14189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(14216); goto B14216 end else begin D.Step(14199); goto B14199 end;
  B14199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+20)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 14216;
    D.Enter(2,D.Frame^);
    Exit;
  B14216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+20)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B14223, B14232, B14238, B14240, B14242, B14243, B14251, B14260, B14262, B14264, B14265, B14273, B14283, B14300, B14312;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      14223: goto B14223;
      14232: goto B14232;
      14238: goto B14238;
      14240: goto B14240;
      14242: goto B14242;
      14243: goto B14243;
      14251: goto B14251;
      14260: goto B14260;
      14262: goto B14262;
      14264: goto B14264;
      14265: goto B14265;
      14273: goto B14273;
      14283: goto B14283;
      14300: goto B14300;
      14312: goto B14312;
    else D.Trap('invalid continuation') end;
  B14223:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(14238); goto B14238 end end else begin D.Step(14232); goto B14232 end;
  B14232:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14238); goto B14238 end;
  B14238:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14243); goto B14243 end else begin D.Step(14240); goto B14240 end;
  B14240:
    PC := 14242;
    D.Enter(93,D.Frame^);
    Exit;
  B14242:
    D.ReturnFrame();
    Exit;
  B14243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(0 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14260); goto B14260 end end else begin D.Step(14251); goto B14251 end;
  B14251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+21)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(14260); goto B14260 end;
  B14260:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14265); goto B14265 end else begin D.Step(14262); goto B14262 end;
  B14262:
    PC := 14264;
    D.Enter(92,D.Frame^);
    Exit;
  B14264:
    D.ReturnFrame();
    Exit;
  B14265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(14300); goto B14300 end else begin D.Step(14273); goto B14273 end;
  B14273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(14300); goto B14300 end else begin D.Step(14283); goto B14283 end;
  B14283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+20)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 14300;
    D.Enter(2,D.Frame^);
    Exit;
  B14300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (2 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 14312;
    D.Enter(2,D.Frame^);
    Exit;
  B14312:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B14318, B14324, B14330, B14332, B14334, B14337;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      14318: goto B14318;
      14324: goto B14324;
      14330: goto B14330;
      14332: goto B14332;
      14334: goto B14334;
      14337: goto B14337;
    else D.Trap('invalid continuation') end;
  B14318:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14330); goto B14330 end end else begin D.Step(14324); goto B14324 end;
  B14324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14330); goto B14330 end;
  B14330:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14337); goto B14337 end else begin D.Step(14332); goto B14332 end;
  B14332:
    PC := 14334;
    D.Enter(93,D.Frame^);
    Exit;
  B14334:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B14337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B14342, B14357, B14363, B14365, B14367, B14368, B14373, B14384, B14386, B14388, B14389, B14399, B14400, B14405, B14453;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      14342: goto B14342;
      14357: goto B14357;
      14363: goto B14363;
      14365: goto B14365;
      14367: goto B14367;
      14368: goto B14368;
      14373: goto B14373;
      14384: goto B14384;
      14386: goto B14386;
      14388: goto B14388;
      14389: goto B14389;
      14399: goto B14399;
      14400: goto B14400;
      14405: goto B14405;
      14453: goto B14453;
    else D.Trap('invalid continuation') end;
  B14342:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(14363); goto B14363 end end else begin D.Step(14357); goto B14357 end;
  B14357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14363); goto B14363 end;
  B14363:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14368); goto B14368 end else begin D.Step(14365); goto B14365 end;
  B14365:
    PC := 14367;
    D.Enter(93,D.Frame^);
    Exit;
  B14367:
    D.ReturnFrame();
    Exit;
  B14368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 > v1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(14384); goto B14384 end end else begin D.Step(14373); goto B14373 end;
  B14373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+21)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(14384); goto B14384 end;
  B14384:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14389); goto B14389 end else begin D.Step(14386); goto B14386 end;
  B14386:
    PC := 14388;
    D.Enter(92,D.Frame^);
    Exit;
  B14388:
    D.ReturnFrame();
    Exit;
  B14389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(14400); goto B14400 end else begin D.Step(14399); goto B14399 end;
  B14399:
    D.ReturnFrame();
    Exit;
  B14400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14405;
    D.Enter(64,D.Frame^);
    Exit;
  B14405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+25);
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := 2;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+1)] := 15;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+3)];
    v28 := LongInt(Int64(v25) + (v27));
    v29 := LongInt(Int64(v28) - (1));
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    D.ResultWord(v23);
    D.ResultWord(v29);
    PC := 14453;
    D.Invoke(D.Target(1),39);
    Exit;
  B14453:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Words[D.Check(Int64(v5)+(v3))] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B14464, B14479, B14485, B14487, B14489, B14490, B14495, B14506, B14508, B14510, B14511, B14520, B14521, B14526, B14574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      14464: goto B14464;
      14479: goto B14479;
      14485: goto B14485;
      14487: goto B14487;
      14489: goto B14489;
      14490: goto B14490;
      14495: goto B14495;
      14506: goto B14506;
      14508: goto B14508;
      14510: goto B14510;
      14511: goto B14511;
      14520: goto B14520;
      14521: goto B14521;
      14526: goto B14526;
      14574: goto B14574;
    else D.Trap('invalid continuation') end;
  B14464:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(14485); goto B14485 end end else begin D.Step(14479); goto B14479 end;
  B14479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14485); goto B14485 end;
  B14485:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14490); goto B14490 end else begin D.Step(14487); goto B14487 end;
  B14487:
    PC := 14489;
    D.Enter(93,D.Frame^);
    Exit;
  B14489:
    D.ReturnFrame();
    Exit;
  B14490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 > v1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(14506); goto B14506 end end else begin D.Step(14495); goto B14495 end;
  B14495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+21)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(14506); goto B14506 end;
  B14506:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14511); goto B14511 end else begin D.Step(14508); goto B14508 end;
  B14508:
    PC := 14510;
    D.Enter(92,D.Frame^);
    Exit;
  B14510:
    D.ReturnFrame();
    Exit;
  B14511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    if v6=0 then begin D.Step(14521); goto B14521 end else begin D.Step(14520); goto B14520 end;
  B14520:
    D.ReturnFrame();
    Exit;
  B14521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14526;
    D.Enter(64,D.Frame^);
    Exit;
  B14526:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+25);
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := 2;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+1)] := 15;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+3)];
    v28 := LongInt(Int64(v25) + (v27));
    v29 := LongInt(Int64(v28) - (1));
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    D.ResultWord(v23);
    D.ResultWord(v29);
    PC := 14574;
    D.Invoke(D.Target(1),39);
    Exit;
  B14574:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Words[D.Check(Int64(v5)+(v3))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B14585, B14591, B14597, B14599, B14601, B14602, B14608;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      14585: goto B14585;
      14591: goto B14591;
      14597: goto B14597;
      14599: goto B14599;
      14601: goto B14601;
      14602: goto B14602;
      14608: goto B14608;
    else D.Trap('invalid continuation') end;
  B14585:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14597); goto B14597 end end else begin D.Step(14591); goto B14591 end;
  B14591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14597); goto B14597 end;
  B14597:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14602); goto B14602 end else begin D.Step(14599); goto B14599 end;
  B14599:
    PC := 14601;
    D.Enter(93,D.Frame^);
    Exit;
  B14601:
    D.ReturnFrame();
    Exit;
  B14602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 14608;
    D.Invoke(D.Target(1),10);
    Exit;
  B14608:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B14609, B14615, B14621, B14623, B14625, B14626, B14632;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      14609: goto B14609;
      14615: goto B14615;
      14621: goto B14621;
      14623: goto B14623;
      14625: goto B14625;
      14626: goto B14626;
      14632: goto B14632;
    else D.Trap('invalid continuation') end;
  B14609:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(14621); goto B14621 end end else begin D.Step(14615); goto B14615 end;
  B14615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14621); goto B14621 end;
  B14621:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14626); goto B14626 end else begin D.Step(14623); goto B14623 end;
  B14623:
    PC := 14625;
    D.Enter(93,D.Frame^);
    Exit;
  B14625:
    D.ReturnFrame();
    Exit;
  B14626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 14632;
    D.Invoke(D.Target(1),11);
    Exit;
  B14632:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B14633, B14642, B14648, B14650, B14652, B14653;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      14633: goto B14633;
      14642: goto B14642;
      14648: goto B14648;
      14650: goto B14650;
      14652: goto B14652;
      14653: goto B14653;
    else D.Trap('invalid continuation') end;
  B14633:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(14648); goto B14648 end end else begin D.Step(14642); goto B14642 end;
  B14642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14648); goto B14648 end;
  B14648:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14653); goto B14653 end else begin D.Step(14650); goto B14650 end;
  B14650:
    PC := 14652;
    D.Enter(93,D.Frame^);
    Exit;
  B14652:
    D.ReturnFrame();
    Exit;
  B14653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B14659, B14669, B14675, B14677, B14679, B14680, B14685, B14696, B14698, B14700, B14701;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      14659: goto B14659;
      14669: goto B14669;
      14675: goto B14675;
      14677: goto B14677;
      14679: goto B14679;
      14680: goto B14680;
      14685: goto B14685;
      14696: goto B14696;
      14698: goto B14698;
      14700: goto B14700;
      14701: goto B14701;
    else D.Trap('invalid continuation') end;
  B14659:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(14675); goto B14675 end end else begin D.Step(14669); goto B14669 end;
  B14669:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14675); goto B14675 end;
  B14675:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14680); goto B14680 end else begin D.Step(14677); goto B14677 end;
  B14677:
    PC := 14679;
    D.Enter(93,D.Frame^);
    Exit;
  B14679:
    D.ReturnFrame();
    Exit;
  B14680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(0 > v1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(14696); goto B14696 end end else begin D.Step(14685); goto B14685 end;
  B14685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+21)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(14696); goto B14696 end;
  B14696:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14701); goto B14701 end else begin D.Step(14698); goto B14698 end;
  B14698:
    PC := 14700;
    D.Enter(92,D.Frame^);
    Exit;
  B14700:
    D.ReturnFrame();
    Exit;
  B14701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (2));
    D.Words[D.Check(Int64(v8)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) + (2));
    D.Words[D.Check(Int64(v12)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := LongInt(Int64(v18) - (4));
    D.Words[D.Check(Int64(v16)+2)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v22) - (4));
    D.Words[D.Check(Int64(v20)+3)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B14736, B14745, B14751, B14753, B14755, B14756;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      14736: goto B14736;
      14745: goto B14745;
      14751: goto B14751;
      14753: goto B14753;
      14755: goto B14755;
      14756: goto B14756;
    else D.Trap('invalid continuation') end;
  B14736:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(14751); goto B14751 end end else begin D.Step(14745); goto B14745 end;
  B14745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14751); goto B14751 end;
  B14751:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14756); goto B14756 end else begin D.Step(14753); goto B14753 end;
  B14753:
    PC := 14755;
    D.Enter(93,D.Frame^);
    Exit;
  B14755:
    D.ReturnFrame();
    Exit;
  B14756:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) + (2));
    D.Words[D.Check(Int64(v7)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v13) - (4));
    D.Words[D.Check(Int64(v11)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(Int64(v17) - (4));
    D.Words[D.Check(Int64(v15)+3)] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B14786, B14807, B14814, B14816, B14818, B14819, B14824, B14837, B14839, B14841, B14842, B14849, B14853, B14854, B14883, B14928, B14932;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      14786: goto B14786;
      14807: goto B14807;
      14814: goto B14814;
      14816: goto B14816;
      14818: goto B14818;
      14819: goto B14819;
      14824: goto B14824;
      14837: goto B14837;
      14839: goto B14839;
      14841: goto B14841;
      14842: goto B14842;
      14849: goto B14849;
      14853: goto B14853;
      14854: goto B14854;
      14883: goto B14883;
      14928: goto B14928;
      14932: goto B14932;
    else D.Trap('invalid continuation') end;
  B14786:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := Ord(v7 = 2147483520);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(14814); goto B14814 end end else begin D.Step(14807); goto B14807 end;
  B14807:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14814); goto B14814 end;
  B14814:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14819); goto B14819 end else begin D.Step(14816); goto B14816 end;
  B14816:
    PC := 14818;
    D.Enter(93,D.Frame^);
    Exit;
  B14818:
    D.ReturnFrame();
    Exit;
  B14819:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(0 > v1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(14837); goto B14837 end end else begin D.Step(14824); goto B14824 end;
  B14824:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+21)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(14837); goto B14837 end;
  B14837:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14842); goto B14842 end else begin D.Step(14839); goto B14839 end;
  B14839:
    PC := 14841;
    D.Enter(92,D.Frame^);
    Exit;
  B14841:
    D.ReturnFrame();
    Exit;
  B14842:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 14849;
    D.Enter(6,D.Frame^);
    Exit;
  B14849:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14854); goto B14854 end else begin D.Step(14853); goto B14853 end;
  B14853:
    D.ReturnFrame();
    Exit;
  B14854:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (15));
    D.ForwardWords(v2,v5,10);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v13) + (4));
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 14883;
    D.Enter(64,D.Frame^);
    Exit;
  B14883:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) + (5));
    D.Words[D.Check(Int64(v1)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v14) + (8));
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := LongInt(Cardinal(v16) shl (2 and 31));
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (4));
    D.Words[D.Check(Int64(v1)+3)] := v22;
    v23 := D.Words[D.Global(17)];
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(0);
    D.SaveValues();
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v26);
    D.ResultWord(v27);
    PC := 14928;
    D.Invoke(D.Target(15),1);
    Exit;
  B14928:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 14932;
    D.Invoke(D.Target(1),49);
    Exit;
  B14932:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B14935, B14956, B14963, B14965, B14967, B14968, B14973, B14986, B14988, B14990, B14991, B14998, B15002, B15003, B15032, B15077, B15081;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      14935: goto B14935;
      14956: goto B14956;
      14963: goto B14963;
      14965: goto B14965;
      14967: goto B14967;
      14968: goto B14968;
      14973: goto B14973;
      14986: goto B14986;
      14988: goto B14988;
      14990: goto B14990;
      14991: goto B14991;
      14998: goto B14998;
      15002: goto B15002;
      15003: goto B15003;
      15032: goto B15032;
      15077: goto B15077;
      15081: goto B15081;
    else D.Trap('invalid continuation') end;
  B14935:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := Ord(v7 = 2147483520);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(14963); goto B14963 end end else begin D.Step(14956); goto B14956 end;
  B14956:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(14963); goto B14963 end;
  B14963:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14968); goto B14968 end else begin D.Step(14965); goto B14965 end;
  B14965:
    PC := 14967;
    D.Enter(93,D.Frame^);
    Exit;
  B14967:
    D.ReturnFrame();
    Exit;
  B14968:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(0 > v1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(14986); goto B14986 end end else begin D.Step(14973); goto B14973 end;
  B14973:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+21)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 >= v6);
    D.ResultWord(v7);
    begin D.Step(14986); goto B14986 end;
  B14986:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14991); goto B14991 end else begin D.Step(14988); goto B14988 end;
  B14988:
    PC := 14990;
    D.Enter(92,D.Frame^);
    Exit;
  B14990:
    D.ReturnFrame();
    Exit;
  B14991:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 14998;
    D.Enter(6,D.Frame^);
    Exit;
  B14998:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15003); goto B15003 end else begin D.Step(15002); goto B15002 end;
  B15002:
    D.ReturnFrame();
    Exit;
  B15003:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (15));
    D.ForwardWords(v2,v5,10);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v13) + (4));
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 15032;
    D.Enter(64,D.Frame^);
    Exit;
  B15032:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v14) + (8));
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := LongInt(Cardinal(v16) shl (2 and 31));
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v22;
    v23 := D.Words[D.Global(19)];
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(0);
    D.SaveValues();
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v26);
    D.ResultWord(v27);
    PC := 15077;
    D.Invoke(D.Target(15),1);
    Exit;
  B15077:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 15081;
    D.Invoke(D.Target(1),49);
    Exit;
  B15081:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B15084, B15093, B15100, B15102, B15104, B15105, B15119, B15129, B15139, B15150, B15156, B15162;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      15084: goto B15084;
      15093: goto B15093;
      15100: goto B15100;
      15102: goto B15102;
      15104: goto B15104;
      15105: goto B15105;
      15119: goto B15119;
      15129: goto B15129;
      15139: goto B15139;
      15150: goto B15150;
      15156: goto B15156;
      15162: goto B15162;
    else D.Trap('invalid continuation') end;
  B15084:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(15100); goto B15100 end end else begin D.Step(15093); goto B15093 end;
  B15093:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(29)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(15100); goto B15100 end;
  B15100:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15105); goto B15105 end else begin D.Step(15102); goto B15102 end;
  B15102:
    PC := 15104;
    D.Enter(93,D.Frame^);
    Exit;
  B15104:
    D.ReturnFrame();
    Exit;
  B15105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 15119;
    D.Enter(97,D.Frame^);
    Exit;
  B15119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 15129;
    D.Enter(97,D.Frame^);
    Exit;
  B15129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 15139;
    D.Enter(97,D.Frame^);
    Exit;
  B15139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 15150;
    D.Enter(97,D.Frame^);
    Exit;
  B15150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 15156;
    D.Invoke(D.Target(1),2);
    Exit;
  B15156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 15162;
    D.Invoke(D.Target(10),5);
    Exit;
  B15162:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B15163, B15196, B15200, B15201, B15218, B15222, B15226, B15227, B15244, B15248, B15252, B15253, B15270, B15274, B15278, B15279, B15289, B15312, B15330, B15334, B15338, B15339, B15389, B15421, B15431, B15451, B15519, B15548, B15565, B15569, B15573, B15574, B15584, B15600, B15633, B15637, B15642, B15657, B15661, B15674, B15680, B15688, B15689, B15694, B15704, B15710, B15718, B15719, B15736, B15745, B15778, B15815, B15819, B15831, B15844, B15924, B15928, B15939;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46: LongInt;
  begin
    case PC of
      15163: goto B15163;
      15196: goto B15196;
      15200: goto B15200;
      15201: goto B15201;
      15218: goto B15218;
      15222: goto B15222;
      15226: goto B15226;
      15227: goto B15227;
      15244: goto B15244;
      15248: goto B15248;
      15252: goto B15252;
      15253: goto B15253;
      15270: goto B15270;
      15274: goto B15274;
      15278: goto B15278;
      15279: goto B15279;
      15289: goto B15289;
      15312: goto B15312;
      15330: goto B15330;
      15334: goto B15334;
      15338: goto B15338;
      15339: goto B15339;
      15389: goto B15389;
      15421: goto B15421;
      15431: goto B15431;
      15451: goto B15451;
      15519: goto B15519;
      15548: goto B15548;
      15565: goto B15565;
      15569: goto B15569;
      15573: goto B15573;
      15574: goto B15574;
      15584: goto B15584;
      15600: goto B15600;
      15633: goto B15633;
      15637: goto B15637;
      15642: goto B15642;
      15657: goto B15657;
      15661: goto B15661;
      15674: goto B15674;
      15680: goto B15680;
      15688: goto B15688;
      15689: goto B15689;
      15694: goto B15694;
      15704: goto B15704;
      15710: goto B15710;
      15718: goto B15718;
      15719: goto B15719;
      15736: goto B15736;
      15745: goto B15745;
      15778: goto B15778;
      15815: goto B15815;
      15819: goto B15819;
      15831: goto B15831;
      15844: goto B15844;
      15924: goto B15924;
      15928: goto B15928;
      15939: goto B15939;
    else D.Trap('invalid continuation') end;
  B15163:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-3)] := v4;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := v8 div 4+1;
    v10 := D.Reserve(v9);
    D.Words[D.Check(D.Frame^+7)] := v10;
    D.CopyWords(v10,v7,v9);
    v11 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v12);
    D.ResultWord(18);
    PC := 15196;
    D.Enter(96,D.Frame^);
    Exit;
  B15196:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15201); goto B15201 end else begin D.Step(15200); goto B15200 end;
  B15200:
    D.ReturnFrame();
    Exit;
  B15201:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 15218;
    D.Enter(6,D.Frame^);
    Exit;
  B15218:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15227); goto B15227 end else begin D.Step(15222); goto B15222 end;
  B15222:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 15226;
    D.Enter(67,D.Frame^);
    Exit;
  B15226:
    D.ReturnFrame();
    Exit;
  B15227:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 15244;
    D.Enter(97,D.Frame^);
    Exit;
  B15244:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15253); goto B15253 end else begin D.Step(15248); goto B15248 end;
  B15248:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 15252;
    D.Enter(67,D.Frame^);
    Exit;
  B15252:
    D.ReturnFrame();
    Exit;
  B15253:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 15270;
    D.Enter(97,D.Frame^);
    Exit;
  B15270:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15279); goto B15279 end else begin D.Step(15274); goto B15274 end;
  B15274:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 15278;
    D.Enter(67,D.Frame^);
    Exit;
  B15278:
    D.ReturnFrame();
    Exit;
  B15279:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(15312); goto B15312 end else begin D.Step(15289); goto B15289 end;
  B15289:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    D.Bytes[D.ByteIndex(v10,v8)] := Byte(0);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(15289); goto B15289 end else begin D.Step(15312); goto B15312 end;
  B15312:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(16);
    PC := 15330;
    D.Enter(97,D.Frame^);
    Exit;
  B15330:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15339); goto B15339 end else begin D.Step(15334); goto B15334 end;
  B15334:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 15338;
    D.Enter(67,D.Frame^);
    Exit;
  B15338:
    D.ReturnFrame();
    Exit;
  B15339:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(0) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (8));
    v9 := D.Check(v8);
    if (0<0) or (0>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := LongInt(Cardinal(0) shl (2 and 31));
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(Int64(v12)+1)] := 0;
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := LongInt(Int64(v13) + (8));
    v15 := D.Check(v14);
    if (0<0) or (0>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := LongInt(Cardinal(0) shl (2 and 31));
    v18 := LongInt(Int64(v16) + (v17));
    D.ResultWord(v18);
    D.SaveValues();
    v19 := D.Words[D.Global(17)];
    v20 := D.Words[D.Check(D.Frame^-3)];
    v21 := D.Words[D.Check(D.Frame^-4)];
    if (0<0) or (0>v21) then D.Trap('range');
    v22 := LongInt(Int64(0) + (0));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := D.Words[D.Check(Int64(v23)+1)];
    v26 := -(1);
    D.ResultWord(v19);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(2147483520);
    D.ResultWord(v26);
    PC := 15389;
    D.Invoke(D.Target(1),52);
    Exit;
  B15389:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+2)] := v3;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Check(v6);
    if (0<0) or (0>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(0) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Global(17)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (4));
    D.Words[D.Check(Int64(v10)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v14) + (8));
    v16 := D.Check(v15);
    if (0<0) or (0>D.Words[D.Check(v16+1)]) then D.Trap('dynamic array range');
    v17 := D.Words[v16];
    v18 := LongInt(Cardinal(0) shl (2 and 31));
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := Ord(v20 < 14);
    if v21=0 then begin D.Step(15431); goto B15431 end else begin D.Step(15421); goto B15421 end;
  B15421:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(0) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v6)+3)] := 14;
    begin D.Step(15431); goto B15431 end;
  B15431:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(0) shl (2 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    D.Words[D.Check(D.Frame^+9)] := 1;
    v8 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := Ord(v8 >= 1);
    if v9=0 then begin D.Step(15548); goto B15548 end else begin D.Step(15451); goto B15451 end;
  B15451:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v8) + (8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Check(v9);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := LongInt(Cardinal(v11) shl (2 and 31));
    v15 := LongInt(Int64(v13) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := LongInt(Int64(v17) + (8));
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := LongInt(Int64(v19) - (1));
    v21 := D.Check(v18);
    if (v20<0) or (v20>D.Words[D.Check(v21+1)]) then D.Trap('dynamic array range');
    v22 := D.Words[v21];
    v23 := LongInt(Cardinal(v20) shl (2 and 31));
    v24 := LongInt(Int64(v22) + (v23));
    v25 := D.Words[D.Check(Int64(v24)+2)];
    v26 := LongInt(Int64(v16) + (v25));
    D.Words[D.Check(Int64(v7)+0)] := v26;
    v27 := D.Words[D.Check(D.Frame^+14)];
    v28 := D.Words[D.Check(D.Frame^+12)];
    v29 := LongInt(Int64(v28) + (8));
    v30 := D.Check(v29);
    if (0<0) or (0>D.Words[D.Check(v30+1)]) then D.Trap('dynamic array range');
    v31 := D.Words[v30];
    v32 := LongInt(Cardinal(0) shl (2 and 31));
    v33 := LongInt(Int64(v31) + (v32));
    v34 := D.Words[D.Check(Int64(v33)+1)];
    D.Words[D.Check(Int64(v27)+1)] := v34;
    v35 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v35);
    D.SaveValues();
    v36 := D.Words[D.Global(17)];
    v37 := D.Words[D.Check(D.Frame^-3)];
    v38 := D.Words[D.Check(D.Frame^+9)];
    v39 := D.Words[D.Check(D.Frame^-4)];
    if (v38<0) or (v38>v39) then D.Trap('range');
    v40 := LongInt(Int64(v38) + (v38));
    v41 := LongInt(Int64(v37) + (v40));
    v42 := D.Words[D.Check(Int64(v41)+0)];
    v43 := D.Words[D.Check(Int64(v41)+1)];
    v44 := -(1);
    D.ResultWord(v36);
    D.ResultWord(v42);
    D.ResultWord(v43);
    D.ResultWord(2147483520);
    D.ResultWord(v44);
    PC := 15519;
    D.Invoke(D.Target(1),52);
    Exit;
  B15519:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+2)] := v3;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Check(v7);
    if (0<0) or (0>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(0) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(Int64(v5)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+9)] := v18;
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(15451); goto B15451 end else begin D.Step(15548); goto B15548 end;
  B15548:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^-4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 15565;
    D.Enter(97,D.Frame^);
    Exit;
  B15565:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15574); goto B15574 end else begin D.Step(15569); goto B15569 end;
  B15569:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    PC := 15573;
    D.Enter(67,D.Frame^);
    Exit;
  B15573:
    D.ReturnFrame();
    Exit;
  B15574:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(15600); goto B15600 end else begin D.Step(15584); goto B15584 end;
  B15584:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Words[D.Check(Int64(v5)+(v3))] := 1;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(15584); goto B15584 end else begin D.Step(15600); goto B15600 end;
  B15600:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (2 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.Check(Int64(v9)+12)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    D.Words[D.Check(Int64(v15)+13)] := v17;
    v18 := D.Words[D.Check(D.Frame^+12)];
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    D.Words[D.Check(Int64(v18)+15)] := v20;
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Check(Int64(v21)+2)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 15633;
    D.Invoke(D.Target(15),1);
    Exit;
  B15633:
    v1 := D.Argument();
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(15642); goto B15642 end else begin D.Step(15637); goto B15637 end;
  B15637:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+14)] := 0;
    begin D.Step(15661); goto B15661 end;
  B15642:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v3)+2)];
    v6 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 15657;
    D.Invoke(D.Target(1),52);
    Exit;
  B15657:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+14)] := v3;
    begin D.Step(15661); goto B15661 end;
  B15661:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (14));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) + (7));
    D.ResultWord(v7);
    PC := 15674;
    D.Invoke(D.Target(18),1);
    Exit;
  B15674:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15689); goto B15689 end else begin D.Step(15680); goto B15680 end;
  B15680:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v2);
    PC := 15688;
    D.Enter(67,D.Frame^);
    Exit;
  B15688:
    D.ReturnFrame();
    Exit;
  B15689:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 15694;
    D.Invoke(D.Target(18),4);
    Exit;
  B15694:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 15704;
    D.Invoke(D.Target(1),6);
    Exit;
  B15704:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15719); goto B15719 end else begin D.Step(15710); goto B15710 end;
  B15710:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v2);
    PC := 15718;
    D.Enter(67,D.Frame^);
    Exit;
  B15718:
    D.ReturnFrame();
    Exit;
  B15719:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (14));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 15736;
    D.Invoke(D.Target(1),8);
    Exit;
  B15736:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 15745;
    D.Invoke(D.Target(1),5);
    Exit;
  B15745:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (15));
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v9)+0)] := 0;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := LongInt(Int64(v12) + (12));
    D.ForwardWords(v11,v13,4);
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v16) + (12));
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 15778;
    D.Enter(1,D.Frame^);
    Exit;
  B15778:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Int64(v6) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := LongInt(Int64(v9) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v10;
    v11 := D.Words[D.Global(17)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(Int64(v12)+2)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(0);
    D.SaveValues();
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(Int64(v15)+2)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 15815;
    D.Invoke(D.Target(15),1);
    Exit;
  B15815:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 15819;
    D.Invoke(D.Target(1),49);
    Exit;
  B15819:
    D.Release(4);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(15939); goto B15939 end else begin D.Step(15831); goto B15831 end;
  B15831:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (2 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 15844;
    D.Enter(1,D.Frame^);
    Exit;
  B15844:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (2 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    D.ForwardWords(v2,v9,4);
    v10 := D.Reserve(4);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v10)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v14) + (8));
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := LongInt(Cardinal(v16) shl (2 and 31));
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := LongInt(Int64(v21) + (3));
    D.Words[D.Check(Int64(v10)+2)] := v22;
    v23 := D.Words[D.Check(D.Frame^+12)];
    v24 := LongInt(Int64(v23) + (8));
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Check(v24);
    if (v25<0) or (v25>D.Words[D.Check(v26+1)]) then D.Trap('dynamic array range');
    v27 := D.Words[v26];
    v28 := LongInt(Cardinal(v25) shl (2 and 31));
    v29 := LongInt(Int64(v27) + (v28));
    v30 := D.Words[D.Check(Int64(v29)+1)];
    v31 := LongInt(Int64(v30) + (3));
    D.Words[D.Check(Int64(v10)+3)] := v31;
    v32 := D.Words[D.Global(17)];
    v33 := D.Words[D.Check(D.Frame^-3)];
    v34 := D.Words[D.Check(D.Frame^+9)];
    v35 := D.Words[D.Check(D.Frame^-4)];
    if (v34<0) or (v34>v35) then D.Trap('range');
    v36 := LongInt(Int64(v34) + (v34));
    v37 := LongInt(Int64(v33) + (v36));
    v38 := D.Words[D.Check(Int64(v37)+0)];
    v39 := D.Words[D.Check(Int64(v37)+1)];
    D.ResultWord(v32);
    D.ResultWord(v38);
    D.ResultWord(v39);
    D.ResultWord(0);
    D.SaveValues();
    v40 := D.Words[D.Check(D.Frame^-3)];
    v41 := D.Words[D.Check(D.Frame^+9)];
    v42 := D.Words[D.Check(D.Frame^-4)];
    if (v41<0) or (v41>v42) then D.Trap('range');
    v43 := LongInt(Int64(v41) + (v41));
    v44 := LongInt(Int64(v40) + (v43));
    v45 := D.Words[D.Check(Int64(v44)+0)];
    v46 := D.Words[D.Check(Int64(v44)+1)];
    D.ResultWord(v45);
    D.ResultWord(v46);
    PC := 15924;
    D.Invoke(D.Target(15),1);
    Exit;
  B15924:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 15928;
    D.Invoke(D.Target(1),49);
    Exit;
  B15928:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(15831); goto B15831 end else begin D.Step(15939); goto B15939 end;
  B15939:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+17)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B15949, B15955, B15961, B15963, B15965, B15966, B15974, B15978, B15980, B15982, B15983, B15995, B16005, B16017, B16019;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      15949: goto B15949;
      15955: goto B15955;
      15961: goto B15961;
      15963: goto B15963;
      15965: goto B15965;
      15966: goto B15966;
      15974: goto B15974;
      15978: goto B15978;
      15980: goto B15980;
      15982: goto B15982;
      15983: goto B15983;
      15995: goto B15995;
      16005: goto B16005;
      16017: goto B16017;
      16019: goto B16019;
    else D.Trap('invalid continuation') end;
  B15949:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(15961); goto B15961 end end else begin D.Step(15955); goto B15955 end;
  B15955:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(15961); goto B15961 end;
  B15961:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15966); goto B15966 end else begin D.Step(15963); goto B15963 end;
  B15963:
    PC := 15965;
    D.Enter(93,D.Frame^);
    Exit;
  B15965:
    D.ReturnFrame();
    Exit;
  B15966:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(15978); goto B15978 end end else begin D.Step(15974); goto B15974 end;
  B15974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(15978); goto B15978 end;
  B15978:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15983); goto B15983 end else begin D.Step(15980); goto B15980 end;
  B15980:
    PC := 15982;
    D.Enter(92,D.Frame^);
    Exit;
  B15982:
    D.ReturnFrame();
    Exit;
  B15983:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(v6);
    D.Words[D.Global(2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=0 then begin D.Step(16019); goto B16019 end else begin D.Step(15995); goto B15995 end;
  B15995:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.ResultWord(v5);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 16005;
    D.Invoke(D.Target(5),2);
    Exit;
  B16005:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    D.ResultWord(v9);
    D.ResultWord(v7);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    PC := 16017;
    D.Invoke(D.Target(5),3);
    Exit;
  B16017:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    begin D.Step(16019); goto B16019 end;
  B16019:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B16020, B16030, B16036, B16038, B16040, B16041, B16049;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      16020: goto B16020;
      16030: goto B16030;
      16036: goto B16036;
      16038: goto B16038;
      16040: goto B16040;
      16041: goto B16041;
      16049: goto B16049;
    else D.Trap('invalid continuation') end;
  B16020:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(16036); goto B16036 end end else begin D.Step(16030); goto B16030 end;
  B16030:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16036); goto B16036 end;
  B16036:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16041); goto B16041 end else begin D.Step(16038); goto B16038 end;
  B16038:
    PC := 16040;
    D.Enter(93,D.Frame^);
    Exit;
  B16040:
    D.ReturnFrame();
    Exit;
  B16041:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 16049;
    D.Invoke(D.Target(1),5);
    Exit;
  B16049:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B16050, B16056, B16062, B16064, B16066, B16067, B16073, B16079;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      16050: goto B16050;
      16056: goto B16056;
      16062: goto B16062;
      16064: goto B16064;
      16066: goto B16066;
      16067: goto B16067;
      16073: goto B16073;
      16079: goto B16079;
    else D.Trap('invalid continuation') end;
  B16050:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(16062); goto B16062 end end else begin D.Step(16056); goto B16056 end;
  B16056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16062); goto B16062 end;
  B16062:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16067); goto B16067 end else begin D.Step(16064); goto B16064 end;
  B16064:
    PC := 16066;
    D.Enter(93,D.Frame^);
    Exit;
  B16066:
    D.ReturnFrame();
    Exit;
  B16067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 16073;
    D.Invoke(D.Target(1),10);
    Exit;
  B16073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 16079;
    D.Invoke(D.Target(1),3);
    Exit;
  B16079:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B16080, B16086, B16092, B16094, B16096, B16097, B16103;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      16080: goto B16080;
      16086: goto B16086;
      16092: goto B16092;
      16094: goto B16094;
      16096: goto B16096;
      16097: goto B16097;
      16103: goto B16103;
    else D.Trap('invalid continuation') end;
  B16080:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(16092); goto B16092 end end else begin D.Step(16086); goto B16086 end;
  B16086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16092); goto B16092 end;
  B16092:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16097); goto B16097 end else begin D.Step(16094); goto B16094 end;
  B16094:
    PC := 16096;
    D.Enter(93,D.Frame^);
    Exit;
  B16096:
    D.ReturnFrame();
    Exit;
  B16097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 16103;
    D.Invoke(D.Target(1),4);
    Exit;
  B16103:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine149;
  label B16104, B16111, B16123, B16137, B16155, B16159;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      16104: goto B16104;
      16111: goto B16111;
      16123: goto B16123;
      16137: goto B16137;
      16155: goto B16155;
      16159: goto B16159;
    else D.Trap('invalid continuation') end;
  B16104:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(0);
    PC := 16111;
    D.Invoke(D.Target(16),5);
    Exit;
  B16111:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := -(1);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(16137); goto B16137 end else begin D.Step(16123); goto B16123 end;
  B16123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 16137;
    D.Enter(2,D.Frame^);
    Exit;
  B16137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+16)];
    v9 := D.Check(v6);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := LongInt(Cardinal(v8) shl (2 and 31));
    v12 := LongInt(Int64(v10) + (v11));
    D.ResultWord(v4);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 16155;
    D.Enter(2,D.Frame^);
    Exit;
  B16155:
    D.ResultWord(1);
    PC := 16159;
    D.Invoke(D.Target(16),5);
    Exit;
  B16159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine150;
  label B16160, B16173, B16175, B16183, B16185, B16197, B16213, B16215, B16225, B16229, B16239, B16241, B16243, B16252;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      16160: goto B16160;
      16173: goto B16173;
      16175: goto B16175;
      16183: goto B16183;
      16185: goto B16185;
      16197: goto B16197;
      16213: goto B16213;
      16215: goto B16215;
      16225: goto B16225;
      16229: goto B16229;
      16239: goto B16239;
      16241: goto B16241;
      16243: goto B16243;
      16252: goto B16252;
    else D.Trap('invalid continuation') end;
  B16160:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+17)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 16173;
    D.Enter(141,D.Frame^);
    Exit;
  B16173:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16185); goto B16185 end else begin D.Step(16175); goto B16175 end;
  B16175:
    v1 := D.ExternalWord(D.Target(18),5);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(16185); goto B16185 end else begin D.Step(16183); goto B16183 end;
  B16183:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B16185:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(16252); goto B16252 end else begin D.Step(16197); goto B16197 end;
  B16197:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    D.ResultWord(v3);
    D.ResultWord(v11);
    PC := 16213;
    D.Enter(143,D.Frame^);
    Exit;
  B16213:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16243); goto B16243 end else begin D.Step(16215); goto B16215 end;
  B16215:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    if v7=0 then begin D.Step(16243); goto B16243 end else begin D.Step(16225); goto B16225 end;
  B16225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 16229;
    D.Enter(149,v2);
    Exit;
  B16229:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := 16 and (v3);
    if v4=0 then begin D.Step(16241); goto B16241 end else begin D.Step(16239); goto B16239 end;
  B16239:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B16241:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B16243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(16197); goto B16197 end else begin D.Step(16252); goto B16252 end;
  B16252:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B16254, B16272, B16278, B16280, B16282, B16283, B16287, B16291, B16294, B16296, B16301, B16310, B16313, B16315, B16316, B16318, B16320, B16322, B16323, B16329, B16335, B16342, B16349, B16355, B16361, B16362, B16373, B16375, B16378, B16387, B16391, B16392, B16403, B16405, B16408, B16417, B16421, B16429, B16430, B16435, B16437, B16440, B16446, B16463, B16468, B16480, B16482, B16491, B16493, B16494, B16503, B16505, B16507, B16509, B16510;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      16254: goto B16254;
      16272: goto B16272;
      16278: goto B16278;
      16280: goto B16280;
      16282: goto B16282;
      16283: goto B16283;
      16287: goto B16287;
      16291: goto B16291;
      16294: goto B16294;
      16296: goto B16296;
      16301: goto B16301;
      16310: goto B16310;
      16313: goto B16313;
      16315: goto B16315;
      16316: goto B16316;
      16318: goto B16318;
      16320: goto B16320;
      16322: goto B16322;
      16323: goto B16323;
      16329: goto B16329;
      16335: goto B16335;
      16342: goto B16342;
      16349: goto B16349;
      16355: goto B16355;
      16361: goto B16361;
      16362: goto B16362;
      16373: goto B16373;
      16375: goto B16375;
      16378: goto B16378;
      16387: goto B16387;
      16391: goto B16391;
      16392: goto B16392;
      16403: goto B16403;
      16405: goto B16405;
      16408: goto B16408;
      16417: goto B16417;
      16421: goto B16421;
      16429: goto B16429;
      16430: goto B16430;
      16435: goto B16435;
      16437: goto B16437;
      16440: goto B16440;
      16446: goto B16446;
      16463: goto B16463;
      16468: goto B16468;
      16480: goto B16480;
      16482: goto B16482;
      16491: goto B16491;
      16493: goto B16493;
      16494: goto B16494;
      16503: goto B16503;
      16505: goto B16505;
      16507: goto B16507;
      16509: goto B16509;
      16510: goto B16510;
    else D.Trap('invalid continuation') end;
  B16254:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+375;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.ExternalWord(D.Target(18),5);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(16278); goto B16278 end end else begin D.Step(16272); goto B16272 end;
  B16272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16278); goto B16278 end;
  B16278:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16283); goto B16283 end else begin D.Step(16280); goto B16280 end;
  B16280:
    PC := 16282;
    D.Enter(93,D.Frame^);
    Exit;
  B16282:
    D.ReturnFrame();
    Exit;
  B16283:
    D.ResultWord(1);
    PC := 16287;
    D.Invoke(D.Target(16),5);
    Exit;
  B16287:
    D.ResultWord(1);
    PC := 16291;
    D.Invoke(D.Target(16),5);
    Exit;
  B16291:
    PC := 16294;
    D.Invoke(D.Target(14),5);
    Exit;
  B16294:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16437); goto B16437 end else begin D.Step(16296); goto B16296 end;
  B16296:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 16301;
    D.Invoke(D.Target(14),1);
    Exit;
  B16301:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=134));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(16361); goto B16361 end else begin D.Step(16310); goto B16310 end;
  B16310:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B16313:
    PC := 16315;
    D.Enter(142,D.Frame^);
    Exit;
  B16315:
    D.ReturnFrame();
    Exit;
  B16316:
    PC := 16318;
    D.Enter(150,D.Frame^);
    Exit;
  B16318:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16430); goto B16430 end else begin D.Step(16320); goto B16320 end;
  B16320:
    PC := 16322;
    D.Enter(142,D.Frame^);
    Exit;
  B16322:
    D.ReturnFrame();
    Exit;
  B16323:
    v1 := D.Global(14);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(16430); goto B16430 end;
  B16329:
    v1 := D.Global(14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(16430); goto B16430 end;
  B16335:
    v1 := D.Global(14);
    Dec(D.Words[D.Check(v1)],24);
    begin D.Step(16430); goto B16430 end;
  B16342:
    v1 := D.Global(14);
    Inc(D.Words[D.Check(v1)],24);
    begin D.Step(16430); goto B16430 end;
  B16349:
    v1 := D.Global(15);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(16430); goto B16430 end;
  B16355:
    v1 := D.Global(15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(16430); goto B16430 end;
  B16361:
    v1 := D.Argument();
    begin D.Step(16362); goto B16362 end;
  B16362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v1)+4)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 16373;
    D.Enter(99,D.Frame^);
    Exit;
  B16373:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16392); goto B16392 end else begin D.Step(16375); goto B16375 end;
  B16375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 16378;
    D.Enter(149,D.Frame^);
    Exit;
  B16378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := 16 and (v2);
    if v3=0 then begin D.Step(16430); goto B16430 end else begin D.Step(16387); goto B16387 end;
  B16387:
    D.ResultWord(0);
    PC := 16391;
    D.Invoke(D.Target(16),5);
    Exit;
  B16391:
    D.ReturnFrame();
    Exit;
  B16392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v1)+6)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 16403;
    D.Enter(99,D.Frame^);
    Exit;
  B16403:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16430); goto B16430 end else begin D.Step(16405); goto B16405 end;
  B16405:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 16408;
    D.Enter(149,D.Frame^);
    Exit;
  B16408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := 16 and (v2);
    if v3=0 then begin D.Step(16430); goto B16430 end else begin D.Step(16417); goto B16417 end;
  B16417:
    D.ResultWord(0);
    PC := 16421;
    D.Invoke(D.Target(16),5);
    Exit;
  B16421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 16429;
    D.Invoke(D.Target(18),8);
    Exit;
  B16429:
    D.ReturnFrame();
    Exit;
  B16430:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 16435;
    D.Invoke(D.Target(16),4);
    Exit;
  B16435:
    begin D.Step(16291); goto B16291 end;
  B16437:
    PC := 16440;
    D.Invoke(D.Target(18),5);
    Exit;
  B16440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 16446;
    D.Invoke(D.Target(1),10);
    Exit;
  B16446:
    v1 := D.ExternalWord(D.Target(16),6);
    D.Words[D.Global(14)] := v1;
    v2 := D.ExternalWord(D.Target(16),7);
    D.Words[D.Global(15)] := v2;
    v3 := D.ExternalWord(D.Target(18),5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(16510); goto B16510 end else begin D.Step(16463); goto B16463 end;
  B16463:
    v1 := D.ExternalWord(D.Target(18),8);
    if v1=0 then begin D.Step(16482); goto B16482 end else begin D.Step(16468); goto B16468 end;
  B16468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.ExternalWord(D.Target(18),9);
    v4 := D.ExternalWord(D.Target(18),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 16480;
    D.Invoke(D.Target(1),5);
    Exit;
  B16480:
    begin D.Step(16291); goto B16291 end;
  B16482:
    v1 := D.ExternalWord(D.Target(6),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(16494); goto B16494 end else begin D.Step(16491); goto B16491 end;
  B16491:
    PC := 16493;
    D.Enter(142,D.Frame^);
    Exit;
  B16493:
    D.ReturnFrame();
    Exit;
  B16494:
    v1 := D.ExternalWord(D.Target(6),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(16291); goto B16291 end else begin D.Step(16503); goto B16503 end;
  B16503:
    PC := 16505;
    D.Enter(150,D.Frame^);
    Exit;
  B16505:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16291); goto B16291 end else begin D.Step(16507); goto B16507 end;
  B16507:
    PC := 16509;
    D.Enter(142,D.Frame^);
    Exit;
  B16509:
    D.ReturnFrame();
    Exit;
  B16510:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B16511, B16517, B16523, B16525, B16527, B16529, B16537, B16545;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      16511: goto B16511;
      16517: goto B16517;
      16523: goto B16523;
      16525: goto B16525;
      16527: goto B16527;
      16529: goto B16529;
      16537: goto B16537;
      16545: goto B16545;
    else D.Trap('invalid continuation') end;
  B16511:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(16523); goto B16523 end end else begin D.Step(16517); goto B16517 end;
  B16517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16523); goto B16523 end;
  B16523:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16529); goto B16529 end else begin D.Step(16525); goto B16525 end;
  B16525:
    PC := 16527;
    D.Enter(93,D.Frame^);
    Exit;
  B16527:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B16529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(16545); goto B16545 end end else begin D.Step(16537); goto B16537 end;
  B16537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <= v4);
    D.ResultWord(v5);
    begin D.Step(16545); goto B16545 end;
  B16545:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B16546, B16556, B16562, B16564, B16566, B16569, B16580, B16595, B16597, B16599, B16608;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      16546: goto B16546;
      16556: goto B16556;
      16562: goto B16562;
      16564: goto B16564;
      16566: goto B16566;
      16569: goto B16569;
      16580: goto B16580;
      16595: goto B16595;
      16597: goto B16597;
      16599: goto B16599;
      16608: goto B16608;
    else D.Trap('invalid continuation') end;
  B16546:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(16562); goto B16562 end end else begin D.Step(16556); goto B16556 end;
  B16556:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16562); goto B16562 end;
  B16562:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16569); goto B16569 end else begin D.Step(16564); goto B16564 end;
  B16564:
    PC := 16566;
    D.Enter(93,D.Frame^);
    Exit;
  B16566:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B16569:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(16608); goto B16608 end else begin D.Step(16580); goto B16580 end;
  B16580:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v11);
    PC := 16595;
    D.Enter(5,D.Frame^);
    Exit;
  B16595:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16599); goto B16599 end else begin D.Step(16597); goto B16597 end;
  B16597:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B16599:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(16580); goto B16580 end else begin D.Step(16608); goto B16608 end;
  B16608:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B16611, B16617, B16623, B16625, B16627, B16628, B16636, B16646, B16663, B16669;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      16611: goto B16611;
      16617: goto B16617;
      16623: goto B16623;
      16625: goto B16625;
      16627: goto B16627;
      16628: goto B16628;
      16636: goto B16636;
      16646: goto B16646;
      16663: goto B16663;
      16669: goto B16669;
    else D.Trap('invalid continuation') end;
  B16611:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(16623); goto B16623 end end else begin D.Step(16617); goto B16617 end;
  B16617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16623); goto B16623 end;
  B16623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16628); goto B16628 end else begin D.Step(16625); goto B16625 end;
  B16625:
    PC := 16627;
    D.Enter(93,D.Frame^);
    Exit;
  B16627:
    D.ReturnFrame();
    Exit;
  B16628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(16669); goto B16669 end else begin D.Step(16636); goto B16636 end;
  B16636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(16669); goto B16669 end else begin D.Step(16646); goto B16646 end;
  B16646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 16663;
    D.Enter(2,D.Frame^);
    Exit;
  B16663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+16)] := v2;
    begin D.Step(16669); goto B16669 end;
  B16669:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B16670, B16679, B16685, B16687, B16689, B16690, B16698, B16702, B16704, B16706, B16707, B16715, B16725, B16742, B16754;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      16670: goto B16670;
      16679: goto B16679;
      16685: goto B16685;
      16687: goto B16687;
      16689: goto B16689;
      16690: goto B16690;
      16698: goto B16698;
      16702: goto B16702;
      16704: goto B16704;
      16706: goto B16706;
      16707: goto B16707;
      16715: goto B16715;
      16725: goto B16725;
      16742: goto B16742;
      16754: goto B16754;
    else D.Trap('invalid continuation') end;
  B16670:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(16685); goto B16685 end end else begin D.Step(16679); goto B16679 end;
  B16679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16685); goto B16685 end;
  B16685:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16690); goto B16690 end else begin D.Step(16687); goto B16687 end;
  B16687:
    PC := 16689;
    D.Enter(93,D.Frame^);
    Exit;
  B16689:
    D.ReturnFrame();
    Exit;
  B16690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(16702); goto B16702 end end else begin D.Step(16698); goto B16698 end;
  B16698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(16702); goto B16702 end;
  B16702:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16707); goto B16707 end else begin D.Step(16704); goto B16704 end;
  B16704:
    PC := 16706;
    D.Enter(92,D.Frame^);
    Exit;
  B16706:
    D.ReturnFrame();
    Exit;
  B16707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(16742); goto B16742 end else begin D.Step(16715); goto B16715 end;
  B16715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(16742); goto B16742 end else begin D.Step(16725); goto B16725 end;
  B16725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := LongInt(Cardinal(v6) shl (2 and 31));
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 16742;
    D.Enter(2,D.Frame^);
    Exit;
  B16742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (2 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 16754;
    D.Enter(2,D.Frame^);
    Exit;
  B16754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+16)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B16760, B16775, B16781, B16783, B16785, B16786, B16791, B16796, B16798, B16800, B16801, B16811, B16812, B16817, B16865;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      16760: goto B16760;
      16775: goto B16775;
      16781: goto B16781;
      16783: goto B16783;
      16785: goto B16785;
      16786: goto B16786;
      16791: goto B16791;
      16796: goto B16796;
      16798: goto B16798;
      16800: goto B16800;
      16801: goto B16801;
      16811: goto B16811;
      16812: goto B16812;
      16817: goto B16817;
      16865: goto B16865;
    else D.Trap('invalid continuation') end;
  B16760:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(16781); goto B16781 end end else begin D.Step(16775); goto B16775 end;
  B16775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16781); goto B16781 end;
  B16781:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16786); goto B16786 end else begin D.Step(16783); goto B16783 end;
  B16783:
    PC := 16785;
    D.Enter(93,D.Frame^);
    Exit;
  B16785:
    D.ReturnFrame();
    Exit;
  B16786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(16796); goto B16796 end end else begin D.Step(16791); goto B16791 end;
  B16791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(16796); goto B16796 end;
  B16796:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16801); goto B16801 end else begin D.Step(16798); goto B16798 end;
  B16798:
    PC := 16800;
    D.Enter(92,D.Frame^);
    Exit;
  B16800:
    D.ReturnFrame();
    Exit;
  B16801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(16812); goto B16812 end else begin D.Step(16811); goto B16811 end;
  B16811:
    D.ReturnFrame();
    Exit;
  B16812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 16817;
    D.Enter(83,D.Frame^);
    Exit;
  B16817:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+25);
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := 2;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+1)] := 15;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+3)];
    v28 := LongInt(Int64(v25) + (v27));
    v29 := LongInt(Int64(v28) - (1));
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    D.ResultWord(v23);
    D.ResultWord(v29);
    PC := 16865;
    D.Invoke(D.Target(1),39);
    Exit;
  B16865:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Words[D.Check(Int64(v5)+(v3))] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B16876, B16891, B16897, B16899, B16901, B16902, B16907, B16912, B16914, B16916, B16917, B16926, B16927, B16932, B16980;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      16876: goto B16876;
      16891: goto B16891;
      16897: goto B16897;
      16899: goto B16899;
      16901: goto B16901;
      16902: goto B16902;
      16907: goto B16907;
      16912: goto B16912;
      16914: goto B16914;
      16916: goto B16916;
      16917: goto B16917;
      16926: goto B16926;
      16927: goto B16927;
      16932: goto B16932;
      16980: goto B16980;
    else D.Trap('invalid continuation') end;
  B16876:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(16897); goto B16897 end end else begin D.Step(16891); goto B16891 end;
  B16891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(16897); goto B16897 end;
  B16897:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16902); goto B16902 end else begin D.Step(16899); goto B16899 end;
  B16899:
    PC := 16901;
    D.Enter(93,D.Frame^);
    Exit;
  B16901:
    D.ReturnFrame();
    Exit;
  B16902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(16912); goto B16912 end end else begin D.Step(16907); goto B16907 end;
  B16907:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(16912); goto B16912 end;
  B16912:
    v1 := D.Argument();
    if v1=0 then begin D.Step(16917); goto B16917 end else begin D.Step(16914); goto B16914 end;
  B16914:
    PC := 16916;
    D.Enter(92,D.Frame^);
    Exit;
  B16916:
    D.ReturnFrame();
    Exit;
  B16917:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    if v6=0 then begin D.Step(16927); goto B16927 end else begin D.Step(16926); goto B16926 end;
  B16926:
    D.ReturnFrame();
    Exit;
  B16927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 16932;
    D.Enter(83,D.Frame^);
    Exit;
  B16932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+25);
    D.ForwardWords(v1,v4,10);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := 2;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+1)] := 15;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) - (1));
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+3)];
    v28 := LongInt(Int64(v25) + (v27));
    v29 := LongInt(Int64(v28) - (1));
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    D.ResultWord(v23);
    D.ResultWord(v29);
    PC := 16980;
    D.Invoke(D.Target(1),39);
    Exit;
  B16980:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Words[D.Check(Int64(v5)+(v3))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B16991, B16997, B17003, B17005, B17007, B17010;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      16991: goto B16991;
      16997: goto B16997;
      17003: goto B17003;
      17005: goto B17005;
      17007: goto B17007;
      17010: goto B17010;
    else D.Trap('invalid continuation') end;
  B16991:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(17003); goto B17003 end end else begin D.Step(16997); goto B16997 end;
  B16997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17003); goto B17003 end;
  B17003:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17010); goto B17010 end else begin D.Step(17005); goto B17005 end;
  B17005:
    PC := 17007;
    D.Enter(93,D.Frame^);
    Exit;
  B17007:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B17010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B17015, B17021, B17027, B17029, B17031, B17032, B17038;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      17015: goto B17015;
      17021: goto B17021;
      17027: goto B17027;
      17029: goto B17029;
      17031: goto B17031;
      17032: goto B17032;
      17038: goto B17038;
    else D.Trap('invalid continuation') end;
  B17015:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(17027); goto B17027 end end else begin D.Step(17021); goto B17021 end;
  B17021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17027); goto B17027 end;
  B17027:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17032); goto B17032 end else begin D.Step(17029); goto B17029 end;
  B17029:
    PC := 17031;
    D.Enter(93,D.Frame^);
    Exit;
  B17031:
    D.ReturnFrame();
    Exit;
  B17032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 17038;
    D.Invoke(D.Target(1),10);
    Exit;
  B17038:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B17039, B17045, B17051, B17053, B17055, B17056, B17062;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      17039: goto B17039;
      17045: goto B17045;
      17051: goto B17051;
      17053: goto B17053;
      17055: goto B17055;
      17056: goto B17056;
      17062: goto B17062;
    else D.Trap('invalid continuation') end;
  B17039:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(17051); goto B17051 end end else begin D.Step(17045); goto B17045 end;
  B17045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17051); goto B17051 end;
  B17051:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17056); goto B17056 end else begin D.Step(17053); goto B17053 end;
  B17053:
    PC := 17055;
    D.Enter(93,D.Frame^);
    Exit;
  B17055:
    D.ReturnFrame();
    Exit;
  B17056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 17062;
    D.Invoke(D.Target(1),11);
    Exit;
  B17062:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B17063, B17072, B17078, B17080, B17082, B17083;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      17063: goto B17063;
      17072: goto B17072;
      17078: goto B17078;
      17080: goto B17080;
      17082: goto B17082;
      17083: goto B17083;
    else D.Trap('invalid continuation') end;
  B17063:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(17078); goto B17078 end end else begin D.Step(17072); goto B17072 end;
  B17072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17078); goto B17078 end;
  B17078:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17083); goto B17083 end else begin D.Step(17080); goto B17080 end;
  B17080:
    PC := 17082;
    D.Enter(93,D.Frame^);
    Exit;
  B17082:
    D.ReturnFrame();
    Exit;
  B17083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B17089, B17099, B17105, B17107, B17109, B17110, B17115, B17120, B17122, B17124, B17125;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      17089: goto B17089;
      17099: goto B17099;
      17105: goto B17105;
      17107: goto B17107;
      17109: goto B17109;
      17110: goto B17110;
      17115: goto B17115;
      17120: goto B17120;
      17122: goto B17122;
      17124: goto B17124;
      17125: goto B17125;
    else D.Trap('invalid continuation') end;
  B17089:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(17105); goto B17105 end end else begin D.Step(17099); goto B17099 end;
  B17099:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17105); goto B17105 end;
  B17105:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17110); goto B17110 end else begin D.Step(17107); goto B17107 end;
  B17107:
    PC := 17109;
    D.Enter(93,D.Frame^);
    Exit;
  B17109:
    D.ReturnFrame();
    Exit;
  B17110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(17120); goto B17120 end end else begin D.Step(17115); goto B17115 end;
  B17115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(17120); goto B17120 end;
  B17120:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17125); goto B17125 end else begin D.Step(17122); goto B17122 end;
  B17122:
    PC := 17124;
    D.Enter(92,D.Frame^);
    Exit;
  B17124:
    D.ReturnFrame();
    Exit;
  B17125:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (2 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (2));
    D.Words[D.Check(Int64(v8)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) + (2));
    D.Words[D.Check(Int64(v12)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := LongInt(Int64(v18) - (4));
    D.Words[D.Check(Int64(v16)+2)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := LongInt(Int64(v22) - (4));
    D.Words[D.Check(Int64(v20)+3)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B17160, B17169, B17175, B17177, B17179, B17180;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      17160: goto B17160;
      17169: goto B17169;
      17175: goto B17175;
      17177: goto B17177;
      17179: goto B17179;
      17180: goto B17180;
    else D.Trap('invalid continuation') end;
  B17160:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(17175); goto B17175 end end else begin D.Step(17169); goto B17169 end;
  B17169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17175); goto B17175 end;
  B17175:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17180); goto B17180 end else begin D.Step(17177); goto B17177 end;
  B17177:
    PC := 17179;
    D.Enter(93,D.Frame^);
    Exit;
  B17179:
    D.ReturnFrame();
    Exit;
  B17180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (12));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(Int64(v7)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v11)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(Int64(v15)+3)] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B17210, B17231, B17238, B17240, B17242, B17243, B17248, B17254, B17256, B17258, B17259, B17266, B17270, B17271, B17300, B17345, B17349;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      17210: goto B17210;
      17231: goto B17231;
      17238: goto B17238;
      17240: goto B17240;
      17242: goto B17242;
      17243: goto B17243;
      17248: goto B17248;
      17254: goto B17254;
      17256: goto B17256;
      17258: goto B17258;
      17259: goto B17259;
      17266: goto B17266;
      17270: goto B17270;
      17271: goto B17271;
      17300: goto B17300;
      17345: goto B17345;
      17349: goto B17349;
    else D.Trap('invalid continuation') end;
  B17210:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := Ord(v7 = 2147483520);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(17238); goto B17238 end end else begin D.Step(17231); goto B17231 end;
  B17231:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17238); goto B17238 end;
  B17238:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17243); goto B17243 end else begin D.Step(17240); goto B17240 end;
  B17240:
    PC := 17242;
    D.Enter(93,D.Frame^);
    Exit;
  B17242:
    D.ReturnFrame();
    Exit;
  B17243:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(17254); goto B17254 end end else begin D.Step(17248); goto B17248 end;
  B17248:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(17254); goto B17254 end;
  B17254:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17259); goto B17259 end else begin D.Step(17256); goto B17256 end;
  B17256:
    PC := 17258;
    D.Enter(92,D.Frame^);
    Exit;
  B17258:
    D.ReturnFrame();
    Exit;
  B17259:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 17266;
    D.Enter(6,D.Frame^);
    Exit;
  B17266:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(17271); goto B17271 end else begin D.Step(17270); goto B17270 end;
  B17270:
    D.ReturnFrame();
    Exit;
  B17271:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (15));
    D.ForwardWords(v2,v5,10);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v13) + (4));
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 17300;
    D.Enter(83,D.Frame^);
    Exit;
  B17300:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) + (2));
    D.Words[D.Check(Int64(v1)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v14) + (8));
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := LongInt(Cardinal(v16) shl (2 and 31));
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (4));
    D.Words[D.Check(Int64(v1)+3)] := v22;
    v23 := D.Words[D.Global(17)];
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(0);
    D.SaveValues();
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v26);
    D.ResultWord(v27);
    PC := 17345;
    D.Invoke(D.Target(15),1);
    Exit;
  B17345:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 17349;
    D.Invoke(D.Target(1),49);
    Exit;
  B17349:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B17352, B17373, B17380, B17382, B17384, B17385, B17390, B17396, B17398, B17400, B17401, B17408, B17412, B17413, B17442, B17487, B17491;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      17352: goto B17352;
      17373: goto B17373;
      17380: goto B17380;
      17382: goto B17382;
      17384: goto B17384;
      17385: goto B17385;
      17390: goto B17390;
      17396: goto B17396;
      17398: goto B17398;
      17400: goto B17400;
      17401: goto B17401;
      17408: goto B17408;
      17412: goto B17412;
      17413: goto B17413;
      17442: goto B17442;
      17487: goto B17487;
      17491: goto B17491;
    else D.Trap('invalid continuation') end;
  B17352:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := Ord(v7 = 2147483520);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(17380); goto B17380 end end else begin D.Step(17373); goto B17373 end;
  B17373:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(17380); goto B17380 end;
  B17380:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17385); goto B17385 end else begin D.Step(17382); goto B17382 end;
  B17382:
    PC := 17384;
    D.Enter(93,D.Frame^);
    Exit;
  B17384:
    D.ReturnFrame();
    Exit;
  B17385:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(17396); goto B17396 end end else begin D.Step(17390); goto B17390 end;
  B17390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(17396); goto B17396 end;
  B17396:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17401); goto B17401 end else begin D.Step(17398); goto B17398 end;
  B17398:
    PC := 17400;
    D.Enter(92,D.Frame^);
    Exit;
  B17400:
    D.ReturnFrame();
    Exit;
  B17401:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 17408;
    D.Enter(6,D.Frame^);
    Exit;
  B17408:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(17413); goto B17413 end else begin D.Step(17412); goto B17412 end;
  B17412:
    D.ReturnFrame();
    Exit;
  B17413:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (15));
    D.ForwardWords(v2,v5,10);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Words[D.Check(D.Frame^-1)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v13) + (4));
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 17442;
    D.Enter(83,D.Frame^);
    Exit;
  B17442:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := LongInt(Cardinal(v7) shl (2 and 31));
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) + (2));
    D.Words[D.Check(Int64(v1)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v14) + (8));
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := LongInt(Cardinal(v16) shl (2 and 31));
    v20 := LongInt(Int64(v18) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (2));
    D.Words[D.Check(Int64(v1)+3)] := v22;
    v23 := D.Words[D.Global(19)];
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(0);
    D.SaveValues();
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v26);
    D.ResultWord(v27);
    PC := 17487;
    D.Invoke(D.Target(15),1);
    Exit;
  B17487:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 17491;
    D.Invoke(D.Target(1),49);
    Exit;
  B17491:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B17494, B17576, B17591, B17604, B17610, B17612, B17617, B17619, B17662, B17671, B17678, B17684, B17711, B17756, B17760, B17768, B17813, B17817, B17841, B17845, B17848, B17870, B17890, B17894, B17898, B17900, B17904, B17905, B17909;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      17494: goto B17494;
      17576: goto B17576;
      17591: goto B17591;
      17604: goto B17604;
      17610: goto B17610;
      17612: goto B17612;
      17617: goto B17617;
      17619: goto B17619;
      17662: goto B17662;
      17671: goto B17671;
      17678: goto B17678;
      17684: goto B17684;
      17711: goto B17711;
      17756: goto B17756;
      17760: goto B17760;
      17768: goto B17768;
      17813: goto B17813;
      17817: goto B17817;
      17841: goto B17841;
      17845: goto B17845;
      17848: goto B17848;
      17870: goto B17870;
      17890: goto B17890;
      17894: goto B17894;
      17898: goto B17898;
      17900: goto B17900;
      17904: goto B17904;
      17905: goto B17905;
      17909: goto B17909;
    else D.Trap('invalid continuation') end;
  B17494:
    D.SaveValues();
    D.Reserve(10);
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-5)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-5)] := v4;
    v7 := D.Words[D.Check(D.Frame^-4)];
    v8 := SarLongInt(v7,2 and 31);
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Reserve(v9);
    D.Store(v9);
    v11 := D.Words[D.Check(D.Frame^-3)];
    v12 := D.Take();
    D.ForwardWords(v10,v11,v12);
    D.Words[D.Check(D.Frame^-3)] := v10;
    v13 := D.Words[D.Check(D.Frame^-2)];
    v14 := SarLongInt(v13,2 and 31);
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.Reserve(v15);
    D.Store(v15);
    v17 := D.Words[D.Check(D.Frame^-1)];
    v18 := D.Take();
    D.ForwardWords(v16,v17,v18);
    D.Words[D.Check(D.Frame^-1)] := v16;
    v19 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v19;
    v20 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+15)] := v20;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v21 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+18)] := v21;
    v22 := D.Words[D.Global(17)];
    v23 := D.Words[D.Check(D.Frame^-5)];
    v24 := D.Words[D.Check(D.Frame^-6)];
    v25 := -(1);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(2147483520);
    D.ResultWord(v25);
    PC := 17576;
    D.Invoke(D.Target(1),52);
    Exit;
  B17576:
    v1 := D.Argument();
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(D.Frame^-4)];
    v6 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 17591;
    D.Invoke(D.Target(1),52);
    Exit;
  B17591:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 17604;
    D.Invoke(D.Target(1),52);
    Exit;
  B17604:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(17612); goto B17612 end else begin D.Step(17610); goto B17610 end;
  B17610:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(17612); goto B17612 end;
  B17612:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(17619); goto B17619 end else begin D.Step(17617); goto B17617 end;
  B17617:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(17619); goto B17619 end;
  B17619:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (6));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Reserve(7);
    v5 := D.Check(D.Frame^+16);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v4)+1)] := 1;
    D.Words[D.Check(Int64(v4)+2)] := 2;
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (6));
    D.Words[D.Check(Int64(v4)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^-5)];
    v10 := D.Words[D.Check(D.Frame^-6)];
    v11 := -(1);
    D.ResultWord(16);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 17662;
    D.Enter(45,D.Frame^);
    Exit;
  B17662:
    D.Release(7);
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 17671;
    D.Enter(47,D.Frame^);
    Exit;
  B17671:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 17678;
    D.Enter(47,D.Frame^);
    Exit;
  B17678:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 17684;
    D.Enter(63,D.Frame^);
    Exit;
  B17684:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v7)+0)] := 3;
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 17711;
    D.Enter(64,D.Frame^);
    Exit;
  B17711:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Reserve(4);
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := SarLongInt(v10,1 and 31);
    D.Words[D.Check(Int64(v4)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v4)+3)] := v14;
    v15 := D.Words[D.Global(17)];
    v16 := D.Words[D.Check(D.Frame^-1)];
    v17 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(0);
    D.SaveValues();
    v18 := D.Words[D.Check(D.Frame^-1)];
    v19 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 17756;
    D.Invoke(D.Target(15),1);
    Exit;
  B17756:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 17760;
    D.Invoke(D.Target(1),49);
    Exit;
  B17760:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 17768;
    D.Enter(64,D.Frame^);
    Exit;
  B17768:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Reserve(4);
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := SarLongInt(v10,1 and 31);
    D.Words[D.Check(Int64(v4)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v4)+3)] := v14;
    v15 := D.Words[D.Global(17)];
    v16 := D.Words[D.Check(D.Frame^-3)];
    v17 := D.Words[D.Check(D.Frame^-4)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(0);
    D.SaveValues();
    v18 := D.Words[D.Check(D.Frame^-3)];
    v19 := D.Words[D.Check(D.Frame^-4)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 17813;
    D.Invoke(D.Target(15),1);
    Exit;
  B17813:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 17817;
    D.Invoke(D.Target(1),49);
    Exit;
  B17817:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^-8)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^-7)];
    v8 := D.Words[D.Check(D.Frame^+17)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := SarLongInt(v9,1 and 31);
    v11 := LongInt(Int64(v7) - (v10));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 17841;
    D.Enter(48,D.Frame^);
    Exit;
  B17841:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 17845;
    D.Enter(49,D.Frame^);
    Exit;
  B17845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(17870); goto B17870 end else begin D.Step(17848); goto B17848 end;
  B17848:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := D.Words[D.Check(D.Frame^+17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Global(14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := SarLongInt(v8,1 and 31);
    v10 := D.Words[D.Check(D.Frame^+17)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Global(15)] := v12;
    begin D.Step(17890); goto B17890 end;
  B17870:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := D.Words[D.Check(D.Frame^+17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Global(14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := SarLongInt(v8,1 and 31);
    v10 := D.Words[D.Check(D.Frame^+17)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Global(15)] := v12;
    begin D.Step(17890); goto B17890 end;
  B17890:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 17894;
    D.Enter(51,D.Frame^);
    Exit;
  B17894:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 17898;
    D.Enter(52,D.Frame^);
    Exit;
  B17898:
    v1 := D.Argument();
    if v1=0 then begin D.Step(17905); goto B17905 end else begin D.Step(17900); goto B17900 end;
  B17900:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 17904;
    D.Enter(56,D.Frame^);
    Exit;
  B17904:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(17905); goto B17905 end;
  B17905:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 17909;
    D.Enter(46,D.Frame^);
    Exit;
  B17909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B17911, B17950, B17956, B17961, B17966, B17972, B17975, B17980, B17986, B17989, B17994, B18010, B18016, B18019, B18021, B18025, B18028, B18109, B18127, B18133, B18143, B18152, B18162, B18163;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      17911: goto B17911;
      17950: goto B17950;
      17956: goto B17956;
      17961: goto B17961;
      17966: goto B17966;
      17972: goto B17972;
      17975: goto B17975;
      17980: goto B17980;
      17986: goto B17986;
      17989: goto B17989;
      17994: goto B17994;
      18010: goto B18010;
      18016: goto B18016;
      18019: goto B18019;
      18021: goto B18021;
      18025: goto B18025;
      18028: goto B18028;
      18109: goto B18109;
      18127: goto B18127;
      18133: goto B18133;
      18143: goto B18143;
      18152: goto B18152;
      18162: goto B18162;
      18163: goto B18163;
    else D.Trap('invalid continuation') end;
  B17911:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(21)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(33)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    v1 := D.Global(17);
    v2 := D.Pool()+510;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 17950;
    D.Invoke(D.Target(13),3);
    Exit;
  B17950:
    v1 := D.ExternalWord(D.Target(13),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(17961); goto B17961 end else begin D.Step(17956); goto B17956 end;
  B17956:
    v1 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Global(17)] := v1;
    begin D.Step(17961); goto B17961 end;
  B17961:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 17966;
    D.Invoke(D.Target(13),6);
    Exit;
  B17966:
    v1 := D.ExternalWord(D.Target(13),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(17975); goto B17975 end else begin D.Step(17972); goto B17972 end;
  B17972:
    D.Trap('TRAP 72');
    Exit;
  B17975:
    v1 := D.Global(33);
    D.ResultWord(v1);
    PC := 17980;
    D.Invoke(D.Target(1),1);
    Exit;
  B17980:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(17989); goto B17989 end else begin D.Step(17986); goto B17986 end;
  B17986:
    D.Trap('TRAP 72');
    Exit;
  B17989:
    v1 := D.Words[D.Global(33)];
    D.ResultWord(v1);
    PC := 17994;
    D.Invoke(D.Target(1),10);
    Exit;
  B17994:
    v1 := D.Words[D.Global(33)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 18010;
    D.Invoke(D.Target(1),6);
    Exit;
  B18010:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(18019); goto B18019 end else begin D.Step(18016); goto B18016 end;
  B18016:
    D.Trap('TRAP 72');
    Exit;
  B18019:
    PC := 18021;
    D.Enter(106,D.Frame^);
    Exit;
  B18021:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(18028); goto B18028 end else begin D.Step(18025); goto B18025 end;
  B18025:
    D.Trap('TRAP 72');
    Exit;
  B18028:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(25)] := 1280069458;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(27)] := 5788228;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(29)] := 4342098;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(28)] := 1413562956;
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(13)] := v2;
    v3 := -(2);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Global(16)] := v4;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(32)] := 0;
    D.Words[D.Global(21)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    v5 := -(1);
    D.Words[D.Global(36)] := v5;
    D.Words[D.Global(24)] := 0;
    D.Words[D.Global(8)] := 0;
    v6 := D.ExternalWord(D.Target(11),4);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 73);
    if v8=0 then begin D.Step(18127); goto B18127 end else begin D.Step(18109); goto B18109 end;
  B18109:
    v1 := D.Words[D.Global(35)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Global(36)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    D.Words[D.Global(10)] := v4;
    v5 := D.Words[D.Global(35)];
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := D.Words[D.Global(36)];
    if Cardinal(v7)>31 then D.Trap('set element');
    v8 := LongInt(Cardinal(1) shl v7);
    v9 := v6 or (v8);
    D.Words[D.Global(11)] := v9;
    begin D.Step(18133); goto B18133 end;
  B18127:
    D.Words[D.Global(9)] := 8;
    D.Words[D.Global(10)] := 7;
    D.Words[D.Global(11)] := 15;
    begin D.Step(18133); goto B18133 end;
  B18133:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(10)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Global(9)];
    v5 := v3 or (v4);
    D.Words[D.Global(22)] := v5;
    PC := 18143;
    D.Invoke(D.Target(6),8);
    Exit;
  B18143:
    v1 := D.ExternalWord(D.Target(6),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(18162); goto B18162 end else begin D.Step(18152); goto B18152 end;
  B18152:
    v1 := D.ExternalWord(D.Target(6),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    D.Words[D.Global(20)] := v4;
    begin D.Step(18162); goto B18162 end;
  B18162:
    PC := 18163;
    D.Enter(10,D.Frame^);
    Exit;
  B18163:
    D.Words[D.Global(30)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    604..604: Routine92;
    610..610: Routine93;
    616..616: Routine94;
    623..623: Routine95;
    629..648: Routine96;
    649..667: Routine97;
    668..758: Routine6;
    759..759: Routine98;
    782..823: Routine99;
    825..840: Routine100;
    843..858: Routine101;
    861..878: Routine102;
    897..938: Routine103;
    941..970: Routine11;
    974..984: Routine12;
    988..992: Routine104;
    998..1018: Routine105;
    1022..1022: Routine107;
    1043..1083: Routine108;
    1084..1456: Routine106;
    1457..1457: Routine9;
    1478..1623: Routine10;
    1624..1704: Routine109;
    1705..1760: Routine5;
    1761..1801: Routine110;
    1804..1925: Routine111;
    1926..2021: Routine112;
    2022..2106: Routine13;
    2107..2141: Routine14;
    2142..2353: Routine113;
    2374..2385: Routine1;
    2386..2401: Routine2;
    2402..2488: Routine114;
    2489..2523: Routine4;
    2524..2554: Routine3;
    2575..2678: Routine115;
    2681..2708: Routine116;
    2711..2956: Routine117;
    2959..3323: Routine118;
    3326..3745: Routine119;
    3746..3880: Routine15;
    3881..4025: Routine16;
    4026..4076: Routine120;
    4077..4195: Routine122;
    4203..4432: Routine123;
    4435..5017: Routine121;
    5020..5062: Routine17;
    5065..5093: Routine18;
    5096..5423: Routine19;
    5437..5479: Routine20;
    5484..5564: Routine124;
    5597..5724: Routine125;
    5727..6008: Routine126;
    6009..6009: Routine127;
    6033..6216: Routine128;
    6219..6700: Routine129;
    6701..6923: Routine22;
    6926..7079: Routine21;
    7080..7149: Routine28;
    7150..7170: Routine23;
    7180..7227: Routine24;
    7228..7264: Routine25;
    7265..7278: Routine130;
    7279..7557: Routine131;
    7558..7615: Routine132;
    7616..7810: Routine134;
    7811..8236: Routine135;
    8237..8412: Routine133;
    8418..8687: Routine137;
    8688..8953: Routine136;
    8955..9337: Routine26;
    9338..9354: Routine27;
    9360..9377: Routine29;
    9382..9422: Routine30;
    9483..9503: Routine31;
    9509..9551: Routine138;
    9558..9652: Routine140;
    9654..10265: Routine139;
    10268..10518: Routine32;
    10539..10669: Routine33;
    10674..10704: Routine34;
    10705..10727: Routine35;
    10728..10807: Routine36;
    10808..11245: Routine37;
    11246..11267: Routine38;
    11268..11343: Routine39;
    11346..11612: Routine40;
    11615..11773: Routine41;
    11776..11796: Routine42;
    11804..11845: Routine43;
    11848..11874: Routine44;
    11875..11908: Routine91;
    11909..11997: Routine90;
    12001..12066: Routine141;
    12068..12105: Routine142;
    12106..12119: Routine143;
    12120..12134: Routine7;
    12135..12149: Routine8;
    12150..12248: Routine145;
    12249..12352: Routine146;
    12353..12568: Routine144;
    12569..12656: Routine88;
    12658..12669: Routine89;
    12670..12746: Routine46;
    12747..13392: Routine45;
    13414..13489: Routine47;
    13490..13579: Routine48;
    13580..13651: Routine49;
    13652..13685: Routine50;
    13686..13716: Routine147;
    13717..13782: Routine148;
    13783..14056: Routine51;
    14058..14098: Routine52;
    14099..14161: Routine53;
    14164..14216: Routine55;
    14223..14312: Routine54;
    14318..14337: Routine56;
    14342..14453: Routine57;
    14464..14574: Routine58;
    14585..14608: Routine61;
    14609..14632: Routine62;
    14633..14653: Routine63;
    14659..14701: Routine64;
    14736..14756: Routine65;
    14786..14932: Routine59;
    14935..15081: Routine60;
    15084..15162: Routine67;
    15163..15939: Routine66;
    15949..16019: Routine68;
    16020..16049: Routine69;
    16050..16079: Routine70;
    16080..16103: Routine71;
    16104..16159: Routine149;
    16160..16252: Routine150;
    16254..16510: Routine72;
    16511..16545: Routine73;
    16546..16608: Routine74;
    16611..16669: Routine76;
    16670..16754: Routine75;
    16760..16865: Routine78;
    16876..16980: Routine79;
    16991..17010: Routine77;
    17015..17038: Routine80;
    17039..17062: Routine81;
    17063..17083: Routine82;
    17089..17125: Routine83;
    17160..17180: Routine84;
    17210..17349: Routine85;
    17352..17491: Routine86;
    17494..17909: Routine87;
    17911..18163: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
