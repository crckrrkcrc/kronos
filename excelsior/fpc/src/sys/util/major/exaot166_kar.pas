unit ExAot166_kar;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/kar.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init166(var Image: TCodeModule);
procedure Run166(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init166(var Image: TCodeModule);
  const DataBytes: array[0..2735] of Byte = (
    107,97,114,0,105,86,107,97,114,0,2,0,94,88,92,110,0,0,0,0,37,99,92,110,0,0,0,0,34,37,115,34,
    32,37,37,115,32,37,115,40,34,37,115,34,41,92,110,0,34,37,115,34,32,37,37,115,32,37,115,40,34,37,115,34,
    41,92,110,0,103,101,116,95,97,116,116,114,0,0,0,0,103,101,116,95,97,116,116,114,0,0,0,0,103,101,116,95,
    97,116,116,114,0,0,0,0,92,110,0,0,0,0,0,0,73,76,76,69,71,65,76,32,116,105,109,101,32,115,112,101,
    99,105,102,105,99,97,116,105,111,110,92,110,0,0,0,0,0,0,0,0,73,76,76,69,71,65,76,32,116,105,109,101,
    32,115,112,101,99,105,102,105,99,97,116,105,111,110,92,110,0,0,0,0,34,37,115,34,32,37,37,115,32,34,37,115,
    34,92,110,0,114,120,0,0,111,112,101,110,0,0,0,0,34,37,115,34,32,105,115,32,110,111,116,32,100,105,114,101,
    99,116,111,114,121,92,110,0,102,110,97,109,101,0,0,0,100,105,114,95,119,97,108,107,0,0,0,0,114,0,0,0,
    111,112,101,110,0,0,0,0,0,0,0,0,114,101,97,100,0,0,0,0,103,101,116,95,97,116,116,114,0,0,0,0,
    37,115,0,0,115,97,118,101,32,32,37,45,51,50,115,63,0,0,0,0,37,115,0,0,115,97,118,101,32,32,37,115,
    0,0,0,0,34,37,115,34,32,37,100,32,98,121,116,101,115,32,105,115,32,116,111,111,32,108,97,114,103,101,0,0,
    101,110,100,95,119,97,108,107,0,0,0,0,115,101,101,107,0,0,0,0,114,101,97,100,0,0,0,0,114,101,97,100,
    0,0,0,0,92,114,32,42,42,42,32,105,110,115,101,114,116,32,68,73,83,75,32,35,37,100,32,42,42,42,92,114,
    0,0,0,0,114,99,0,0,92,114,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,92,114,0,0,0,119,114,0,0,100,117,112,0,32,0,0,0,37,100,32,34,37,115,37,115,37,115,34,32,
    35,37,100,0,37,100,44,37,48,51,100,32,34,37,115,37,115,37,115,34,32,35,37,100,0,0,0,0,119,0,0,0,
    99,114,101,97,116,101,0,0,101,120,116,101,110,100,0,0,115,101,101,107,0,0,0,0,37,52,57,115,37,99,92,114,
    0,0,0,0,114,0,0,0,111,112,101,110,0,0,0,0,115,101,101,107,0,0,0,0,114,0,0,0,111,112,101,110,
    0,0,0,0,99,108,111,115,101,0,0,0,115,101,101,107,0,0,0,0,115,101,101,107,0,0,0,0,99,108,111,115,
    101,0,0,0,92,114,0,0,0,0,0,0,0,0,0,0,47,0,0,0,99,108,111,115,101,0,0,0,37,115,0,0,
    37,115,46,107,97,114,0,0,37,115,37,48,50,100,46,107,97,114,0,0,114,119,0,0,111,112,101,110,0,0,0,0,
    114,101,109,111,118,101,32,32,37,115,47,37,45,51,50,115,63,0,0,0,114,101,109,111,118,101,32,32,37,115,47,37,
    115,0,0,0,117,110,108,105,110,107,0,0,99,108,111,115,101,0,0,0,103,101,116,115,116,114,0,0,84,73,77,69,
    0,0,0,0,65,76,76,73,71,78,0,0,34,65,76,76,73,71,78,34,32,111,117,116,32,111,102,102,32,91,48,46,
    46,52,48,57,54,93,92,110,0,0,0,0,68,69,83,84,73,78,65,84,79,82,0,0,34,68,69,83,84,73,78,65,
    84,79,82,34,32,115,112,101,99,105,102,105,101,100,32,116,119,105,99,101,92,110,0,0,114,119,0,0,0,0,0,0,
    115,112,108,105,116,112,97,116,104,0,0,0,114,119,0,0,111,112,101,110,0,0,0,0,68,69,83,84,73,78,65,84,
    79,82,32,34,37,115,34,32,105,115,110,96,116,32,100,105,114,101,99,116,111,114,121,92,110,0,0,0,115,105,122,101,
    32,101,120,112,101,99,116,101,100,32,105,110,32,34,37,115,34,92,110,0,115,105,122,101,32,109,117,115,116,32,98,101,
    32,62,32,54,52,32,40,75,66,41,33,92,110,0,0,0,0,0,0,0,42,0,0,0,68,69,83,84,73,78,65,84,
    79,82,32,100,111,110,96,116,32,115,112,101,99,105,102,105,101,100,92,110,0,0,0,0,102,110,97,109,101,0,0,0,
    115,112,108,105,116,112,97,116,104,0,0,0,0,0,0,0,0,0,0,0,114,0,0,0,111,112,101,110,0,0,0,0,
    102,110,97,109,101,0,0,0,0,0,0,0,115,112,108,105,116,112,97,116,104,0,0,0,83,65,86,69,32,116,111,32,
    34,37,115,34,92,110,0,0,83,65,86,69,32,116,111,32,34,37,115,47,37,115,46,107,97,114,34,92,110,0,0,0,
    0,0,0,0,99,108,111,115,101,0,0,0,47,0,0,0,114,120,0,0,111,112,101,110,0,0,0,0,47,0,0,0,
    114,119,120,0,114,120,0,0,111,112,101,110,0,0,0,0,109,107,100,105,114,0,0,0,114,119,120,0,111,112,101,110,
    0,0,0,0,105,115,32,110,111,116,32,100,105,114,101,99,116,111,114,121,32,34,37,115,34,0,0,0,99,104,111,119,
    110,101,114,0,99,104,97,99,99,101,115,115,0,0,0,0,99,108,111,115,101,0,0,0,0,0,0,0,100,117,112,0,
    46,0,0,0,114,119,120,0,111,112,101,110,0,0,0,0,109,97,107,101,32,100,105,114,101,99,116,111,114,121,32,34,
    37,115,34,63,0,0,0,0,99,104,111,119,110,101,114,0,99,104,97,99,99,101,115,115,0,0,0,0,100,105,114,95,
    119,97,108,107,0,0,0,0,114,101,109,111,118,101,32,32,37,45,51,50,115,63,0,0,114,101,109,111,118,101,32,32,
    37,115,0,0,117,110,108,105,110,107,0,0,103,101,116,95,101,110,116,114,121,0,0,0,101,110,100,95,119,97,108,107,
    0,0,0,0,114,101,97,100,0,0,0,0,119,114,105,116,101,0,0,0,119,0,0,0,111,112,101,110,0,0,0,0,
    114,101,119,114,105,116,101,0,99,114,101,97,116,101,32,0,37,115,47,32,45,62,32,46,0,0,0,0,37,115,0,0,
    37,115,32,32,37,115,47,37,45,51,50,115,63,0,0,0,37,115,32,32,37,115,47,37,115,0,0,0,119,104,0,0,
    99,114,101,97,116,101,0,0,99,104,111,119,110,101,114,0,99,104,97,99,99,101,115,115,0,0,0,0,115,101,101,107,
    0,0,0,0,115,101,116,95,97,116,116,114,0,0,0,0,99,108,111,115,101,0,0,0,105,108,108,101,103,97,108,32,
    109,97,103,105,99,32,105,110,32,34,37,115,34,92,110,0,115,101,101,107,0,0,0,0,37,48,50,100,47,37,48,50,
    100,47,37,48,50,100,32,32,37,48,50,100,58,37,48,50,100,46,37,48,50,100,0,0,76,73,83,84,32,34,37,115,
    34,32,35,37,100,32,40,37,115,41,0,0,82,69,83,84,79,82,69,32,102,114,111,109,32,34,37,115,34,32,35,37,
    100,32,40,37,115,41,0,0,37,115,47,0,98,97,100,32,97,114,99,104,105,118,101,32,115,116,114,117,99,116,117,114,
    101,92,110,0,98,97,100,32,97,114,99,104,105,118,101,32,115,116,114,117,99,116,117,114,101,32,102,111,114,32,102,105,
    108,101,32,34,37,115,34,92,110,0,0,0,32,32,37,45,51,50,115,0,32,32,32,32,37,48,51,100,0,0,0,0,
    37,51,100,44,37,48,51,100,0,0,0,0,32,32,37,48,50,100,47,37,48,50,100,47,37,48,50,100,32,32,37,48,
    50,100,58,37,48,50,100,46,37,48,50,100,0,0,0,0,99,108,111,115,101,0,0,0,115,101,101,107,0,0,0,0,
    114,101,97,100,0,0,0,0,114,101,97,100,0,0,0,0,99,108,111,115,101,0,0,0,92,110,0,0,92,114,32,42,
    42,42,32,105,110,115,101,114,116,32,65,78,79,84,72,69,82,32,100,105,115,107,32,42,42,42,32,32,92,114,0,0,
    92,114,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    92,114,0,0,114,99,0,0,0,0,0,0,0,0,0,0,114,0,0,0,32,32,32,34,107,97,114,34,32,32,97,114,
    99,104,105,118,101,115,32,98,97,99,107,117,112,32,97,110,100,32,114,101,115,116,111,114,101,32,117,116,105,108,105,116,
    121,32,112,114,111,103,114,97,109,32,40,99,41,32,75,82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,
    32,32,107,97,114,32,32,91,45,113,114,112,93,32,112,97,116,116,101,114,110,32,91,32,100,101,115,116,105,110,97,116,
    111,114,32,93,32,32,91,97,108,108,105,103,110,61,78,93,92,110,32,32,32,32,107,97,114,32,32,91,45,113,114,112,
    93,32,64,115,111,117,114,99,101,95,116,114,101,101,95,100,101,102,95,102,105,108,101,92,110,32,32,32,32,107,97,114,
    32,32,91,45,113,108,116,99,82,117,93,32,97,114,99,104,105,118,101,95,102,105,108,101,92,110,92,110,0,0,0,0,
    32,32,32,32,32,45,104,32,104,101,108,112,92,110,32,32,32,32,32,45,113,32,115,97,118,101,47,114,101,115,116,111,
    114,101,32,97,108,108,32,102,105,108,101,115,32,119,105,116,104,111,117,116,32,113,117,101,114,121,92,110,32,32,32,32,
    32,45,114,32,114,101,109,111,118,101,32,115,111,117,114,99,101,32,102,105,108,101,115,32,97,102,116,101,114,32,97,114,
    99,104,105,118,105,110,103,92,110,92,110,32,32,32,32,32,45,108,32,108,105,115,116,32,97,114,99,104,105,118,101,92,
    110,32,32,32,32,32,45,82,32,114,111,108,108,105,110,103,32,114,101,115,116,111,114,101,92,110,32,32,32,32,32,45,
    100,32,114,101,115,116,111,114,101,32,116,111,32,99,117,114,114,101,110,116,32,100,105,114,101,99,116,111,114,121,92,110,
    32,32,32,32,32,45,99,32,99,108,101,97,110,32,100,105,114,101,99,116,111,114,121,32,66,69,70,79,82,69,32,114,
    101,115,116,111,114,101,92,110,0,0,0,0,32,32,32,32,32,45,116,32,114,101,115,116,111,114,101,32,119,105,116,104,
    111,117,116,32,116,105,109,101,32,99,104,101,99,107,92,110,32,32,32,32,32,45,117,32,114,101,115,116,111,114,101,32,
    119,105,116,104,111,117,116,32,117,115,101,114,32,38,32,112,114,111,116,101,99,116,105,111,110,32,98,105,116,115,92,110,
    32,32,32,32,32,45,105,32,105,103,110,111,114,101,32,105,47,111,32,101,114,114,111,114,115,92,110,92,110,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,76,101,111,112,111,108,100,44,32,77,97,114,32,53,32,57,49,92,110,0,0,0,114,101,97,100,0,0,0,0,
    115,101,101,107,0,0,0,0,97,108,108,105,103,110,0,0,114,0,0,0,111,112,101,110,0,0,0,0,37,115,0,0,
    114,0,0,0,111,112,101,110,0,0,0,0,105,108,108,101,103,97,108,32,109,97,103,105,99,32,105,110,32,34,37,115,
    34,92,110,0,114,0,0,0,37,115,46,107,97,114,0,0,114,0,0,0,37,115,0,0,0,0,0,0,233,27,0,0,
    124,0,0,0,46,1,0,0,64,1,0,0,96,1,0,0,134,1,0,0,147,1,0,0,160,1,0,0,218,1,0,0,
    26,2,0,0,86,2,0,0,146,2,0,0,253,2,0,0,34,3,0,0,28,6,0,0,40,6,0,0,51,6,0,0,
    194,7,0,0,18,7,0,0,121,7,0,0,183,11,0,0,27,12,0,0,133,14,0,0,223,18,0,0,129,20,0,0,
    42,22,0,0,203,21,0,0,143,23,0,0,117,26,0,0,157,27,0,0,191,27,0,0,22,0,0,0,2,0,0,0,
    18,0,0,0,1,16,0,0,3,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'kar'; Path := Name+'.pas';
    Pool := 647; Procs := 31; Code := Procs;
    Multi := 3; Extra := 4163;
    Globals := 36; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 45;
    Imports[2].Target := 7;
    Imports[3].Target := 46;
    Imports[4].Target := 34;
    Imports[5].Target := 37;
    Imports[6].Target := 64;
    Imports[7].Target := 43;
    Imports[8].Target := 41;
    Imports[9].Target := 36;
    Imports[10].Target := 56;
  end end;

procedure Run166(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B124, B131, B134, B135, B141, B143, B146, B148, B150, B153, B154, B156, B158, B162, B164, B171, B175, B180, B189, B195, B201, B207, B213, B219, B222, B224, B227, B229, B239, B241, B253, B261, B266, B272, B274, B280, B282, B288, B291, B297, B301;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      124: goto B124;
      131: goto B131;
      134: goto B134;
      135: goto B135;
      141: goto B141;
      143: goto B143;
      146: goto B146;
      148: goto B148;
      150: goto B150;
      153: goto B153;
      154: goto B154;
      156: goto B156;
      158: goto B158;
      162: goto B162;
      164: goto B164;
      171: goto B171;
      175: goto B175;
      180: goto B180;
      189: goto B189;
      195: goto B195;
      201: goto B201;
      207: goto B207;
      213: goto B213;
      219: goto B219;
      222: goto B222;
      224: goto B224;
      227: goto B227;
      229: goto B229;
      239: goto B239;
      241: goto B241;
      253: goto B253;
      261: goto B261;
      266: goto B266;
      272: goto B272;
      274: goto B274;
      280: goto B280;
      282: goto B282;
      288: goto B288;
      291: goto B291;
      297: goto B297;
      301: goto B301;
    else D.Trap('invalid continuation') end;
  B124:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(135); goto B135 end end else begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Words[D.Global(14)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(135); goto B135 end end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(143); goto B143 end else begin D.Step(141); goto B141 end;
  B141:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B143:
    PC := 146;
    D.Invoke(D.Target(8),7);
    Exit;
  B146:
    v1 := D.Argument();
    if v1=0 then begin D.Step(150); goto B150 end else begin D.Step(148); goto B148 end;
  B148:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B150:
    v1 := D.Words[D.Global(14)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(154); goto B154 end end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    begin D.Step(154); goto B154 end;
  B154:
    v1 := D.Argument();
    if v1=0 then begin D.Step(158); goto B158 end else begin D.Step(156); goto B156 end;
  B156:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B158:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(164); goto B164 end else begin D.Step(162); goto B162 end;
  B162:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B164:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 171;
    D.Invoke(D.Target(9),5);
    Exit;
  B171:
    D.ResultWord(1);
    PC := 175;
    D.Invoke(D.Target(9),27);
    Exit;
  B175:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 180;
    D.Invoke(D.Target(11),1);
    Exit;
  B180:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.ResultWord(0);
    PC := 189;
    D.Invoke(D.Target(9),27);
    Exit;
  B189:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(222); goto B222 end end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(222); goto B222 end end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 65);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(222); goto B222 end end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 73);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(222); goto B222 end end else begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 81);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(222); goto B222 end end else begin D.Step(219); goto B219 end;
  B219:
    PC := 222;
    D.Invoke(D.Target(8),7);
    Exit;
  B222:
    v1 := D.Argument();
    if v1=0 then begin D.Step(171); goto B171 end else begin D.Step(224); goto B224 end;
  B224:
    PC := 227;
    D.Invoke(D.Target(8),7);
    Exit;
  B227:
    v1 := D.Argument();
    if v1=0 then begin D.Step(241); goto B241 end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Pool()+3;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 239;
    D.Invoke(D.Target(9),5);
    Exit;
  B239:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B241:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 253;
    D.Invoke(D.Target(9),5);
    Exit;
  B253:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 81);
    if v2=0 then begin D.Step(266); goto B266 end else begin D.Step(261); goto B261 end;
  B261:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B266:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(274); goto B274 end else begin D.Step(272); goto B272 end;
  B272:
    D.Words[D.Global(15)] := 1;
    begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 97);
    if v2=0 then begin D.Step(282); goto B282 end else begin D.Step(280); goto B280 end;
  B280:
    D.Words[D.Global(14)] := 1;
    begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(291); goto B291 end else begin D.Step(288); goto B288 end;
  B288:
    D.Words[D.Global(16)] := 1;
    begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(301); goto B301 end end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 65);
    D.ResultWord(v2);
    begin D.Step(301); goto B301 end;
  B301:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B302, B308, B310;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      302: goto B302;
      308: goto B308;
      310: goto B310;
    else D.Trap('invalid continuation') end;
  B302:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <= 1);
    if v3=0 then begin D.Step(310); goto B310 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(2)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    v7 := D.Words[D.Global(2)];
    v8 := LongInt(Int64(v6) * (v7));
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B320, B349;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      320: goto B320;
      349: goto B349;
    else D.Trap('invalid continuation') end;
  B320:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := D.Pool()+7;
    v3 := D.Reserve(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.ExternalWord(D.Target(2),10);
    D.Words[D.Check(Int64(v4)+2)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(2);
    PC := 349;
    D.Invoke(D.Target(9),7);
    Exit;
  B349:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B352, B381, B389;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      352: goto B352;
      381: goto B381;
      389: goto B389;
    else D.Trap('invalid continuation') end;
  B352:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := D.Pool()+12;
    v3 := D.Reserve(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.ExternalWord(D.Target(2),10);
    D.Words[D.Check(Int64(v4)+2)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(2);
    PC := 381;
    D.Invoke(D.Target(9),7);
    Exit;
  B381:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(2),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B389:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B390, B397, B402;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      390: goto B390;
      397: goto B397;
      402: goto B402;
    else D.Trap('invalid continuation') end;
  B390:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(402); goto B402 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 402;
    D.Enter(3,D.Frame^);
    Exit;
  B402:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B403, B410, B415;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      403: goto B403;
      410: goto B410;
      415: goto B415;
    else D.Trap('invalid continuation') end;
  B403:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(415); goto B415 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 415;
    D.Enter(4,D.Frame^);
    Exit;
  B415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B416, B428, B435, B442, B449, B456, B463;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      416: goto B416;
      428: goto B428;
      435: goto B435;
      442: goto B442;
      449: goto B449;
      456: goto B456;
      463: goto B463;
    else D.Trap('invalid continuation') end;
  B416:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    PC := 428;
    D.Invoke(D.Target(2),24);
    Exit;
  B428:
    v1 := D.Pool()+17;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 435;
    D.Enter(5,D.Frame^);
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 442;
    D.Invoke(D.Target(2),24);
    Exit;
  B442:
    v1 := D.Pool()+20;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 449;
    D.Enter(5,D.Frame^);
    Exit;
  B449:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 456;
    D.Invoke(D.Target(2),24);
    Exit;
  B456:
    v1 := D.Pool()+23;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 463;
    D.Enter(5,D.Frame^);
    Exit;
  B463:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := v2 or (v4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := v5 or (v6);
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B474, B483, B489, B491, B503, B515, B527, B537;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      474: goto B474;
      483: goto B483;
      489: goto B489;
      491: goto B491;
      503: goto B503;
      515: goto B515;
      527: goto B527;
      537: goto B537;
    else D.Trap('invalid continuation') end;
  B474:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 483;
    D.Invoke(D.Target(7),1);
    Exit;
  B483:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 <= 4);
    if v2=0 then begin D.Step(491); goto B491 end else begin D.Step(489); goto B489 end;
  B489:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 46);
    if v6=0 then begin D.ResultWord(0); begin D.Step(537); goto B537 end end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 107);
    if v6=0 then begin D.ResultWord(0); begin D.Step(537); goto B537 end end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 97);
    if v6=0 then begin D.ResultWord(0); begin D.Step(537); goto B537 end end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 114);
    D.ResultWord(v6);
    begin D.Step(537); goto B537 end;
  B537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B538, B546, B549, B556, B566, B567, B582, B597;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      538: goto B538;
      546: goto B546;
      549: goto B549;
      556: goto B556;
      566: goto B566;
      567: goto B567;
      582: goto B582;
      597: goto B597;
    else D.Trap('invalid continuation') end;
  B538:
    D.SaveValues();
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 546;
    D.Invoke(D.Target(8),7);
    Exit;
  B546:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(567); goto B567 end else begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 556;
    D.Invoke(D.Target(9),5);
    Exit;
  B556:
    v1 := D.Pool()+26;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 566;
    D.Invoke(D.Target(9),5);
    Exit;
  B566:
    D.ReturnFrame();
    Exit;
  B567:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 582;
    D.Invoke(D.Target(7),4);
    Exit;
  B582:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(8),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(1);
    PC := 597;
    D.Invoke(D.Target(8),4);
    Exit;
  B597:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B598, B612, B623, B639, B650, B657;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      598: goto B598;
      612: goto B612;
      623: goto B623;
      639: goto B639;
      650: goto B650;
      657: goto B657;
    else D.Trap('invalid continuation') end;
  B598:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 612;
    D.Invoke(D.Target(7),12);
    Exit;
  B612:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(32);
    PC := 623;
    D.Invoke(D.Target(7),13);
    Exit;
  B623:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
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
    PC := 639;
    D.Invoke(D.Target(7),9);
    Exit;
  B639:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 650;
    D.Invoke(D.Target(7),12);
    Exit;
  B650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 657;
    D.Invoke(D.Target(7),7);
    Exit;
  B657:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B658, B667, B677, B683, B691, B697, B708, B713, B721, B728, B734, B742, B748, B759, B764;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      658: goto B658;
      667: goto B667;
      677: goto B677;
      683: goto B683;
      691: goto B691;
      697: goto B697;
      708: goto B708;
      713: goto B713;
      721: goto B721;
      728: goto B728;
      734: goto B734;
      742: goto B742;
      748: goto B748;
      759: goto B759;
      764: goto B764;
    else D.Trap('invalid continuation') end;
  B658:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+27;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(677); goto B677 end else begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(2);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B677:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 683;
    D.Enter(10,D.Frame^);
    Exit;
  B683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 691;
    D.Invoke(D.Target(4),11);
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(713); goto B713 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Pool()+28;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 708;
    D.Invoke(D.Target(9),5);
    Exit;
  B708:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B713:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+36;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(728); goto B728 end else begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B728:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 734;
    D.Enter(10,D.Frame^);
    Exit;
  B734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(1);
    PC := 742;
    D.Invoke(D.Target(4),11);
    Exit;
  B742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(764); goto B764 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Pool()+37;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 759;
    D.Invoke(D.Target(9),5);
    Exit;
  B759:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B764:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B765;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      765: goto B765;
    else D.Trap('invalid continuation') end;
  B765:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Check(Int64(v8)+Int64(v6)*14);
    D.ForwardWords(v4,v9,14);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Check(v10);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Check(Int64(v13)+Int64(v11)*14);
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := D.Check(Int64(v18)+Int64(v16)*14);
    D.ForwardWords(v14,v19,14);
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Check(v20);
    if (v21<0) or (v21>D.Words[D.Check(v22+1)]) then D.Trap('dynamic array range');
    v23 := D.Words[v22];
    v24 := D.Check(Int64(v23)+Int64(v21)*14);
    v25 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v24,v25,14);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B802, B820, B827, B850, B856, B882, B890, B909, B915, B926, B929, B933, B938, B949, B952, B959, B970, B984, B991, B1003, B1014, B1024, B1026, B1033, B1054, B1065, B1070, B1079, B1082, B1088, B1096, B1098, B1116, B1124, B1132, B1135, B1139, B1157, B1161, B1165, B1174, B1182, B1190, B1197, B1205, B1212, B1219, B1229, B1232, B1235, B1247, B1251, B1261, B1265, B1268, B1280, B1284, B1288, B1298, B1300, B1315, B1316, B1333, B1370, B1399, B1450, B1452, B1476, B1490, B1494, B1501, B1506, B1509, B1513, B1524, B1529, B1538, B1543, B1554, B1557, B1563;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      802: goto B802;
      820: goto B820;
      827: goto B827;
      850: goto B850;
      856: goto B856;
      882: goto B882;
      890: goto B890;
      909: goto B909;
      915: goto B915;
      926: goto B926;
      929: goto B929;
      933: goto B933;
      938: goto B938;
      949: goto B949;
      952: goto B952;
      959: goto B959;
      970: goto B970;
      984: goto B984;
      991: goto B991;
      1003: goto B1003;
      1014: goto B1014;
      1024: goto B1024;
      1026: goto B1026;
      1033: goto B1033;
      1054: goto B1054;
      1065: goto B1065;
      1070: goto B1070;
      1079: goto B1079;
      1082: goto B1082;
      1088: goto B1088;
      1096: goto B1096;
      1098: goto B1098;
      1116: goto B1116;
      1124: goto B1124;
      1132: goto B1132;
      1135: goto B1135;
      1139: goto B1139;
      1157: goto B1157;
      1161: goto B1161;
      1165: goto B1165;
      1174: goto B1174;
      1182: goto B1182;
      1190: goto B1190;
      1197: goto B1197;
      1205: goto B1205;
      1212: goto B1212;
      1219: goto B1219;
      1229: goto B1229;
      1232: goto B1232;
      1235: goto B1235;
      1247: goto B1247;
      1251: goto B1251;
      1261: goto B1261;
      1265: goto B1265;
      1268: goto B1268;
      1280: goto B1280;
      1284: goto B1284;
      1288: goto B1288;
      1298: goto B1298;
      1300: goto B1300;
      1315: goto B1315;
      1316: goto B1316;
      1333: goto B1333;
      1370: goto B1370;
      1399: goto B1399;
      1450: goto B1450;
      1452: goto B1452;
      1476: goto B1476;
      1490: goto B1490;
      1494: goto B1494;
      1501: goto B1501;
      1506: goto B1506;
      1509: goto B1509;
      1513: goto B1513;
      1524: goto B1524;
      1529: goto B1529;
      1538: goto B1538;
      1543: goto B1543;
      1554: goto B1554;
      1557: goto B1557;
      1563: goto B1563;
    else D.Trap('invalid continuation') end;
  B802:
    D.SaveValues();
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+17)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1563); goto B1563 end else begin D.Step(827); goto B827 end;
  B827:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*14);
    D.Words[D.Check(D.Frame^+18)] := v5;
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(Int64(v6)+10)];
    v9 := D.Check(D.Frame^+12);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 850;
    D.Invoke(D.Target(5),1);
    Exit;
  B850:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(890); goto B890 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.Pool()+45;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(Int64(v4)+1)] := v8;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 882;
    D.Invoke(D.Target(9),7);
    Exit;
  B882:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(5),5);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B890:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v3)+8)];
    v6 := D.Pool()+49;
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 909;
    D.Invoke(D.Target(2),1);
    Exit;
  B909:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(929); goto B929 end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Pool()+50;
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 926;
    D.Enter(3,D.Frame^);
    Exit;
  B926:
    begin D.Step(1529); goto B1529 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 933;
    D.Invoke(D.Target(2),22);
    Exit;
  B933:
    v1 := D.Argument();
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(952); goto B952 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Pool()+52;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 949;
    D.Invoke(D.Target(9),5);
    Exit;
  B949:
    begin D.Step(1529); goto B1529 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 959;
    D.Invoke(D.Target(2),11);
    Exit;
  B959:
    v1 := D.Pool()+58;
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 970;
    D.Enter(6,D.Frame^);
    Exit;
  B970:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 984;
    D.Invoke(D.Target(7),1);
    Exit;
  B984:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 991;
    D.Invoke(D.Target(6),3);
    Exit;
  B991:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v1)+8)];
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 1003;
    D.Invoke(D.Target(7),3);
    Exit;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1014;
    D.Enter(7,D.Frame^);
    Exit;
  B1014:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    PC := 1024;
    D.Invoke(D.Target(2),23);
    Exit;
  B1024:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (1);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(6);
    PC := 1054;
    D.Invoke(D.Target(2),64);
    Exit;
  B1054:
    v1 := D.Pool()+60;
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1065;
    D.Enter(6,D.Frame^);
    Exit;
  B1065:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 0;
    begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 1079;
    D.Invoke(D.Target(2),65);
    Exit;
  B1079:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1082); goto B1082 end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 and (5);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1070); goto B1070 end else begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 1096;
    D.Invoke(D.Target(5),3);
    Exit;
  B1096:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1070); goto B1070 end else begin D.Step(1098); goto B1098 end;
  B1098:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Pool()+63;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1116;
    D.Invoke(D.Target(2),46);
    Exit;
  B1116:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Pool()+64;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1132;
    D.Enter(3,D.Frame^);
    Exit;
  B1132:
    begin D.Step(1501); goto B1501 end;
  B1135:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1139;
    D.Invoke(D.Target(2),18);
    Exit;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (256));
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) * (68));
    v7 := LongInt(Int64(v2) - (v6));
    v8 := D.Argument();
    v9 := Ord(v8 < v7);
    if v9=0 then begin D.Step(1476); goto B1476 end else begin D.Step(1157); goto B1157 end;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1161;
    D.Invoke(D.Target(2),18);
    Exit;
  B1161:
    v1 := D.Argument();
    v2 := Ord(v1 < 8);
    if v2=0 then begin D.Step(1174); goto B1174 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Pool()+66;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1190); goto B1190 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 1182;
    D.Invoke(D.Target(2),34);
    Exit;
  B1182:
    v1 := D.Pool()+67;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1190;
    D.Enter(6,D.Frame^);
    Exit;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1197;
    D.Invoke(D.Target(2),24);
    Exit;
  B1197:
    v1 := D.Pool()+69;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1205;
    D.Enter(6,D.Frame^);
    Exit;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Pool()+1;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Pool()+72;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1247;
    D.Enter(9,D.Frame^);
    Exit;
  B1247:
    D.Release(1);
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Pool()+73;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1261;
    D.Enter(1,D.Frame^);
    Exit;
  B1261:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1268); goto B1268 end;
  B1268:
    v1 := D.Pool()+77;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1280;
    D.Enter(9,D.Frame^);
    Exit;
  B1280:
    D.Release(1);
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1300); goto B1300 end else begin D.Step(1288); goto B1288 end;
  B1288:
    v1 := D.Pool()+78;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1298;
    D.Enter(9,D.Frame^);
    Exit;
  B1298:
    D.Release(1);
    begin D.Step(1300); goto B1300 end;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    PC := 1315;
    D.Invoke(D.Target(2),18);
    Exit;
  B1315:
    PC := 1316;
    D.Enter(2,D.Frame^);
    Exit;
  B1316:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := LongInt(Int64(v4) + (11));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(68);
    PC := 1333;
    D.Invoke(D.Target(6),3);
    Exit;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*17);
    D.Words[D.Check(Int64(v6)+8)] := 0;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := LongInt(Int64(v7) + (11));
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Check(Int64(v11)+Int64(v9)*17);
    v13 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v12)+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+18)];
    v15 := LongInt(Int64(v14) + (11));
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := D.Check(Int64(v18)+Int64(v16)*17);
    D.ResultWord(v19);
    D.SaveValues();
    v20 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v20);
    PC := 1370;
    D.Invoke(D.Target(2),18);
    Exit;
  B1370:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := LongInt(Int64(v4) + (11));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Check(Int64(v8)+Int64(v6)*17);
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v9,v10,8);
    v11 := D.Words[D.Check(D.Frame^+18)];
    v12 := LongInt(Int64(v11) + (11));
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.Check(v12);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := D.Check(Int64(v15)+Int64(v13)*17);
    D.ResultWord(v16);
    D.SaveValues();
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(31);
    PC := 1399;
    D.Enter(7,D.Frame^);
    Exit;
  B1399:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+11)] := v2;
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := LongInt(Int64(v4) + (11));
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Check(Int64(v8)+Int64(v6)*17);
    D.Words[D.Check(Int64(v9)+13)] := 0;
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := LongInt(Int64(v10) + (11));
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Check(Int64(v14)+Int64(v12)*17);
    D.Words[D.Check(Int64(v15)+14)] := 0;
    v16 := D.Words[D.Check(D.Frame^+18)];
    v17 := LongInt(Int64(v16) + (11));
    v18 := D.Words[D.Check(D.Frame^+15)];
    v19 := D.Check(v17);
    if (v18<0) or (v18>D.Words[D.Check(v19+1)]) then D.Trap('dynamic array range');
    v20 := D.Words[v19];
    v21 := D.Check(Int64(v20)+Int64(v18)*17);
    D.Words[D.Check(Int64(v21)+15)] := 0;
    v22 := D.Words[D.Check(D.Frame^+18)];
    v23 := LongInt(Int64(v22) + (11));
    v24 := D.Words[D.Check(D.Frame^+15)];
    v25 := D.Check(v23);
    if (v24<0) or (v24>D.Words[D.Check(v25+1)]) then D.Trap('dynamic array range');
    v26 := D.Words[v25];
    v27 := D.Check(Int64(v26)+Int64(v24)*17);
    D.Words[D.Check(Int64(v27)+16)] := 0;
    v28 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v28);
    PC := 1450;
    D.Invoke(D.Target(2),23);
    Exit;
  B1450:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*17);
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := LongInt(Int64(v7) + (11));
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Check(Int64(v11)+Int64(v9)*17);
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := v13 or (1);
    D.Words[D.Check(Int64(v6)+8)] := v14;
    begin D.Step(1501); goto B1501 end;
  B1476:
    v1 := D.Pool()+81;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    PC := 1490;
    D.Invoke(D.Target(2),18);
    Exit;
  B1490:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(1);
    PC := 1494;
    D.Enter(9,D.Frame^);
    Exit;
  B1494:
    D.Release(2);
    D.ResultWord(165);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1501:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 1506;
    D.Invoke(D.Target(2),3);
    Exit;
  B1506:
    begin D.Step(1070); goto B1070 end;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1513;
    D.Invoke(D.Target(2),67);
    Exit;
  B1513:
    v1 := D.Pool()+88;
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1524;
    D.Enter(6,D.Frame^);
    Exit;
  B1524:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1529;
    D.Invoke(D.Target(2),3);
    Exit;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*14);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1543;
    D.Enter(12,D.Frame^);
    Exit;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(56);
    PC := 1554;
    D.Invoke(D.Target(6),3);
    Exit;
  B1554:
    begin D.Step(820); goto B820 end;
  B1557:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(820); goto B820 end;
  B1563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1564, B1575;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1564: goto B1564;
      1575: goto B1575;
    else D.Trap('invalid continuation') end;
  B1564:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1575;
    D.Invoke(D.Target(2),31);
    Exit;
  B1575:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1576, B1586;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1576: goto B1576;
      1586: goto B1586;
    else D.Trap('invalid continuation') end;
  B1576:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1586;
    D.Invoke(D.Target(2),30);
    Exit;
  B1586:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1587, B1593, B1601, B1608, B1613, B1620, B1625, B1632, B1636, B1641, B1645, B1648, B1651, B1655, B1668, B1670, B1680, B1685, B1693, B1698, B1703, B1708, B1713, B1718, B1722, B1727, B1730, B1732, B1736, B1738, B1742, B1747, B1750, B1753, B1764, B1769, B1771, B1781, B1786, B1789, B1792, B1796, B1802, B1809;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1587: goto B1587;
      1593: goto B1593;
      1601: goto B1601;
      1608: goto B1608;
      1613: goto B1613;
      1620: goto B1620;
      1625: goto B1625;
      1632: goto B1632;
      1636: goto B1636;
      1641: goto B1641;
      1645: goto B1645;
      1648: goto B1648;
      1651: goto B1651;
      1655: goto B1655;
      1668: goto B1668;
      1670: goto B1670;
      1680: goto B1680;
      1685: goto B1685;
      1693: goto B1693;
      1698: goto B1698;
      1703: goto B1703;
      1708: goto B1708;
      1713: goto B1713;
      1718: goto B1718;
      1722: goto B1722;
      1727: goto B1727;
      1730: goto B1730;
      1732: goto B1732;
      1736: goto B1736;
      1738: goto B1738;
      1742: goto B1742;
      1747: goto B1747;
      1750: goto B1750;
      1753: goto B1753;
      1764: goto B1764;
      1769: goto B1769;
      1771: goto B1771;
      1781: goto B1781;
      1786: goto B1786;
      1789: goto B1789;
      1792: goto B1792;
      1796: goto B1796;
      1802: goto B1802;
      1809: goto B1809;
    else D.Trap('invalid continuation') end;
  B1587:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1641); goto B1641 end else begin D.Step(1593); goto B1593 end;
  B1593:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1601;
    D.Invoke(D.Target(2),16);
    Exit;
  B1601:
    v1 := D.Pool()+91;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1608;
    D.Enter(6,D.Frame^);
    Exit;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1613;
    D.Enter(15,D.Frame^);
    Exit;
  B1613:
    v1 := D.Pool()+93;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1620;
    D.Enter(6,D.Frame^);
    Exit;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1625;
    D.Enter(15,D.Frame^);
    Exit;
  B1625:
    v1 := D.Pool()+95;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1632;
    D.Enter(6,D.Frame^);
    Exit;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1636;
    D.Invoke(D.Target(2),3);
    Exit;
  B1636:
    D.ResultWord(6);
    D.ResultWord(3);
    PC := 1641;
    D.Invoke(D.Target(4),7);
    Exit;
  B1641:
    D.ResultWord(0);
    PC := 1645;
    D.Invoke(D.Target(2),29);
    Exit;
  B1645:
    PC := 1648;
    D.Invoke(D.Target(8),7);
    Exit;
  B1648:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1670); goto B1670 end else begin D.Step(1651); goto B1651 end;
  B1651:
    D.ResultWord(1);
    PC := 1655;
    D.Invoke(D.Target(9),37);
    Exit;
  B1655:
    v1 := D.Pool()+97;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1668;
    D.Invoke(D.Target(9),5);
    Exit;
  B1668:
    D.Release(1);
    begin D.Step(1670); goto B1670 end;
  B1670:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 1680;
    D.Invoke(D.Target(2),1);
    Exit;
  B1680:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(1693); goto B1693 end else begin D.Step(1685); goto B1685 end;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1693;
    D.Invoke(D.Target(2),16);
    Exit;
  B1693:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1703;
    D.Enter(15,D.Frame^);
    Exit;
  B1703:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1708); goto B1708 end;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1713;
    D.Enter(15,D.Frame^);
    Exit;
  B1713:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1718); goto B1718 end;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1730); goto B1730 end end else begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1730); goto B1730 end end else begin D.Step(1727); goto B1727 end;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1730); goto B1730 end;
  B1730:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1736;
    D.Invoke(D.Target(2),3);
    Exit;
  B1736:
    begin D.Step(1771); goto B1771 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1742;
    D.Invoke(D.Target(2),3);
    Exit;
  B1742:
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1747;
    D.Invoke(D.Target(4),7);
    Exit;
  B1747:
    PC := 1750;
    D.Invoke(D.Target(8),7);
    Exit;
  B1750:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1753); goto B1753 end;
  B1753:
    v1 := D.Pool()+106;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1764;
    D.Invoke(D.Target(9),5);
    Exit;
  B1764:
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1769;
    D.Invoke(D.Target(4),7);
    Exit;
  B1769:
    begin D.Step(1645); goto B1645 end;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+114;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 1781;
    D.Invoke(D.Target(2),1);
    Exit;
  B1781:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(1645); goto B1645 end else begin D.Step(1786); goto B1786 end;
  B1786:
    PC := 1789;
    D.Invoke(D.Target(8),7);
    Exit;
  B1789:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1792); goto B1792 end;
  B1792:
    D.ResultWord(0);
    PC := 1796;
    D.Invoke(D.Target(9),37);
    Exit;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1802;
    D.Invoke(D.Target(2),13);
    Exit;
  B1802:
    v1 := D.Pool()+115;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1809;
    D.Enter(6,D.Frame^);
    Exit;
  B1809:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1810, B1818, B1819, B1824, B1831, B1837, B1839, B1849, B1859, B1867, B1870, B1876, B1882, B1886, B1896, B1900, B1906, B1912;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1810: goto B1810;
      1818: goto B1818;
      1819: goto B1819;
      1824: goto B1824;
      1831: goto B1831;
      1837: goto B1837;
      1839: goto B1839;
      1849: goto B1849;
      1859: goto B1859;
      1867: goto B1867;
      1870: goto B1870;
      1876: goto B1876;
      1882: goto B1882;
      1886: goto B1886;
      1896: goto B1896;
      1900: goto B1900;
      1906: goto B1906;
      1912: goto B1912;
    else D.Trap('invalid continuation') end;
  B1810:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1818;
    D.Invoke(D.Target(2),18);
    Exit;
  B1818:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1912); goto B1912 end else begin D.Step(1824); goto B1824 end;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(16388 <= v1);
    if v2=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1831); goto B1831 end;
  B1831:
    D.Words[D.Check(D.Frame^+6)] := 16388;
    begin D.Step(1839); goto B1839 end;
  B1837:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1839); goto B1839 end;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    D.ResultWord(v3);
    PC := 1849;
    D.Invoke(D.Target(2),34);
    Exit;
  B1849:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    D.ResultWord(v3);
    PC := 1859;
    D.Invoke(D.Target(2),35);
    Exit;
  B1859:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v2)],v3);
    PC := 1867;
    D.Invoke(D.Target(8),7);
    Exit;
  B1867:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1906); goto B1906 end else begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1876); goto B1876 end;
  B1876:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1906); goto B1906 end else begin D.Step(1882); goto B1882 end;
  B1882:
    D.ResultWord(1);
    PC := 1886;
    D.Invoke(D.Target(9),28);
    Exit;
  B1886:
    v1 := D.Pool()+116;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1896;
    D.Invoke(D.Target(9),5);
    Exit;
  B1896:
    D.ResultWord(0);
    PC := 1900;
    D.Invoke(D.Target(9),28);
    Exit;
  B1900:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1876); goto B1876 end;
  B1906:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(1819); goto B1819 end;
  B1912:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1913, B1922, B1945, B1948, B1983;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1913: goto B1913;
      1922: goto B1922;
      1945: goto B1945;
      1948: goto B1948;
      1983: goto B1983;
    else D.Trap('invalid continuation') end;
  B1913:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := Ord(v1 < 1000);
    if v2=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1922); goto B1922 end;
  B1922:
    v1 := D.Pool()+117;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1945;
    D.Enter(9,D.Frame^);
    Exit;
  B1945:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B1948:
    v1 := D.Pool()+121;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := KronosDivide(v3,1000,kdDiv);
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := KronosDivide(v5,1000,kdMod);
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Store(v12);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 1983;
    D.Enter(9,D.Frame^);
    Exit;
  B1983:
    D.Release(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1986, B2000, B2013, B2019, B2024, B2027, B2033, B2040, B2049, B2061, B2079, B2095, B2107, B2113, B2118, B2141, B2152, B2158, B2167, B2169, B2181, B2189, B2193, B2202, B2209, B2218, B2223, B2225, B2229, B2232, B2235, B2238, B2241, B2248, B2251, B2273, B2287, B2292, B2295, B2301, B2308, B2313, B2318, B2327, B2332, B2337, B2342, B2347, B2356, B2377, B2389, B2401, B2413, B2425, B2437, B2449, B2461, B2473, B2486, B2500, B2505, B2519, B2529, B2545, B2555, B2568, B2571, B2574, B2580, B2601, B2629, B2631, B2642, B2665, B2676, B2682, B2687, B2690, B2696, B2703, B2708, B2720, B2724, B2725, B2734, B2743, B2766, B2784, B2788, B2793, B2809, B2813, B2814, B2830, B2839, B2843;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1986: goto B1986;
      2000: goto B2000;
      2013: goto B2013;
      2019: goto B2019;
      2024: goto B2024;
      2027: goto B2027;
      2033: goto B2033;
      2040: goto B2040;
      2049: goto B2049;
      2061: goto B2061;
      2079: goto B2079;
      2095: goto B2095;
      2107: goto B2107;
      2113: goto B2113;
      2118: goto B2118;
      2141: goto B2141;
      2152: goto B2152;
      2158: goto B2158;
      2167: goto B2167;
      2169: goto B2169;
      2181: goto B2181;
      2189: goto B2189;
      2193: goto B2193;
      2202: goto B2202;
      2209: goto B2209;
      2218: goto B2218;
      2223: goto B2223;
      2225: goto B2225;
      2229: goto B2229;
      2232: goto B2232;
      2235: goto B2235;
      2238: goto B2238;
      2241: goto B2241;
      2248: goto B2248;
      2251: goto B2251;
      2273: goto B2273;
      2287: goto B2287;
      2292: goto B2292;
      2295: goto B2295;
      2301: goto B2301;
      2308: goto B2308;
      2313: goto B2313;
      2318: goto B2318;
      2327: goto B2327;
      2332: goto B2332;
      2337: goto B2337;
      2342: goto B2342;
      2347: goto B2347;
      2356: goto B2356;
      2377: goto B2377;
      2389: goto B2389;
      2401: goto B2401;
      2413: goto B2413;
      2425: goto B2425;
      2437: goto B2437;
      2449: goto B2449;
      2461: goto B2461;
      2473: goto B2473;
      2486: goto B2486;
      2500: goto B2500;
      2505: goto B2505;
      2519: goto B2519;
      2529: goto B2529;
      2545: goto B2545;
      2555: goto B2555;
      2568: goto B2568;
      2571: goto B2571;
      2574: goto B2574;
      2580: goto B2580;
      2601: goto B2601;
      2629: goto B2629;
      2631: goto B2631;
      2642: goto B2642;
      2665: goto B2665;
      2676: goto B2676;
      2682: goto B2682;
      2687: goto B2687;
      2690: goto B2690;
      2696: goto B2696;
      2703: goto B2703;
      2708: goto B2708;
      2720: goto B2720;
      2724: goto B2724;
      2725: goto B2725;
      2734: goto B2734;
      2743: goto B2743;
      2766: goto B2766;
      2784: goto B2784;
      2788: goto B2788;
      2793: goto B2793;
      2809: goto B2809;
      2813: goto B2813;
      2814: goto B2814;
      2830: goto B2830;
      2839: goto B2839;
      2843: goto B2843;
    else D.Trap('invalid continuation') end;
  B1986:
    D.SaveValues();
    D.Reserve(16);
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.ResultWord(256);
    PC := 2000;
    D.Enter(2,D.Frame^);
    Exit;
  B2000:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+23)] := v3;
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2107); goto B2107 end else begin D.Step(2013); goto B2013 end;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2019); goto B2019 end;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    begin D.Step(2027); goto B2027 end;
  B2024:
    D.Words[D.Check(D.Frame^+20)] := 0;
    begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2040); goto B2040 end else begin D.Step(2033); goto B2033 end;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    begin D.Step(2049); goto B2049 end;
  B2040:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*14);
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.Words[D.Check(D.Frame^+21)] := v6;
    begin D.Step(2049); goto B2049 end;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(D.Frame^+24)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2095); goto B2095 end else begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*14);
    v7 := LongInt(Int64(v6) + (11));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Check(Int64(v10)+Int64(v8)*17);
    v12 := D.Words[D.Check(Int64(v11)+9)];
    D.ResultWord(v12);
    PC := 2079;
    D.Enter(2,D.Frame^);
    Exit;
  B2079:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Check(Int64(v2)+36);
    v4 := D.Check(Int64(v3)+32);
    v5 := D.Argument();
    Inc(D.Words[D.Check(v5)],v4);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+24)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2061); goto B2061 end else begin D.Step(2095); goto B2095 end;
  B2095:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2013); goto B2013 end else begin D.Step(2107); goto B2107 end;
  B2107:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2113;
    D.Invoke(D.Target(2),22);
    Exit;
  B2113:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2169); goto B2169 end else begin D.Step(2118); goto B2118 end;
  B2118:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+15);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Pool()+127;
    v8 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    D.ResultWord(v8);
    PC := 2141;
    D.Invoke(D.Target(2),47);
    Exit;
  B2141:
    D.Release(2);
    v1 := D.Pool()+128;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2152;
    D.Enter(6,D.Frame^);
    Exit;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2158;
    D.Invoke(D.Target(2),21);
    Exit;
  B2158:
    v1 := D.Pool()+130;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2167;
    D.Enter(6,D.Frame^);
    Exit;
  B2167:
    begin D.Step(2181); goto B2181 end;
  B2169:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Check(D.Frame^+15);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-4)];
    v5 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2181;
    D.Enter(16,D.Frame^);
    Exit;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(8192);
    PC := 2189;
    D.Invoke(D.Target(2),28);
    Exit;
  B2189:
    D.ResultWord(1);
    PC := 2193;
    D.Invoke(D.Target(2),29);
    Exit;
  B2193:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Pool()+1;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 2202;
    D.Invoke(D.Target(2),35);
    Exit;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(1);
    PC := 2209;
    D.Invoke(D.Target(2),16);
    Exit;
  B2209:
    v1 := D.Pool()+132;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2218;
    D.Enter(6,D.Frame^);
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2223;
    D.Invoke(D.Target(4),1);
    Exit;
  B2223:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2225;
    D.Enter(14,D.Frame^);
    Exit;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2229;
    D.Enter(14,D.Frame^);
    Exit;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2232;
    D.Enter(14,D.Frame^);
    Exit;
  B2232:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2235;
    D.Enter(14,D.Frame^);
    Exit;
  B2235:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2238;
    D.Enter(14,D.Frame^);
    Exit;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2241;
    D.Enter(14,D.Frame^);
    Exit;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 2248;
    D.Enter(14,D.Frame^);
    Exit;
  B2248:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2251;
    D.Enter(14,D.Frame^);
    Exit;
  B2251:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := KronosDivide(v1,50,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+23)] := v4;
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(2568); goto B2568 end else begin D.Step(2273); goto B2273 end;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*14);
    D.Words[D.Check(D.Frame^+24)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(2292); goto B2292 end else begin D.Step(2287); goto B2287 end;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    begin D.Step(2295); goto B2295 end;
  B2292:
    D.Words[D.Check(D.Frame^+20)] := 0;
    begin D.Step(2295); goto B2295 end;
  B2295:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2308); goto B2308 end else begin D.Step(2301); goto B2301 end;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    begin D.Step(2313); goto B2313 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+21)] := v2;
    begin D.Step(2313); goto B2313 end;
  B2313:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2318;
    D.Enter(14,D.Frame^);
    Exit;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 2327;
    D.Enter(14,D.Frame^);
    Exit;
  B2327:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2332;
    D.Enter(14,D.Frame^);
    Exit;
  B2332:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2337;
    D.Enter(14,D.Frame^);
    Exit;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2342;
    D.Enter(14,D.Frame^);
    Exit;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2347;
    D.Enter(14,D.Frame^);
    Exit;
  B2347:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2356;
    D.Invoke(D.Target(2),37);
    Exit;
  B2356:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+24)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 2377;
    D.Invoke(D.Target(2),35);
    Exit;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2555); goto B2555 end else begin D.Step(2389); goto B2389 end;
  B2389:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 2401;
    D.Enter(14,D.Frame^);
    Exit;
  B2401:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    v8 := D.Words[D.Check(Int64(v7)+11)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 2413;
    D.Enter(14,D.Frame^);
    Exit;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    v8 := D.Words[D.Check(Int64(v7)+10)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 2425;
    D.Enter(14,D.Frame^);
    Exit;
  B2425:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 2437;
    D.Enter(14,D.Frame^);
    Exit;
  B2437:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    v8 := D.Words[D.Check(Int64(v7)+13)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 2449;
    D.Enter(14,D.Frame^);
    Exit;
  B2449:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    v8 := D.Words[D.Check(Int64(v7)+14)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 2461;
    D.Enter(14,D.Frame^);
    Exit;
  B2461:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    v8 := D.Words[D.Check(Int64(v7)+15)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 2473;
    D.Enter(14,D.Frame^);
    Exit;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    v8 := D.Words[D.Check(Int64(v7)+16)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 2486;
    D.Enter(14,D.Frame^);
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*17);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v7);
    PC := 2500;
    D.Invoke(D.Target(2),17);
    Exit;
  B2500:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+12)] := v2;
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2505;
    D.Enter(14,D.Frame^);
    Exit;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*17);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 2519;
    D.Invoke(D.Target(7),1);
    Exit;
  B2519:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2529;
    D.Invoke(D.Target(2),37);
    Exit;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    v8 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(7);
    D.ResultWord(v8);
    PC := 2545;
    D.Invoke(D.Target(2),35);
    Exit;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2389); goto B2389 end else begin D.Step(2555); goto B2555 end;
  B2555:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2273); goto B2273 end else begin D.Step(2568); goto B2568 end;
  B2568:
    PC := 2571;
    D.Invoke(D.Target(8),7);
    Exit;
  B2571:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2631); goto B2631 end else begin D.Step(2574); goto B2574 end;
  B2574:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+23)] := 48;
    begin D.Step(2580); goto B2580 end;
  B2580:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(9),5);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+23)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2580); goto B2580 end else begin D.Step(2601); goto B2601 end;
  B2601:
    v1 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v1,49)] := Byte(0);
    v2 := D.Pool()+134;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(3)];
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(9),5);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Bytes[D.ByteIndex(v7,2)];
    D.Store(v8);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2629;
    D.Invoke(D.Target(9),5);
    Exit;
  B2629:
    D.Release(2);
    begin D.Step(2631); goto B2631 end;
  B2631:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+23)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin PC := 2896; Exit end else begin D.Step(2642); goto B2642 end;
  B2642:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*14);
    D.Words[D.Check(D.Frame^+24)] := v5;
    v6 := D.Check(D.Frame^+16);
    v7 := D.Words[D.Check(D.Frame^+24)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(Int64(v7)+8)];
    v10 := D.Pool()+137;
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 2665;
    D.Invoke(D.Target(2),1);
    Exit;
  B2665:
    v1 := D.Pool()+138;
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2676;
    D.Enter(6,D.Frame^);
    Exit;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2687); goto B2687 end else begin D.Step(2682); goto B2682 end;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    begin D.Step(2690); goto B2690 end;
  B2687:
    D.Words[D.Check(D.Frame^+20)] := 0;
    begin D.Step(2690); goto B2690 end;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2703); goto B2703 end else begin D.Step(2696); goto B2696 end;
  B2696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    begin D.Step(2708); goto B2708 end;
  B2703:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+21)] := v2;
    begin D.Step(2708); goto B2708 end;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin PC := 2868; Exit end else begin D.Step(2720); goto B2720 end;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2724;
    D.Invoke(D.Target(2),17);
    Exit;
  B2724:
    PC := 2725;
    D.Enter(2,D.Frame^);
    Exit;
  B2725:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2734;
    D.Invoke(D.Target(2),16);
    Exit;
  B2734:
    v1 := D.Pool()+140;
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2743;
    D.Enter(6,D.Frame^);
    Exit;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+14);
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*17);
    v9 := D.Pool()+142;
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(31);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 2766;
    D.Invoke(D.Target(2),46);
    Exit;
  B2766:
    D.Release(1);
    v1 := D.Pool()+143;
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v7);
    D.ResultWord(31);
    PC := 2784;
    D.Enter(6,D.Frame^);
    Exit;
  B2784:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2788;
    D.Enter(18,D.Frame^);
    Exit;
  B2788:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 2793;
    D.Invoke(D.Target(2),3);
    Exit;
  B2793:
    v1 := D.Pool()+145;
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v7);
    D.ResultWord(31);
    PC := 2809;
    D.Enter(6,D.Frame^);
    Exit;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2813;
    D.Invoke(D.Target(2),17);
    Exit;
  B2813:
    PC := 2814;
    D.Enter(2,D.Frame^);
    Exit;
  B2814:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*17);
    v9 := D.Words[D.Check(Int64(v8)+12)];
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 2830;
    D.Invoke(D.Target(2),16);
    Exit;
  B2830:
    v1 := D.Pool()+147;
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2839;
    D.Enter(6,D.Frame^);
    Exit;
  B2839:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2843;
    D.Enter(14,D.Frame^);
    Exit;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2849;
    D.Invoke(D.Target(2),16);
    Exit;
  end;
  procedure Routine17_1;
  label B2849, B2858, B2868, B2873, B2884, B2896, B2899, B2902, B2912, B2916, B2920, B2924, B2932, B2951, B2955, B2963, B2982, B2984, B2989, B2998;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2849: goto B2849;
      2858: goto B2858;
      2868: goto B2868;
      2873: goto B2873;
      2884: goto B2884;
      2896: goto B2896;
      2899: goto B2899;
      2902: goto B2902;
      2912: goto B2912;
      2916: goto B2916;
      2920: goto B2920;
      2924: goto B2924;
      2932: goto B2932;
      2951: goto B2951;
      2955: goto B2955;
      2963: goto B2963;
      2982: goto B2982;
      2984: goto B2984;
      2989: goto B2989;
      2998: goto B2998;
    else D.Trap('invalid continuation') end;
  B2849:
    v1 := D.Pool()+149;
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := D.Words[D.Check(D.Frame^-5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2858;
    D.Enter(6,D.Frame^);
    Exit;
  B2858:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin PC := 2720; Exit end else begin D.Step(2868); goto B2868 end;
  B2868:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 2873;
    D.Invoke(D.Target(2),3);
    Exit;
  B2873:
    v1 := D.Pool()+151;
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2884;
    D.Enter(6,D.Frame^);
    Exit;
  B2884:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin PC := 2642; Exit end else begin D.Step(2896); goto B2896 end;
  B2896:
    PC := 2899;
    D.Invoke(D.Target(8),7);
    Exit;
  B2899:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2916); goto B2916 end else begin D.Step(2902); goto B2902 end;
  B2902:
    v1 := D.Pool()+153;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2912;
    D.Invoke(D.Target(9),5);
    Exit;
  B2912:
    D.ResultWord(0);
    PC := 2916;
    D.Invoke(D.Target(9),13);
    Exit;
  B2916:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2920;
    D.Invoke(D.Target(2),22);
    Exit;
  B2920:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2924); goto B2924 end;
  B2924:
    v1 := D.Reserve(3);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 2932;
    D.Invoke(D.Target(2),17);
    Exit;
  B2932:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Argument();
    v5 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Pool()+154;
    v8 := D.Pool()+155;
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 2951;
    D.Enter(19,D.Frame^);
    Exit;
  B2951:
    D.Release(3);
    begin D.Step(2984); goto B2984 end;
  B2955:
    v1 := D.Reserve(3);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    PC := 2963;
    D.Invoke(D.Target(2),18);
    Exit;
  B2963:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Argument();
    v5 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Pool()+156;
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v7);
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2982;
    D.Enter(19,D.Frame^);
    Exit;
  B2982:
    D.Release(3);
    begin D.Step(2984); goto B2984 end;
  B2984:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 2989;
    D.Invoke(D.Target(2),3);
    Exit;
  B2989:
    v1 := D.Pool()+157;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2998;
    D.Enter(6,D.Frame^);
    Exit;
  B2998:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2999, B3010, B3015, B3038, B3046, B3051, B3056, B3058;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2999: goto B2999;
      3010: goto B3010;
      3015: goto B3015;
      3038: goto B3038;
      3046: goto B3046;
      3051: goto B3051;
      3056: goto B3056;
      3058: goto B3058;
    else D.Trap('invalid continuation') end;
  B2999:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(17);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(3010); goto B3010 end;
  B3010:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3051); goto B3051 end else begin D.Step(3015); goto B3015 end;
  B3015:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*17);
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Check(Int64(v5)+64);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v7)+Int64(v8)*17);
    D.ResultWord(v10);
    D.ResultWord(31);
    PC := 3038;
    D.Invoke(D.Target(7),1);
    Exit;
  B3038:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(3051); goto B3051 end else begin D.Step(3046); goto B3046 end;
  B3046:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3010); goto B3010 end;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3058); goto B3058 end else begin D.Step(3056); goto B3056 end;
  B3056:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3058:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*17);
    D.ForwardWords(v1,v5,17);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v7)*17);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*17);
    D.ForwardWords(v9,v13,17);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v14)+Int64(v15)*17);
    v18 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v17,v18,17);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3099, B3114, B3115, B3128, B3136, B3142, B3146, B3153, B3171, B3177, B3184, B3188, B3200, B3208, B3230, B3251, B3263, B3272, B3292, B3300, B3305, B3307, B3318, B3329, B3346, B3352, B3356, B3384, B3388, B3395, B3400, B3427, B3431, B3462, B3464, B3495, B3509, B3513, B3514, B3531, B3554, B3560, B3571, B3573, B3586, B3610, B3614, B3618, B3641, B3643, B3659, B3676, B3688, B3693, B3704, B3716;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3099: goto B3099;
      3114: goto B3114;
      3115: goto B3115;
      3128: goto B3128;
      3136: goto B3136;
      3142: goto B3142;
      3146: goto B3146;
      3153: goto B3153;
      3171: goto B3171;
      3177: goto B3177;
      3184: goto B3184;
      3188: goto B3188;
      3200: goto B3200;
      3208: goto B3208;
      3230: goto B3230;
      3251: goto B3251;
      3263: goto B3263;
      3272: goto B3272;
      3292: goto B3292;
      3300: goto B3300;
      3305: goto B3305;
      3307: goto B3307;
      3318: goto B3318;
      3329: goto B3329;
      3346: goto B3346;
      3352: goto B3352;
      3356: goto B3356;
      3384: goto B3384;
      3388: goto B3388;
      3395: goto B3395;
      3400: goto B3400;
      3427: goto B3427;
      3431: goto B3431;
      3462: goto B3462;
      3464: goto B3464;
      3495: goto B3495;
      3509: goto B3509;
      3513: goto B3513;
      3514: goto B3514;
      3531: goto B3531;
      3554: goto B3554;
      3560: goto B3560;
      3571: goto B3571;
      3573: goto B3573;
      3586: goto B3586;
      3610: goto B3610;
      3614: goto B3614;
      3618: goto B3618;
      3641: goto B3641;
      3643: goto B3643;
      3659: goto B3659;
      3676: goto B3676;
      3688: goto B3688;
      3693: goto B3693;
      3704: goto B3704;
      3716: goto B3716;
    else D.Trap('invalid continuation') end;
  B3099:
    D.SaveValues();
    D.Reserve(15);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(3115); goto B3115 end else begin D.Step(3114); goto B3114 end;
  B3114:
    D.ReturnFrame();
    Exit;
  B3115:
    D.Words[D.Check(D.Frame^+19)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    D.Words[D.Check(D.Frame^+17)] := 0;
    begin D.Step(3128); goto B3128 end;
  B3128:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 > v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3509); goto B3509 end else begin D.Step(3136); goto B3136 end;
  B3136:
    D.Words[D.Check(D.Frame^+18)] := 64;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(3142); goto B3142 end;
  B3142:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3318); goto B3318 end else begin D.Step(3146); goto B3146 end;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3318); goto B3318 end else begin D.Step(3153); goto B3153 end;
  B3153:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*14);
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3171;
    D.Invoke(D.Target(7),1);
    Exit;
  B3171:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+18)] := v5;
    begin D.Step(3177); goto B3177 end;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3188); goto B3188 end else begin D.Step(3184); goto B3184 end;
  B3184:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(3142); goto B3142 end;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*14);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := Ord(v1 > v7);
    if v8=0 then begin D.Step(3208); goto B3208 end else begin D.Step(3200); goto B3200 end;
  B3200:
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3142); goto B3142 end;
  B3208:
    D.ResultWord(36);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*14);
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Check(Int64(v9)+Int64(v7)*17);
    D.ResultWord(v10);
    D.ResultWord(31);
    PC := 3230;
    D.Invoke(D.Target(7),1);
    Exit;
  B3230:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Check(Int64(v9)+Int64(v7)*14);
    v11 := LongInt(Int64(v10) + (11));
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Check(Int64(v14)+Int64(v12)*17);
    v16 := D.Words[D.Check(Int64(v15)+9)];
    D.ResultWord(v16);
    PC := 3251;
    D.Enter(2,D.Frame^);
    Exit;
  B3251:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.SaveValues();
    D.ResultWord(64);
    PC := 3263;
    D.Enter(2,D.Frame^);
    Exit;
  B3263:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1024));
    v6 := D.Argument();
    v7 := Ord(v6 > v5);
    if v7=0 then begin D.Step(3307); goto B3307 end else begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*14);
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := D.Words[D.Check(Int64(v5)+12)];
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := LongInt(Int64(v9) - (v10));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.SaveValues();
    D.ResultWord(64);
    PC := 3292;
    D.Enter(2,D.Frame^);
    Exit;
  B3292:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1024));
    D.ResultWord(v5);
    PC := 3300;
    D.Enter(20,D.Frame^);
    Exit;
  B3300:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+11)] := v2;
    if v2=0 then begin D.Step(3177); goto B3177 end else begin D.Step(3305); goto B3305 end;
  B3305:
    begin D.Step(3142); goto B3142 end;
  B3307:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+18)] := v4;
    begin D.Step(3177); goto B3177 end;
  B3318:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3346); goto B3346 end else begin D.Step(3329); goto B3329 end;
  B3329:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*14);
    v9 := D.Words[D.Check(Int64(v8)+12)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+14)] := v10;
    begin D.Step(3346); goto B3346 end;
  B3346:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3352;
    D.Invoke(D.Target(2),22);
    Exit;
  B3352:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(3388); goto B3388 end else begin D.Step(3356); goto B3356 end;
  B3356:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+159;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3384;
    D.Invoke(D.Target(7),4);
    Exit;
  B3384:
    D.Release(3);
    begin D.Step(3464); goto B3464 end;
  B3388:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3431); goto B3431 end else begin D.Step(3395); goto B3395 end;
  B3395:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3431); goto B3431 end else begin D.Step(3400); goto B3400 end;
  B3400:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+160;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3427;
    D.Invoke(D.Target(7),4);
    Exit;
  B3427:
    D.Release(3);
    begin D.Step(3464); goto B3464 end;
  B3431:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+162;
    D.ResultWord(v4);
    D.ResultWord(10);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 3462;
    D.Invoke(D.Target(7),4);
    Exit;
  B3462:
    D.Release(4);
    begin D.Step(3464); goto B3464 end;
  B3464:
    v1 := D.Reserve(6);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+4)] := v5;
    D.Words[D.Check(Int64(v1)+3)] := 255;
    v6 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3495;
    D.Enter(17,D.Frame^);
    Exit;
  B3495:
    D.Release(6);
    v1 := D.Check(D.Frame^+19);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+15)] := v3;
    begin D.Step(3128); goto B3128 end;
  B3509:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3514); goto B3514 end else begin D.Step(3513); goto B3513 end;
  B3513:
    D.ReturnFrame();
    Exit;
  B3514:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3716); goto B3716 end else begin D.Step(3531); goto B3531 end;
  B3531:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*14);
    D.Words[D.Check(D.Frame^+22)] := v5;
    v6 := D.Check(D.Frame^+8);
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(Int64(v7)+8)];
    v10 := D.Pool()+165;
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2);
    PC := 3554;
    D.Invoke(D.Target(2),1);
    Exit;
  B3554:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3573); goto B3573 end else begin D.Step(3560); goto B3560 end;
  B3560:
    v1 := D.Pool()+166;
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3571;
    D.Enter(3,D.Frame^);
    Exit;
  B3571:
    begin D.Step(3688); goto B3688 end;
  B3573:
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+23)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3688); goto B3688 end else begin D.Step(3586); goto B3586 end;
  B3586:
    v1 := D.Pool()+168;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Check(Int64(v9)+Int64(v7)*17);
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3610;
    D.Enter(1,D.Frame^);
    Exit;
  B3610:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3676); goto B3676 end else begin D.Step(3614); goto B3614 end;
  B3614:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(3643); goto B3643 end else begin D.Step(3618); goto B3618 end;
  B3618:
    v1 := D.Pool()+173;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Check(Int64(v9)+Int64(v7)*17);
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3641;
    D.Enter(9,D.Frame^);
    Exit;
  B3641:
    D.Release(2);
    begin D.Step(3643); goto B3643 end;
  B3643:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(31);
    PC := 3659;
    D.Invoke(D.Target(2),49);
    Exit;
  B3659:
    v1 := D.Pool()+177;
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*17);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v7);
    D.ResultWord(31);
    PC := 3676;
    D.Enter(5,D.Frame^);
    Exit;
  B3676:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3586); goto B3586 end else begin D.Step(3688); goto B3688 end;
  B3688:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3693;
    D.Invoke(D.Target(2),3);
    Exit;
  B3693:
    v1 := D.Pool()+179;
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3704;
    D.Enter(5,D.Frame^);
    Exit;
  B3704:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3531); goto B3531 end else begin D.Step(3716); goto B3716 end;
  B3716:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3717, B3770, B3785, B3789, B3794, B3799, B3807, B3814, B3821, B3830, B3838, B3846, B3848, B3856, B3870, B3874, B3879, B3884, B3886, B3897, B3902, B3904, B3912, B3919, B3930, B3935, B3942, B3954, B3959, B3963, B3967, B3971, B3980, B3985, B3994, B4002, B4014, B4022, B4026, B4031, B4044, B4051, B4068, B4072, B4085, B4090, B4104, B4115, B4118, B4121, B4138, B4162, B4169, B4187, B4295, B4317, B4336, B4339, B4363, B4370, B4388, B4391, B4396, B4403, B4416, B4423, B4430, B4438, B4441, B4455, B4472, B4494, B4503, B4511, B4519, B4525, B4535, B4547, B4555, B4562, B4570, B4588, B4595, B4607, B4683, B4708, B4716, B4730, B4738, B4742, B4746, B4758, B4762, B4777, B4779, B4787;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      3717: goto B3717;
      3770: goto B3770;
      3785: goto B3785;
      3789: goto B3789;
      3794: goto B3794;
      3799: goto B3799;
      3807: goto B3807;
      3814: goto B3814;
      3821: goto B3821;
      3830: goto B3830;
      3838: goto B3838;
      3846: goto B3846;
      3848: goto B3848;
      3856: goto B3856;
      3870: goto B3870;
      3874: goto B3874;
      3879: goto B3879;
      3884: goto B3884;
      3886: goto B3886;
      3897: goto B3897;
      3902: goto B3902;
      3904: goto B3904;
      3912: goto B3912;
      3919: goto B3919;
      3930: goto B3930;
      3935: goto B3935;
      3942: goto B3942;
      3954: goto B3954;
      3959: goto B3959;
      3963: goto B3963;
      3967: goto B3967;
      3971: goto B3971;
      3980: goto B3980;
      3985: goto B3985;
      3994: goto B3994;
      4002: goto B4002;
      4014: goto B4014;
      4022: goto B4022;
      4026: goto B4026;
      4031: goto B4031;
      4044: goto B4044;
      4051: goto B4051;
      4068: goto B4068;
      4072: goto B4072;
      4085: goto B4085;
      4090: goto B4090;
      4104: goto B4104;
      4115: goto B4115;
      4118: goto B4118;
      4121: goto B4121;
      4138: goto B4138;
      4162: goto B4162;
      4169: goto B4169;
      4187: goto B4187;
      4295: goto B4295;
      4317: goto B4317;
      4336: goto B4336;
      4339: goto B4339;
      4363: goto B4363;
      4370: goto B4370;
      4388: goto B4388;
      4391: goto B4391;
      4396: goto B4396;
      4403: goto B4403;
      4416: goto B4416;
      4423: goto B4423;
      4430: goto B4430;
      4438: goto B4438;
      4441: goto B4441;
      4455: goto B4455;
      4472: goto B4472;
      4494: goto B4494;
      4503: goto B4503;
      4511: goto B4511;
      4519: goto B4519;
      4525: goto B4525;
      4535: goto B4535;
      4547: goto B4547;
      4555: goto B4555;
      4562: goto B4562;
      4570: goto B4570;
      4588: goto B4588;
      4595: goto B4595;
      4607: goto B4607;
      4683: goto B4683;
      4708: goto B4708;
      4716: goto B4716;
      4730: goto B4730;
      4738: goto B4738;
      4742: goto B4742;
      4746: goto B4746;
      4758: goto B4758;
      4762: goto B4762;
      4777: goto B4777;
      4779: goto B4779;
      4787: goto B4787;
    else D.Trap('invalid continuation') end;
  B3717:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v6 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+12)] := v7;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v8;
    v9 := -(2);
    v10 := LongInt(RorDWord(Cardinal(v9),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v10;
    D.Words[D.Check(D.Frame^+17)] := 0;
    v11 := -(2);
    v12 := LongInt(RorDWord(Cardinal(v11),1 and 31));
    D.Words[D.Check(D.Frame^+18)] := v12;
    D.Words[D.Global(2)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.ExternalWord(D.Target(2),2);
    v15 := Ord(v13 <> v14);
    if v15=0 then begin D.Step(4441); goto B4441 end else begin D.Step(3770); goto B3770 end;
  B3770:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+16);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(3785); goto B3785 end;
  B3785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3789;
    D.Invoke(D.Target(2),17);
    Exit;
  B3789:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3794;
    D.Invoke(D.Target(2),18);
    Exit;
  B3794:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(4391); goto B4391 end else begin D.Step(3799); goto B3799 end;
  B3799:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 3807;
    D.Invoke(D.Target(2),38);
    Exit;
  B3807:
    v1 := D.Pool()+181;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3814;
    D.Enter(6,D.Frame^);
    Exit;
  B3814:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3821;
    D.Enter(10,D.Frame^);
    Exit;
  B3821:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 37);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3830); goto B3830 end;
  B3830:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+183;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3848); goto B3848 end else begin D.Step(3838); goto B3838 end;
  B3838:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+17);
    v3 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3846;
    D.Enter(11,D.Frame^);
    Exit;
  B3846:
    begin D.Step(3785); goto B3785 end;
  B3848:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+185;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3856); goto B3856 end;
  B3856:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3870;
    D.Invoke(D.Target(7),15);
    Exit;
  B3870:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3884); goto B3884 end end else begin D.Step(3874); goto B3874 end;
  B3874:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3884); goto B3884 end end else begin D.Step(3879); goto B3879 end;
  B3879:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 > 4096);
    D.ResultWord(v2);
    begin D.Step(3884); goto B3884 end;
  B3884:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3886); goto B3886 end;
  B3886:
    v1 := D.Pool()+187;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3897;
    D.Invoke(D.Target(9),5);
    Exit;
  B3897:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3902:
    begin D.Step(3785); goto B3785 end;
  B3904:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+195;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4121); goto B4121 end else begin D.Step(3912); goto B3912 end;
  B3912:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3935); goto B3935 end else begin D.Step(3919); goto B3919 end;
  B3919:
    v1 := D.Pool()+198;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3930;
    D.Invoke(D.Target(9),5);
    Exit;
  B3930:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3935:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3942;
    D.Enter(10,D.Frame^);
    Exit;
  B3942:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Pool()+206;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 3954;
    D.Invoke(D.Target(2),1);
    Exit;
  B3954:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(3980); goto B3980 end else begin D.Step(3959); goto B3959 end;
  B3959:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3963;
    D.Invoke(D.Target(2),22);
    Exit;
  B3963:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(3980); goto B3980 end else begin D.Step(3967); goto B3967 end;
  B3967:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3971;
    D.Invoke(D.Target(2),18);
    Exit;
  B3971:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Pool()+207;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(3785); goto B3785 end;
  B3980:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 3985;
    D.Invoke(D.Target(2),3);
    Exit;
  B3985:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3994;
    D.Invoke(D.Target(2),55);
    Exit;
  B3994:
    v1 := D.Pool()+208;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4002;
    D.Enter(6,D.Frame^);
    Exit;
  B4002:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Pool()+211;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 4014;
    D.Invoke(D.Target(2),1);
    Exit;
  B4014:
    v1 := D.Pool()+212;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4022;
    D.Enter(6,D.Frame^);
    Exit;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4026;
    D.Invoke(D.Target(2),22);
    Exit;
  B4026:
    v1 := D.Argument();
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4051); goto B4051 end else begin D.Step(4031); goto B4031 end;
  B4031:
    v1 := D.Pool()+214;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4044;
    D.Invoke(D.Target(9),5);
    Exit;
  B4044:
    D.Release(1);
    D.ResultWord(162);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4051:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Check(D.Frame^+14);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4068;
    D.Invoke(D.Target(7),15);
    Exit;
  B4068:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4090); goto B4090 end else begin D.Step(4072); goto B4072 end;
  B4072:
    v1 := D.Pool()+223;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4085;
    D.Invoke(D.Target(9),5);
    Exit;
  B4085:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B4090:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Cardinal(v1) shl (10 and 31));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 < 65536);
    if v3=0 then begin D.Step(3785); goto B3785 end else begin D.Step(4104); goto B4104 end;
  B4104:
    v1 := D.Pool()+229;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4115;
    D.Invoke(D.Target(9),5);
    Exit;
  B4115:
    D.Finished^ := True;
    Exit;
  B4118:
    begin D.Step(3785); goto B3785 end;
  B4121:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+15);
    v4 := D.Check(D.Frame^+16);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(56);
    PC := 4138;
    D.Invoke(D.Target(6),3);
    Exit;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*14);
    v5 := LongInt(Int64(v4) + (7));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 4162;
    D.Invoke(D.Target(7),1);
    Exit;
  B4162:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4169;
    D.Invoke(D.Target(6),3);
    Exit;
  B4169:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*14);
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v4)+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 4187;
    D.Invoke(D.Target(7),3);
    Exit;
  B4187:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*14);
    v5 := LongInt(Int64(v4) + (11));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+15)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Check(Int64(v8)+Int64(v9)*14);
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Check(D.Frame^+15)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+16)];
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := D.Check(Int64(v12)+Int64(v13)*14);
    D.Words[D.Check(Int64(v15)+1)] := 0;
    v16 := D.Words[D.Check(D.Frame^+15)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+16)];
    if (v17<0) or (v17>v18) then D.Trap('range');
    v19 := D.Check(Int64(v16)+Int64(v17)*14);
    D.Words[D.Check(Int64(v19)+2)] := 0;
    v20 := D.Words[D.Check(D.Frame^+15)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(D.Frame^+16)];
    if (v21<0) or (v21>v22) then D.Trap('range');
    v23 := D.Check(Int64(v20)+Int64(v21)*14);
    D.Words[D.Check(Int64(v23)+3)] := 0;
    v24 := D.Words[D.Check(D.Frame^+15)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(D.Frame^+16)];
    if (v25<0) or (v25>v26) then D.Trap('range');
    v27 := D.Check(Int64(v24)+Int64(v25)*14);
    D.Words[D.Check(Int64(v27)+4)] := 0;
    v28 := D.Words[D.Check(D.Frame^+15)];
    if v28=$7FFFFF80 then D.Trap('NIL');
    v29 := D.Words[D.Check(D.Frame^+7)];
    v30 := D.Words[D.Check(D.Frame^+16)];
    if (v29<0) or (v29>v30) then D.Trap('range');
    v31 := D.Check(Int64(v28)+Int64(v29)*14);
    D.Words[D.Check(Int64(v31)+5)] := 0;
    v32 := D.Words[D.Check(D.Frame^+15)];
    if v32=$7FFFFF80 then D.Trap('NIL');
    v33 := D.Words[D.Check(D.Frame^+7)];
    v34 := D.Words[D.Check(D.Frame^+16)];
    if (v33<0) or (v33>v34) then D.Trap('range');
    v35 := D.Check(Int64(v32)+Int64(v33)*14);
    D.Words[D.Check(Int64(v35)+6)] := 0;
    v36 := D.Words[D.Check(D.Frame^+15)];
    if v36=$7FFFFF80 then D.Trap('NIL');
    v37 := D.Words[D.Check(D.Frame^+7)];
    v38 := D.Words[D.Check(D.Frame^+16)];
    if (v37<0) or (v37>v38) then D.Trap('range');
    v39 := D.Check(Int64(v36)+Int64(v37)*14);
    D.Words[D.Check(Int64(v39)+13)] := 0;
    v40 := D.Words[D.Check(D.Frame^+8)];
    v41 := D.Pool()+236;
    D.CompareText(v40,v41,v42,v43);
    v44 := Ord(v42 = v43);
    if v44=0 then begin D.Step(4339); goto B4339 end else begin D.Step(4295); goto B4295 end;
  B4295:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*14);
    v5 := LongInt(Int64(v4) + (9));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 4317;
    D.Invoke(D.Target(6),3);
    Exit;
  B4317:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*14);
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(Int64(v4)+10)];
    v7 := D.Pool()+237;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 4336;
    D.Invoke(D.Target(7),3);
    Exit;
  B4336:
    begin D.Step(3785); goto B3785 end;
  B4339:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*14);
    v5 := LongInt(Int64(v4) + (9));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 4363;
    D.Invoke(D.Target(7),1);
    Exit;
  B4363:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4370;
    D.Invoke(D.Target(6),3);
    Exit;
  B4370:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*14);
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(Int64(v4)+10)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 4388;
    D.Invoke(D.Target(7),3);
    Exit;
  B4388:
    begin D.Step(3785); goto B3785 end;
  B4391:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4396;
    D.Invoke(D.Target(2),3);
    Exit;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4423); goto B4423 end else begin D.Step(4403); goto B4403 end;
  B4403:
    v1 := D.Pool()+238;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4416;
    D.Invoke(D.Target(9),5);
    Exit;
  B4416:
    D.Release(1);
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4423:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4430;
    D.Invoke(D.Target(2),11);
    Exit;
  B4430:
    v1 := D.Pool()+246;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4438;
    D.Enter(6,D.Frame^);
    Exit;
  B4438:
    begin D.Step(4738); goto B4738 end;
  B4441:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(56);
    PC := 4455;
    D.Invoke(D.Target(6),3);
    Exit;
  B4455:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(0)*14);
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := D.ExternalWord(D.Target(10),3);
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(4525); goto B4525 end else begin D.Step(4472); goto B4472 end;
  B4472:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.ExternalWord(D.Target(10),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(10),3);
    if (1<0) or (1>v3) then D.Trap('range');
    v4 := LongInt(Int64(1) + (1));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4494;
    D.Invoke(D.Target(7),3);
    Exit;
  B4494:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4503;
    D.Invoke(D.Target(2),55);
    Exit;
  B4503:
    v1 := D.Pool()+248;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4511;
    D.Enter(6,D.Frame^);
    Exit;
  B4511:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+251;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4535); goto B4535 end else begin D.Step(4519); goto B4519 end;
  B4519:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 46;
    begin D.Step(4535); goto B4535 end;
  B4525:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 46;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Pool()+252;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(4535); goto B4535 end;
  B4535:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Pool()+253;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4547;
    D.Invoke(D.Target(2),1);
    Exit;
  B4547:
    v1 := D.Pool()+254;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4555;
    D.Enter(6,D.Frame^);
    Exit;
  B4555:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4562;
    D.Invoke(D.Target(2),11);
    Exit;
  B4562:
    v1 := D.Pool()+256;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4570;
    D.Enter(6,D.Frame^);
    Exit;
  B4570:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 4588;
    D.Invoke(D.Target(7),1);
    Exit;
  B4588:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4595;
    D.Invoke(D.Target(6),3);
    Exit;
  B4595:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v1)+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 4607;
    D.Invoke(D.Target(7),3);
    Exit;
  B4607:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v8)+13)] := 0;
    v9 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    v11 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v11)+5)] := 0;
    v12 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v12)+6)] := 0;
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := LongInt(Int64(v13) + (9));
    v15 := LongInt(Int64(v14) + (1));
    v16 := -(1);
    D.Words[D.Check(Int64(v15)+0)] := v16;
    v17 := D.ExternalWord(D.Target(10),2);
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v18) then D.Trap('range');
    v19 := LongInt(Int64(0) + (0));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (1));
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v22);
    D.ResultWord(1);
    PC := 4683;
    D.Invoke(D.Target(6),3);
    Exit;
  B4683:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v1)+10)];
    v4 := D.ExternalWord(D.Target(10),2);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := LongInt(Int64(0) + (0));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4708;
    D.Invoke(D.Target(7),3);
    Exit;
  B4708:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+258;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4738); goto B4738 end else begin D.Step(4716); goto B4716 end;
  B4716:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 4730;
    D.Invoke(D.Target(2),55);
    Exit;
  B4730:
    v1 := D.Pool()+259;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4738;
    D.Enter(6,D.Frame^);
    Exit;
  B4738:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 4742;
    D.Invoke(D.Target(2),22);
    Exit;
  B4742:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(4762); goto B4762 end else begin D.Step(4746); goto B4746 end;
  B4746:
    v1 := D.Pool()+262;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4758;
    D.Invoke(D.Target(9),5);
    Exit;
  B4758:
    D.Release(1);
    begin D.Step(4779); goto B4779 end;
  B4762:
    v1 := D.Pool()+266;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4777;
    D.Invoke(D.Target(9),5);
    Exit;
  B4777:
    D.Release(2);
    begin D.Step(4779); goto B4779 end;
  B4779:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4787;
    D.Enter(13,D.Frame^);
    Exit;
  B4787:
    v1 := D.Pool()+272;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4795;
    D.Enter(9,D.Frame^);
    Exit;
  end;
  procedure Routine22_1;
  label B4795, B4815, B4822, B4830;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4795: goto B4795;
      4815: goto B4815;
      4822: goto B4822;
      4830: goto B4830;
    else D.Trap('invalid continuation') end;
  B4795:
    v1 := D.Reserve(3);
    v2 := D.Check(D.Frame^+10);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 255;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Check(D.Frame^+15);
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4815;
    D.Enter(21,D.Frame^);
    Exit;
  B4815:
    D.Release(3);
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4822;
    D.Invoke(D.Target(2),3);
    Exit;
  B4822:
    v1 := D.Pool()+273;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4830;
    D.Enter(6,D.Frame^);
    Exit;
  B4830:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B4831, B4848, B4861, B4867, B4876, B4880, B4896, B4900, B4905, B4912, B4922, B4941, B4953, B4959, B4964, B4967, B4970, B4978, B4984, B4996, B5004, B5012, B5020, B5024, B5030, B5039, B5045, B5053, B5057, B5071, B5079, B5087, B5091, B5098, B5103, B5114, B5120, B5123, B5133, B5137, B5159, B5170, B5182, B5193, B5198, B5204, B5213, B5217, B5221, B5246, B5248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4831: goto B4831;
      4848: goto B4848;
      4861: goto B4861;
      4867: goto B4867;
      4876: goto B4876;
      4880: goto B4880;
      4896: goto B4896;
      4900: goto B4900;
      4905: goto B4905;
      4912: goto B4912;
      4922: goto B4922;
      4941: goto B4941;
      4953: goto B4953;
      4959: goto B4959;
      4964: goto B4964;
      4967: goto B4967;
      4970: goto B4970;
      4978: goto B4978;
      4984: goto B4984;
      4996: goto B4996;
      5004: goto B5004;
      5012: goto B5012;
      5020: goto B5020;
      5024: goto B5024;
      5030: goto B5030;
      5039: goto B5039;
      5045: goto B5045;
      5053: goto B5053;
      5057: goto B5057;
      5071: goto B5071;
      5079: goto B5079;
      5087: goto B5087;
      5091: goto B5091;
      5098: goto B5098;
      5103: goto B5103;
      5114: goto B5114;
      5120: goto B5120;
      5123: goto B5123;
      5133: goto B5133;
      5137: goto B5137;
      5159: goto B5159;
      5170: goto B5170;
      5182: goto B5182;
      5193: goto B5193;
      5198: goto B5198;
      5204: goto B5204;
      5213: goto B5213;
      5217: goto B5217;
      5221: goto B5221;
      5246: goto B5246;
      5248: goto B5248;
    else D.Trap('invalid continuation') end;
  B4831:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.ExternalWord(D.Target(2),2);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4880); goto B4880 end else begin D.Step(4848); goto B4848 end;
  B4848:
    v1 := D.Check(D.Frame^-1);
    v2 := D.Pool()+275;
    v3 := D.Pool()+276;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 4861;
    D.Invoke(D.Target(2),1);
    Exit;
  B4861:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4880); goto B4880 end else begin D.Step(4867); goto B4867 end;
  B4867:
    v1 := D.Pool()+277;
    v2 := D.Pool()+279;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4876;
    D.Enter(3,D.Frame^);
    Exit;
  B4876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(Int64(v4)+31);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(4900); goto B4900 end else begin D.Step(4896); goto B4896 end;
  B4896:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+31);
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(4900); goto B4900 end;
  B4900:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4941); goto B4941 end else begin D.Step(4905); goto B4905 end;
  B4905:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4941); goto B4941 end else begin D.Step(4912); goto B4912 end;
  B4912:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    if v5=0 then begin D.Step(4941); goto B4941 end else begin D.Step(4922); goto B4922 end;
  B4922:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(4900); goto B4900 end;
  B4941:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4959); goto B4959 end end else begin D.Step(4953); goto B4953 end;
  B4953:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(4959); goto B4959 end;
  B4959:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4967); goto B4967 end else begin D.Step(4964); goto B4964 end;
  B4964:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4967); goto B4967 end;
  B4967:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(4978); goto B4978 end else begin D.Step(4970); goto B4970 end;
  B4970:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Pool()+280;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(4984); goto B4984 end;
  B4978:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Pool()+281;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(4984); goto B4984 end;
  B4984:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 4996;
    D.Invoke(D.Target(2),46);
    Exit;
  B4996:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5024); goto B5024 end else begin D.Step(5004); goto B5004 end;
  B5004:
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(5024); goto B5024 end else begin D.Step(5012); goto B5012 end;
  B5012:
    v1 := D.Pool()+282;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5020;
    D.Enter(3,D.Frame^);
    Exit;
  B5020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5024:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5091); goto B5091 end else begin D.Step(5030); goto B5030 end;
  B5030:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 5039;
    D.Invoke(D.Target(2),50);
    Exit;
  B5039:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5057); goto B5057 end else begin D.Step(5045); goto B5045 end;
  B5045:
    v1 := D.Pool()+284;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5053;
    D.Enter(3,D.Frame^);
    Exit;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5057:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Pool()+286;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 5071;
    D.Invoke(D.Target(2),46);
    Exit;
  B5071:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5091); goto B5091 end else begin D.Step(5079); goto B5079 end;
  B5079:
    v1 := D.Pool()+287;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5087;
    D.Enter(3,D.Frame^);
    Exit;
  B5087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5091:
    D.ResultWord(2);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5098;
    D.Invoke(D.Target(2),22);
    Exit;
  B5098:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5120); goto B5120 end else begin D.Step(5103); goto B5103 end;
  B5103:
    v1 := D.Pool()+289;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5114;
    D.Enter(9,D.Frame^);
    Exit;
  B5114:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5120:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(5193); goto B5193 end else begin D.Step(5123); goto B5123 end;
  B5123:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 5133;
    D.Enter(7,D.Frame^);
    Exit;
  B5133:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(5193); goto B5193 end else begin D.Step(5137); goto B5137 end;
  B5137:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(RorDWord(Cardinal(v4),16 and 31));
    v6 := v5 and (127);
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    v10 := v9 and (127);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 5159;
    D.Invoke(D.Target(2),45);
    Exit;
  B5159:
    v1 := D.Pool()+295;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5170;
    D.Enter(5,D.Frame^);
    Exit;
  B5170:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := v4 and (65535);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 5182;
    D.Invoke(D.Target(2),44);
    Exit;
  B5182:
    v1 := D.Pool()+297;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5193;
    D.Enter(5,D.Frame^);
    Exit;
  B5193:
    v1 := D.Check(D.Frame^-1);
    D.ResultWord(v1);
    PC := 5198;
    D.Invoke(D.Target(2),3);
    Exit;
  B5198:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5217); goto B5217 end else begin D.Step(5204); goto B5204 end;
  B5204:
    v1 := D.Pool()+300;
    v2 := D.Pool()+302;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5213;
    D.Enter(3,D.Frame^);
    Exit;
  B5213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5217:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5248); goto B5248 end else begin D.Step(5221); goto B5221 end;
  B5221:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^-1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 5246;
    D.Enter(23,D.Frame^);
    Exit;
  B5246:
    D.Release(2);
    begin D.Step(5248); goto B5248 end;
  B5248:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B5249, B5260, B5267, B5281, B5282, B5298, B5304, B5312, B5322, B5323, B5329, B5341, B5346, B5347, B5366, B5373, B5374, B5377, B5388, B5392, B5412, B5422, B5433, B5443, B5450, B5451, B5457, B5463, B5473, B5474, B5484, B5486, B5492, B5502, B5506, B5510, B5520, B5522, B5530, B5538, B5540, B5546, B5556, B5557, B5562, B5568, B5578;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5249: goto B5249;
      5260: goto B5260;
      5267: goto B5267;
      5281: goto B5281;
      5282: goto B5282;
      5298: goto B5298;
      5304: goto B5304;
      5312: goto B5312;
      5322: goto B5322;
      5323: goto B5323;
      5329: goto B5329;
      5341: goto B5341;
      5346: goto B5346;
      5347: goto B5347;
      5366: goto B5366;
      5373: goto B5373;
      5374: goto B5374;
      5377: goto B5377;
      5388: goto B5388;
      5392: goto B5392;
      5412: goto B5412;
      5422: goto B5422;
      5433: goto B5433;
      5443: goto B5443;
      5450: goto B5450;
      5451: goto B5451;
      5457: goto B5457;
      5463: goto B5463;
      5473: goto B5473;
      5474: goto B5474;
      5484: goto B5484;
      5486: goto B5486;
      5492: goto B5492;
      5502: goto B5502;
      5506: goto B5506;
      5510: goto B5510;
      5520: goto B5520;
      5522: goto B5522;
      5530: goto B5530;
      5538: goto B5538;
      5540: goto B5540;
      5546: goto B5546;
      5556: goto B5556;
      5557: goto B5557;
      5562: goto B5562;
      5568: goto B5568;
      5578: goto B5578;
    else D.Trap('invalid continuation') end;
  B5249:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(11)];
    if v5=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5260); goto B5260 end;
  B5260:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5267;
    D.Invoke(D.Target(2),13);
    Exit;
  B5267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Pool()+303;
    v4 := D.Pool()+304;
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 5281;
    D.Enter(5,D.Frame^);
    Exit;
  B5281:
    D.ReturnFrame();
    Exit;
  B5282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v3)+8)];
    v6 := D.Pool()+305;
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 5298;
    D.Invoke(D.Target(2),1);
    Exit;
  B5298:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5323); goto B5323 end else begin D.Step(5304); goto B5304 end;
  B5304:
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(5323); goto B5323 end else begin D.Step(5312); goto B5312 end;
  B5312:
    v1 := D.Pool()+306;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5322;
    D.Enter(3,D.Frame^);
    Exit;
  B5322:
    D.ReturnFrame();
    Exit;
  B5323:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5374); goto B5374 end else begin D.Step(5329); goto B5329 end;
  B5329:
    v1 := D.Pool()+308;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5341;
    D.Enter(1,D.Frame^);
    Exit;
  B5341:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5347); goto B5347 end else begin D.Step(5346); goto B5346 end;
  B5346:
    D.ReturnFrame();
    Exit;
  B5347:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v5)+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5366;
    D.Enter(23,D.Frame^);
    Exit;
  B5366:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5374); goto B5374 end else begin D.Step(5373); goto B5373 end;
  B5373:
    D.ReturnFrame();
    Exit;
  B5374:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(5443); goto B5443 end else begin D.Step(5377); goto B5377 end;
  B5377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5388;
    D.Enter(7,D.Frame^);
    Exit;
  B5388:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(5443); goto B5443 end else begin D.Step(5392); goto B5392 end;
  B5392:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(RorDWord(Cardinal(v4),16 and 31));
    v6 := v5 and (127);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(RolDWord(Cardinal(v8),8 and 31));
    v10 := v9 and (127);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 5412;
    D.Invoke(D.Target(2),45);
    Exit;
  B5412:
    v1 := D.Pool()+314;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5422;
    D.Enter(5,D.Frame^);
    Exit;
  B5422:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := v4 and (65535);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 5433;
    D.Invoke(D.Target(2),44);
    Exit;
  B5433:
    v1 := D.Pool()+316;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5443;
    D.Enter(5,D.Frame^);
    Exit;
  B5443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5451); goto B5451 end else begin D.Step(5450); goto B5450 end;
  B5450:
    D.ReturnFrame();
    Exit;
  B5451:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5457;
    D.Invoke(D.Target(2),64);
    Exit;
  B5457:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5474); goto B5474 end else begin D.Step(5463); goto B5463 end;
  B5463:
    v1 := D.Pool()+319;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5473;
    D.Enter(3,D.Frame^);
    Exit;
  B5473:
    D.ReturnFrame();
    Exit;
  B5474:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 5484;
    D.Invoke(D.Target(2),65);
    Exit;
  B5484:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5540); goto B5540 end else begin D.Step(5486); goto B5486 end;
  B5486:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (5);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5474); goto B5474 end else begin D.Step(5492); goto B5492 end;
  B5492:
    v1 := D.Pool()+322;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5502;
    D.Enter(1,D.Frame^);
    Exit;
  B5502:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5474); goto B5474 end else begin D.Step(5506); goto B5506 end;
  B5506:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(5522); goto B5522 end else begin D.Step(5510); goto B5510 end;
  B5510:
    v1 := D.Pool()+326;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5520;
    D.Enter(9,D.Frame^);
    Exit;
  B5520:
    D.Release(1);
    begin D.Step(5522); goto B5522 end;
  B5522:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 5530;
    D.Invoke(D.Target(2),49);
    Exit;
  B5530:
    v1 := D.Pool()+329;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5538;
    D.Enter(5,D.Frame^);
    Exit;
  B5538:
    begin D.Step(5474); goto B5474 end;
  B5540:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5557); goto B5557 end else begin D.Step(5546); goto B5546 end;
  B5546:
    v1 := D.Pool()+331;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5556;
    D.Enter(3,D.Frame^);
    Exit;
  B5556:
    D.ReturnFrame();
    Exit;
  B5557:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5562;
    D.Invoke(D.Target(2),67);
    Exit;
  B5562:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5578); goto B5578 end else begin D.Step(5568); goto B5568 end;
  B5568:
    v1 := D.Pool()+334;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5578;
    D.Enter(3,D.Frame^);
    Exit;
  B5578:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B5579, B5585, B5590, B5597, B5603, B5605, B5618, B5623, B5627, B5637, B5648, B5653, B5657, B5667, B5673;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5579: goto B5579;
      5585: goto B5585;
      5590: goto B5590;
      5597: goto B5597;
      5603: goto B5603;
      5605: goto B5605;
      5618: goto B5618;
      5623: goto B5623;
      5627: goto B5627;
      5637: goto B5637;
      5648: goto B5648;
      5653: goto B5653;
      5657: goto B5657;
      5667: goto B5667;
      5673: goto B5673;
    else D.Trap('invalid continuation') end;
  B5579:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(5585); goto B5585 end;
  B5585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5673); goto B5673 end else begin D.Step(5590); goto B5590 end;
  B5590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 16388);
    if v2=0 then begin D.Step(5603); goto B5603 end else begin D.Step(5597); goto B5597 end;
  B5597:
    D.Words[D.Check(D.Frame^+5)] := 16388;
    begin D.Step(5605); goto B5605 end;
  B5603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(5605); goto B5605 end;
  B5605:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    D.ResultWord(v5);
    PC := 5618;
    D.Invoke(D.Target(2),34);
    Exit;
  B5618:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5627); goto B5627 end end else begin D.Step(5623); goto B5623 end;
  B5623:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(5627); goto B5627 end;
  B5627:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+10)] := v1;
    v3 := D.Pool()+337;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5637;
    D.Enter(5,D.Frame^);
    Exit;
  B5637:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    D.ResultWord(v4);
    PC := 5648;
    D.Invoke(D.Target(2),35);
    Exit;
  B5648:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5657); goto B5657 end end else begin D.Step(5653); goto B5653 end;
  B5653:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(5657); goto B5657 end;
  B5657:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+10)] := v1;
    v3 := D.Pool()+339;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 5667;
    D.Enter(5,D.Frame^);
    Exit;
  B5667:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(5585); goto B5585 end;
  B5673:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B5674, B5699, B5707, B5715, B5723, B5724, B5729, B5736, B5741, B5744, B5750, B5751, B5759, B5765, B5768, B5794, B5798, B5824, B5826, B5840, B5845, B5846, B5850, B5864, B5866, B5873, B5879, B5885, B5903, B5911, B5919, B5920, B5923, B5942, B5950, B5960, B5968, B5976, B5984, B5988, B5995, B6003, B6006, B6008, B6010, B6015, B6017, B6022, B6030;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5674: goto B5674;
      5699: goto B5699;
      5707: goto B5707;
      5715: goto B5715;
      5723: goto B5723;
      5724: goto B5724;
      5729: goto B5729;
      5736: goto B5736;
      5741: goto B5741;
      5744: goto B5744;
      5750: goto B5750;
      5751: goto B5751;
      5759: goto B5759;
      5765: goto B5765;
      5768: goto B5768;
      5794: goto B5794;
      5798: goto B5798;
      5824: goto B5824;
      5826: goto B5826;
      5840: goto B5840;
      5845: goto B5845;
      5846: goto B5846;
      5850: goto B5850;
      5864: goto B5864;
      5866: goto B5866;
      5873: goto B5873;
      5879: goto B5879;
      5885: goto B5885;
      5903: goto B5903;
      5911: goto B5911;
      5919: goto B5919;
      5920: goto B5920;
      5923: goto B5923;
      5942: goto B5942;
      5950: goto B5950;
      5960: goto B5960;
      5968: goto B5968;
      5976: goto B5976;
      5984: goto B5984;
      5988: goto B5988;
      5995: goto B5995;
      6003: goto B6003;
      6006: goto B6006;
      6008: goto B6008;
      6010: goto B6010;
      6015: goto B6015;
      6017: goto B6017;
      6022: goto B6022;
      6030: goto B6030;
    else D.Trap('invalid continuation') end;
  B5674:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Check(D.Frame^+11);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Pool()+341;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 5699;
    D.Invoke(D.Target(2),46);
    Exit;
  B5699:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5707); goto B5707 end;
  B5707:
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5715); goto B5715 end;
  B5715:
    v1 := D.Pool()+342;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5723;
    D.Enter(3,D.Frame^);
    Exit;
  B5723:
    D.ReturnFrame();
    Exit;
  B5724:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(5759); goto B5759 end else begin D.Step(5729); goto B5729 end;
  B5729:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 5736;
    D.Invoke(D.Target(2),24);
    Exit;
  B5736:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 5741;
    D.Invoke(D.Target(2),3);
    Exit;
  B5741:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(5751); goto B5751 end else begin D.Step(5744); goto B5744 end;
  B5744:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(5751); goto B5751 end else begin D.Step(5750); goto B5750 end;
  B5750:
    D.ReturnFrame();
    Exit;
  B5751:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+344;
    D.ForwardWords(v1,v2,2);
    begin D.Step(5765); goto B5765 end;
  B5759:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+346;
    D.ForwardWords(v1,v2,2);
    begin D.Step(5765); goto B5765 end;
  B5765:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(5798); goto B5798 end else begin D.Step(5768); goto B5768 end;
  B5768:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+348;
    D.ResultWord(v4);
    D.ResultWord(8);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5794;
    D.Invoke(D.Target(7),4);
    Exit;
  B5794:
    D.Release(3);
    begin D.Step(5826); goto B5826 end;
  B5798:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+351;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5824;
    D.Invoke(D.Target(7),4);
    Exit;
  B5824:
    D.Release(3);
    begin D.Step(5826); goto B5826 end;
  B5826:
    v1 := D.Pool()+352;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    v4 := D.Words[D.Global(3)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 5840;
    D.Enter(1,D.Frame^);
    Exit;
  B5840:
    D.Release(3);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5846); goto B5846 end else begin D.Step(5845); goto B5845 end;
  B5845:
    D.ReturnFrame();
    Exit;
  B5846:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(5866); goto B5866 end else begin D.Step(5850); goto B5850 end;
  B5850:
    v1 := D.Pool()+356;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    v4 := D.Words[D.Global(3)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 5864;
    D.Enter(9,D.Frame^);
    Exit;
  B5864:
    D.Release(3);
    begin D.Step(5866); goto B5866 end;
  B5866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := 1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5879); goto B5879 end else begin D.Step(5873); goto B5873 end;
  B5873:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := 119;
    begin D.Step(5885); goto B5885 end;
  B5879:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Pool()+359;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(5885); goto B5885 end;
  B5885:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+11);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.ResultWord(v4);
    D.ResultWord(31);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(v7);
    PC := 5903;
    D.Invoke(D.Target(2),47);
    Exit;
  B5903:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5920); goto B5920 end else begin D.Step(5911); goto B5911 end;
  B5911:
    v1 := D.Pool()+360;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5919;
    D.Enter(3,D.Frame^);
    Exit;
  B5919:
    D.ReturnFrame();
    Exit;
  B5920:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(5984); goto B5984 end else begin D.Step(5923); goto B5923 end;
  B5923:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(RorDWord(Cardinal(v3),16 and 31));
    v5 := v4 and (127);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    v9 := v8 and (127);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 5942;
    D.Invoke(D.Target(2),45);
    Exit;
  B5942:
    v1 := D.Pool()+362;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5950;
    D.Enter(5,D.Frame^);
    Exit;
  B5950:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := v3 and (65535);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 5960;
    D.Invoke(D.Target(2),44);
    Exit;
  B5960:
    v1 := D.Pool()+364;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5968;
    D.Enter(5,D.Frame^);
    Exit;
  B5968:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5976;
    D.Invoke(D.Target(2),16);
    Exit;
  B5976:
    v1 := D.Pool()+367;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5984;
    D.Enter(5,D.Frame^);
    Exit;
  B5984:
    D.Words[D.Check(D.Frame^+10)] := 0;
    PC := 5988;
    D.Enter(26,D.Frame^);
    Exit;
  B5988:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 5995;
    D.Invoke(D.Target(2),25);
    Exit;
  B5995:
    v1 := D.Pool()+369;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 6003;
    D.Enter(5,D.Frame^);
    Exit;
  B6003:
    v1 := D.Words[D.Global(9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6008); goto B6008 end end else begin D.Step(6006); goto B6006 end;
  B6006:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(6008); goto B6008 end;
  B6008:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6017); goto B6017 end else begin D.Step(6010); goto B6010 end;
  B6010:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 6015;
    D.Invoke(D.Target(2),3);
    Exit;
  B6015:
    begin D.Step(6022); goto B6022 end;
  B6017:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 6022;
    D.Invoke(D.Target(2),4);
    Exit;
  B6022:
    v1 := D.Pool()+372;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 6030;
    D.Enter(5,D.Frame^);
    Exit;
  B6030:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B6031, B6053, B6061, B6070, B6081, B6082, B6089, B6096, B6100, B6104, B6125, B6179, B6184, B6200, B6204, B6220, B6222, B6230, B6234, B6238, B6242, B6246, B6250, B6254, B6281, B6286, B6290, B6295, B6300, B6305, B6310, B6316, B6327, B6343, B6355, B6366, B6370, B6377, B6391, B6396, B6401, B6406, B6411, B6416, B6421, B6426, B6431, B6436, B6442, B6448, B6462, B6469, B6472, B6476, B6478, B6481, B6483, B6496, B6498, B6501, B6528, B6538, B6566, B6570, B6610, B6612, B6634, B6688, B6697, B6699, B6703, B6707, B6717, B6725, B6736, B6741, B6745, B6751, B6761, B6772;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      6031: goto B6031;
      6053: goto B6053;
      6061: goto B6061;
      6070: goto B6070;
      6081: goto B6081;
      6082: goto B6082;
      6089: goto B6089;
      6096: goto B6096;
      6100: goto B6100;
      6104: goto B6104;
      6125: goto B6125;
      6179: goto B6179;
      6184: goto B6184;
      6200: goto B6200;
      6204: goto B6204;
      6220: goto B6220;
      6222: goto B6222;
      6230: goto B6230;
      6234: goto B6234;
      6238: goto B6238;
      6242: goto B6242;
      6246: goto B6246;
      6250: goto B6250;
      6254: goto B6254;
      6281: goto B6281;
      6286: goto B6286;
      6290: goto B6290;
      6295: goto B6295;
      6300: goto B6300;
      6305: goto B6305;
      6310: goto B6310;
      6316: goto B6316;
      6327: goto B6327;
      6343: goto B6343;
      6355: goto B6355;
      6366: goto B6366;
      6370: goto B6370;
      6377: goto B6377;
      6391: goto B6391;
      6396: goto B6396;
      6401: goto B6401;
      6406: goto B6406;
      6411: goto B6411;
      6416: goto B6416;
      6421: goto B6421;
      6426: goto B6426;
      6431: goto B6431;
      6436: goto B6436;
      6442: goto B6442;
      6448: goto B6448;
      6462: goto B6462;
      6469: goto B6469;
      6472: goto B6472;
      6476: goto B6476;
      6478: goto B6478;
      6481: goto B6481;
      6483: goto B6483;
      6496: goto B6496;
      6498: goto B6498;
      6501: goto B6501;
      6528: goto B6528;
      6538: goto B6538;
      6566: goto B6566;
      6570: goto B6570;
      6610: goto B6610;
      6612: goto B6612;
      6634: goto B6634;
      6688: goto B6688;
      6697: goto B6697;
      6699: goto B6699;
      6703: goto B6703;
      6707: goto B6707;
      6717: goto B6717;
      6725: goto B6725;
      6736: goto B6736;
      6741: goto B6741;
      6745: goto B6745;
      6751: goto B6751;
      6761: goto B6761;
      6772: goto B6772;
    else D.Trap('invalid continuation') end;
  B6031:
    D.Reserve(26);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(17);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v6 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+23)] := v6;
    D.ResultWord(0);
    PC := 6053;
    D.Invoke(D.Target(2),29);
    Exit;
  B6053:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 6061;
    D.Invoke(D.Target(2),34);
    Exit;
  B6061:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Pool()+1;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(6082); goto B6082 end else begin D.Step(6070); goto B6070 end;
  B6070:
    v1 := D.Pool()+374;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6081;
    D.Invoke(D.Target(9),5);
    Exit;
  B6081:
    D.ReturnFrame();
    Exit;
  B6082:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(1);
    PC := 6089;
    D.Invoke(D.Target(2),16);
    Exit;
  B6089:
    v1 := D.Pool()+380;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6096;
    D.Enter(5,D.Frame^);
    Exit;
  B6096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6100;
    D.Enter(15,D.Frame^);
    Exit;
  B6100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+26);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6104;
    D.Enter(15,D.Frame^);
    Exit;
  B6104:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+20);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Check(D.Frame^+21);
    v5 := D.Check(D.Frame^+22);
    v6 := D.Check(D.Frame^+16);
    v7 := D.Check(D.Frame^+17);
    v8 := D.Check(D.Frame^+18);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6125;
    D.Invoke(D.Target(4),9);
    Exit;
  B6125:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+27)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+382;
    D.ResultWord(v4);
    D.ResultWord(30);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+27)];
    v6 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+20)];
    v9 := KronosDivide(v8,100,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v5)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v5)+5)] := v12;
    D.RestoreValues(v5);
    D.ResultWord(5);
    PC := 6179;
    D.Invoke(D.Target(7),4);
    Exit;
  B6179:
    D.Release(8);
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(6204); goto B6204 end else begin D.Step(6184); goto B6184 end;
  B6184:
    v1 := D.Pool()+390;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+26)];
    D.Store(v4);
    v5 := D.Words[D.Global(3)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6200;
    D.Enter(9,D.Frame^);
    Exit;
  B6200:
    D.Release(3);
    begin D.Step(6222); goto B6222 end;
  B6204:
    v1 := D.Pool()+395;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+26)];
    D.Store(v4);
    v5 := D.Words[D.Global(3)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6220;
    D.Enter(9,D.Frame^);
    Exit;
  B6220:
    D.Release(3);
    begin D.Step(6222); goto B6222 end;
  B6222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(8192);
    PC := 6230;
    D.Invoke(D.Target(2),28);
    Exit;
  B6230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6234;
    D.Enter(15,D.Frame^);
    Exit;
  B6234:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6238;
    D.Enter(15,D.Frame^);
    Exit;
  B6238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6242;
    D.Enter(15,D.Frame^);
    Exit;
  B6242:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6246;
    D.Enter(15,D.Frame^);
    Exit;
  B6246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6250;
    D.Enter(15,D.Frame^);
    Exit;
  B6250:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6254;
    D.Enter(15,D.Frame^);
    Exit;
  B6254:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v5 := D.Words[D.Check(D.Frame^+24)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+27)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(6772); goto B6772 end else begin D.Step(6281); goto B6281 end;
  B6281:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6286;
    D.Enter(15,D.Frame^);
    Exit;
  B6286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+25);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6290;
    D.Enter(15,D.Frame^);
    Exit;
  B6290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6295;
    D.Enter(15,D.Frame^);
    Exit;
  B6295:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6300;
    D.Enter(15,D.Frame^);
    Exit;
  B6300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6305;
    D.Enter(15,D.Frame^);
    Exit;
  B6305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6310;
    D.Enter(15,D.Frame^);
    Exit;
  B6310:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6316;
    D.Invoke(D.Target(2),36);
    Exit;
  B6316:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 6327;
    D.Invoke(D.Target(6),3);
    Exit;
  B6327:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6343;
    D.Invoke(D.Target(2),34);
    Exit;
  B6343:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 0;
    v2 := D.Words[D.Global(8)];
    if v2=0 then begin D.Step(6370); goto B6370 end else begin D.Step(6355); goto B6355 end;
  B6355:
    v1 := D.Pool()+402;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6366;
    D.Enter(9,D.Frame^);
    Exit;
  B6366:
    D.Release(1);
    begin D.Step(6377); goto B6377 end;
  B6370:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6377;
    D.Enter(24,D.Frame^);
    Exit;
  B6377:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+28)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6736); goto B6736 end else begin D.Step(6391); goto B6391 end;
  B6391:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (8));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6396;
    D.Enter(15,D.Frame^);
    Exit;
  B6396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6401;
    D.Enter(15,D.Frame^);
    Exit;
  B6401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (10));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6406;
    D.Enter(15,D.Frame^);
    Exit;
  B6406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6411;
    D.Enter(15,D.Frame^);
    Exit;
  B6411:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (13));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6416;
    D.Enter(15,D.Frame^);
    Exit;
  B6416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (14));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6421;
    D.Enter(15,D.Frame^);
    Exit;
  B6421:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (15));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6426;
    D.Enter(15,D.Frame^);
    Exit;
  B6426:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6431;
    D.Enter(15,D.Frame^);
    Exit;
  B6431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (12));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6436;
    D.Enter(15,D.Frame^);
    Exit;
  B6436:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6442;
    D.Invoke(D.Target(2),36);
    Exit;
  B6442:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 31);
    if v2=0 then begin D.Step(6462); goto B6462 end else begin D.Step(6448); goto B6448 end;
  B6448:
    D.Words[D.Check(D.Frame^+9)] := 31;
    v1 := D.Pool()+403;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6462;
    D.Invoke(D.Target(9),5);
    Exit;
  B6462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 6469;
    D.Invoke(D.Target(2),34);
    Exit;
  B6469:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(6476); goto B6476 end end else begin D.Step(6472); goto B6472 end;
  B6472:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(2)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdMod);
    D.ResultWord(v4);
    begin D.Step(6476); goto B6476 end;
  B6476:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6481); goto B6481 end end else begin D.Step(6478); goto B6478 end;
  B6478:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(6481); goto B6481 end;
  B6481:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6498); goto B6498 end else begin D.Step(6483); goto B6483 end;
  B6483:
    v1 := D.Pool()+409;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6496;
    D.Invoke(D.Target(9),5);
    Exit;
  B6496:
    D.Release(1);
    begin D.Step(6498); goto B6498 end;
  B6498:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(6699); goto B6699 end else begin D.Step(6501); goto B6501 end;
  B6501:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+29)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+419;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+29)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 6528;
    D.Invoke(D.Target(7),4);
    Exit;
  B6528:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 1000);
    if v3=0 then begin D.Step(6570); goto B6570 end else begin D.Step(6538); goto B6538 end;
  B6538:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+29)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+421;
    D.ResultWord(v4);
    D.ResultWord(8);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+29)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 6566;
    D.Invoke(D.Target(7),5);
    Exit;
  B6566:
    D.Release(3);
    begin D.Step(6612); goto B6612 end;
  B6570:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+29)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+424;
    D.ResultWord(v4);
    D.ResultWord(8);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+29)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := KronosDivide(v10,1000,kdMod);
    D.Words[D.Check(Int64(v5)+1)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 6610;
    D.Invoke(D.Target(7),5);
    Exit;
  B6610:
    D.Release(4);
    begin D.Step(6612); goto B6612 end;
  B6612:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+20);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Check(D.Frame^+21);
    v6 := D.Check(D.Frame^+22);
    v7 := D.Check(D.Frame^+16);
    v8 := D.Check(D.Frame^+17);
    v9 := D.Check(D.Frame^+18);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 6634;
    D.Invoke(D.Target(4),9);
    Exit;
  B6634:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+29)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+427;
    D.ResultWord(v4);
    D.ResultWord(32);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+29)];
    v6 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+20)];
    v9 := KronosDivide(v8,100,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v5)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v5)+5)] := v12;
    D.RestoreValues(v5);
    D.ResultWord(5);
    PC := 6688;
    D.Invoke(D.Target(7),5);
    Exit;
  B6688:
    D.Release(8);
    v1 := D.Words[D.Global(3)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6697;
    D.Enter(9,D.Frame^);
    Exit;
  B6697:
    begin D.Step(6725); goto B6725 end;
  B6699:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(6725); goto B6725 end else begin D.Step(6703); goto B6703 end;
  B6703:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6707;
    D.Invoke(D.Target(2),17);
    Exit;
  B6707:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6717;
    D.Enter(25,D.Frame^);
    Exit;
  B6717:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6725;
    D.Invoke(D.Target(2),16);
    Exit;
  B6725:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+28)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6391); goto B6391 end else begin D.Step(6736); goto B6736 end;
  B6736:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 6741;
    D.Invoke(D.Target(2),3);
    Exit;
  B6741:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(6761); goto B6761 end else begin D.Step(6745); goto B6745 end;
  B6745:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6761); goto B6761 end else begin D.Step(6751); goto B6751 end;
  B6751:
    v1 := D.Pool()+436;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6761;
    D.Enter(3,D.Frame^);
    Exit;
  B6761:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+27)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6281); goto B6281 end else begin D.Step(6772); goto B6772 end;
  B6772:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B6773, B6781, B6787, B6791, B6796, B6799, B6801, B6802, B6810, B6816, B6823, B6824, B6829, B6835, B6842, B6843, B6848, B6854, B6861, B6862, B6866, B6872, B6879, B6880, B6890, B6893, B6896, B6900, B6911, B6916, B6919, B6922, B6933, B6938, B6948, B6959, B6967, B6972, B6980, B6985, B6993, B6998, B7003, B7008, B7013, B7018, B7023, B7026, B7028, B7032, B7034, B7038, B7040, B7050, B7055, B7058, B7062, B7066;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6773: goto B6773;
      6781: goto B6781;
      6787: goto B6787;
      6791: goto B6791;
      6796: goto B6796;
      6799: goto B6799;
      6801: goto B6801;
      6802: goto B6802;
      6810: goto B6810;
      6816: goto B6816;
      6823: goto B6823;
      6824: goto B6824;
      6829: goto B6829;
      6835: goto B6835;
      6842: goto B6842;
      6843: goto B6843;
      6848: goto B6848;
      6854: goto B6854;
      6861: goto B6861;
      6862: goto B6862;
      6866: goto B6866;
      6872: goto B6872;
      6879: goto B6879;
      6880: goto B6880;
      6890: goto B6890;
      6893: goto B6893;
      6896: goto B6896;
      6900: goto B6900;
      6911: goto B6911;
      6916: goto B6916;
      6919: goto B6919;
      6922: goto B6922;
      6933: goto B6933;
      6938: goto B6938;
      6948: goto B6948;
      6959: goto B6959;
      6967: goto B6967;
      6972: goto B6972;
      6980: goto B6980;
      6985: goto B6985;
      6993: goto B6993;
      6998: goto B6998;
      7003: goto B7003;
      7008: goto B7008;
      7013: goto B7013;
      7018: goto B7018;
      7023: goto B7023;
      7026: goto B7026;
      7028: goto B7028;
      7032: goto B7032;
      7034: goto B7034;
      7038: goto B7038;
      7040: goto B7040;
      7050: goto B7050;
      7055: goto B7055;
      7058: goto B7058;
      7062: goto B7062;
      7066: goto B7066;
    else D.Trap('invalid continuation') end;
  B6773:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(6781); goto B6781 end;
  B6781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6787;
    D.Enter(27,D.Frame^);
    Exit;
  B6787:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6799); goto B6799 end end else begin D.Step(6791); goto B6791 end;
  B6791:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6796;
    D.Invoke(D.Target(2),22);
    Exit;
  B6796:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(6799); goto B6799 end;
  B6799:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6802); goto B6802 end else begin D.Step(6801); goto B6801 end;
  B6801:
    D.ReturnFrame();
    Exit;
  B6802:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 6810;
    D.Invoke(D.Target(2),16);
    Exit;
  B6810:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6824); goto B6824 end else begin D.Step(6816); goto B6816 end;
  B6816:
    v1 := D.Pool()+438;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6823;
    D.Enter(3,D.Frame^);
    Exit;
  B6823:
    D.ReturnFrame();
    Exit;
  B6824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6829;
    D.Enter(15,D.Frame^);
    Exit;
  B6829:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6843); goto B6843 end else begin D.Step(6835); goto B6835 end;
  B6835:
    v1 := D.Pool()+440;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6842;
    D.Enter(3,D.Frame^);
    Exit;
  B6842:
    D.ReturnFrame();
    Exit;
  B6843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6848;
    D.Enter(15,D.Frame^);
    Exit;
  B6848:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6862); goto B6862 end else begin D.Step(6854); goto B6854 end;
  B6854:
    v1 := D.Pool()+442;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6861;
    D.Enter(3,D.Frame^);
    Exit;
  B6861:
    D.ReturnFrame();
    Exit;
  B6862:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6866;
    D.Invoke(D.Target(2),3);
    Exit;
  B6866:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6880); goto B6880 end else begin D.Step(6872); goto B6872 end;
  B6872:
    v1 := D.Pool()+444;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6879;
    D.Enter(3,D.Frame^);
    Exit;
  B6879:
    D.ReturnFrame();
    Exit;
  B6880:
    v1 := D.Pool()+446;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6890;
    D.Invoke(D.Target(9),5);
    Exit;
  B6890:
    PC := 6893;
    D.Invoke(D.Target(8),7);
    Exit;
  B6893:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6911); goto B6911 end else begin D.Step(6896); goto B6896 end;
  B6896:
    D.ResultWord(1);
    PC := 6900;
    D.Invoke(D.Target(9),37);
    Exit;
  B6900:
    v1 := D.Pool()+447;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6911;
    D.Invoke(D.Target(9),5);
    Exit;
  B6911:
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 6916;
    D.Invoke(D.Target(4),7);
    Exit;
  B6916:
    PC := 6919;
    D.Invoke(D.Target(8),7);
    Exit;
  B6919:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6933); goto B6933 end else begin D.Step(6922); goto B6922 end;
  B6922:
    v1 := D.Pool()+456;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6933;
    D.Invoke(D.Target(9),5);
    Exit;
  B6933:
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 6938;
    D.Invoke(D.Target(4),7);
    Exit;
  B6938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+465;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 6948;
    D.Invoke(D.Target(2),1);
    Exit;
  B6948:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+466;
    D.ForwardWords(v1,v2,2);
    v3 := D.ExternalWord(D.Target(2),8);
    if v3=0 then begin D.Step(6967); goto B6967 end else begin D.Step(6959); goto B6959 end;
  B6959:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 6967;
    D.Invoke(D.Target(2),34);
    Exit;
  B6967:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(7034); goto B7034 end else begin D.Step(6972); goto B6972 end;
  B6972:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+1;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(7034); goto B7034 end else begin D.Step(6980); goto B6980 end;
  B6980:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(6993); goto B6993 end else begin D.Step(6985); goto B6985 end;
  B6985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 6993;
    D.Invoke(D.Target(2),16);
    Exit;
  B6993:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(7003); goto B7003 end else begin D.Step(6998); goto B6998 end;
  B6998:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7003;
    D.Enter(15,D.Frame^);
    Exit;
  B7003:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(7013); goto B7013 end else begin D.Step(7008); goto B7008 end;
  B7008:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7013;
    D.Enter(15,D.Frame^);
    Exit;
  B7013:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(7034); goto B7034 end else begin D.Step(7018); goto B7018 end;
  B7018:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7026); goto B7026 end end else begin D.Step(7023); goto B7023 end;
  B7023:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(7026); goto B7026 end;
  B7026:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7034); goto B7034 end else begin D.Step(7028); goto B7028 end;
  B7028:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7032;
    D.Invoke(D.Target(2),3);
    Exit;
  B7032:
    begin D.Step(7040); goto B7040 end;
  B7034:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 7038;
    D.Invoke(D.Target(2),3);
    Exit;
  B7038:
    begin D.Step(6890); goto B6890 end;
  B7040:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+468;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 7050;
    D.Invoke(D.Target(2),1);
    Exit;
  B7050:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(6890); goto B6890 end else begin D.Step(7055); goto B7055 end;
  B7055:
    PC := 7058;
    D.Invoke(D.Target(8),7);
    Exit;
  B7058:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6781); goto B6781 end else begin D.Step(7062); goto B7062 end;
  B7062:
    D.ResultWord(0);
    PC := 7066;
    D.Invoke(D.Target(9),37);
    Exit;
  B7066:
    begin D.Step(6781); goto B6781 end;
  end;
  procedure Routine29;
  label B7069, B7080, B7091, B7102;
  var v1, v2: LongInt;
  begin
    case PC of
      7069: goto B7069;
      7080: goto B7080;
      7091: goto B7091;
      7102: goto B7102;
    else D.Trap('invalid continuation') end;
  B7069:
    v1 := D.Pool()+469;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(200);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7080;
    D.Invoke(D.Target(3),12);
    Exit;
  B7080:
    v1 := D.Pool()+520;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(232);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7091;
    D.Invoke(D.Target(3),12);
    Exit;
  B7091:
    v1 := D.Pool()+579;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(169);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7102;
    D.Invoke(D.Target(3),12);
    Exit;
  B7102:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B7103, B7112, B7121, B7128, B7137;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7103: goto B7103;
      7112: goto B7112;
      7121: goto B7121;
      7128: goto B7128;
      7137: goto B7137;
    else D.Trap('invalid continuation') end;
  B7103:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 7112;
    D.Invoke(D.Target(2),34);
    Exit;
  B7112:
    if (D.ExternalWord(D.Target(2),8)=0) and (D.ExternalWord(D.Target(2),9)=$A3) then begin D.ResultWord(0); D.ReturnFrame(); Exit end;
    v1 := D.Pool()+622;
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7121;
    D.Enter(6,D.Frame^);
    Exit;
  B7121:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 7128;
    D.Invoke(D.Target(2),16);
    Exit;
  B7128:
    v1 := D.Pool()+624;
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7137;
    D.Enter(6,D.Frame^);
    Exit;
  B7137:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+1;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7145, B7159, B7166, B7168, B7173, B7175, B7177, B7180, B7201, B7204, B7206, B7213, B7221, B7230, B7238, B7241, B7243, B7251, B7259, B7267, B7276, B7284, B7292, B7323, B7343, B7376, B7391, B7412, B7420, B7423, B7463, B7470, B7472, B7485, B7494, B7496, B7499, B7513, B7520, B7522, B7530, B7533, B7546, B7551, B7553, B7555, B7563, B7566, B7571, B7611, B7626, B7631, B7633, B7635, B7643, B7646, B7686, B7693, B7702;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      7145: goto B7145;
      7159: goto B7159;
      7166: goto B7166;
      7168: goto B7168;
      7173: goto B7173;
      7175: goto B7175;
      7177: goto B7177;
      7180: goto B7180;
      7201: goto B7201;
      7204: goto B7204;
      7206: goto B7206;
      7213: goto B7213;
      7221: goto B7221;
      7230: goto B7230;
      7238: goto B7238;
      7241: goto B7241;
      7243: goto B7243;
      7251: goto B7251;
      7259: goto B7259;
      7267: goto B7267;
      7276: goto B7276;
      7284: goto B7284;
      7292: goto B7292;
      7323: goto B7323;
      7343: goto B7343;
      7376: goto B7376;
      7391: goto B7391;
      7412: goto B7412;
      7420: goto B7420;
      7423: goto B7423;
      7463: goto B7463;
      7470: goto B7470;
      7472: goto B7472;
      7485: goto B7485;
      7494: goto B7494;
      7496: goto B7496;
      7499: goto B7499;
      7513: goto B7513;
      7520: goto B7520;
      7522: goto B7522;
      7530: goto B7530;
      7533: goto B7533;
      7546: goto B7546;
      7551: goto B7551;
      7553: goto B7553;
      7555: goto B7555;
      7563: goto B7563;
      7566: goto B7566;
      7571: goto B7571;
      7611: goto B7611;
      7626: goto B7626;
      7631: goto B7631;
      7633: goto B7633;
      7635: goto B7635;
      7643: goto B7643;
      7646: goto B7646;
      7686: goto B7686;
      7693: goto B7693;
      7702: goto B7702;
    else D.Trap('invalid continuation') end;
  B7145:
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(21)] := v1;
    D.ResultWord(0);
    PC := 7159;
    D.Invoke(D.Target(9),27);
    Exit;
  B7159:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 7166;
    D.Invoke(D.Target(10),3);
    Exit;
  B7166:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7173); goto B7173 end end else begin D.Step(7168); goto B7168 end;
  B7168:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(7173); goto B7173 end;
  B7173:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7180); goto B7180 end else begin D.Step(7175); goto B7175 end;
  B7175:
    PC := 7177;
    D.Enter(29,D.Frame^);
    Exit;
  B7177:
    D.Finished^ := True;
    Exit;
  B7180:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 0;
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Global(19)] := v1;
    v2 := D.Pool()+626;
    v3 := D.Global(2);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    PC := 7201;
    D.Invoke(D.Target(10),5);
    Exit;
  B7201:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7206); goto B7206 end else begin D.Step(7204); goto B7204 end;
  B7204:
    D.Words[D.Global(2)] := 0;
    begin D.Step(7206); goto B7206 end;
  B7206:
    D.ResultWord(45);
    D.ResultWord(105);
    PC := 7213;
    D.Invoke(D.Target(10),3);
    Exit;
  B7213:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    D.ResultWord(45);
    D.ResultWord(113);
    PC := 7221;
    D.Invoke(D.Target(10),3);
    Exit;
  B7221:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(4)] := v2;
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 7230;
    D.Invoke(D.Target(10),3);
    Exit;
  B7230:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(45);
    D.ResultWord(116);
    PC := 7238;
    D.Invoke(D.Target(10),3);
    Exit;
  B7238:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(7243); goto B7243 end end else begin D.Step(7241); goto B7241 end;
  B7241:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(7243); goto B7243 end;
  B7243:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(45);
    D.ResultWord(114);
    PC := 7251;
    D.Invoke(D.Target(10),3);
    Exit;
  B7251:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 7259;
    D.Invoke(D.Target(10),3);
    Exit;
  B7259:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.ResultWord(45);
    D.ResultWord(112);
    PC := 7267;
    D.Invoke(D.Target(10),3);
    Exit;
  B7267:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(10)] := v2;
    D.ResultWord(45);
    D.ResultWord(100);
    PC := 7276;
    D.Invoke(D.Target(10),3);
    Exit;
  B7276:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    D.ResultWord(45);
    D.ResultWord(82);
    PC := 7284;
    D.Invoke(D.Target(10),3);
    Exit;
  B7284:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    D.ResultWord(45);
    D.ResultWord(117);
    PC := 7292;
    D.Invoke(D.Target(10),3);
    Exit;
  B7292:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(13)] := v2;
    v3 := D.Global(20);
    v4 := D.Global(21);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(10),2);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Int64(0) + (0));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := LongInt(Int64(v11) + (6));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 7323;
    D.Invoke(D.Target(6),3);
    Exit;
  B7323:
    v1 := D.ExternalWord(D.Target(10),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Check(v4);
    if (0<0) or (0>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    v8 := Ord(v7 = 64);
    if v8=0 then begin D.Step(7423); goto B7423 end else begin D.Step(7343); goto B7343 end;
  B7343:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.ExternalWord(D.Target(10),2);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := LongInt(Int64(0) + (0));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.Words[D.Global(21)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    D.ResultWord(v11);
    PC := 7376;
    D.Invoke(D.Target(7),9);
    Exit;
  B7376:
    D.Release(2);
    v1 := D.Global(19);
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Pool()+628;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 7391;
    D.Invoke(D.Target(2),1);
    Exit;
  B7391:
    v1 := D.Pool()+629;
    v2 := D.ExternalWord(D.Target(10),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 7412;
    D.Enter(6,D.Frame^);
    Exit;
  B7412:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7420;
    D.Enter(22,D.Frame^);
    Exit;
  B7420:
    begin D.Step(7702); goto B7702 end;
  B7423:
    v1 := D.Reserve(1);
    D.Words[D.Global(23)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+631;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Global(23)];
    v7 := D.ExternalWord(D.Target(10),2);
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v11;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 7463;
    D.Invoke(D.Target(7),4);
    Exit;
  B7463:
    D.Release(3);
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7470;
    D.Enter(8,D.Frame^);
    Exit;
  B7470:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7533); goto B7533 end else begin D.Step(7472); goto B7472 end;
  B7472:
    v1 := D.Global(19);
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Pool()+632;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 7485;
    D.Invoke(D.Target(2),1);
    Exit;
  B7485:
    v1 := D.Pool()+633;
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7494;
    D.Enter(6,D.Frame^);
    Exit;
  B7494:
    PC := 7496;
    D.Enter(30,D.Frame^);
    Exit;
  B7496:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7522); goto B7522 end else begin D.Step(7499); goto B7499 end;
  B7499:
    v1 := D.Pool()+635;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(20)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7513;
    D.Invoke(D.Target(9),5);
    Exit;
  B7513:
    D.Release(1);
    D.ResultWord(142);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B7520:
    begin D.Step(7530); goto B7530 end;
  B7522:
    v1 := D.Global(19);
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7530;
    D.Enter(28,D.Frame^);
    Exit;
  B7530:
    D.Finished^ := True;
    Exit;
  B7533:
    v1 := D.Global(19);
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Pool()+641;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 7546;
    D.Invoke(D.Target(2),1);
    Exit;
  B7546:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(7566); goto B7566 end else begin D.Step(7551); goto B7551 end;
  B7551:
    PC := 7553;
    D.Enter(30,D.Frame^);
    Exit;
  B7553:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7566); goto B7566 end else begin D.Step(7555); goto B7555 end;
  B7555:
    v1 := D.Global(19);
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7563;
    D.Enter(28,D.Frame^);
    Exit;
  B7563:
    D.Finished^ := True;
    Exit;
  B7566:
    v1 := D.Global(19);
    D.ResultWord(v1);
    PC := 7571;
    D.Invoke(D.Target(2),3);
    Exit;
  B7571:
    v1 := D.Reserve(1);
    D.Words[D.Global(23)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+642;
    D.ResultWord(v5);
    D.ResultWord(6);
    D.SaveValues();
    v6 := D.Words[D.Global(23)];
    v7 := D.ExternalWord(D.Target(10),2);
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v11;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 7611;
    D.Invoke(D.Target(7),4);
    Exit;
  B7611:
    D.Release(3);
    v1 := D.Global(19);
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Pool()+644;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 7626;
    D.Invoke(D.Target(2),1);
    Exit;
  B7626:
    v1 := D.ExternalWord(D.Target(2),8);
    if v1=0 then begin D.Step(7646); goto B7646 end else begin D.Step(7631); goto B7631 end;
  B7631:
    PC := 7633;
    D.Enter(30,D.Frame^);
    Exit;
  B7633:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7646); goto B7646 end else begin D.Step(7635); goto B7635 end;
  B7635:
    v1 := D.Global(19);
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7643;
    D.Enter(28,D.Frame^);
    Exit;
  B7643:
    D.Finished^ := True;
    Exit;
  B7646:
    v1 := D.Reserve(1);
    D.Words[D.Global(23)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+645;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Global(23)];
    v7 := D.ExternalWord(D.Target(10),2);
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v11;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 7686;
    D.Invoke(D.Target(7),4);
    Exit;
  B7686:
    D.Release(3);
    v1 := D.Global(19);
    D.ResultWord(v1);
    PC := 7693;
    D.Invoke(D.Target(2),3);
    Exit;
  B7693:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Pool()+646;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7702;
    D.Enter(22,D.Frame^);
    Exit;
  B7702:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    124..301: Routine1;
    302..310: Routine2;
    320..349: Routine3;
    352..389: Routine4;
    390..402: Routine5;
    403..415: Routine6;
    416..463: Routine7;
    474..537: Routine8;
    538..597: Routine9;
    598..657: Routine10;
    658..764: Routine11;
    765..765: Routine12;
    802..1563: Routine13;
    1564..1575: Routine14;
    1576..1586: Routine15;
    1587..1809: Routine16;
    1810..1912: Routine18;
    1913..1983: Routine19;
    1986..2843: Routine17;
    2849..2998: Routine17_1;
    2999..3058: Routine20;
    3099..3716: Routine21;
    3717..4787: Routine22;
    4795..4830: Routine22_1;
    4831..5248: Routine23;
    5249..5578: Routine24;
    5579..5673: Routine26;
    5674..6030: Routine25;
    6031..6772: Routine27;
    6773..7066: Routine28;
    7069..7102: Routine29;
    7103..7137: Routine30;
    7145..7702: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
