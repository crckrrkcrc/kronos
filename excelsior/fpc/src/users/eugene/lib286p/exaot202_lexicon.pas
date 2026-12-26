unit ExAot202_Lexicon;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib286p/Lexicon.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init202(var Image: TCodeModule);
procedure Run202(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init202(var Image: TCodeModule);
  const DataBytes: array[0..1819] of Byte = (
    76,101,120,105,99,111,110,0,37,48,52,104,104,0,0,0,105,47,111,32,101,114,114,111,114,0,0,0,111,107,0,0,
    110,111,32,109,101,109,111,114,121,0,0,0,110,111,116,32,101,110,111,117,103,104,0,0,98,117,115,121,0,0,0,0,
    98,97,100,32,110,97,109,101,0,0,0,0,98,97,100,32,112,97,114,97,109,101,116,101,114,0,0,0,105,110,118,97,
    108,105,100,32,111,112,101,114,97,116,105,111,110,0,0,0,105,110,116,101,114,114,117,112,116,101,100,32,111,112,101,114,
    97,116,105,111,110,0,0,0,98,97,100,32,100,101,115,99,114,105,112,116,111,114,0,0,105,108,108,101,103,97,108,32,
    100,101,115,99,114,105,112,116,111,114,0,0,115,101,99,117,114,105,116,121,32,118,105,111,108,97,116,105,111,110,0,0,
    115,117,112,101,114,117,115,101,114,32,111,110,108,121,0,0,100,97,116,97,32,105,110,99,111,110,115,105,115,116,101,110,
    99,121,0,0,105,108,108,101,103,97,108,32,118,101,114,115,105,111,110,0,100,117,112,108,105,99,97,116,101,32,111,98,
    106,101,99,116,0,0,0,0,117,110,115,117,105,116,97,98,108,101,32,111,98,106,101,99,116,0,0,0,110,111,32,115,
    117,99,104,32,101,110,116,114,121,0,0,0,117,110,100,101,102,105,110,101,100,32,110,111,119,0,0,0,105,108,108,101,
    103,97,108,32,97,99,99,101,115,115,0,0,105,115,32,100,105,114,101,99,116,111,114,121,0,0,0,0,99,114,111,115,
    115,32,100,101,118,105,99,101,32,108,105,110,107,0,0,0,105,115,32,110,111,116,32,100,105,114,101,99,116,111,114,121,
    0,0,0,0,110,111,32,100,97,116,97,0,98,97,100,32,102,105,108,101,32,115,121,115,116,101,109,0,116,111,111,32,
    108,97,114,103,101,0,0,0,105,115,32,110,111,116,32,98,108,111,99,107,101,100,32,100,101,118,105,99,101,0,0,0,
    110,111,32,115,112,97,99,101,32,111,110,32,118,111,108,117,109,101,0,0,102,105,108,101,32,115,121,115,116,101,109,32,
    111,118,101,114,102,108,111,119,0,0,0,0,81,85,73,84,0,0,0,0,109,101,109,111,114,121,32,118,105,111,108,97,
    116,105,111,110,0,0,0,0,112,111,119,101,114,32,99,114,97,115,104,0,117,110,105,109,112,108,101,109,101,110,116,101,
    100,32,105,110,115,116,114,117,99,116,105,111,110,0,0,0,99,97,108,108,32,105,110,116,101,114,114,117,112,116,0,0,
    114,101,116,117,114,110,32,105,110,116,101,114,114,117,112,116,0,0,0,0,116,114,97,99,101,32,32,105,110,116,101,114,
    114,117,112,116,0,0,0,0,80,45,115,116,97,99,107,32,111,118,101,114,102,108,111,119,0,0,0,0,105,110,116,101,
    103,101,114,32,111,118,101,114,102,108,111,119,0,0,0,0,114,101,97,108,32,111,118,101,114,102,108,111,119,0,0,0,
    114,101,97,108,32,117,110,100,101,114,102,108,111,119,0,0,97,100,100,114,101,115,115,32,117,110,100,101,114,102,108,111,
    119,0,0,0,67,65,83,69,32,119,105,116,104,111,117,116,32,69,76,83,69,0,0,0,114,101,116,117,114,110,32,102,
    114,111,109,32,102,117,110,99,116,105,111,110,32,119,105,116,104,111,117,116,32,114,101,115,117,108,116,0,72,65,76,84,
    0,0,0,0,65,83,83,69,82,84,0,0,105,110,118,97,108,105,100,32,105,110,115,116,114,117,99,116,105,111,110,0,
    98,111,117,110,100,115,32,99,104,101,99,107,0,0,0,0,104,97,114,100,119,97,114,101,32,65,83,83,69,82,84,0,
    69,45,115,116,97,99,107,32,111,118,101,114,47,117,110,100,101,114,102,108,111,119,0,0,65,66,79,82,84,0,0,0,
    110,111,32,109,101,109,111,114,121,32,105,110,32,104,101,97,112,0,0,0,105,108,108,101,103,97,108,32,112,97,114,97,
    109,101,116,101,114,0,0,0,66,82,69,65,75,32,40,94,67,41,0,0,117,110,105,109,112,108,101,109,101,110,116,101,
    100,32,112,114,111,99,101,100,117,114,101,0,111,98,115,111,108,101,116,101,32,112,114,111,99,101,100,117,114,101,0,0,
    114,101,115,111,117,114,99,101,32,101,120,104,97,117,115,116,101,100,0,0,117,110,101,120,112,101,99,116,101,100,32,101,
    120,99,101,112,116,105,111,110,0,0,0,0,212,0,0,0,164,2,0,0,203,1,0,0,211,1,0,0,219,1,0,0,
    164,2,0,0,164,2,0,0,227,1,0,0,235,1,0,0,243,1,0,0,164,2,0,0,251,1,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,3,2,0,0,11,2,0,0,19,2,0,0,27,2,0,0,35,2,0,0,
    43,2,0,0,51,2,0,0,59,2,0,0,67,2,0,0,75,2,0,0,83,2,0,0,91,2,0,0,99,2,0,0,
    107,2,0,0,115,2,0,0,123,2,0,0,131,2,0,0,139,2,0,0,147,2,0,0,155,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,221,0,0,0,230,0,0,0,239,0,0,0,248,0,0,0,1,1,0,0,
    10,1,0,0,19,1,0,0,28,1,0,0,37,1,0,0,46,1,0,0,55,1,0,0,64,1,0,0,73,1,0,0,
    82,1,0,0,91,1,0,0,100,1,0,0,109,1,0,0,118,1,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,164,2,0,0,
    164,2,0,0,164,2,0,0,164,2,0,0,127,1,0,0,136,1,0,0,145,1,0,0,154,1,0,0,163,1,0,0,
    171,1,0,0,179,1,0,0,187,1,0,0,195,1,0,0,37,115,32,37,115,46,37,48,52,104,104,0,0,0,0,0,
    37,37,115,0,0,0,0,0,44,32,37,115,0,0,0,0,37,115,0,0,32,78,79,32,69,82,82,79,82,83,32,72,
    65,78,68,76,69,82,44,32,101,114,114,111,114,58,32,37,48,52,35,104,92,110,0,0,32,78,79,32,77,69,77,79,
    82,89,32,0,178,4,0,0,48,0,0,0,164,0,0,0,239,2,0,0,16,3,0,0,63,0,0,0,90,4,0,0,
    169,4,0,0,70,0,0,0,83,0,0,0,146,0,0,0,153,3,0,0,6,0,0,0,3,0,0,0);

  begin with Image do begin
    Name := 'Lexicon'; Path := Name+'.pas';
    Pool := 441; Procs := 12; Code := Procs;
    Multi := 1; Extra := 3;
    Globals := 11; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 34;
    Imports[2].Target := 56;
  end end;

procedure Run202(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B48;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      48: goto B48;
    else D.Trap('invalid continuation') end;
  B48:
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
    D.Words[D.Global(4)] := 133;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B63, B69;
  var v1: LongInt;
  begin
    case PC of
      63: goto B63;
      69: goto B69;
    else D.Trap('invalid continuation') end;
  B63:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(4)] := 133;
    D.Words[D.Global(3)] := 0;
    begin D.Step(69); goto B69 end;
  B69:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B70;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      70: goto B70;
    else D.Trap('invalid continuation') end;
  B70:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 11;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 128;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B83, B101, B105, B107, B111, B112, B113, B114, B116, B119, B121, B143;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      83: goto B83;
      101: goto B101;
      105: goto B105;
      107: goto B107;
      111: goto B111;
      112: goto B112;
      113: goto B113;
      114: goto B114;
      116: goto B116;
      119: goto B119;
      121: goto B121;
      143: goto B143;
    else D.Trap('invalid continuation') end;
  B83:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(8);
    begin D.Step(101); goto B101 end;
  B101:
    D.ResultWord(1);
    PC := 105;
    D.Invoke(D.Target(3),6);
    Exit;
  B105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Argument();
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(114); goto B114 end else begin D.Step(111); goto B111 end;
  B111:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    begin D.Step(112); goto B112 end;
  B112:
    PC := 113;
    D.Enter(8,D.Frame^);
    Exit;
  B113:
    D.ReturnFrame();
    Exit;
  B114:
    v1 := D.Reserve(1);
    D.ResultWord(v1);
    begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    D.ResultWord(v2);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v3);
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+1)] := v2;
    v5 := D.Take();
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Pool()+2;
    D.ResultWord(v7);
    D.ResultWord(5);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 143;
    D.Invoke(D.Target(2),4);
    Exit;
  B143:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B146;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      146: goto B146;
    else D.Trap('invalid continuation') end;
  B146:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (9<0) or (9>v6) then D.Trap('range');
    v7 := LongInt(Int64(9) + (4));
    v8 := SarLongInt(v7,2 and 31);
    D.ForwardWords(v4,v5,v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B164, B182, B188, B193, B198, B201, B209, B212, B221, B230, B239, B248, B257, B266, B275, B284, B293, B302, B311, B320, B329, B338, B347, B356, B365, B374, B383, B392, B401, B410, B419, B427, B435, B443, B451, B459, B467, B475, B483, B491, B499, B507, B515, B523, B531, B539, B547, B555, B563, B571, B579, B587, B595, B603, B611, B619, B627, B635, B643, B651, B659, B667, B675, B676, B682, B684, B692, B697, B712, B718, B720, B721, B731, B750;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      164: goto B164;
      182: goto B182;
      188: goto B188;
      193: goto B193;
      198: goto B198;
      201: goto B201;
      209: goto B209;
      212: goto B212;
      221: goto B221;
      230: goto B230;
      239: goto B239;
      248: goto B248;
      257: goto B257;
      266: goto B266;
      275: goto B275;
      284: goto B284;
      293: goto B293;
      302: goto B302;
      311: goto B311;
      320: goto B320;
      329: goto B329;
      338: goto B338;
      347: goto B347;
      356: goto B356;
      365: goto B365;
      374: goto B374;
      383: goto B383;
      392: goto B392;
      401: goto B401;
      410: goto B410;
      419: goto B419;
      427: goto B427;
      435: goto B435;
      443: goto B443;
      451: goto B451;
      459: goto B459;
      467: goto B467;
      475: goto B475;
      483: goto B483;
      491: goto B491;
      499: goto B499;
      507: goto B507;
      515: goto B515;
      523: goto B523;
      531: goto B531;
      539: goto B539;
      547: goto B547;
      555: goto B555;
      563: goto B563;
      571: goto B571;
      579: goto B579;
      587: goto B587;
      595: goto B595;
      603: goto B603;
      611: goto B611;
      619: goto B619;
      627: goto B627;
      635: goto B635;
      643: goto B643;
      651: goto B651;
      659: goto B659;
      667: goto B667;
      675: goto B675;
      676: goto B676;
      682: goto B682;
      684: goto B684;
      692: goto B692;
      697: goto B697;
      712: goto B712;
      718: goto B718;
      720: goto B720;
      721: goto B721;
      731: goto B731;
      750: goto B750;
    else D.Trap('invalid continuation') end;
  B164:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+251;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 <> 1);
    if v7=0 then begin D.Step(188); goto B188 end else begin D.Step(182); goto B182 end;
  B182:
    D.Words[D.Global(4)] := 135;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  B188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(201); goto B201 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 198;
    D.Enter(10,D.Frame^);
    Exit;
  B198:
    begin D.Step(682); goto B682 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=168));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(675); goto B675 end else begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+7;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(682); goto B682 end;
  B221:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+8;
    D.ForwardWords(v1,v2,3);
    begin D.Step(682); goto B682 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+11;
    D.ForwardWords(v1,v2,3);
    begin D.Step(682); goto B682 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+14;
    D.ForwardWords(v1,v2,2);
    begin D.Step(682); goto B682 end;
  B248:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+16;
    D.ForwardWords(v1,v2,3);
    begin D.Step(682); goto B682 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+19;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B266:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+23;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B275:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+28;
    D.ForwardWords(v1,v2,6);
    begin D.Step(682); goto B682 end;
  B284:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+34;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+38;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+43;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+48;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B320:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+52;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B329:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+57;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+61;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+66;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B356:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+71;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+75;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+79;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B383:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+83;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B392:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+87;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+92;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+97;
    D.ForwardWords(v1,v2,2);
    begin D.Step(682); goto B682 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+99;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B427:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+103;
    D.ForwardWords(v1,v2,3);
    begin D.Step(682); goto B682 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+106;
    D.ForwardWords(v1,v2,6);
    begin D.Step(682); goto B682 end;
  B443:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+112;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+117;
    D.ForwardWords(v1,v2,6);
    begin D.Step(682); goto B682 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+123;
    D.ForwardWords(v1,v2,2);
    begin D.Step(682); goto B682 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+125;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+130;
    D.ForwardWords(v1,v2,3);
    begin D.Step(682); goto B682 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+133;
    D.ForwardWords(v1,v2,7);
    begin D.Step(682); goto B682 end;
  B491:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+140;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+144;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B507:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+149;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+154;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B523:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+159;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B531:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+164;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B539:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+168;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+172;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+177;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+182;
    D.ForwardWords(v1,v2,9);
    begin D.Step(682); goto B682 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+191;
    D.ForwardWords(v1,v2,2);
    begin D.Step(682); goto B682 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+193;
    D.ForwardWords(v1,v2,2);
    begin D.Step(682); goto B682 end;
  B587:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+195;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+200;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+204;
    D.ForwardWords(v1,v2,4);
    begin D.Step(682); goto B682 end;
  B611:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+208;
    D.ForwardWords(v1,v2,6);
    begin D.Step(682); goto B682 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+214;
    D.ForwardWords(v1,v2,2);
    begin D.Step(682); goto B682 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+216;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+221;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+226;
    D.ForwardWords(v1,v2,3);
    begin D.Step(682); goto B682 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+229;
    D.ForwardWords(v1,v2,6);
    begin D.Step(682); goto B682 end;
  B659:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+235;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+240;
    D.ForwardWords(v1,v2,5);
    begin D.Step(682); goto B682 end;
  B675:
    v1 := D.Argument();
    begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+245;
    D.ForwardWords(v1,v2,6);
    begin D.Step(682); goto B682 end;
  B682:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(697); goto B697 end else begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(684); goto B684 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 712;
    D.Invoke(D.Target(3),6);
    Exit;
  B712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(721); goto B721 end else begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 720;
    D.Enter(8,D.Frame^);
    Exit;
  B720:
    D.ReturnFrame();
    Exit;
  B721:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(750); goto B750 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>79) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v4,v2)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(731); goto B731 end else begin D.Step(750); goto B750 end;
  B750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B751, B760, B764, B766, B774, B783;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      751: goto B751;
      760: goto B760;
      764: goto B764;
      766: goto B766;
      774: goto B774;
      783: goto B783;
    else D.Trap('invalid continuation') end;
  B751:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(3)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(764); goto B764 end end else begin D.Step(760); goto B760 end;
  B760:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Argument();
    if v1=0 then begin D.Step(774); goto B774 end else begin D.Step(766); goto B766 end;
  B766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 783;
    D.Invoke(D.Target(3),6);
    Exit;
  B783:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B784, B819, B824, B857, B860, B866, B880, B906, B917, B920;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      784: goto B784;
      819: goto B819;
      824: goto B824;
      857: goto B857;
      860: goto B860;
      866: goto B866;
      880: goto B880;
      906: goto B906;
      917: goto B917;
      920: goto B920;
    else D.Trap('invalid continuation') end;
  B784:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v6;
    D.Words[D.Global(3)] := 1;
    v7 := D.Check(D.Frame^+9);
    v8 := D.Check(D.Frame^+10);
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^-3)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 819;
    D.Invoke(D.Target(3),6);
    Exit;
  B819:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(860); goto B860 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+420;
    D.ResultWord(v5);
    D.ResultWord(11);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+2)] := v9;
    D.RestoreValues(v6);
    D.ResultWord(2);
    PC := 857;
    D.Invoke(D.Target(2),4);
    Exit;
  B857:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B860:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 866;
    D.Enter(2,D.Frame^);
    Exit;
  B866:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 880;
    D.Invoke(D.Target(2),4);
    Exit;
  B880:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 906;
    D.Invoke(D.Target(2),4);
    Exit;
  B906:
    D.Release(3);
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 917;
    D.Invoke(D.Target(3),6);
    Exit;
  B917:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 920;
    D.Enter(3,D.Frame^);
    Exit;
  B920:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B921, B955, B958, B963, B985, B995, B1020, B1024, B1049, B1051, B1055, B1061, B1080, B1111;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      921: goto B921;
      955: goto B955;
      958: goto B958;
      963: goto B963;
      985: goto B985;
      995: goto B995;
      1020: goto B1020;
      1024: goto B1024;
      1049: goto B1049;
      1051: goto B1051;
      1055: goto B1055;
      1061: goto B1061;
      1080: goto B1080;
      1111: goto B1111;
    else D.Trap('invalid continuation') end;
  B921:
    D.Reserve(6);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+423;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.Words[D.Check(D.Frame^+4)] := 256;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := v7 and not (2147483392);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := v10 and not (v11);
    D.Words[D.Check(D.Frame^+8)] := v12;
    begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1061); goto B1061 end else begin D.Step(958); goto B958 end;
  B958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(1055); goto B1055 end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := v4 or (v5);
    v7 := D.Pool()+424;
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 985;
    D.Enter(4,D.Frame^);
    Exit;
  B985:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+425;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1024); goto B1024 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+426;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1020;
    D.Invoke(D.Target(2),5);
    Exit;
  B1020:
    D.Release(3);
    begin D.Step(1051); goto B1051 end;
  B1024:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+428;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1049;
    D.Invoke(D.Target(2),5);
    Exit;
  B1049:
    D.Release(3);
    begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 and not (v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(955); goto B955 end;
  B1061:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 1080;
    D.Invoke(D.Target(2),4);
    Exit;
  B1080:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(63);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 1111;
    D.Invoke(D.Target(2),4);
    Exit;
  B1111:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1114, B1124, B1151, B1154, B1161, B1170, B1171, B1172, B1190;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1114: goto B1114;
      1124: goto B1124;
      1151: goto B1151;
      1154: goto B1154;
      1161: goto B1161;
      1170: goto B1170;
      1171: goto B1171;
      1172: goto B1172;
      1190: goto B1190;
    else D.Trap('invalid continuation') end;
  B1114:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(2)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1154); goto B1154 end else begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+429;
    D.ResultWord(v5);
    D.ResultWord(34);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1151;
    D.Invoke(D.Target(2),4);
    Exit;
  B1151:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1161); goto B1161 end;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (2147483392);
    if v2=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1170); goto B1170 end;
  B1170:
    PC := 1171;
    D.Enter(11,D.Frame^);
    Exit;
  B1171:
    D.ReturnFrame();
    Exit;
  B1172:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1190;
    D.Enter(4,D.Frame^);
    Exit;
  B1190:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1193, B1197;
  var v1, v2: LongInt;
  begin
    case PC of
      1193: goto B1193;
      1197: goto B1197;
    else D.Trap('invalid continuation') end;
  B1193:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(5);
    D.ResultWord(v2);
    PC := 1197;
    D.Enter(5,D.Frame^);
    Exit;
  B1197:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1202;
  var v1, v2: LongInt;
  begin
    case PC of
      1202: goto B1202;
    else D.Trap('invalid continuation') end;
  B1202:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+438;
    D.ForwardWords(v1,v2,3);
    D.Words[D.Global(5)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..48: Routine1;
    63..69: Routine5;
    70..70: Routine8;
    83..143: Routine9;
    146..146: Routine10;
    164..750: Routine2;
    751..783: Routine3;
    784..920: Routine4;
    921..1111: Routine11;
    1114..1190: Routine6;
    1193..1197: Routine7;
    1202..1202: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
