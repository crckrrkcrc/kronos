unit ExAot265_fedMenus;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fedMenus.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init265(var Image: TCodeModule);
procedure Run265(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init265(var Image: TCodeModule);
  const DataBytes: array[0..2271] of Byte = (
    102,101,100,77,101,110,117,115,0,0,0,0,0,0,0,0,20,2,0,0,24,2,0,0,16,2,0,0,12,2,0,0,
    112,114,111,112,87,105,100,116,104,0,0,0,78,111,110,32,112,114,111,112,111,114,116,105,111,110,97,108,0,0,0,0,
    88,32,111,102,102,115,101,116,0,0,0,0,78,111,110,32,112,114,111,112,111,114,116,105,111,110,97,108,0,0,0,0,
    66,97,115,101,108,105,110,101,0,0,0,0,85,110,100,101,114,108,105,110,101,0,0,0,75,4,0,0,77,5,0,0,
    193,5,0,0,204,4,0,0,37,98,0,0,37,98,0,0,34,37,99,34,0,0,0,0,34,37,99,34,0,0,0,0,
    37,99,0,0,37,99,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,
    50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,
    50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,
    50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,50,7,0,0,
    50,7,0,0,50,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,
    177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,
    177,7,0,0,177,7,0,0,113,7,0,0,113,7,0,0,113,7,0,0,113,7,0,0,113,7,0,0,113,7,0,0,
    113,7,0,0,113,7,0,0,113,7,0,0,113,7,0,0,82,101,97,100,45,62,37,48,51,98,99,32,37,99,0,0,
    83,97,118,101,45,62,37,48,51,98,99,32,37,99,0,0,39,8,0,0,73,8,0,0,83,97,118,101,32,99,104,97,
    114,58,32,37,37,115,0,0,0,0,0,0,70,69,68,32,115,97,118,101,100,32,37,115,92,110,0,0,83,97,118,101,
    32,34,37,115,34,58,32,37,37,115,0,0,123,10,0,0,117,10,0,0,42,32,109,105,114,114,111,114,0,0,0,0,
    32,32,109,105,114,114,111,114,0,0,0,0,42,32,102,105,108,108,0,0,32,32,102,105,108,108,0,0,42,32,115,119,
    97,112,0,0,32,32,115,119,97,112,0,0,42,32,100,111,116,0,0,0,32,32,100,111,116,0,0,0,42,32,105,110,
    115,47,100,101,108,32,100,111,116,0,0,0,32,32,105,110,115,47,100,101,108,32,100,111,116,0,0,0,42,32,105,110,
    115,47,100,101,108,32,108,105,110,101,0,0,32,32,105,110,115,47,100,101,108,32,108,105,110,101,0,0,42,32,100,117,
    112,108,105,99,97,116,101,0,32,32,100,117,112,108,105,99,97,116,101,0,42,32,105,110,118,101,114,115,0,0,0,0,
    32,32,105,110,118,101,114,115,0,0,0,0,32,79,112,101,114,97,116,105,111,110,0,0,74,117,115,116,32,101,120,105,
    115,116,32,102,111,110,116,32,34,37,115,34,0,0,0,0,0,0,0,0,82,101,97,100,32,34,37,115,34,58,32,37,
    37,115,0,0,84,104,101,114,101,32,105,115,32,78,79,32,99,117,114,114,101,110,116,32,102,111,110,116,32,46,46,46,
    0,0,0,0,87,114,105,116,101,32,34,37,115,34,58,32,37,37,115,0,84,104,101,114,101,32,105,115,32,78,79,32,
    99,117,114,114,101,110,116,32,102,111,110,116,32,46,46,46,0,0,0,0,87,114,105,116,101,32,34,37,115,34,58,32,
    37,37,115,0,80,114,111,112,111,114,116,105,111,110,97,108,0,0,0,0,67,111,110,115,116,97,110,116,0,0,0,0,
    73,116,97,108,105,99,0,0,78,111,114,109,97,108,0,0,37,48,51,98,99,95,95,70,105,114,115,116,0,0,0,0,
    37,48,51,98,99,95,95,76,97,115,116,0,37,48,51,100,95,95,95,87,105,100,116,104,0,0,0,0,37,48,51,100,
    95,95,95,72,101,105,103,104,116,0,0,0,74,117,115,116,32,101,120,105,115,116,32,102,111,110,116,32,34,37,115,34,
    0,0,0,0,84,104,101,114,101,39,115,32,110,111,32,99,117,114,114,101,110,116,32,102,111,110,116,0,67,114,101,97,
    116,101,0,0,67,104,97,110,103,101,0,0,80,114,111,112,111,114,116,105,111,110,97,108,0,0,0,0,67,111,110,115,
    116,97,110,116,0,0,0,0,73,116,97,108,105,99,0,0,78,111,114,109,97,108,0,0,70,105,114,115,116,32,99,104,
    97,114,32,91,37,51,98,99,93,32,61,0,48,99,32,60,61,32,70,105,114,115,116,32,99,104,97,114,32,60,61,32,
    51,55,55,99,0,0,0,0,37,48,51,98,99,95,95,70,105,114,115,116,0,0,0,0,76,97,115,116,32,99,104,97,
    114,32,91,37,51,98,99,93,32,61,0,0,70,105,114,115,116,32,99,104,97,114,32,60,61,32,76,97,115,116,32,99,
    104,97,114,32,60,61,51,55,55,99,0,0,37,48,51,98,99,95,95,76,97,115,116,0,77,97,120,105,109,117,109,32,
    99,104,97,114,39,115,32,119,105,100,116,104,32,105,110,32,102,111,110,116,32,91,37,51,100,93,32,61,0,0,0,0,
    32,49,32,60,61,32,70,111,110,116,32,87,105,100,116,104,32,60,61,32,50,53,54,0,37,48,51,100,95,95,95,87,
    105,100,116,104,0,0,0,0,77,97,120,105,109,117,109,32,99,104,97,114,39,115,32,104,101,105,103,104,116,32,105,110,
    32,102,111,110,116,32,91,37,51,100,93,32,61,0,0,0,32,49,32,60,61,32,70,111,110,116,32,72,101,105,103,104,
    116,32,60,61,32,50,53,54,32,0,0,0,37,48,51,100,95,95,95,72,101,105,103,104,116,0,0,0,32,32,65,100,
    100,0,0,0,85,112,0,0,68,111,119,110,0,0,0,0,85,112,38,68,111,119,110,0,32,32,67,117,116,0,0,0,
    85,112,0,0,68,111,119,110,0,0,0,0,77,105,110,105,109,117,109,0,67,114,101,97,116,101,58,32,37,37,115,0,
    67,104,97,110,103,101,32,115,105,122,101,58,32,37,37,115,0,0,0,0,210,15,0,0,255,15,0,0,44,16,0,0,
    86,16,0,0,128,16,0,0,171,16,0,0,210,17,0,0,46,46,46,32,112,114,101,115,115,32,97,110,121,32,107,101,
    121,32,116,111,32,99,111,110,116,105,110,117,101,0,0,0,46,46,46,32,112,114,101,115,115,32,97,110,121,32,107,101,
    121,32,116,111,32,99,111,110,116,105,110,117,101,0,0,0,78,101,119,32,112,97,103,101,33,32,80,114,101,115,115,32,
    97,110,121,32,107,101,121,32,116,111,32,99,111,110,116,105,110,117,101,0,46,46,46,32,112,114,101,115,115,32,97,110,
    121,32,107,101,121,32,116,111,32,99,111,110,116,105,110,117,101,0,0,0,44,22,0,0,50,22,0,0,56,22,0,0,
    62,22,0,0,68,22,0,0,215,21,0,0,220,21,0,0,181,20,0,0,225,21,0,0,77,21,0,0,82,21,0,0,
    87,21,0,0,243,20,0,0,247,20,0,0,251,20,0,0,240,22,0,0,6,23,0,0,70,105,108,101,0,0,0,0,
    70,105,108,101,0,0,0,0,70,111,110,116,0,0,0,0,70,111,110,116,0,0,0,0,79,112,116,105,111,110,115,0,
    79,112,116,105,111,110,115,0,83,99,97,108,101,0,0,0,83,99,97,108,101,0,0,0,32,70,105,108,101,115,0,0,
    82,101,97,100,0,0,0,0,83,97,118,101,0,0,0,0,115,97,118,101,32,65,115,46,46,46,0,0,32,70,111,110,
    116,115,0,0,67,114,101,97,116,101,0,0,65,116,114,105,98,117,116,101,115,0,0,0,82,101,109,111,118,101,0,0,
    32,79,112,116,105,111,110,115,0,0,0,0,83,104,111,119,0,0,0,0,84,101,115,116,32,116,121,112,101,0,0,0,
    80,97,99,107,32,38,32,115,97,118,101,0,32,120,47,121,0,0,0,0,32,32,49,47,49,0,0,0,32,32,49,47,
    50,0,0,0,32,32,50,47,49,0,0,0,32,32,50,47,51,0,0,0,32,32,51,47,50,0,0,0,46,0,0,0,
    94,42,46,42,124,42,46,102,110,116,0,0,0,0,0,0,80,114,111,112,111,114,116,105,111,110,97,108,0,0,0,0,
    78,111,114,109,97,108,0,0,37,48,51,98,99,95,95,70,105,114,115,116,0,0,0,0,37,48,51,98,99,95,95,76,
    97,115,116,0,37,48,51,100,95,95,95,87,105,100,116,104,0,0,0,0,37,48,51,100,95,95,95,72,101,105,103,104,
    116,0,0,0,32,32,69,120,101,99,117,116,101,0,0,0,0,0,0,0,103,28,0,0,163,20,0,0,203,9,0,0,
    231,11,0,0,120,6,0,0,132,9,0,0,148,0,0,0,167,0,0,0,221,0,0,0,119,1,0,0,241,1,0,0,
    144,1,0,0,33,2,0,0,201,2,0,0,181,3,0,0,32,4,0,0,55,6,0,0,195,6,0,0,11,7,0,0,
    0,8,0,0,210,8,0,0,112,8,0,0,33,9,0,0,160,10,0,0,233,12,0,0,167,13,0,0,225,13,0,0,
    78,14,0,0,252,14,0,0,71,18,0,0,22,19,0,0,86,20,0,0,129,22,0,0,142,22,0,0,210,22,0,0,
    231,23,0,0,254,24,0,0,29,0,0,0,4,0,0,0,27,0,0,0,4,0,0,0,24,0,0,0,4,0,0,0,
    21,0,0,0,4,0,0,0,15,0,0,0,4,0,0,0,14,0,0,0,4,0,0,0,13,0,0,0,32,0,0,0,
    12,0,0,0,10,0,0,0,11,0,0,0,10,0,0,0,10,0,0,0,4,0,0,0,9,0,0,0,64,0,0,0,
    5,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0,3,0,0,0,4,0,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'fedMenus'; Path := Name+'.pas';
    Pool := 501; Procs := 37; Code := Procs;
    Multi := 15; Extra := 160;
    Globals := 48; SetLength(Imports,17);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 7;
    Imports[2].Target := 6;
    Imports[3].Target := 43;
    Imports[4].Target := 262;
    Imports[5].Target := 264;
    Imports[6].Target := 131;
    Imports[7].Target := 36;
    Imports[8].Target := 132;
    Imports[9].Target := 72;
    Imports[10].Target := 34;
    Imports[11].Target := 67;
    Imports[12].Target := 66;
    Imports[13].Target := 128;
    Imports[14].Target := 55;
    Imports[15].Target := 38;
    Imports[16].Target := 68;
  end end;

procedure Run265(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B148, B153, B156, B166;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      148: goto B148;
      153: goto B153;
      156: goto B156;
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B148:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(1);
    PC := 153;
    D.Invoke(D.Target(11),5);
    Exit;
  B153:
    PC := 156;
    D.Invoke(D.Target(11),2);
    Exit;
  B156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(0);
    PC := 166;
    D.Invoke(D.Target(11),5);
    Exit;
  B166:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B167, B179, B182, B185, B189, B191, B195, B198, B203, B205, B207, B213, B219;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      167: goto B167;
      179: goto B179;
      182: goto B182;
      185: goto B185;
      189: goto B189;
      191: goto B191;
      195: goto B195;
      198: goto B198;
      203: goto B203;
      205: goto B205;
      207: goto B207;
      213: goto B213;
      219: goto B219;
    else D.Trap('invalid continuation') end;
  B167:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.ResultWord(2);
    PC := 179;
    D.Invoke(D.Target(14),5);
    Exit;
  B179:
    v1 := D.Argument();
    v2 := D.Check(Int64(v1)+50);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(182); goto B182 end;
  B182:
    PC := 185;
    D.Invoke(D.Target(8),2);
    Exit;
  B185:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(207); goto B207 end else begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 191;
    D.Enter(6,D.Frame^);
    Exit;
  B191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 195;
    D.Invoke(D.Target(13),5);
    Exit;
  B195:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(203); goto B203 end end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(203); goto B203 end;
  B203:
    v1 := D.Argument();
    if v1=0 then begin D.Step(207); goto B207 end else begin D.Step(205); goto B205 end;
  B205:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B207:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(2);
    PC := 213;
    D.Invoke(D.Target(14),5);
    Exit;
  B213:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(182); goto B182 end else begin D.Step(219); goto B219 end;
  B219:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B221, B252, B290, B300, B301, B314, B317, B323, B329, B355, B358, B371;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      221: goto B221;
      252: goto B252;
      290: goto B290;
      300: goto B300;
      301: goto B301;
      314: goto B314;
      317: goto B317;
      323: goto B323;
      329: goto B329;
      355: goto B355;
      358: goto B358;
      371: goto B371;
    else D.Trap('invalid continuation') end;
  B221:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-1)] := v4;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := v8 div 4+1;
    v10 := D.Reserve(v9);
    D.Words[D.Check(D.Frame^+7)] := v10;
    D.CopyWords(v10,v7,v9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := v12 div 4+1;
    v14 := D.Reserve(v13);
    D.Words[D.Check(D.Frame^+5)] := v14;
    D.CopyWords(v14,v11,v13);
    v15 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v15;
    begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(Int64(v2)+0)] := 220;
    D.Words[D.Check(Int64(v2)+1)] := 180;
    D.Words[D.Check(Int64(v2)+2)] := 100;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    D.Words[D.Check(Int64(v2)+3)] := 7;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^-6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 290;
    D.Invoke(D.Target(9),21);
    Exit;
  B290:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+3;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(301); goto B301 end else begin D.Step(300); goto B300 end;
  B300:
    D.ReturnFrame();
    Exit;
  B301:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 314;
    D.Invoke(D.Target(7),15);
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(358); goto B358 end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Check(D.Frame^-5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(358); goto B358 end else begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(358); goto B358 end else begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Words[D.Check(D.Frame^-6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^-7)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^-6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 355;
    D.Invoke(D.Target(9),42);
    Exit;
  B355:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B358:
    D.Store(220);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.ResultWord(180);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 371;
    D.Invoke(D.Target(9),13);
    Exit;
  B371:
    D.Release(1);
    begin D.Step(252); goto B252 end;
  end;
  procedure Routine9;
  label B375, B397;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      375: goto B375;
      397: goto B397;
    else D.Trap('invalid continuation') end;
  B375:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v5)+1)] := 240;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(180);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 397;
    D.Invoke(D.Target(9),14);
    Exit;
  B397:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B400, B494;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49: LongInt;
  begin
    case PC of
      400: goto B400;
      494: goto B494;
    else D.Trap('invalid continuation') end;
  B400:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.ExternalWord(D.Target(9),19);
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := SarLongInt(v13,1 and 31);
    v15 := LongInt(Int64(v8) + (v14));
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.ExternalWord(D.Target(9),19);
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v19) - (v21));
    v23 := SarLongInt(v22,1 and 31);
    v24 := LongInt(Int64(v17) + (v23));
    v25 := D.ExternalWord(D.Target(9),19);
    v26 := D.Words[D.Check(Int64(v25)+7)];
    v27 := LongInt(Int64(v24) + (v26));
    D.Words[D.Check(D.Frame^+8)] := v27;
    v28 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v28)],1);
    v29 := D.Words[D.Check(D.Frame^+5)];
    v30 := LongInt(Int64(v29) + (2));
    Inc(D.Words[D.Check(v30)],2);
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.ExternalWord(D.Target(13),3);
    D.ForwardWords(v31,v32,10);
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.ExternalWord(D.Target(9),9);
    D.Words[D.Check(Int64(v33)+2)] := v34;
    v35 := D.Words[D.Check(D.Frame^+5)];
    v36 := LongInt(Int64(v35) + (1));
    Inc(D.Words[D.Check(v36)],1);
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := LongInt(Int64(v37) + (2));
    Inc(D.Words[D.Check(v38)],2);
    v39 := D.Words[D.Check(D.Frame^+6)];
    v40 := LongInt(Int64(v39) + (4));
    v41 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v40,v41,4);
    v42 := D.Words[D.Check(D.Frame^+6)];
    v43 := D.ExternalWord(D.Target(9),11);
    D.Words[D.Check(Int64(v42)+3)] := v43;
    v44 := D.ExternalWord(D.Target(13),2);
    D.Store(v44);
    v45 := D.Words[D.Check(D.Frame^+6)];
    v46 := D.Words[D.Check(D.Frame^+7)];
    v47 := D.Words[D.Check(D.Frame^+8)];
    v48 := D.ExternalWord(D.Target(9),19);
    v49 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v45);
    D.ResultWord(v46);
    D.ResultWord(v47);
    D.ResultWord(v48);
    D.ResultWord(v49);
    PC := 494;
    D.Invoke(D.Target(4),31);
    Exit;
  B494:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B497, B515, B521, B524, B527, B528, B531, B532, B535, B536, B539, B540, B544;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      497: goto B497;
      515: goto B515;
      521: goto B521;
      524: goto B524;
      527: goto B527;
      528: goto B528;
      531: goto B531;
      532: goto B532;
      535: goto B535;
      536: goto B536;
      539: goto B539;
      540: goto B540;
      544: goto B544;
    else D.Trap('invalid continuation') end;
  B497:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+4;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 515;
    D.Invoke(D.Target(13),1);
    Exit;
  B515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(540); goto B540 end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 527;
    D.Enter(11,D.Frame^);
    Exit;
  B527:
    D.ReturnFrame();
    Exit;
  B528:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 531;
    D.Enter(11,D.Frame^);
    Exit;
  B531:
    D.ReturnFrame();
    Exit;
  B532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 535;
    D.Enter(11,D.Frame^);
    Exit;
  B535:
    D.ReturnFrame();
    Exit;
  B536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 539;
    D.Enter(11,D.Frame^);
    Exit;
  B539:
    D.ReturnFrame();
    Exit;
  B540:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B544:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B545, B551, B556, B564, B577, B582, B585, B586, B600, B603, B609, B617, B630, B635, B638, B639, B653, B656, B662, B668, B681, B685, B691, B704, B706, B709, B712;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      545: goto B545;
      551: goto B551;
      556: goto B556;
      564: goto B564;
      577: goto B577;
      582: goto B582;
      585: goto B585;
      586: goto B586;
      600: goto B600;
      603: goto B603;
      609: goto B609;
      617: goto B617;
      630: goto B630;
      635: goto B635;
      638: goto B638;
      639: goto B639;
      653: goto B653;
      656: goto B656;
      662: goto B662;
      668: goto B668;
      681: goto B681;
      685: goto B685;
      691: goto B691;
      704: goto B704;
      706: goto B706;
      709: goto B709;
      712: goto B712;
    else D.Trap('invalid continuation') end;
  B545:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 551;
    D.Invoke(D.Target(13),1);
    Exit;
  B551:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(603); goto B603 end else begin D.Step(556); goto B556 end;
  B556:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(586); goto B586 end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+8;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 577;
    D.Invoke(D.Target(13),2);
    Exit;
  B577:
    D.Release(1);
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 582;
    D.Enter(10,D.Frame^);
    Exit;
  B582:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 585;
    D.Enter(10,D.Frame^);
    Exit;
  B585:
    D.ReturnFrame();
    Exit;
  B586:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+11;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 600;
    D.Invoke(D.Target(13),2);
    Exit;
  B600:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B603:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(656); goto B656 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(639); goto B639 end else begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+16;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 630;
    D.Invoke(D.Target(13),2);
    Exit;
  B630:
    D.Release(1);
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 635;
    D.Enter(10,D.Frame^);
    Exit;
  B635:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 638;
    D.Enter(10,D.Frame^);
    Exit;
  B638:
    D.ReturnFrame();
    Exit;
  B639:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+19;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 653;
    D.Invoke(D.Target(13),2);
    Exit;
  B653:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B656:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 662;
    D.Invoke(D.Target(13),1);
    Exit;
  B662:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(685); goto B685 end else begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+24;
    v3 := -(1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 681;
    D.Invoke(D.Target(13),2);
    Exit;
  B681:
    D.Release(1);
    begin D.Step(706); goto B706 end;
  B685:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(706); goto B706 end else begin D.Step(691); goto B691 end;
  B691:
    v1 := D.Words[D.Global(5)];
    D.Store(v1);
    v2 := D.Pool()+27;
    v3 := -(1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 704;
    D.Invoke(D.Target(13),2);
    Exit;
  B704:
    D.Release(1);
    begin D.Step(706); goto B706 end;
  B706:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 709;
    D.Enter(10,D.Frame^);
    Exit;
  B709:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 712;
    D.Enter(10,D.Frame^);
    Exit;
  B712:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B713, B777, B817, B827, B856, B865, B906, B946;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      713: goto B713;
      777: goto B777;
      817: goto B817;
      827: goto B827;
      856: goto B856;
      865: goto B865;
      906: goto B906;
      946: goto B946;
    else D.Trap('invalid continuation') end;
  B713:
    D.Reserve(5);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(11)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.ExternalWord(D.Target(12),7);
    D.ForwardWords(v4,v5,4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := 3;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Global(16)];
    v13 := D.ExternalWord(D.Target(12),3);
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) + (v14));
    D.Words[D.Check(D.Frame^+5)] := v15;
    D.Words[D.Check(D.Frame^+6)] := 286331153;
    v16 := D.Reserve(2);
    v17 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v16)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+7)];
    v25 := LongInt(Int64(v22) + (v24));
    v26 := LongInt(Int64(v25) - (1));
    v27 := D.Check(D.Frame^+6);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v26);
    D.ResultWord(v27);
    PC := 777;
    D.Invoke(D.Target(4),9);
    Exit;
  B777:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(17)];
    v3 := D.ExternalWord(D.Target(12),3);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 858993459;
    v6 := D.Reserve(2);
    v7 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Check(D.Frame^+6);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 817;
    D.Invoke(D.Target(4),9);
    Exit;
  B817:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(856); goto B856 end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Global(17)] := v5;
    v6 := D.ExternalWord(D.Target(13),12);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := D.Words[D.Global(9)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    v11 := D.Words[D.Global(17)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Global(16)] := v12;
    begin D.Step(865); goto B865 end;
  B856:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(16)] := v2;
    D.Words[D.Global(17)] := 0;
    begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(16)];
    v4 := D.ExternalWord(D.Target(12),3);
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 286331153;
    v7 := D.Reserve(2);
    v8 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Check(D.Frame^+6);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 906;
    D.Invoke(D.Target(4),9);
    Exit;
  B906:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(17)];
    v3 := D.ExternalWord(D.Target(12),3);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 858993459;
    v6 := D.Reserve(2);
    v7 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Check(D.Frame^+6);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 946;
    D.Invoke(D.Target(4),9);
    Exit;
  B946:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B949, B1010, B1053;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      949: goto B949;
      1010: goto B1010;
      1053: goto B1053;
    else D.Trap('invalid continuation') end;
  B949:
    D.Reserve(4);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(11)];
    D.ForwardWords(v1,v2,10);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.ExternalWord(D.Target(12),7);
    D.ForwardWords(v4,v5,4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.ExternalWord(D.Target(13),12);
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.ExternalWord(D.Target(12),4);
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v9) + (v13));
    D.Words[D.Check(D.Frame^+7)] := v14;
    D.Words[D.Check(D.Frame^+4)] := 252645135;
    v15 := D.Reserve(2);
    v16 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v15)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+1)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+6)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := LongInt(Int64(v23) - (1));
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Check(D.Frame^+4);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(v26);
    PC := 1010;
    D.Invoke(D.Target(4),9);
    Exit;
  B1010:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.ExternalWord(D.Target(13),12);
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.ExternalWord(D.Target(12),4);
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    D.Words[D.Check(D.Frame^+4)] := 872363007;
    v8 := D.Reserve(2);
    v9 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Check(D.Frame^+4);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 1053;
    D.Invoke(D.Target(4),9);
    Exit;
  B1053:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1056, B1096, B1099, B1108, B1119, B1121, B1159, B1164, B1170, B1181, B1187, B1196, B1225, B1228, B1237, B1248, B1250, B1288, B1293, B1299, B1310, B1316, B1325, B1354, B1357, B1402, B1407, B1413, B1425, B1431, B1441, B1470, B1473, B1518, B1523, B1529, B1541, B1547, B1557, B1586, B1589;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1056: goto B1056;
      1096: goto B1096;
      1099: goto B1099;
      1108: goto B1108;
      1119: goto B1119;
      1121: goto B1121;
      1159: goto B1159;
      1164: goto B1164;
      1170: goto B1170;
      1181: goto B1181;
      1187: goto B1187;
      1196: goto B1196;
      1225: goto B1225;
      1228: goto B1228;
      1237: goto B1237;
      1248: goto B1248;
      1250: goto B1250;
      1288: goto B1288;
      1293: goto B1293;
      1299: goto B1299;
      1310: goto B1310;
      1316: goto B1316;
      1325: goto B1325;
      1354: goto B1354;
      1357: goto B1357;
      1402: goto B1402;
      1407: goto B1407;
      1413: goto B1413;
      1425: goto B1425;
      1431: goto B1431;
      1441: goto B1441;
      1470: goto B1470;
      1473: goto B1473;
      1518: goto B1518;
      1523: goto B1523;
      1529: goto B1529;
      1541: goto B1541;
      1547: goto B1547;
      1557: goto B1557;
      1586: goto B1586;
      1589: goto B1589;
    else D.Trap('invalid continuation') end;
  B1056:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Global(11)];
    D.ForwardWords(v3,v4,10);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.ExternalWord(D.Target(12),7);
    D.ForwardWords(v6,v7,4);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.ExternalWord(D.Target(13),12);
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := D.Words[D.Global(18)];
    v14 := Ord((v13>=0) and (v13<=3));
    D.ResultWord(v13);
    if v14=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1099:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1119); goto B1119 end else begin D.Step(1108); goto B1108 end;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1121); goto B1121 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(16)];
    v3 := D.ExternalWord(D.Target(12),3);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+9)] := 286331153;
    v6 := D.Reserve(2);
    v7 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Check(D.Frame^+9);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1159;
    D.Invoke(D.Target(4),9);
    Exit;
  B1159:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Global(16);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.ExternalWord(D.Target(12),3);
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(1196); goto B1196 end;
  B1181:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Global(16);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.ExternalWord(D.Target(12),3);
    Dec(D.Words[D.Check(v2)],v3);
    begin D.Step(1196); goto B1196 end;
  B1196:
    D.Words[D.Check(D.Frame^+9)] := 286331153;
    v1 := D.Reserve(2);
    v2 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1225;
    D.Invoke(D.Target(4),9);
    Exit;
  B1225:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1250); goto B1250 end;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(17)];
    v3 := D.ExternalWord(D.Target(12),3);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+9)] := 858993459;
    v6 := D.Reserve(2);
    v7 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Check(D.Frame^+9);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1288;
    D.Invoke(D.Target(4),9);
    Exit;
  B1288:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1310); goto B1310 end else begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.Global(17);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.ExternalWord(D.Target(12),3);
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(1325); goto B1325 end;
  B1310:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Global(17);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.ExternalWord(D.Target(12),3);
    Dec(D.Words[D.Check(v2)],v3);
    begin D.Step(1325); goto B1325 end;
  B1325:
    D.Words[D.Check(D.Frame^+9)] := 858993459;
    v1 := D.Reserve(2);
    v2 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1354;
    D.Invoke(D.Target(4),9);
    Exit;
  B1354:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B1357:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(12),4);
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    D.Words[D.Check(D.Frame^+9)] := 252645135;
    v10 := D.Reserve(2);
    v11 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Check(D.Frame^+9);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 1402;
    D.Invoke(D.Target(4),9);
    Exit;
  B1402:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+7);
    v4 := D.ExternalWord(D.Target(12),4);
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(1441); goto B1441 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+7);
    v4 := D.ExternalWord(D.Target(12),4);
    Dec(D.Words[D.Check(v3)],v4);
    begin D.Step(1441); goto B1441 end;
  B1441:
    D.Words[D.Check(D.Frame^+9)] := 252645135;
    v1 := D.Reserve(2);
    v2 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1470;
    D.Invoke(D.Target(4),9);
    Exit;
  B1470:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B1473:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.ExternalWord(D.Target(12),4);
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    D.Words[D.Check(D.Frame^+9)] := 872363007;
    v10 := D.Reserve(2);
    v11 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Check(D.Frame^+9);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 1518;
    D.Invoke(D.Target(4),9);
    Exit;
  B1518:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1529); goto B1529 end;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+7);
    v4 := D.ExternalWord(D.Target(12),4);
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(1557); goto B1557 end;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+7);
    v4 := D.ExternalWord(D.Target(12),4);
    Dec(D.Words[D.Check(v3)],v4);
    begin D.Step(1557); goto B1557 end;
  B1557:
    D.Words[D.Check(D.Frame^+9)] := 872363007;
    v1 := D.Reserve(2);
    v2 := D.ExternalWord(D.Target(13),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1586;
    D.Invoke(D.Target(4),9);
    Exit;
  B1586:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B1589:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1591, B1605, B1609, B1611, B1619, B1620, B1626, B1628, B1634, B1637, B1639, B1645, B1647, B1649, B1655;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1591: goto B1591;
      1605: goto B1605;
      1609: goto B1609;
      1611: goto B1611;
      1619: goto B1619;
      1620: goto B1620;
      1626: goto B1626;
      1628: goto B1628;
      1634: goto B1634;
      1637: goto B1637;
      1639: goto B1639;
      1645: goto B1645;
      1647: goto B1647;
      1649: goto B1649;
      1655: goto B1655;
    else D.Trap('invalid continuation') end;
  B1591:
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
    v7 := D.Words[D.Global(18)];
    v8 := Ord(v7=0);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1609); goto B1609 end end else begin D.Step(1605); goto B1605 end;
  B1605:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(1609); goto B1609 end;
  B1609:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1620); goto B1620 end else begin D.Step(1611); goto B1611 end;
  B1611:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1620); goto B1620 end else begin D.Step(1619); goto B1619 end;
  B1619:
    D.ReturnFrame();
    Exit;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1626;
    D.Invoke(D.Target(13),1);
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1628;
    D.Enter(15,D.Frame^);
    Exit;
  B1628:
    D.ResultWord(500);
    PC := 1634;
    D.Invoke(D.Target(8),3);
    Exit;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1637;
    D.Enter(7,D.Frame^);
    Exit;
  B1637:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1639); goto B1639 end;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1647;
    D.Enter(15,D.Frame^);
    Exit;
  B1647:
    begin D.Step(1634); goto B1634 end;
  B1649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1655;
    D.Invoke(D.Target(13),1);
    Exit;
  B1655:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1656, B1665, B1666, B1668, B1671, B1675, B1678, B1679, B1685, B1690, B1694, B1696, B1702, B1704, B1708, B1710, B1716, B1718, B1727;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1656: goto B1656;
      1665: goto B1665;
      1666: goto B1666;
      1668: goto B1668;
      1671: goto B1671;
      1675: goto B1675;
      1678: goto B1678;
      1679: goto B1679;
      1685: goto B1685;
      1690: goto B1690;
      1694: goto B1694;
      1696: goto B1696;
      1702: goto B1702;
      1704: goto B1704;
      1708: goto B1708;
      1710: goto B1710;
      1716: goto B1716;
      1718: goto B1718;
      1727: goto B1727;
    else D.Trap('invalid continuation') end;
  B1656:
    D.Reserve(7);
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1666); goto B1666 end else begin D.Step(1665); goto B1665 end;
  B1665:
    D.ReturnFrame();
    Exit;
  B1666:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1668); goto B1668 end;
  B1668:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1671;
    D.Enter(6,D.Frame^);
    Exit;
  B1671:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 1675;
    D.Invoke(D.Target(13),5);
    Exit;
  B1675:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1679); goto B1679 end else begin D.Step(1678); goto B1678 end;
  B1678:
    D.ReturnFrame();
    Exit;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1685); goto B1685 end;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1690); goto B1690 end;
  B1690:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1694;
    D.Invoke(D.Target(13),5);
    Exit;
  B1694:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1696); goto B1696 end;
  B1696:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1702;
    D.Enter(16,D.Frame^);
    Exit;
  B1702:
    begin D.Step(1727); goto B1727 end;
  B1704:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 1708;
    D.Invoke(D.Target(13),5);
    Exit;
  B1708:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1710); goto B1710 end;
  B1710:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1716;
    D.Enter(16,D.Frame^);
    Exit;
  B1716:
    begin D.Step(1727); goto B1727 end;
  B1718:
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (3);
    D.Words[D.Global(18)] := v3;
    PC := 1727;
    D.Enter(12,D.Frame^);
    Exit;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1668); goto B1668 end;
  end;
  procedure Routine17;
  label B1731, B1800;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      1731: goto B1731;
      1800: goto B1800;
    else D.Trap('invalid continuation') end;
  B1731:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>1) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Check(Int64(v8)+22);
    D.ForwardWords(v4,v9,10);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.ExternalWord(D.Target(9),11);
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) + (4));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := D.ExternalWord(D.Target(13),2);
    D.Store(v16);
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := LongInt(Int64(v20) * (22));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) + (1));
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := D.Words[D.Check(D.Frame^+6)];
    v29 := LongInt(Int64(v28) + (1));
    v30 := LongInt(Int64(v29) * (22));
    v31 := LongInt(Int64(v27) + (v30));
    v32 := LongInt(Int64(v31) - (1));
    v33 := D.Words[D.Check(D.Frame^+8)];
    v34 := D.Words[D.Check(Int64(v33)+1)];
    v35 := D.Words[D.Check(D.Frame^+8)];
    v36 := D.Words[D.Check(Int64(v35)+3)];
    v37 := LongInt(Int64(v34) + (v36));
    v38 := LongInt(Int64(v37) - (1));
    D.ResultWord(v17);
    D.ResultWord(v23);
    D.ResultWord(v25);
    D.ResultWord(v32);
    D.ResultWord(v38);
    PC := 1800;
    D.Invoke(D.Target(4),10);
    Exit;
  B1800:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1803, B1821, B1839, B1842, B1865, B1901, B1905, B1928, B1964, B1968, B1969, B1992, B2028, B2030, B2042, B2047;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1803: goto B1803;
      1821: goto B1821;
      1839: goto B1839;
      1842: goto B1842;
      1865: goto B1865;
      1901: goto B1901;
      1905: goto B1905;
      1928: goto B1928;
      1964: goto B1964;
      1968: goto B1968;
      1969: goto B1969;
      1992: goto B1992;
      2028: goto B2028;
      2030: goto B2030;
      2042: goto B2042;
      2047: goto B2047;
    else D.Trap('invalid continuation') end;
  B1803:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+42;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) * (22));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 1821;
    D.Enter(17,D.Frame^);
    Exit;
  B1821:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := Ord((v7>=0) and (v7<=57));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1968); goto B1968 end else begin D.Step(1839); goto B1839 end;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(22);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(9),18);
    v3 := D.Pool()+34;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1865;
    D.Invoke(D.Target(4),24);
    Exit;
  B1865:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.Argument();
    v7 := LongInt(Int64(v6) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Global(9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>1) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) + (10));
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Pool()+35;
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(2);
    D.SaveValues();
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v16)+0)] := v17;
    D.RestoreValues(v16);
    D.ResultWord(0);
    PC := 1901;
    D.Invoke(D.Target(13),2);
    Exit;
  B1901:
    D.Release(2);
    begin D.Step(2030); goto B2030 end;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(22);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(9),18);
    v3 := D.Pool()+36;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1928;
    D.Invoke(D.Target(4),24);
    Exit;
  B1928:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.Argument();
    v7 := LongInt(Int64(v6) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Global(9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>1) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) + (10));
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Pool()+38;
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(4);
    D.SaveValues();
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v16)+0)] := v17;
    D.RestoreValues(v16);
    D.ResultWord(0);
    PC := 1964;
    D.Invoke(D.Target(13),2);
    Exit;
  B1964:
    D.Release(2);
    begin D.Step(2030); goto B2030 end;
  B1968:
    v1 := D.Argument();
    begin D.Step(1969); goto B1969 end;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(22);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(9),18);
    v3 := D.Pool()+40;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1992;
    D.Invoke(D.Target(4),24);
    Exit;
  B1992:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.Argument();
    v7 := LongInt(Int64(v6) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Global(9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>1) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) + (10));
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Pool()+41;
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(2);
    D.SaveValues();
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v16)+0)] := v17;
    D.RestoreValues(v16);
    D.ResultWord(0);
    PC := 2028;
    D.Invoke(D.Target(13),2);
    Exit;
  B2028:
    D.Release(2);
    begin D.Step(2030); goto B2030 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v1 = v6);
    if v7=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2042); goto B2042 end;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 2047;
    D.Enter(17,D.Frame^);
    Exit;
  B2047:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2048, B2078, B2084, B2087, B2118, B2121, B2152, B2155, B2159;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2048: goto B2048;
      2078: goto B2078;
      2084: goto B2084;
      2087: goto B2087;
      2118: goto B2118;
      2121: goto B2121;
      2152: goto B2152;
      2155: goto B2155;
      2159: goto B2159;
    else D.Trap('invalid continuation') end;
  B2048:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+108;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Global(9)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>1) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (5 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Check(Int64(v11)+18);
    D.ResultWord(v12);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 2078;
    D.Invoke(D.Target(13),1);
    Exit;
  B2078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2155); goto B2155 end else begin D.Step(2084); goto B2084 end;
  B2084:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2087:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(Int64(v5)+18);
    D.Store(v6);
    v7 := D.Pool()+100;
    D.ResultWord(4);
    D.ResultWord(v7);
    D.ResultWord(14);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    D.RestoreValues(v8);
    D.ResultWord(1);
    PC := 2118;
    D.Invoke(D.Target(13),2);
    Exit;
  B2118:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B2121:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(Int64(v5)+18);
    D.Store(v6);
    v7 := D.Pool()+104;
    D.ResultWord(4);
    D.ResultWord(v7);
    D.ResultWord(14);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    D.RestoreValues(v8);
    D.ResultWord(1);
    PC := 2152;
    D.Invoke(D.Target(13),2);
    Exit;
  B2152:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B2155:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2160, B2170, B2172, B2185, B2190, B2192, B2209, B2214, B2216, B2223, B2225, B2241, B2246, B2252, B2257;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2160: goto B2160;
      2170: goto B2170;
      2172: goto B2172;
      2185: goto B2185;
      2190: goto B2190;
      2192: goto B2192;
      2209: goto B2209;
      2214: goto B2214;
      2216: goto B2216;
      2223: goto B2223;
      2225: goto B2225;
      2241: goto B2241;
      2246: goto B2246;
      2252: goto B2252;
      2257: goto B2257;
    else D.Trap('invalid continuation') end;
  B2160:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2170); goto B2170 end;
  B2170:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2172:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if v7=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2185); goto B2185 end;
  B2185:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2190); goto B2190 end;
  B2190:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.ExternalWord(D.Target(13),2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+22);
    v6 := -(22);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 2209;
    D.Invoke(D.Target(4),22);
    Exit;
  B2209:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2214;
    D.Enter(18,D.Frame^);
    Exit;
  B2214:
    begin D.Step(2246); goto B2246 end;
  B2216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 240);
    if v3=0 then begin D.Step(2225); goto B2225 end else begin D.Step(2223); goto B2223 end;
  B2223:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.ExternalWord(D.Target(13),2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+22);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(22);
    D.ResultWord(0);
    PC := 2241;
    D.Invoke(D.Target(4),22);
    Exit;
  B2241:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 2246;
    D.Enter(18,D.Frame^);
    Exit;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2257); goto B2257 end end else begin D.Step(2252); goto B2252 end;
  B2252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 240);
    D.ResultWord(v3);
    begin D.Step(2257); goto B2257 end;
  B2257:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2258, B2277, B2282, B2283, B2291, B2298, B2299, B2305, B2311, B2313, B2320, B2323, B2325, B2327, B2330, B2336;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2258: goto B2258;
      2277: goto B2277;
      2282: goto B2282;
      2283: goto B2283;
      2291: goto B2291;
      2298: goto B2298;
      2299: goto B2299;
      2305: goto B2305;
      2311: goto B2311;
      2313: goto B2313;
      2320: goto B2320;
      2323: goto B2323;
      2325: goto B2325;
      2327: goto B2327;
      2330: goto B2330;
      2336: goto B2336;
    else D.Trap('invalid continuation') end;
  B2258:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>1) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=0 then begin D.Step(2291); goto B2291 end else begin D.Step(2277); goto B2277 end;
  B2277:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2282); goto B2282 end;
  B2282:
    D.ReturnFrame();
    Exit;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (2));
    D.ForwardWords(v1,v3,4);
    begin D.Step(2305); goto B2305 end;
  B2291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 240);
    if v3=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2298); goto B2298 end;
  B2298:
    D.ReturnFrame();
    Exit;
  B2299:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (6));
    D.ForwardWords(v1,v3,4);
    begin D.Step(2305); goto B2305 end;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2311;
    D.Invoke(D.Target(13),1);
    Exit;
  B2311:
    PC := 2313;
    D.Enter(21,D.Frame^);
    Exit;
  B2313:
    v1 := D.Argument();
    D.ResultWord(500);
    PC := 2320;
    D.Invoke(D.Target(8),3);
    Exit;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2323;
    D.Enter(7,D.Frame^);
    Exit;
  B2323:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2330); goto B2330 end else begin D.Step(2325); goto B2325 end;
  B2325:
    PC := 2327;
    D.Enter(21,D.Frame^);
    Exit;
  B2327:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2320); goto B2320 end else begin D.Step(2330); goto B2330 end;
  B2330:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2336;
    D.Invoke(D.Target(13),1);
    Exit;
  B2336:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2337, B2347, B2353, B2364, B2365, B2375, B2392, B2400, B2406, B2435;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2337: goto B2337;
      2347: goto B2347;
      2353: goto B2353;
      2364: goto B2364;
      2365: goto B2365;
      2375: goto B2375;
      2392: goto B2392;
      2400: goto B2400;
      2406: goto B2406;
      2435: goto B2435;
    else D.Trap('invalid continuation') end;
  B2337:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(12),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2347;
    D.Invoke(D.Target(13),7);
    Exit;
  B2347:
    v1 := D.ExternalWord(D.Target(13),15);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2365); goto B2365 end else begin D.Step(2353); goto B2353 end;
  B2353:
    v1 := D.ExternalWord(D.Target(13),16);
    v2 := D.Pool()+110;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2364;
    D.Enter(9,D.Frame^);
    Exit;
  B2364:
    D.ReturnFrame();
    Exit;
  B2365:
    v1 := D.ExternalWord(D.Target(13),12);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2435); goto B2435 end else begin D.Step(2375); goto B2375 end;
  B2375:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2400); goto B2400 end else begin D.Step(2392); goto B2392 end;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2406); goto B2406 end;
  B2400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2406); goto B2406 end;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Words[D.Global(16)];
    v13 := D.Words[D.Global(17)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v14);
    begin D.Step(2435); goto B2435 end;
  B2435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2436, B2443, B2449, B2451, B2452, B2456, B2461, B2467, B2472, B2484, B2487, B2504;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2436: goto B2436;
      2443: goto B2443;
      2449: goto B2449;
      2451: goto B2451;
      2452: goto B2452;
      2456: goto B2456;
      2461: goto B2461;
      2467: goto B2467;
      2472: goto B2472;
      2484: goto B2484;
      2487: goto B2487;
      2504: goto B2504;
    else D.Trap('invalid continuation') end;
  B2436:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2449); goto B2449 end end else begin D.Step(2443); goto B2443 end;
  B2443:
    v1 := D.Words[D.Global(13)];
    v2 := D.Pool()+114;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(2449); goto B2449 end;
  B2449:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2452); goto B2452 end else begin D.Step(2451); goto B2451 end;
  B2451:
    D.ReturnFrame();
    Exit;
  B2452:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2456;
    D.Enter(22,D.Frame^);
    Exit;
  B2456:
    v1 := D.ExternalWord(D.Target(13),15);
    if v1=0 then begin D.Step(2467); goto B2467 end else begin D.Step(2461); goto B2461 end;
  B2461:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 2467;
    D.Invoke(D.Target(13),12);
    Exit;
  B2467:
    v1 := D.ExternalWord(D.Target(13),15);
    if v1=0 then begin D.Step(2487); goto B2487 end else begin D.Step(2472); goto B2472 end;
  B2472:
    v1 := D.Pool()+115;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(13)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2484;
    D.Invoke(D.Target(16),5);
    Exit;
  B2484:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2487:
    v1 := D.ExternalWord(D.Target(13),16);
    v2 := D.Pool()+119;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 2504;
    D.Enter(9,D.Frame^);
    Exit;
  B2504:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2507, B2516, B2519, B2533, B2536, B2537, B2542, B2548, B2550, B2556, B2558, B2564, B2566, B2572, B2574, B2580, B2582, B2588, B2605, B2614, B2623, B2634, B2637, B2639, B2645, B2647, B2653, B2660, B2668, B2674, B2677, B2681, B2683, B2691, B2694, B2695, B2697, B2701, B2708, B2716;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2507: goto B2507;
      2516: goto B2516;
      2519: goto B2519;
      2533: goto B2533;
      2536: goto B2536;
      2537: goto B2537;
      2542: goto B2542;
      2548: goto B2548;
      2550: goto B2550;
      2556: goto B2556;
      2558: goto B2558;
      2564: goto B2564;
      2566: goto B2566;
      2572: goto B2572;
      2574: goto B2574;
      2580: goto B2580;
      2582: goto B2582;
      2588: goto B2588;
      2605: goto B2605;
      2614: goto B2614;
      2623: goto B2623;
      2634: goto B2634;
      2637: goto B2637;
      2639: goto B2639;
      2645: goto B2645;
      2647: goto B2647;
      2653: goto B2653;
      2660: goto B2660;
      2668: goto B2668;
      2674: goto B2674;
      2677: goto B2677;
      2681: goto B2681;
      2683: goto B2683;
      2691: goto B2691;
      2694: goto B2694;
      2695: goto B2695;
      2697: goto B2697;
      2701: goto B2701;
      2708: goto B2708;
      2716: goto B2716;
    else D.Trap('invalid continuation') end;
  B2507:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+123;
    D.Words[D.Check(D.Frame^+13)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(2516); goto B2516 end;
  B2516:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 2519;
    D.Enter(6,D.Frame^);
    Exit;
  B2519:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := LongInt(Int64(v4) + (14));
    D.ResultWord(v5);
    PC := 2533;
    D.Invoke(D.Target(13),5);
    Exit;
  B2533:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2537); goto B2537 end else begin D.Step(2536); goto B2536 end;
  B2536:
    D.ReturnFrame();
    Exit;
  B2537:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2542); goto B2542 end;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2548;
    D.Invoke(D.Target(13),5);
    Exit;
  B2548:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2558); goto B2558 end else begin D.Step(2550); goto B2550 end;
  B2550:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2556;
    D.Enter(20,D.Frame^);
    Exit;
  B2556:
    begin D.Step(2716); goto B2716 end;
  B2558:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2564;
    D.Invoke(D.Target(13),5);
    Exit;
  B2564:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2566); goto B2566 end;
  B2566:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2572;
    D.Enter(20,D.Frame^);
    Exit;
  B2572:
    begin D.Step(2716); goto B2716 end;
  B2574:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 2580;
    D.Invoke(D.Target(13),5);
    Exit;
  B2580:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2582); goto B2582 end;
  B2582:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2588); goto B2588 end;
  B2588:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := KronosDivide(v4,22,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v7 <= v9);
    if v10=0 then begin D.Step(2623); goto B2623 end else begin D.Step(2605); goto B2605 end;
  B2605:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v4)+16);
    v6 := Ord(v2 <= v5);
    if v6=0 then begin D.Step(2623); goto B2623 end else begin D.Step(2614); goto B2614 end;
  B2614:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 2623;
    D.Enter(17,D.Frame^);
    Exit;
  B2623:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 2634;
    D.Enter(17,D.Frame^);
    Exit;
  B2634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2637;
    D.Enter(19,D.Frame^);
    Exit;
  B2637:
    begin D.Step(2716); goto B2716 end;
  B2639:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 2645;
    D.Invoke(D.Target(13),5);
    Exit;
  B2645:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2647); goto B2647 end;
  B2647:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2653); goto B2653 end;
  B2653:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2660); goto B2660 end;
  B2660:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2668;
    D.Invoke(D.Target(13),1);
    Exit;
  B2668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2697); goto B2697 end else begin D.Step(2674); goto B2674 end;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2677:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2681;
    D.Enter(22,D.Frame^);
    Exit;
  B2681:
    begin D.Step(2701); goto B2701 end;
  B2683:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2691;
    D.Invoke(D.Target(13),6);
    Exit;
  B2691:
    PC := 2694;
    D.Invoke(D.Target(12),3);
    Exit;
  B2694:
    PC := 2695;
    D.Enter(13,D.Frame^);
    Exit;
  B2695:
    begin D.Step(2701); goto B2701 end;
  B2697:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2701:
    D.ResultWord(300);
    D.ResultWord(2);
    PC := 2708;
    D.Invoke(D.Target(14),7);
    Exit;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2716;
    D.Invoke(D.Target(13),1);
    Exit;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2516); goto B2516 end;
  end;
  procedure Routine23;
  label B2720, B2726, B2740, B2744, B2758, B2760, B2767, B2781, B2785, B2799, B2801, B2808, B2822, B2826, B2840, B2842, B2849, B2863, B2867, B2881, B2883, B2890, B2904, B2908, B2922, B2924, B2931, B2945, B2949, B2963, B2965, B2972, B2986, B2990, B3004, B3006, B3013, B3027, B3030, B3044;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2720: goto B2720;
      2726: goto B2726;
      2740: goto B2740;
      2744: goto B2744;
      2758: goto B2758;
      2760: goto B2760;
      2767: goto B2767;
      2781: goto B2781;
      2785: goto B2785;
      2799: goto B2799;
      2801: goto B2801;
      2808: goto B2808;
      2822: goto B2822;
      2826: goto B2826;
      2840: goto B2840;
      2842: goto B2842;
      2849: goto B2849;
      2863: goto B2863;
      2867: goto B2867;
      2881: goto B2881;
      2883: goto B2883;
      2890: goto B2890;
      2904: goto B2904;
      2908: goto B2908;
      2922: goto B2922;
      2924: goto B2924;
      2931: goto B2931;
      2945: goto B2945;
      2949: goto B2949;
      2963: goto B2963;
      2965: goto B2965;
      2972: goto B2972;
      2986: goto B2986;
      2990: goto B2990;
      3004: goto B3004;
      3006: goto B3006;
      3013: goto B3013;
      3027: goto B3027;
      3030: goto B3030;
      3044: goto B3044;
    else D.Trap('invalid continuation') end;
  B2720:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2744); goto B2744 end else begin D.Step(2726); goto B2726 end;
  B2726:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+125;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2740;
    D.Invoke(D.Target(9),42);
    Exit;
  B2740:
    D.Release(1);
    begin D.Step(2760); goto B2760 end;
  B2744:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+128;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2758;
    D.Invoke(D.Target(9),42);
    Exit;
  B2758:
    D.Release(1);
    begin D.Step(2760); goto B2760 end;
  B2760:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(2785); goto B2785 end else begin D.Step(2767); goto B2767 end;
  B2767:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+131;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2781;
    D.Invoke(D.Target(9),42);
    Exit;
  B2781:
    D.Release(1);
    begin D.Step(2801); goto B2801 end;
  B2785:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+133;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2799;
    D.Invoke(D.Target(9),42);
    Exit;
  B2799:
    D.Release(1);
    begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2808); goto B2808 end;
  B2808:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+135;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2822;
    D.Invoke(D.Target(9),42);
    Exit;
  B2822:
    D.Release(1);
    begin D.Step(2842); goto B2842 end;
  B2826:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+137;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2840;
    D.Invoke(D.Target(9),42);
    Exit;
  B2840:
    D.Release(1);
    begin D.Step(2842); goto B2842 end;
  B2842:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(2867); goto B2867 end else begin D.Step(2849); goto B2849 end;
  B2849:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+139;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2863;
    D.Invoke(D.Target(9),42);
    Exit;
  B2863:
    D.Release(1);
    begin D.Step(2883); goto B2883 end;
  B2867:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+141;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2881;
    D.Invoke(D.Target(9),42);
    Exit;
  B2881:
    D.Release(1);
    begin D.Step(2883); goto B2883 end;
  B2883:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(2908); goto B2908 end else begin D.Step(2890); goto B2890 end;
  B2890:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+143;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2904;
    D.Invoke(D.Target(9),42);
    Exit;
  B2904:
    D.Release(1);
    begin D.Step(2924); goto B2924 end;
  B2908:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+147;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2922;
    D.Invoke(D.Target(9),42);
    Exit;
  B2922:
    D.Release(1);
    begin D.Step(2924); goto B2924 end;
  B2924:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 5);
    if v4=0 then begin D.Step(2949); goto B2949 end else begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+151;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2945;
    D.Invoke(D.Target(9),42);
    Exit;
  B2945:
    D.Release(1);
    begin D.Step(2965); goto B2965 end;
  B2949:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+155;
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2963;
    D.Invoke(D.Target(9),42);
    Exit;
  B2963:
    D.Release(1);
    begin D.Step(2965); goto B2965 end;
  B2965:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 6);
    if v4=0 then begin D.Step(2990); goto B2990 end else begin D.Step(2972); goto B2972 end;
  B2972:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+159;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2986;
    D.Invoke(D.Target(9),42);
    Exit;
  B2986:
    D.Release(1);
    begin D.Step(3006); goto B3006 end;
  B2990:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+162;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3004;
    D.Invoke(D.Target(9),42);
    Exit;
  B3004:
    D.Release(1);
    begin D.Step(3006); goto B3006 end;
  B3006:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 7);
    if v4=0 then begin D.Step(3030); goto B3030 end else begin D.Step(3013); goto B3013 end;
  B3013:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+165;
    v3 := -(1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3027;
    D.Invoke(D.Target(9),42);
    Exit;
  B3027:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3030:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    v2 := D.Pool()+168;
    v3 := -(1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3044;
    D.Invoke(D.Target(9),42);
    Exit;
  B3044:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B3047, B3057, B3058, B3072, B3087, B3095, B3102, B3109, B3123, B3138, B3146, B3153, B3160, B3190, B3198, B3199, B3201, B3210, B3219, B3228, B3237, B3246, B3255, B3264, B3273, B3278, B3283, B3285, B3292, B3294, B3299, B3304;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3047: goto B3047;
      3057: goto B3057;
      3058: goto B3058;
      3072: goto B3072;
      3087: goto B3087;
      3095: goto B3095;
      3102: goto B3102;
      3109: goto B3109;
      3123: goto B3123;
      3138: goto B3138;
      3146: goto B3146;
      3153: goto B3153;
      3160: goto B3160;
      3190: goto B3190;
      3198: goto B3198;
      3199: goto B3199;
      3201: goto B3201;
      3210: goto B3210;
      3219: goto B3219;
      3228: goto B3228;
      3237: goto B3237;
      3246: goto B3246;
      3255: goto B3255;
      3264: goto B3264;
      3273: goto B3273;
      3278: goto B3278;
      3283: goto B3283;
      3285: goto B3285;
      3292: goto B3292;
      3294: goto B3294;
      3299: goto B3299;
      3304: goto B3304;
    else D.Trap('invalid continuation') end;
  B3047:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(13),12);
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3058); goto B3058 end else begin D.Step(3057); goto B3057 end;
  B3057:
    D.ReturnFrame();
    Exit;
  B3058:
    v1 := D.ExternalWord(D.Target(11),6);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Check(Int64(v1)+50);
    v3 := D.ExternalWord(D.Target(13),4);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(3087); goto B3087 end else begin D.Step(3072); goto B3072 end;
  B3072:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(13),4);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (100));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(3109); goto B3109 end;
  B3087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (50));
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(3102); goto B3102 end else begin D.Step(3095); goto B3095 end;
  B3095:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3109); goto B3109 end;
  B3102:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := LongInt(Int64(v1) - (50));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3109); goto B3109 end;
  B3109:
    v1 := D.ExternalWord(D.Target(11),7);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(Int64(v1)+58);
    v3 := D.ExternalWord(D.Target(13),4);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(3138); goto B3138 end else begin D.Step(3123); goto B3123 end;
  B3123:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(13),4);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (116));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(3160); goto B3160 end;
  B3138:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (58));
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(3153); goto B3153 end else begin D.Step(3146); goto B3146 end;
  B3146:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3160); goto B3160 end;
  B3153:
    v1 := D.ExternalWord(D.Target(11),7);
    v2 := LongInt(Int64(v1) - (58));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3160); goto B3160 end;
  B3160:
    v1 := D.Reserve(5);
    v2 := D.Global(19);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.Words[D.Check(Int64(v1)+3)] := 100;
    D.Words[D.Check(Int64(v1)+4)] := 116;
    v5 := D.Pool()+171;
    v6 := -(1);
    D.ResultWord(15);
    D.ResultWord(v5);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3190;
    D.Invoke(D.Target(9),40);
    Exit;
  B3190:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3199); goto B3199 end else begin D.Step(3198); goto B3198 end;
  B3198:
    D.ReturnFrame();
    Exit;
  B3199:
    PC := 3201;
    D.Enter(23,D.Frame^);
    Exit;
  B3201:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(109);
    D.ResultWord(1);
    PC := 3210;
    D.Invoke(D.Target(9),44);
    Exit;
  B3210:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(102);
    D.ResultWord(1);
    PC := 3219;
    D.Invoke(D.Target(9),44);
    Exit;
  B3219:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(119);
    D.ResultWord(1);
    PC := 3228;
    D.Invoke(D.Target(9),44);
    Exit;
  B3228:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(111);
    D.ResultWord(1);
    PC := 3237;
    D.Invoke(D.Target(9),44);
    Exit;
  B3237:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 3246;
    D.Invoke(D.Target(9),44);
    Exit;
  B3246:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(108);
    D.ResultWord(1);
    PC := 3255;
    D.Invoke(D.Target(9),44);
    Exit;
  B3255:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(117);
    D.ResultWord(1);
    PC := 3264;
    D.Invoke(D.Target(9),44);
    Exit;
  B3264:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(105);
    D.ResultWord(1);
    PC := 3273;
    D.Invoke(D.Target(9),44);
    Exit;
  B3273:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 3278;
    D.Invoke(D.Target(9),47);
    Exit;
  B3278:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 3283;
    D.Invoke(D.Target(9),48);
    Exit;
  B3283:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3294); goto B3294 end else begin D.Step(3285); goto B3285 end;
  B3285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v2);
    PC := 3292;
    D.Invoke(D.Target(9),50);
    Exit;
  B3292:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(3294); goto B3294 end;
  B3294:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 3299;
    D.Invoke(D.Target(9),46);
    Exit;
  B3299:
    v1 := D.Global(19);
    D.ResultWord(v1);
    PC := 3304;
    D.Invoke(D.Target(9),41);
    Exit;
  B3304:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3305, B3314, B3337, B3340, B3347, B3355, B3376, B3378, B3383, B3388, B3393, B3396, B3397, B3405, B3411, B3417, B3434, B3437, B3445, B3450, B3464, B3469, B3480, B3488, B3491, B3492, B3493, B3494;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3305: goto B3305;
      3314: goto B3314;
      3337: goto B3337;
      3340: goto B3340;
      3347: goto B3347;
      3355: goto B3355;
      3376: goto B3376;
      3378: goto B3378;
      3383: goto B3383;
      3388: goto B3388;
      3393: goto B3393;
      3396: goto B3396;
      3397: goto B3397;
      3405: goto B3405;
      3411: goto B3411;
      3417: goto B3417;
      3434: goto B3434;
      3437: goto B3437;
      3445: goto B3445;
      3450: goto B3450;
      3464: goto B3464;
      3469: goto B3469;
      3480: goto B3480;
      3488: goto B3488;
      3491: goto B3491;
      3492: goto B3492;
      3493: goto B3493;
      3494: goto B3494;
    else D.Trap('invalid continuation') end;
  B3305:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3314); goto B3314 end;
  B3314:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Store(220);
    v2 := D.Pool()+174;
    D.ResultWord(180);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3337;
    D.Invoke(D.Target(9),13);
    Exit;
  B3337:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B3340:
    v1 := D.ExternalWord(D.Target(17),3);
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3378); goto B3378 end else begin D.Step(3347); goto B3347 end;
  B3347:
    v1 := D.Words[D.Global(13)];
    v2 := D.Pool()+180;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3378); goto B3378 end else begin D.Step(3355); goto B3355 end;
  B3355:
    v1 := D.Words[D.Global(13)];
    v2 := D.ExternalWord(D.Target(17),2);
    v3 := D.ExternalWord(D.Target(17),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3376;
    D.Invoke(D.Target(7),3);
    Exit;
  B3376:
    begin D.Step(3405); goto B3405 end;
  B3378:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 3383;
    D.Invoke(D.Target(9),57);
    Exit;
  B3383:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 3388;
    D.Invoke(D.Target(9),55);
    Exit;
  B3388:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 3393;
    D.Invoke(D.Target(9),58);
    Exit;
  B3393:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3397); goto B3397 end else begin D.Step(3396); goto B3396 end;
  B3396:
    D.ReturnFrame();
    Exit;
  B3397:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 3405;
    D.Invoke(D.Target(9),60);
    Exit;
  B3405:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 3411;
    D.Invoke(D.Target(13),11);
    Exit;
  B3411:
    v1 := D.ExternalWord(D.Target(13),15);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3437); goto B3437 end else begin D.Step(3417); goto B3417 end;
  B3417:
    v1 := D.ExternalWord(D.Target(13),16);
    v2 := D.Pool()+181;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3434;
    D.Enter(9,D.Frame^);
    Exit;
  B3434:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3437:
    v1 := D.ExternalWord(D.Target(13),6);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3445;
    D.Invoke(D.Target(13),1);
    Exit;
  B3445:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 3450;
    D.Invoke(D.Target(9),46);
    Exit;
  B3450:
    v1 := D.ExternalWord(D.Target(13),6);
    D.Store(v1);
    v2 := D.Words[D.Global(13)];
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3464;
    D.Invoke(D.Target(13),2);
    Exit;
  B3464:
    D.Release(1);
    PC := 3469;
    D.Invoke(D.Target(13),3);
    Exit;
  B3469:
    v1 := D.ExternalWord(D.Target(13),13);
    v2 := D.ExternalWord(D.Target(13),14);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3480;
    D.Invoke(D.Target(12),1);
    Exit;
  B3480:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3488;
    D.Invoke(D.Target(13),6);
    Exit;
  B3488:
    PC := 3491;
    D.Invoke(D.Target(12),3);
    Exit;
  B3491:
    PC := 3492;
    D.Enter(12,D.Frame^);
    Exit;
  B3492:
    PC := 3493;
    D.Enter(14,D.Frame^);
    Exit;
  B3493:
    PC := 3494;
    D.Enter(13,D.Frame^);
    Exit;
  B3494:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3495, B3502, B3518, B3521, B3527, B3533, B3550, B3552;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3495: goto B3495;
      3502: goto B3502;
      3518: goto B3518;
      3521: goto B3521;
      3527: goto B3527;
      3533: goto B3533;
      3550: goto B3550;
      3552: goto B3552;
    else D.Trap('invalid continuation') end;
  B3495:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3521); goto B3521 end else begin D.Step(3502); goto B3502 end;
  B3502:
    D.Store(220);
    v1 := D.Pool()+185;
    v2 := -(1);
    D.ResultWord(180);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3518;
    D.Invoke(D.Target(9),13);
    Exit;
  B3518:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3521:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 3527;
    D.Invoke(D.Target(13),12);
    Exit;
  B3527:
    v1 := D.ExternalWord(D.Target(13),15);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3552); goto B3552 end else begin D.Step(3533); goto B3533 end;
  B3533:
    v1 := D.ExternalWord(D.Target(13),16);
    v2 := D.Pool()+193;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3550;
    D.Enter(9,D.Frame^);
    Exit;
  B3550:
    D.Release(1);
    begin D.Step(3552); goto B3552 end;
  B3552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3553, B3560, B3576, B3579, B3584, B3589, B3594, B3597, B3598, B3606, B3612, B3617, B3625, B3639, B3642, B3659;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3553: goto B3553;
      3560: goto B3560;
      3576: goto B3576;
      3579: goto B3579;
      3584: goto B3584;
      3589: goto B3589;
      3594: goto B3594;
      3597: goto B3597;
      3598: goto B3598;
      3606: goto B3606;
      3612: goto B3612;
      3617: goto B3617;
      3625: goto B3625;
      3639: goto B3639;
      3642: goto B3642;
      3659: goto B3659;
    else D.Trap('invalid continuation') end;
  B3553:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3579); goto B3579 end else begin D.Step(3560); goto B3560 end;
  B3560:
    D.Store(220);
    v1 := D.Pool()+197;
    v2 := -(1);
    D.ResultWord(180);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3576;
    D.Invoke(D.Target(9),13);
    Exit;
  B3576:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3579:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 3584;
    D.Invoke(D.Target(9),57);
    Exit;
  B3584:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 3589;
    D.Invoke(D.Target(9),55);
    Exit;
  B3589:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 3594;
    D.Invoke(D.Target(9),58);
    Exit;
  B3594:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3598); goto B3598 end else begin D.Step(3597); goto B3597 end;
  B3597:
    D.ReturnFrame();
    Exit;
  B3598:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 3606;
    D.Invoke(D.Target(9),60);
    Exit;
  B3606:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 3612;
    D.Invoke(D.Target(13),12);
    Exit;
  B3612:
    v1 := D.ExternalWord(D.Target(13),15);
    if v1=0 then begin D.Step(3642); goto B3642 end else begin D.Step(3617); goto B3617 end;
  B3617:
    v1 := D.ExternalWord(D.Target(13),6);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3625;
    D.Invoke(D.Target(13),1);
    Exit;
  B3625:
    v1 := D.ExternalWord(D.Target(13),6);
    D.Store(v1);
    v2 := D.Words[D.Global(13)];
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3639;
    D.Invoke(D.Target(13),2);
    Exit;
  B3639:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3642:
    v1 := D.ExternalWord(D.Target(13),16);
    v2 := D.Pool()+205;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3659;
    D.Enter(9,D.Frame^);
    Exit;
  B3659:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3662, B3669, B3683, B3687, B3701, B3703, B3709, B3723, B3727, B3741, B3743, B3764, B3787, B3810, B3833;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3662: goto B3662;
      3669: goto B3669;
      3683: goto B3683;
      3687: goto B3687;
      3701: goto B3701;
      3703: goto B3703;
      3709: goto B3709;
      3723: goto B3723;
      3727: goto B3727;
      3741: goto B3741;
      3743: goto B3743;
      3764: goto B3764;
      3787: goto B3787;
      3810: goto B3810;
      3833: goto B3833;
    else D.Trap('invalid continuation') end;
  B3662:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(3687); goto B3687 end else begin D.Step(3669); goto B3669 end;
  B3669:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+209;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3683;
    D.Invoke(D.Target(9),42);
    Exit;
  B3683:
    D.Release(1);
    begin D.Step(3703); goto B3703 end;
  B3687:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+213;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3701;
    D.Invoke(D.Target(9),42);
    Exit;
  B3701:
    D.Release(1);
    begin D.Step(3703); goto B3703 end;
  B3703:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(3727); goto B3727 end else begin D.Step(3709); goto B3709 end;
  B3709:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+216;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3723;
    D.Invoke(D.Target(9),42);
    Exit;
  B3723:
    D.Release(1);
    begin D.Step(3743); goto B3743 end;
  B3727:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+218;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3741;
    D.Invoke(D.Target(9),42);
    Exit;
  B3741:
    D.Release(1);
    begin D.Step(3743); goto B3743 end;
  B3743:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(22)];
    D.Store(v2);
    v3 := D.Pool()+220;
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3764;
    D.Invoke(D.Target(9),42);
    Exit;
  B3764:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(22)];
    D.Store(v2);
    v3 := D.Pool()+224;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(11);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3787;
    D.Invoke(D.Target(9),42);
    Exit;
  B3787:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(22)];
    D.Store(v2);
    v3 := D.Pool()+227;
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3810;
    D.Invoke(D.Target(9),42);
    Exit;
  B3810:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(22)];
    D.Store(v2);
    v3 := D.Pool()+231;
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(13);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3833;
    D.Invoke(D.Target(9),42);
    Exit;
  B3833:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3836, B3852, B3859, B3884, B3887, B3904, B3911, B3927, B3930, B3954, B3962, B3967, B3976, B3984, B3997, B4001, B4014, B4016, B4021, B4026, B4029, B4034, B4035, B4040, B4046, B4050, B4059, B4073, B4077, B4091, B4095, B4104, B4118, B4122, B4136, B4140, B4178, B4182, B4220, B4224, B4263, B4267, B4306, B4313, B4320, B4352, B4367, B4377, B4390, B4400, B4413, B4423, B4425, B4457, B4472, B4482, B4495, B4505, B4518, B4528, B4532, B4538, B4542, B4544, B4548, B4551, B4554, B4559, B4562, B4565, B4573, B4579, B4590, B4593, B4615, B4621, B4633, B4636, B4640, B4645, B4650, B4653, B4664, B4672, B4675, B4676, B4677, B4678;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3836: goto B3836;
      3852: goto B3852;
      3859: goto B3859;
      3884: goto B3884;
      3887: goto B3887;
      3904: goto B3904;
      3911: goto B3911;
      3927: goto B3927;
      3930: goto B3930;
      3954: goto B3954;
      3962: goto B3962;
      3967: goto B3967;
      3976: goto B3976;
      3984: goto B3984;
      3997: goto B3997;
      4001: goto B4001;
      4014: goto B4014;
      4016: goto B4016;
      4021: goto B4021;
      4026: goto B4026;
      4029: goto B4029;
      4034: goto B4034;
      4035: goto B4035;
      4040: goto B4040;
      4046: goto B4046;
      4050: goto B4050;
      4059: goto B4059;
      4073: goto B4073;
      4077: goto B4077;
      4091: goto B4091;
      4095: goto B4095;
      4104: goto B4104;
      4118: goto B4118;
      4122: goto B4122;
      4136: goto B4136;
      4140: goto B4140;
      4178: goto B4178;
      4182: goto B4182;
      4220: goto B4220;
      4224: goto B4224;
      4263: goto B4263;
      4267: goto B4267;
      4306: goto B4306;
      4313: goto B4313;
      4320: goto B4320;
      4352: goto B4352;
      4367: goto B4367;
      4377: goto B4377;
      4390: goto B4390;
      4400: goto B4400;
      4413: goto B4413;
      4423: goto B4423;
      4425: goto B4425;
      4457: goto B4457;
      4472: goto B4472;
      4482: goto B4482;
      4495: goto B4495;
      4505: goto B4505;
      4518: goto B4518;
      4528: goto B4528;
      4532: goto B4532;
      4538: goto B4538;
      4542: goto B4542;
      4544: goto B4544;
      4548: goto B4548;
      4551: goto B4551;
      4554: goto B4554;
      4559: goto B4559;
      4562: goto B4562;
      4565: goto B4565;
      4573: goto B4573;
      4579: goto B4579;
      4590: goto B4590;
      4593: goto B4593;
      4615: goto B4615;
      4621: goto B4621;
      4633: goto B4633;
      4636: goto B4636;
      4640: goto B4640;
      4645: goto B4645;
      4650: goto B4650;
      4653: goto B4653;
      4664: goto B4664;
      4672: goto B4672;
      4675: goto B4675;
      4676: goto B4676;
      4677: goto B4677;
      4678: goto B4678;
    else D.Trap('invalid continuation') end;
  B3836:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+357;
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3852); goto B3852 end;
  B3852:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3887); goto B3887 end else begin D.Step(3859); goto B3859 end;
  B3859:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+16)] := v1;
    D.Store(220);
    v2 := D.Pool()+235;
    D.ResultWord(180);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3884;
    D.Invoke(D.Target(9),13);
    Exit;
  B3884:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B3887:
    D.Words[D.Check(D.Frame^+5)] := 5;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    v1 := D.ExternalWord(D.Target(13),13);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(13),14);
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(3954); goto B3954 end;
  B3904:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3930); goto B3930 end else begin D.Step(3911); goto B3911 end;
  B3911:
    D.Store(220);
    v1 := D.Pool()+241;
    v2 := -(1);
    D.ResultWord(180);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3927;
    D.Invoke(D.Target(9),13);
    Exit;
  B3927:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3930:
    v1 := D.ExternalWord(D.Target(13),12);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(D.Frame^+13)] := v10;
    begin D.Step(3954); goto B3954 end;
  B3954:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3962;
    D.Enter(27,D.Frame^);
    Exit;
  B3962:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 3967;
    D.Invoke(D.Target(9),45);
    Exit;
  B3967:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3976;
    D.Invoke(D.Target(9),51);
    Exit;
  B3976:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    Dec(D.Words[D.Check(v2)],2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(4001); goto B4001 end else begin D.Step(3984); goto B3984 end;
  B3984:
    v1 := D.Words[D.Global(10)];
    D.Store(v1);
    v2 := D.Pool()+247;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3997;
    D.Invoke(D.Target(13),2);
    Exit;
  B3997:
    D.Release(1);
    begin D.Step(4016); goto B4016 end;
  B4001:
    v1 := D.Words[D.Global(10)];
    D.Store(v1);
    v2 := D.Pool()+249;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4014;
    D.Invoke(D.Target(13),2);
    Exit;
  B4014:
    D.Release(1);
    begin D.Step(4016); goto B4016 end;
  B4016:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4021;
    D.Invoke(D.Target(9),47);
    Exit;
  B4021:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4026;
    D.Invoke(D.Target(9),48);
    Exit;
  B4026:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4035); goto B4035 end else begin D.Step(4029); goto B4029 end;
  B4029:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4034;
    D.Invoke(D.Target(9),46);
    Exit;
  B4034:
    D.ReturnFrame();
    Exit;
  B4035:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4040;
    D.Invoke(D.Target(9),50);
    Exit;
  B4040:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4636); goto B4636 end else begin D.Step(4046); goto B4046 end;
  B4046:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 xor (1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := v2 and (1);
    if v3=0 then begin D.Step(4077); goto B4077 end else begin D.Step(4059); goto B4059 end;
  B4059:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+251;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4073;
    D.Invoke(D.Target(9),42);
    Exit;
  B4073:
    D.Release(1);
    begin D.Step(4016); goto B4016 end;
  B4077:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+255;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4091;
    D.Invoke(D.Target(9),42);
    Exit;
  B4091:
    D.Release(1);
    begin D.Step(4016); goto B4016 end;
  B4095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 xor (2);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := v2 and (2);
    if v3=0 then begin D.Step(4122); goto B4122 end else begin D.Step(4104); goto B4104 end;
  B4104:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+258;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4118;
    D.Invoke(D.Target(9),42);
    Exit;
  B4118:
    D.Release(1);
    begin D.Step(4016); goto B4016 end;
  B4122:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+260;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4136;
    D.Invoke(D.Target(9),42);
    Exit;
  B4136:
    D.Release(1);
    begin D.Step(4016); goto B4016 end;
  B4140:
    v1 := D.Reserve(7);
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 255;
    D.Words[D.Check(Int64(v1)+4)] := 2;
    v4 := D.Pool()+262;
    D.Words[D.Check(Int64(v1)+6)] := v4;
    D.Words[D.Check(Int64(v1)+5)] := 19;
    v5 := D.Pool()+267;
    v6 := D.Pool()+274;
    D.ResultWord(v5);
    D.ResultWord(24);
    D.ResultWord(v6);
    D.ResultWord(12);
    PC := 4178;
    D.Enter(8,D.Frame^);
    Exit;
  B4178:
    D.Release(7);
    begin D.Step(4016); goto B4016 end;
  B4182:
    v1 := D.Reserve(7);
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.Words[D.Check(Int64(v1)+3)] := 255;
    D.Words[D.Check(Int64(v1)+4)] := 3;
    v5 := D.Pool()+278;
    D.Words[D.Check(Int64(v1)+6)] := v5;
    D.Words[D.Check(Int64(v1)+5)] := 18;
    v6 := D.Pool()+283;
    v7 := D.Pool()+291;
    D.ResultWord(v6);
    D.ResultWord(30);
    D.ResultWord(v7);
    D.ResultWord(11);
    PC := 4220;
    D.Enter(8,D.Frame^);
    Exit;
  B4220:
    D.Release(7);
    begin D.Step(4016); goto B4016 end;
  B4224:
    v1 := D.Reserve(7);
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.Words[D.Check(Int64(v1)+3)] := 256;
    D.Words[D.Check(Int64(v1)+4)] := 4;
    v4 := D.Pool()+294;
    D.Words[D.Check(Int64(v1)+6)] := v4;
    D.Words[D.Check(Int64(v1)+5)] := 36;
    v5 := D.Pool()+304;
    v6 := D.Pool()+310;
    D.ResultWord(v5);
    D.ResultWord(23);
    D.ResultWord(v6);
    D.ResultWord(12);
    PC := 4263;
    D.Enter(8,D.Frame^);
    Exit;
  B4263:
    D.Release(7);
    begin D.Step(4016); goto B4016 end;
  B4267:
    v1 := D.Reserve(7);
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+13);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.Words[D.Check(Int64(v1)+3)] := 256;
    D.Words[D.Check(Int64(v1)+4)] := 5;
    v4 := D.Pool()+314;
    D.Words[D.Check(Int64(v1)+6)] := v4;
    D.Words[D.Check(Int64(v1)+5)] := 37;
    v5 := D.Pool()+324;
    v6 := D.Pool()+331;
    D.ResultWord(v5);
    D.ResultWord(25);
    D.ResultWord(v6);
    D.ResultWord(13);
    PC := 4306;
    D.Enter(8,D.Frame^);
    Exit;
  B4306:
    D.Release(7);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4016); goto B4016 end else begin D.Step(4313); goto B4313 end;
  B4313:
    v1 := D.ExternalWord(D.Target(13),14);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4425); goto B4425 end else begin D.Step(4320); goto B4320 end;
  B4320:
    v1 := D.Reserve(5);
    v2 := D.Check(D.Frame^+15);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 70;
    D.Words[D.Check(Int64(v1)+2)] := 90;
    D.Words[D.Check(Int64(v1)+3)] := 72;
    D.Words[D.Check(Int64(v1)+4)] := 72;
    v3 := D.Pool()+335;
    v4 := -(1);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4352;
    D.Invoke(D.Target(9),40);
    Exit;
  B4352:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Pool()+337;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4367;
    D.Invoke(D.Target(9),42);
    Exit;
  B4367:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(117);
    D.ResultWord(1);
    PC := 4377;
    D.Invoke(D.Target(9),44);
    Exit;
  B4377:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Pool()+338;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4390;
    D.Invoke(D.Target(9),42);
    Exit;
  B4390:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 4400;
    D.Invoke(D.Target(9),44);
    Exit;
  B4400:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Pool()+340;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4413;
    D.Invoke(D.Target(9),42);
    Exit;
  B4413:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(98);
    D.ResultWord(1);
    PC := 4423;
    D.Invoke(D.Target(9),44);
    Exit;
  B4423:
    begin D.Step(4528); goto B4528 end;
  B4425:
    v1 := D.Reserve(5);
    v2 := D.Check(D.Frame^+15);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 70;
    D.Words[D.Check(Int64(v1)+2)] := 90;
    D.Words[D.Check(Int64(v1)+3)] := 72;
    D.Words[D.Check(Int64(v1)+4)] := 72;
    v3 := D.Pool()+342;
    v4 := -(1);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4457;
    D.Invoke(D.Target(9),40);
    Exit;
  B4457:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Pool()+344;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4472;
    D.Invoke(D.Target(9),42);
    Exit;
  B4472:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(117);
    D.ResultWord(1);
    PC := 4482;
    D.Invoke(D.Target(9),44);
    Exit;
  B4482:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Pool()+345;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4495;
    D.Invoke(D.Target(9),42);
    Exit;
  B4495:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 4505;
    D.Invoke(D.Target(9),44);
    Exit;
  B4505:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v1);
    v2 := D.Pool()+347;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4518;
    D.Invoke(D.Target(9),42);
    Exit;
  B4518:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(109);
    D.ResultWord(1);
    PC := 4528;
    D.Invoke(D.Target(9),44);
    Exit;
  B4528:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 4532;
    D.Invoke(D.Target(9),47);
    Exit;
  B4532:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 4538;
    D.Invoke(D.Target(9),46);
    Exit;
  B4538:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 4542;
    D.Invoke(D.Target(9),48);
    Exit;
  B4542:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4551); goto B4551 end else begin D.Step(4544); goto B4544 end;
  B4544:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 4548;
    D.Invoke(D.Target(9),50);
    Exit;
  B4548:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(4554); goto B4554 end;
  B4551:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(4554); goto B4554 end;
  B4554:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 4559;
    D.Invoke(D.Target(9),41);
    Exit;
  B4559:
    begin D.Step(4016); goto B4016 end;
  B4562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4593); goto B4593 end else begin D.Step(4565); goto B4565 end;
  B4565:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4573;
    D.Invoke(D.Target(13),8);
    Exit;
  B4573:
    v1 := D.ExternalWord(D.Target(13),15);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4640); goto B4640 end else begin D.Step(4579); goto B4579 end;
  B4579:
    v1 := D.ExternalWord(D.Target(13),16);
    v2 := D.Pool()+349;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4590;
    D.Enter(9,D.Frame^);
    Exit;
  B4590:
    begin D.Step(4016); goto B4016 end;
  B4593:
    v1 := D.ExternalWord(D.Target(13),12);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    v3 := D.ExternalWord(D.Target(13),12);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.ExternalWord(D.Target(13),12);
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v5)+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4615;
    D.Invoke(D.Target(13),9);
    Exit;
  B4615:
    v1 := D.ExternalWord(D.Target(13),15);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4640); goto B4640 end else begin D.Step(4621); goto B4621 end;
  B4621:
    v1 := D.ExternalWord(D.Target(13),16);
    v2 := D.Pool()+352;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4633;
    D.Enter(9,D.Frame^);
    Exit;
  B4633:
    begin D.Step(4016); goto B4016 end;
  B4636:
    v1 := D.Argument();
    begin D.Step(4016); goto B4016 end;
  B4640:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4645;
    D.Invoke(D.Target(9),46);
    Exit;
  B4645:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 4650;
    D.Invoke(D.Target(9),46);
    Exit;
  B4650:
    PC := 4653;
    D.Invoke(D.Target(13),3);
    Exit;
  B4653:
    v1 := D.ExternalWord(D.Target(13),13);
    v2 := D.ExternalWord(D.Target(13),14);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4664;
    D.Invoke(D.Target(12),1);
    Exit;
  B4664:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4672;
    D.Invoke(D.Target(13),6);
    Exit;
  B4672:
    PC := 4675;
    D.Invoke(D.Target(12),3);
    Exit;
  B4675:
    PC := 4676;
    D.Enter(12,D.Frame^);
    Exit;
  B4676:
    PC := 4677;
    D.Enter(14,D.Frame^);
    Exit;
  B4677:
    PC := 4678;
    D.Enter(13,D.Frame^);
    Exit;
  B4678:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4679, B4691, B4692, B4697, B4700, B4771, B4778, B4791, B4801, B4806, B4822, B4838, B4847, B4863, B4868, B4879, B4882, B4883, B4884, B4885;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      4679: goto B4679;
      4691: goto B4691;
      4692: goto B4692;
      4697: goto B4697;
      4700: goto B4700;
      4771: goto B4771;
      4778: goto B4778;
      4791: goto B4791;
      4801: goto B4801;
      4806: goto B4806;
      4822: goto B4822;
      4838: goto B4838;
      4847: goto B4847;
      4863: goto B4863;
      4868: goto B4868;
      4879: goto B4879;
      4882: goto B4882;
      4883: goto B4883;
      4884: goto B4884;
      4885: goto B4885;
    else D.Trap('invalid continuation') end;
  B4679:
    D.Reserve(5);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(13),12);
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4692); goto B4692 end else begin D.Step(4691); goto B4691 end;
  B4691:
    D.ReturnFrame();
    Exit;
  B4692:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 4697;
    D.Invoke(D.Target(9),46);
    Exit;
  B4697:
    PC := 4700;
    D.Invoke(D.Target(13),3);
    Exit;
  B4700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(9),12);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 2;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.ExternalWord(D.Target(13),4);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.ExternalWord(D.Target(13),4);
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.Words[D.Check(Int64(v11)+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.ExternalWord(D.Target(13),4);
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(Int64(v14)+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v17)+5)] := 0;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.ExternalWord(D.Target(13),4);
    v20 := D.Words[D.Check(Int64(v19)+3)];
    D.Words[D.Check(Int64(v18)+7)] := v20;
    D.Words[D.Check(D.Frame^+6)] := 3;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := D.ExternalWord(D.Target(13),14);
    v24 := LongInt(Int64(v22) - (v23));
    v25 := LongInt(Int64(v24) - (1));
    D.Words[D.Check(D.Frame^+7)] := v25;
    v26 := D.ExternalWord(D.Target(13),12);
    v27 := D.Words[D.Check(Int64(v26)+10)];
    D.Words[D.Check(D.Frame^+4)] := v27;
    v28 := D.ExternalWord(D.Target(13),12);
    v29 := D.Words[D.Check(Int64(v28)+11)];
    D.Words[D.Check(D.Frame^+8)] := v29;
    v30 := Ord(v27 <= v29);
    if v30=0 then begin D.Step(4847); goto B4847 end else begin D.Step(4771); goto B4771 end;
  B4771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4778;
    D.Invoke(D.Target(13),13);
    Exit;
  B4778:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.ExternalWord(D.Target(13),13);
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (3));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(4801); goto B4801 end else begin D.Step(4791); goto B4791 end;
  B4791:
    v1 := D.Check(D.Frame^+7);
    v2 := D.ExternalWord(D.Target(13),14);
    v3 := LongInt(Int64(v2) + (1));
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(4801); goto B4801 end;
  B4801:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4838); goto B4838 end else begin D.Step(4806); goto B4806 end;
  B4806:
    D.Store(220);
    v1 := D.Pool()+364;
    v2 := -(1);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4822;
    D.Invoke(D.Target(9),13);
    Exit;
  B4822:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.ExternalWord(D.Target(13),14);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 3;
    PC := 4838;
    D.Invoke(D.Target(13),3);
    Exit;
  B4838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4771); goto B4771 end else begin D.Step(4847); goto B4847 end;
  B4847:
    D.Store(220);
    v1 := D.Pool()+372;
    v2 := -(1);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4863;
    D.Invoke(D.Target(9),13);
    Exit;
  B4863:
    D.Release(1);
    PC := 4868;
    D.Invoke(D.Target(13),3);
    Exit;
  B4868:
    v1 := D.ExternalWord(D.Target(13),13);
    v2 := D.ExternalWord(D.Target(13),14);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4879;
    D.Invoke(D.Target(12),1);
    Exit;
  B4879:
    PC := 4882;
    D.Invoke(D.Target(12),3);
    Exit;
  B4882:
    PC := 4883;
    D.Enter(14,D.Frame^);
    Exit;
  B4883:
    PC := 4884;
    D.Enter(12,D.Frame^);
    Exit;
  B4884:
    PC := 4885;
    D.Enter(13,D.Frame^);
    Exit;
  B4885:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4886, B4905, B4906, B4911, B4914, B5013, B5016, B5020, B5023, B5029, B5046, B5053, B5070, B5079, B5084, B5087, B5089, B5100, B5107, B5120, B5128, B5133, B5149, B5165, B5167, B5183, B5188, B5199, B5202, B5203, B5204, B5205;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      4886: goto B4886;
      4905: goto B4905;
      4906: goto B4906;
      4911: goto B4911;
      4914: goto B4914;
      5013: goto B5013;
      5016: goto B5016;
      5020: goto B5020;
      5023: goto B5023;
      5029: goto B5029;
      5046: goto B5046;
      5053: goto B5053;
      5070: goto B5070;
      5079: goto B5079;
      5084: goto B5084;
      5087: goto B5087;
      5089: goto B5089;
      5100: goto B5100;
      5107: goto B5107;
      5120: goto B5120;
      5128: goto B5128;
      5133: goto B5133;
      5149: goto B5149;
      5165: goto B5165;
      5167: goto B5167;
      5183: goto B5183;
      5188: goto B5188;
      5199: goto B5199;
      5202: goto B5202;
      5203: goto B5203;
      5204: goto B5204;
      5205: goto B5205;
    else D.Trap('invalid continuation') end;
  B4886:
    D.Reserve(7);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.ExternalWord(D.Target(13),12);
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(4906); goto B4906 end else begin D.Step(4905); goto B4905 end;
  B4905:
    D.ReturnFrame();
    Exit;
  B4906:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 4911;
    D.Invoke(D.Target(9),46);
    Exit;
  B4911:
    PC := 4914;
    D.Invoke(D.Target(13),3);
    Exit;
  B4914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(9),11);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := 2;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.ExternalWord(D.Target(13),4);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.ExternalWord(D.Target(13),4);
    v13 := D.Words[D.Check(Int64(v12)+2)];
    D.Words[D.Check(Int64(v11)+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.ExternalWord(D.Target(13),4);
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(Int64(v14)+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v17)+5)] := 0;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.ExternalWord(D.Target(13),4);
    v20 := D.Words[D.Check(Int64(v19)+3)];
    D.Words[D.Check(Int64(v18)+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v21)+1)] := 8;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    D.Words[D.Check(Int64(v22)+2)] := v23;
    v24 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v24)+0)] := 2;
    v25 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v25)+3)] := 0;
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.ExternalWord(D.Target(13),4);
    v28 := D.Words[D.Check(Int64(v27)+0)];
    D.Words[D.Check(Int64(v26)+8)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v29)+4)] := 0;
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := D.ExternalWord(D.Target(13),4);
    v32 := D.Words[D.Check(Int64(v31)+2)];
    D.Words[D.Check(Int64(v30)+6)] := v32;
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := D.ExternalWord(D.Target(13),4);
    v35 := D.Words[D.Check(Int64(v34)+1)];
    D.Words[D.Check(Int64(v33)+9)] := v35;
    v36 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v36)+5)] := 0;
    v37 := D.Words[D.Check(D.Frame^+6)];
    v38 := D.ExternalWord(D.Target(13),4);
    v39 := D.Words[D.Check(Int64(v38)+3)];
    D.Words[D.Check(Int64(v37)+7)] := v39;
    D.Words[D.Check(D.Frame^+8)] := 5;
    v40 := D.Words[D.Check(D.Frame^+7)];
    v41 := D.Words[D.Check(Int64(v40)+7)];
    v42 := D.ExternalWord(D.Target(13),14);
    v43 := LongInt(Int64(v41) - (v42));
    v44 := LongInt(Int64(v43) - (5));
    D.Words[D.Check(D.Frame^+9)] := v44;
    begin D.Step(5013); goto B5013 end;
  B5013:
    PC := 5016;
    D.Invoke(D.Target(8),2);
    Exit;
  B5016:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5029); goto B5029 end else begin D.Step(5020); goto B5020 end;
  B5020:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 5023;
    D.Enter(6,D.Frame^);
    Exit;
  B5023:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5167); goto B5167 end else begin D.Step(5029); goto B5029 end;
  B5029:
    v1 := D.ExternalWord(D.Target(13),2);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.ExternalWord(D.Target(13),12);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) + (v8));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 5046;
    D.Invoke(D.Target(4),8);
    Exit;
  B5046:
    D.Release(1);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 5053;
    D.Invoke(D.Target(15),1);
    Exit;
  B5053:
    v1 := D.ExternalWord(D.Target(13),2);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.ExternalWord(D.Target(13),12);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) + (v8));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 5070;
    D.Invoke(D.Target(4),8);
    Exit;
  B5070:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5167); goto B5167 end else begin D.Step(5079); goto B5079 end;
  B5079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5087); goto B5087 end end else begin D.Step(5084); goto B5084 end;
  B5084:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 10);
    D.ResultWord(v2);
    begin D.Step(5087); goto B5087 end;
  B5087:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5100); goto B5100 end else begin D.Step(5089); goto B5089 end;
  B5089:
    v1 := D.Check(D.Frame^+9);
    v2 := D.ExternalWord(D.Target(13),12);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+8)] := 5;
    begin D.Step(5128); goto B5128 end;
  B5100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5107;
    D.Invoke(D.Target(13),13);
    Exit;
  B5107:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.ExternalWord(D.Target(13),13);
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(5128); goto B5128 end else begin D.Step(5120); goto B5120 end;
  B5120:
    v1 := D.Check(D.Frame^+9);
    v2 := D.ExternalWord(D.Target(13),14);
    Dec(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+8)] := 5;
    begin D.Step(5128); goto B5128 end;
  B5128:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5013); goto B5013 end else begin D.Step(5133); goto B5133 end;
  B5133:
    D.Store(220);
    v1 := D.Pool()+380;
    v2 := -(1);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5149;
    D.Invoke(D.Target(9),13);
    Exit;
  B5149:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.ExternalWord(D.Target(13),14);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (5));
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 5;
    PC := 5165;
    D.Invoke(D.Target(13),3);
    Exit;
  B5165:
    begin D.Step(5013); goto B5013 end;
  B5167:
    D.Store(220);
    v1 := D.Pool()+389;
    v2 := -(1);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5183;
    D.Invoke(D.Target(9),13);
    Exit;
  B5183:
    D.Release(1);
    PC := 5188;
    D.Invoke(D.Target(13),3);
    Exit;
  B5188:
    v1 := D.ExternalWord(D.Target(13),13);
    v2 := D.ExternalWord(D.Target(13),14);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5199;
    D.Invoke(D.Target(12),1);
    Exit;
  B5199:
    PC := 5202;
    D.Invoke(D.Target(12),3);
    Exit;
  B5202:
    PC := 5203;
    D.Enter(14,D.Frame^);
    Exit;
  B5203:
    PC := 5204;
    D.Enter(12,D.Frame^);
    Exit;
  B5204:
    PC := 5205;
    D.Enter(13,D.Frame^);
    Exit;
  B5205:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B5206, B5223, B5230, B5236, B5240, B5247, B5253, B5257, B5266, B5272, B5278, B5282;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5206: goto B5206;
      5223: goto B5223;
      5230: goto B5230;
      5236: goto B5236;
      5240: goto B5240;
      5247: goto B5247;
      5253: goto B5253;
      5257: goto B5257;
      5266: goto B5266;
      5272: goto B5272;
      5278: goto B5278;
      5282: goto B5282;
    else D.Trap('invalid continuation') end;
  B5206:
    D.Reserve(3);
    v1 := D.ExternalWord(D.Target(13),12);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(5266); goto B5266 end else begin D.Step(5223); goto B5223 end;
  B5223:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5230;
    D.Invoke(D.Target(13),6);
    Exit;
  B5230:
    v1 := D.ExternalWord(D.Target(13),15);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5240); goto B5240 end else begin D.Step(5236); goto B5236 end;
  B5236:
    v1 := D.ExternalWord(D.Target(13),16);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B5240:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5247;
    D.Invoke(D.Target(13),7);
    Exit;
  B5247:
    v1 := D.ExternalWord(D.Target(13),15);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5257); goto B5257 end else begin D.Step(5253); goto B5253 end;
  B5253:
    v1 := D.ExternalWord(D.Target(13),16);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B5257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5223); goto B5223 end else begin D.Step(5266); goto B5266 end;
  B5266:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 5272;
    D.Invoke(D.Target(13),12);
    Exit;
  B5272:
    v1 := D.ExternalWord(D.Target(13),15);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5278); goto B5278 end;
  B5278:
    v1 := D.ExternalWord(D.Target(13),16);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B5282:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B5283, B5301, B5304, B5310, B5313, B5314, B5319, B5321, B5326, B5333, B5338, B5343, B5348, B5350, B5355, B5360, B5363, B5365, B5367, B5369, B5371, B5373, B5375, B5376, B5383, B5388, B5397, B5404, B5409, B5411, B5416, B5423, B5428, B5433, B5438, B5440, B5445, B5450, B5453, B5456, B5458, B5461, B5463, B5466, B5471, B5477, B5485, B5491, B5494, B5496, B5497, B5504, B5509, B5518, B5525, B5530, B5532, B5537, B5544, B5549, B5556, B5570, B5575, B5578, B5583, B5588, B5591, B5593, B5596, B5598, B5601, B5603, B5606, B5610, B5615, B5617, B5622, B5629, B5634, B5641, B5655, B5660, B5663, B5668, B5673, B5676, B5682, B5688, B5694, B5700, B5706, B5707, B5712, B5715, B5718, B5721;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5283: goto B5283;
      5301: goto B5301;
      5304: goto B5304;
      5310: goto B5310;
      5313: goto B5313;
      5314: goto B5314;
      5319: goto B5319;
      5321: goto B5321;
      5326: goto B5326;
      5333: goto B5333;
      5338: goto B5338;
      5343: goto B5343;
      5348: goto B5348;
      5350: goto B5350;
      5355: goto B5355;
      5360: goto B5360;
      5363: goto B5363;
      5365: goto B5365;
      5367: goto B5367;
      5369: goto B5369;
      5371: goto B5371;
      5373: goto B5373;
      5375: goto B5375;
      5376: goto B5376;
      5383: goto B5383;
      5388: goto B5388;
      5397: goto B5397;
      5404: goto B5404;
      5409: goto B5409;
      5411: goto B5411;
      5416: goto B5416;
      5423: goto B5423;
      5428: goto B5428;
      5433: goto B5433;
      5438: goto B5438;
      5440: goto B5440;
      5445: goto B5445;
      5450: goto B5450;
      5453: goto B5453;
      5456: goto B5456;
      5458: goto B5458;
      5461: goto B5461;
      5463: goto B5463;
      5466: goto B5466;
      5471: goto B5471;
      5477: goto B5477;
      5485: goto B5485;
      5491: goto B5491;
      5494: goto B5494;
      5496: goto B5496;
      5497: goto B5497;
      5504: goto B5504;
      5509: goto B5509;
      5518: goto B5518;
      5525: goto B5525;
      5530: goto B5530;
      5532: goto B5532;
      5537: goto B5537;
      5544: goto B5544;
      5549: goto B5549;
      5556: goto B5556;
      5570: goto B5570;
      5575: goto B5575;
      5578: goto B5578;
      5583: goto B5583;
      5588: goto B5588;
      5591: goto B5591;
      5593: goto B5593;
      5596: goto B5596;
      5598: goto B5598;
      5601: goto B5601;
      5603: goto B5603;
      5606: goto B5606;
      5610: goto B5610;
      5615: goto B5615;
      5617: goto B5617;
      5622: goto B5622;
      5629: goto B5629;
      5634: goto B5634;
      5641: goto B5641;
      5655: goto B5655;
      5660: goto B5660;
      5663: goto B5663;
      5668: goto B5668;
      5673: goto B5673;
      5676: goto B5676;
      5682: goto B5682;
      5688: goto B5688;
      5694: goto B5694;
      5700: goto B5700;
      5706: goto B5706;
      5707: goto B5707;
      5712: goto B5712;
      5715: goto B5715;
      5718: goto B5718;
      5721: goto B5721;
    else D.Trap('invalid continuation') end;
  B5283:
    D.Reserve(8);
    v1 := D.Pool()+397;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Pool()+402;
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Pool()+406;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+409;
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(5301); goto B5301 end;
  B5301:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5304;
    D.Enter(6,D.Frame^);
    Exit;
  B5304:
    v1 := D.ExternalWord(D.Target(13),5);
    D.ResultWord(v1);
    PC := 5310;
    D.Invoke(D.Target(13),5);
    Exit;
  B5310:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5314); goto B5314 end else begin D.Step(5313); goto B5313 end;
  B5313:
    D.ReturnFrame();
    Exit;
  B5314:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 5319;
    D.Invoke(D.Target(13),5);
    Exit;
  B5319:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5404); goto B5404 end else begin D.Step(5321); goto B5321 end;
  B5321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5404); goto B5404 end else begin D.Step(5326); goto B5326 end;
  B5326:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5333;
    D.Invoke(D.Target(13),1);
    Exit;
  B5333:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 5338;
    D.Invoke(D.Target(9),45);
    Exit;
  B5338:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 5343;
    D.Invoke(D.Target(9),47);
    Exit;
  B5343:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 5348;
    D.Invoke(D.Target(9),48);
    Exit;
  B5348:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5376); goto B5376 end else begin D.Step(5350); goto B5350 end;
  B5350:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 5355;
    D.Invoke(D.Target(9),50);
    Exit;
  B5355:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5375); goto B5375 end else begin D.Step(5360); goto B5360 end;
  B5360:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5363:
    PC := 5365;
    D.Enter(24,D.Frame^);
    Exit;
  B5365:
    begin D.Step(5376); goto B5376 end;
  B5367:
    PC := 5369;
    D.Enter(25,D.Frame^);
    Exit;
  B5369:
    begin D.Step(5376); goto B5376 end;
  B5371:
    PC := 5373;
    D.Enter(26,D.Frame^);
    Exit;
  B5373:
    begin D.Step(5376); goto B5376 end;
  B5375:
    v1 := D.Argument();
    begin D.Step(5376); goto B5376 end;
  B5376:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5383;
    D.Invoke(D.Target(13),1);
    Exit;
  B5383:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 5388;
    D.Invoke(D.Target(9),46);
    Exit;
  B5388:
    v1 := D.ExternalWord(D.Target(9),15);
    v2 := D.ExternalWord(D.Target(9),16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5397;
    D.Invoke(D.Target(11),4);
    Exit;
  B5397:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5301); goto B5301 end;
  B5404:
    v1 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    PC := 5409;
    D.Invoke(D.Target(13),5);
    Exit;
  B5409:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5525); goto B5525 end else begin D.Step(5411); goto B5411 end;
  B5411:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5525); goto B5525 end else begin D.Step(5416); goto B5416 end;
  B5416:
    v1 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5423;
    D.Invoke(D.Target(13),1);
    Exit;
  B5423:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 5428;
    D.Invoke(D.Target(9),45);
    Exit;
  B5428:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 5433;
    D.Invoke(D.Target(9),47);
    Exit;
  B5433:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 5438;
    D.Invoke(D.Target(9),48);
    Exit;
  B5438:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5497); goto B5497 end else begin D.Step(5440); goto B5440 end;
  B5440:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 5445;
    D.Invoke(D.Target(9),50);
    Exit;
  B5445:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5496); goto B5496 end else begin D.Step(5450); goto B5450 end;
  B5450:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5453:
    D.ResultWord(1);
    PC := 5456;
    D.Enter(28,D.Frame^);
    Exit;
  B5456:
    begin D.Step(5497); goto B5497 end;
  B5458:
    D.ResultWord(0);
    PC := 5461;
    D.Enter(28,D.Frame^);
    Exit;
  B5461:
    begin D.Step(5497); goto B5497 end;
  B5463:
    PC := 5466;
    D.Invoke(D.Target(13),10);
    Exit;
  B5466:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 5471;
    D.Invoke(D.Target(9),46);
    Exit;
  B5471:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 5477;
    D.Invoke(D.Target(13),1);
    Exit;
  B5477:
    v1 := D.ExternalWord(D.Target(13),6);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 5485;
    D.Invoke(D.Target(13),1);
    Exit;
  B5485:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 5491;
    D.Invoke(D.Target(13),1);
    Exit;
  B5491:
    PC := 5494;
    D.Invoke(D.Target(13),3);
    Exit;
  B5494:
    begin D.Step(5497); goto B5497 end;
  B5496:
    v1 := D.Argument();
    begin D.Step(5497); goto B5497 end;
  B5497:
    v1 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5504;
    D.Invoke(D.Target(13),1);
    Exit;
  B5504:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 5509;
    D.Invoke(D.Target(9),46);
    Exit;
  B5509:
    v1 := D.ExternalWord(D.Target(9),15);
    v2 := D.ExternalWord(D.Target(9),16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5518;
    D.Invoke(D.Target(11),4);
    Exit;
  B5518:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5301); goto B5301 end;
  B5525:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 5530;
    D.Invoke(D.Target(13),5);
    Exit;
  B5530:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5610); goto B5610 end else begin D.Step(5532); goto B5532 end;
  B5532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5610); goto B5610 end else begin D.Step(5537); goto B5537 end;
  B5537:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5544;
    D.Invoke(D.Target(13),1);
    Exit;
  B5544:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 5549;
    D.Invoke(D.Target(9),47);
    Exit;
  B5549:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5556;
    D.Invoke(D.Target(13),1);
    Exit;
  B5556:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(9),15);
    v4 := D.ExternalWord(D.Target(9),16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5570;
    D.Invoke(D.Target(11),4);
    Exit;
  B5570:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 5575;
    D.Invoke(D.Target(9),48);
    Exit;
  B5575:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5301); goto B5301 end else begin D.Step(5578); goto B5578 end;
  B5578:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 5583;
    D.Invoke(D.Target(9),50);
    Exit;
  B5583:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5606); goto B5606 end else begin D.Step(5588); goto B5588 end;
  B5588:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5591:
    PC := 5593;
    D.Enter(29,D.Frame^);
    Exit;
  B5593:
    begin D.Step(5301); goto B5301 end;
  B5596:
    PC := 5598;
    D.Enter(30,D.Frame^);
    Exit;
  B5598:
    begin D.Step(5301); goto B5301 end;
  B5601:
    PC := 5603;
    D.Enter(31,D.Frame^);
    Exit;
  B5603:
    begin D.Step(5301); goto B5301 end;
  B5606:
    v1 := D.Argument();
    begin D.Step(5301); goto B5301 end;
  B5610:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    PC := 5615;
    D.Invoke(D.Target(13),5);
    Exit;
  B5615:
    v1 := D.Argument();
    if v1=0 then begin PC := 5744; Exit end else begin D.Step(5617); goto B5617 end;
  B5617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin PC := 5744; Exit end else begin D.Step(5622); goto B5622 end;
  B5622:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5629;
    D.Invoke(D.Target(13),1);
    Exit;
  B5629:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 5634;
    D.Invoke(D.Target(9),47);
    Exit;
  B5634:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5641;
    D.Invoke(D.Target(13),1);
    Exit;
  B5641:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(9),15);
    v4 := D.ExternalWord(D.Target(9),16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5655;
    D.Invoke(D.Target(11),4);
    Exit;
  B5655:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 5660;
    D.Invoke(D.Target(9),48);
    Exit;
  B5660:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5301); goto B5301 end else begin D.Step(5663); goto B5663 end;
  B5663:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 5668;
    D.Invoke(D.Target(9),50);
    Exit;
  B5668:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5706); goto B5706 end else begin D.Step(5673); goto B5673 end;
  B5673:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5676:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(5707); goto B5707 end;
  B5682:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(5707); goto B5707 end;
  B5688:
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(5707); goto B5707 end;
  B5694:
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(5707); goto B5707 end;
  B5700:
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(5707); goto B5707 end;
  B5706:
    v1 := D.Argument();
    begin D.Step(5707); goto B5707 end;
  B5707:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5715); goto B5715 end end else begin D.Step(5712); goto B5712 end;
  B5712:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(5715); goto B5715 end;
  B5715:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5301); goto B5301 end else begin D.Step(5718); goto B5718 end;
  B5718:
    PC := 5721;
    D.Invoke(D.Target(13),3);
    Exit;
  B5721:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(8)] := v2;
    v3 := D.ExternalWord(D.Target(13),13);
    v4 := D.ExternalWord(D.Target(13),14);
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5736;
    D.Invoke(D.Target(12),1);
    Exit;
  end;
  procedure Routine1_1;
  label B5736, B5737, B5740, B5741, B5744, B5748, B5751, B5757, B5758;
  var v1, v2: LongInt;
  begin
    case PC of
      5736: goto B5736;
      5737: goto B5737;
      5740: goto B5740;
      5741: goto B5741;
      5744: goto B5744;
      5748: goto B5748;
      5751: goto B5751;
      5757: goto B5757;
      5758: goto B5758;
    else D.Trap('invalid continuation') end;
  B5736:
    PC := 5737;
    D.Enter(14,D.Frame^);
    Exit;
  B5737:
    PC := 5740;
    D.Invoke(D.Target(12),3);
    Exit;
  B5740:
    PC := 5741;
    D.Enter(13,D.Frame^);
    Exit;
  B5741:
    begin PC := 5301; Exit end;
  B5744:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 5748;
    D.Invoke(D.Target(13),5);
    Exit;
  B5748:
    v1 := D.Argument();
    if v1=0 then begin PC := 5301; Exit end else begin D.Step(5751); goto B5751 end;
  B5751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    if v2=0 then begin PC := 5301; Exit end else begin D.Step(5757); goto B5757 end;
  B5757:
    PC := 5758;
    D.Enter(4,D.Frame^);
    Exit;
  B5758:
    begin PC := 5301; Exit end;
  end;
  procedure Routine32;
  label B5761, B5768, B5769, B5773;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5761: goto B5761;
      5768: goto B5768;
      5769: goto B5769;
      5773: goto B5773;
    else D.Trap('invalid continuation') end;
  B5761:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then begin D.Step(5769); goto B5769 end else begin D.Step(5768); goto B5768 end;
  B5768:
    D.ReturnFrame();
    Exit;
  B5769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5773:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B5774;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      5774: goto B5774;
    else D.Trap('invalid continuation') end;
  B5774:
    D.Reserve(2);
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(18)] := 0;
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(9),12);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 2;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+9)] := 0;
    v9 := D.ExternalWord(D.Target(9),19);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (3));
    D.Words[D.Check(D.Frame^+4)] := v11;
    v12 := D.Words[D.Global(14)];
    v13 := D.Words[D.Global(5)];
    D.ForwardWords(v12,v13,4);
    v14 := D.Words[D.Global(14)];
    v15 := D.Words[D.Global(5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Global(5)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(Int64(v19) - (v20));
    D.Words[D.Check(Int64(v14)+0)] := v21;
    v22 := D.Words[D.Global(14)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v22)+2)] := v23;
    v24 := D.Words[D.Global(15)];
    v25 := D.Words[D.Global(14)];
    D.ForwardWords(v24,v25,4);
    v26 := D.Words[D.Global(15)];
    v27 := D.Words[D.Global(14)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := LongInt(Int64(v28) - (v29));
    D.Words[D.Check(Int64(v26)+0)] := v30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5842, B5855, B5869, B5872, B5894, B5916, B5920, B5954, B5969, B5992, B6069, B6089, B6095, B6108, B6118;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42: LongInt;
  begin
    case PC of
      5842: goto B5842;
      5855: goto B5855;
      5869: goto B5869;
      5872: goto B5872;
      5894: goto B5894;
      5916: goto B5916;
      5920: goto B5920;
      5954: goto B5954;
      5969: goto B5969;
      5992: goto B5992;
      6069: goto B6069;
      6089: goto B6089;
      6095: goto B6095;
      6108: goto B6108;
      6118: goto B6118;
    else D.Trap('invalid continuation') end;
  B5842:
    D.Reserve(9);
    v1 := D.Pool()+412;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(5855); goto B5855 end;
  B5855:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((v5>=0) and (v5<=1));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(5916); goto B5916 end else begin D.Step(5869); goto B5869 end;
  B5869:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5872:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(13),8);
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+2)] := 90;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(Int64(v6)+18);
    v8 := D.Words[D.Global(3)];
    D.ForwardWords(v7,v8,4);
    begin D.Step(5920); goto B5920 end;
  B5894:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(13),7);
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+2)] := 90;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(Int64(v6)+18);
    v8 := D.Words[D.Global(4)];
    D.ForwardWords(v7,v8,4);
    begin D.Step(5920); goto B5920 end;
  B5916:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5920:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+0)] := 65;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+20)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(Int64(v5)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v10)+1)] := 56;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+18)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+20)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.Check(Int64(v11)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    PC := 5954;
    D.Enter(19,D.Frame^);
    Exit;
  B5954:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 5969;
    D.Enter(10,D.Frame^);
    Exit;
  B5969:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (2));
    D.ForwardWords(v2,v4,4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(Int64(v5)+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := LongInt(Int64(v14) + (6));
    D.ResultWord(v15);
    D.ResultWord(3);
    PC := 5992;
    D.Enter(10,D.Frame^);
    Exit;
  B5992:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v4)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(Int64(v9)+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Check(Int64(v17)+22);
    v19 := D.ExternalWord(D.Target(13),3);
    D.ForwardWords(v18,v19,10);
    v20 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v20)+24)] := 0;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Check(Int64(v21)+26);
    D.Words[D.Check(D.Frame^+12)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    v24 := D.Words[D.Check(Int64(v23)+10)];
    v25 := LongInt(Int64(v24) + (1));
    D.Words[D.Check(Int64(v22)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+12)];
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(Int64(v27)+11)];
    v29 := LongInt(Int64(v28) + (1));
    D.Words[D.Check(Int64(v26)+1)] := v29;
    v30 := D.Words[D.Check(D.Frame^+12)];
    v31 := D.Words[D.Check(D.Frame^+10)];
    v32 := D.Words[D.Check(Int64(v31)+12)];
    v33 := LongInt(Int64(v32) - (2));
    D.Words[D.Check(Int64(v30)+2)] := v33;
    v34 := D.Words[D.Check(D.Frame^+12)];
    v35 := D.Words[D.Check(D.Frame^+10)];
    v36 := D.Words[D.Check(Int64(v35)+13)];
    v37 := LongInt(Int64(v36) - (2));
    D.Words[D.Check(Int64(v34)+3)] := v37;
    v38 := D.Words[D.Check(D.Frame^+10)];
    v39 := D.Words[D.Check(Int64(v38)+26)];
    v40 := D.Check(Int64(v39)+22);
    D.Words[D.Check(D.Frame^+6)] := v40;
    v41 := D.Words[D.Check(D.Frame^+10)];
    v42 := D.Words[D.Check(Int64(v41)+27)];
    D.Words[D.Check(D.Frame^+7)] := v42;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 15;
    begin D.Step(6069); goto B6069 end;
  B6069:
    v1 := D.ExternalWord(D.Target(13),2);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(Int64(v2)+22);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+29)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 6089;
    D.Invoke(D.Target(4),8);
    Exit;
  B6089:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6095;
    D.Enter(18,D.Frame^);
    Exit;
  B6095:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+22);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(6069); goto B6069 end else begin D.Step(6108); goto B6108 end;
  B6108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5855); goto B5855 end else begin D.Step(6118); goto B6118 end;
  B6118:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B6119, B6170, B6192, B6210, B6231, B6262, B6276, B6297, B6311, B6332, B6346, B6367, B6381;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      6119: goto B6119;
      6170: goto B6170;
      6192: goto B6192;
      6210: goto B6210;
      6231: goto B6231;
      6262: goto B6262;
      6276: goto B6276;
      6297: goto B6297;
      6311: goto B6311;
      6332: goto B6332;
      6346: goto B6346;
      6367: goto B6367;
      6381: goto B6381;
    else D.Trap('invalid continuation') end;
  B6119:
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := D.ExternalWord(D.Target(9),11);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v5)+0)] := 3;
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Global(21)];
    v8 := D.ExternalWord(D.Target(13),5);
    D.ForwardWords(v7,v8,4);
    v9 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v9)+2)] := 67;
    v10 := D.Words[D.Global(24)];
    v11 := D.Words[D.Global(21)];
    D.ForwardWords(v10,v11,4);
    v12 := D.Words[D.Global(24)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Global(24)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) + (v15));
    D.Words[D.Check(Int64(v12)+0)] := v16;
    v17 := D.Words[D.Global(24)];
    D.ResultWord(v17);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6170;
    D.Invoke(D.Target(13),1);
    Exit;
  B6170:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Global(24)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(27)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(27)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v3)+0)] := v7;
    v8 := D.Words[D.Global(27)];
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6192;
    D.Invoke(D.Target(13),1);
    Exit;
  B6192:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(27)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v3)+0)] := v7;
    v8 := D.Words[D.Global(2)];
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6210;
    D.Invoke(D.Target(13),1);
    Exit;
  B6210:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Global(2)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(29)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v3)+0)] := v7;
    v8 := D.Words[D.Global(29)];
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6231;
    D.Invoke(D.Target(13),1);
    Exit;
  B6231:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(29)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v3)+0)] := v7;
    v8 := D.Words[D.Global(21)];
    D.Store(v8);
    D.ResultWord(67);
    D.SaveValues();
    v9 := D.ExternalWord(D.Target(9),18);
    v10 := D.Pool()+414;
    v11 := -(1);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 6262;
    D.Invoke(D.Target(4),24);
    Exit;
  B6262:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.Pool()+416;
    v7 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 6276;
    D.Invoke(D.Target(13),2);
    Exit;
  B6276:
    D.Release(1);
    v1 := D.Words[D.Global(24)];
    D.Store(v1);
    D.ResultWord(67);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(9),18);
    v3 := D.Pool()+418;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6297;
    D.Invoke(D.Target(4),24);
    Exit;
  B6297:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.Pool()+420;
    v7 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 6311;
    D.Invoke(D.Target(13),2);
    Exit;
  B6311:
    D.Release(1);
    v1 := D.Words[D.Global(27)];
    D.Store(v1);
    D.ResultWord(67);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(9),18);
    v3 := D.Pool()+422;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6332;
    D.Invoke(D.Target(4),24);
    Exit;
  B6332:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.Pool()+424;
    v7 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 6346;
    D.Invoke(D.Target(13),2);
    Exit;
  B6346:
    D.Release(1);
    v1 := D.Words[D.Global(29)];
    D.Store(v1);
    D.ResultWord(67);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(9),18);
    v3 := D.Pool()+426;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6367;
    D.Invoke(D.Target(4),24);
    Exit;
  B6367:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.Pool()+428;
    v7 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 6381;
    D.Invoke(D.Target(13),2);
    Exit;
  B6381:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    v2 := D.ExternalWord(D.Target(13),5);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(13),5);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(Int64(v1)+2)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B6398, B6443, B6453, B6467, B6478, B6492, B6503, B6517, B6528, B6562, B6572, B6586, B6597, B6611, B6622, B6636, B6647, B6681, B6691, B6705, B6716, B6730, B6741, B6755, B6766, B6808, B6818, B6832, B6843, B6857, B6868, B6882, B6893, B6907, B6918, B6932, B6943, B6995, B7005, B7052, B7060, B7064, B7078, B7089, B7103, B7114, B7135, B7146, B7168, B7179, B7201, B7212, B7234, B7245, B7259, B7270;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6398: goto B6398;
      6443: goto B6443;
      6453: goto B6453;
      6467: goto B6467;
      6478: goto B6478;
      6492: goto B6492;
      6503: goto B6503;
      6517: goto B6517;
      6528: goto B6528;
      6562: goto B6562;
      6572: goto B6572;
      6586: goto B6586;
      6597: goto B6597;
      6611: goto B6611;
      6622: goto B6622;
      6636: goto B6636;
      6647: goto B6647;
      6681: goto B6681;
      6691: goto B6691;
      6705: goto B6705;
      6716: goto B6716;
      6730: goto B6730;
      6741: goto B6741;
      6755: goto B6755;
      6766: goto B6766;
      6808: goto B6808;
      6818: goto B6818;
      6832: goto B6832;
      6843: goto B6843;
      6857: goto B6857;
      6868: goto B6868;
      6882: goto B6882;
      6893: goto B6893;
      6907: goto B6907;
      6918: goto B6918;
      6932: goto B6932;
      6943: goto B6943;
      6995: goto B6995;
      7005: goto B7005;
      7052: goto B7052;
      7060: goto B7060;
      7064: goto B7064;
      7078: goto B7078;
      7089: goto B7089;
      7103: goto B7103;
      7114: goto B7114;
      7135: goto B7135;
      7146: goto B7146;
      7168: goto B7168;
      7179: goto B7179;
      7201: goto B7201;
      7212: goto B7212;
      7234: goto B7234;
      7245: goto B7245;
      7259: goto B7259;
      7270: goto B7270;
    else D.Trap('invalid continuation') end;
  B6398:
    D.Reserve(3);
    v1 := D.ExternalWord(D.Target(13),5);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (60));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(13),5);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Reserve(5);
    v7 := D.Global(20);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+2)] := v9;
    D.Words[D.Check(Int64(v6)+3)] := 80;
    D.Words[D.Check(Int64(v6)+4)] := 60;
    v10 := D.Pool()+430;
    v11 := -(1);
    D.ResultWord(15);
    D.ResultWord(v10);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 6443;
    D.Invoke(D.Target(9),40);
    Exit;
  B6443:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6453;
    D.Enter(32,D.Frame^);
    Exit;
  B6453:
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Pool()+432;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6467;
    D.Invoke(D.Target(9),42);
    Exit;
  B6467:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(114);
    D.ResultWord(1);
    PC := 6478;
    D.Invoke(D.Target(9),44);
    Exit;
  B6478:
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Pool()+434;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6492;
    D.Invoke(D.Target(9),42);
    Exit;
  B6492:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(115);
    D.ResultWord(1);
    PC := 6503;
    D.Invoke(D.Target(9),44);
    Exit;
  B6503:
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Pool()+436;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6517;
    D.Invoke(D.Target(9),42);
    Exit;
  B6517:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(97);
    D.ResultWord(1);
    PC := 6528;
    D.Invoke(D.Target(9),44);
    Exit;
  B6528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+67);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(5);
    v4 := D.Global(23);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    D.Words[D.Check(Int64(v3)+3)] := 80;
    D.Words[D.Check(Int64(v3)+4)] := 60;
    v7 := D.Pool()+439;
    v8 := -(1);
    D.ResultWord(15);
    D.ResultWord(v7);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 6562;
    D.Invoke(D.Target(9),40);
    Exit;
  B6562:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6572;
    D.Enter(32,D.Frame^);
    Exit;
  B6572:
    v1 := D.Words[D.Global(23)];
    D.Store(v1);
    v2 := D.Pool()+441;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6586;
    D.Invoke(D.Target(9),42);
    Exit;
  B6586:
    D.Release(1);
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(99);
    D.ResultWord(1);
    PC := 6597;
    D.Invoke(D.Target(9),44);
    Exit;
  B6597:
    v1 := D.Words[D.Global(23)];
    D.Store(v1);
    v2 := D.Pool()+443;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6611;
    D.Invoke(D.Target(9),42);
    Exit;
  B6611:
    D.Release(1);
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(97);
    D.ResultWord(1);
    PC := 6622;
    D.Invoke(D.Target(9),44);
    Exit;
  B6622:
    v1 := D.Words[D.Global(23)];
    D.Store(v1);
    v2 := D.Pool()+446;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6636;
    D.Invoke(D.Target(9),42);
    Exit;
  B6636:
    D.Release(1);
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 6647;
    D.Invoke(D.Target(9),44);
    Exit;
  B6647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+67);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(5);
    v4 := D.Global(26);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    D.Words[D.Check(Int64(v3)+3)] := 80;
    D.Words[D.Check(Int64(v3)+4)] := 60;
    v7 := D.Pool()+448;
    v8 := -(1);
    D.ResultWord(15);
    D.ResultWord(v7);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 6681;
    D.Invoke(D.Target(9),40);
    Exit;
  B6681:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6691;
    D.Enter(32,D.Frame^);
    Exit;
  B6691:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Pool()+451;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6705;
    D.Invoke(D.Target(9),42);
    Exit;
  B6705:
    D.Release(1);
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(115);
    D.ResultWord(1);
    PC := 6716;
    D.Invoke(D.Target(9),44);
    Exit;
  B6716:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Pool()+453;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6730;
    D.Invoke(D.Target(9),42);
    Exit;
  B6730:
    D.Release(1);
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(116);
    D.ResultWord(1);
    PC := 6741;
    D.Invoke(D.Target(9),44);
    Exit;
  B6741:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Pool()+456;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6755;
    D.Invoke(D.Target(9),42);
    Exit;
  B6755:
    D.Release(1);
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(112);
    D.ResultWord(1);
    PC := 6766;
    D.Invoke(D.Target(9),44);
    Exit;
  B6766:
    v1 := D.ExternalWord(D.Target(13),5);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (80));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(Int64(v4)+134);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Reserve(5);
    v7 := D.Global(28);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+2)] := v9;
    D.Words[D.Check(Int64(v6)+3)] := 56;
    D.Words[D.Check(Int64(v6)+4)] := 80;
    v10 := D.Pool()+459;
    v11 := -(1);
    D.ResultWord(15);
    D.ResultWord(v10);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 6808;
    D.Invoke(D.Target(9),40);
    Exit;
  B6808:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6818;
    D.Enter(32,D.Frame^);
    Exit;
  B6818:
    v1 := D.Words[D.Global(28)];
    D.Store(v1);
    v2 := D.Pool()+461;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6832;
    D.Invoke(D.Target(9),42);
    Exit;
  B6832:
    D.Release(1);
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(48);
    D.ResultWord(0);
    PC := 6843;
    D.Invoke(D.Target(9),44);
    Exit;
  B6843:
    v1 := D.Words[D.Global(28)];
    D.Store(v1);
    v2 := D.Pool()+463;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6857;
    D.Invoke(D.Target(9),42);
    Exit;
  B6857:
    D.Release(1);
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(49);
    D.ResultWord(0);
    PC := 6868;
    D.Invoke(D.Target(9),44);
    Exit;
  B6868:
    v1 := D.Words[D.Global(28)];
    D.Store(v1);
    v2 := D.Pool()+465;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6882;
    D.Invoke(D.Target(9),42);
    Exit;
  B6882:
    D.Release(1);
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(50);
    D.ResultWord(0);
    PC := 6893;
    D.Invoke(D.Target(9),44);
    Exit;
  B6893:
    v1 := D.Words[D.Global(28)];
    D.Store(v1);
    v2 := D.Pool()+467;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6907;
    D.Invoke(D.Target(9),42);
    Exit;
  B6907:
    D.Release(1);
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(51);
    D.ResultWord(0);
    PC := 6918;
    D.Invoke(D.Target(9),44);
    Exit;
  B6918:
    v1 := D.Words[D.Global(28)];
    D.Store(v1);
    v2 := D.Pool()+469;
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6932;
    D.Invoke(D.Target(9),42);
    Exit;
  B6932:
    D.Release(1);
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(52);
    D.ResultWord(0);
    PC := 6943;
    D.Invoke(D.Target(9),44);
    Exit;
  B6943:
    v1 := D.ExternalWord(D.Target(13),5);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (80));
    v4 := LongInt(Int64(v3) - (200));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.ExternalWord(D.Target(13),5);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Check(Int64(v6)+32);
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Reserve(6);
    v9 := D.Global(25);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+2)] := v11;
    D.Words[D.Check(Int64(v8)+3)] := 150;
    D.Words[D.Check(Int64(v8)+4)] := 200;
    D.Words[D.Check(Int64(v8)+5)] := 15;
    v12 := D.Pool()+471;
    v13 := D.Pool()+472;
    D.ResultWord(v12);
    D.ResultWord(1);
    D.ResultWord(v13);
    D.ResultWord(10);
    D.ResultWord(3);
    PC := 6995;
    D.Invoke(D.Target(9),52);
    Exit;
  B6995:
    D.Release(6);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7005;
    D.Enter(32,D.Frame^);
    Exit;
  B7005:
    v1 := D.ExternalWord(D.Target(13),5);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (150));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.ExternalWord(D.Target(13),5);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(Int64(v5)+67);
    v7 := D.Check(Int64(v6)+32);
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Reserve(5);
    v9 := D.Global(22);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+2)] := v11;
    D.Words[D.Check(Int64(v8)+3)] := 103;
    D.Words[D.Check(Int64(v8)+4)] := 105;
    v12 := D.Pool()+475;
    v13 := -(1);
    D.ResultWord(15);
    D.ResultWord(v12);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v13);
    PC := 7052;
    D.Invoke(D.Target(9),40);
    Exit;
  B7052:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7064); goto B7064 end else begin D.Step(7060); goto B7060 end;
  B7060:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B7064:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+476;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7078;
    D.Invoke(D.Target(9),42);
    Exit;
  B7078:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(112);
    D.ResultWord(1);
    PC := 7089;
    D.Invoke(D.Target(9),44);
    Exit;
  B7089:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+480;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7103;
    D.Invoke(D.Target(9),42);
    Exit;
  B7103:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(110);
    D.ResultWord(1);
    PC := 7114;
    D.Invoke(D.Target(9),44);
    Exit;
  B7114:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(22)];
    D.Store(v2);
    v3 := D.Pool()+482;
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 7135;
    D.Invoke(D.Target(9),42);
    Exit;
  B7135:
    D.Release(2);
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(102);
    D.ResultWord(1);
    PC := 7146;
    D.Invoke(D.Target(9),44);
    Exit;
  B7146:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(22)];
    D.Store(v2);
    v3 := D.Pool()+486;
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(11);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 255;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 7168;
    D.Invoke(D.Target(9),42);
    Exit;
  B7168:
    D.Release(2);
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(108);
    D.ResultWord(1);
    PC := 7179;
    D.Invoke(D.Target(9),44);
    Exit;
  B7179:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(22)];
    D.Store(v2);
    v3 := D.Pool()+489;
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 32;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 7201;
    D.Invoke(D.Target(9),42);
    Exit;
  B7201:
    D.Release(2);
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(119);
    D.ResultWord(1);
    PC := 7212;
    D.Invoke(D.Target(9),44);
    Exit;
  B7212:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(22)];
    D.Store(v2);
    v3 := D.Pool()+493;
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(13);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 32;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 7234;
    D.Invoke(D.Target(9),42);
    Exit;
  B7234:
    D.Release(2);
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(104);
    D.ResultWord(1);
    PC := 7245;
    D.Invoke(D.Target(9),44);
    Exit;
  B7245:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Pool()+497;
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7259;
    D.Invoke(D.Target(9),42);
    Exit;
  B7259:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(101);
    D.ResultWord(1);
    PC := 7270;
    D.Invoke(D.Target(9),44);
    Exit;
  B7270:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7271, B7304, B7306, B7308, B7310, B7317, B7319;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7271: goto B7271;
      7304: goto B7304;
      7306: goto B7306;
      7308: goto B7308;
      7310: goto B7310;
      7317: goto B7317;
      7319: goto B7319;
    else D.Trap('invalid continuation') end;
  B7271:
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(22)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(28)] := 2147483520;
    D.Words[D.Global(7)] := 1;
    D.Words[D.Global(8)] := 1;
    v1 := D.Words[D.Global(13)];
    v2 := D.Pool()+500;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    PC := 7304;
    D.Enter(35,D.Frame^);
    Exit;
  B7304:
    PC := 7306;
    D.Enter(33,D.Frame^);
    Exit;
  B7306:
    PC := 7308;
    D.Enter(36,D.Frame^);
    Exit;
  B7308:
    PC := 7310;
    D.Enter(34,D.Frame^);
    Exit;
  B7310:
    v1 := D.ExternalWord(D.Target(17),3);
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(7319); goto B7319 end else begin D.Step(7317); goto B7317 end;
  B7317:
    PC := 7319;
    D.Enter(24,D.Frame^);
    Exit;
  B7319:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    148..166: Routine6;
    167..219: Routine7;
    221..371: Routine8;
    375..397: Routine9;
    400..494: Routine11;
    497..544: Routine10;
    545..712: Routine12;
    713..946: Routine13;
    949..1053: Routine14;
    1056..1589: Routine15;
    1591..1655: Routine16;
    1656..1727: Routine4;
    1731..1800: Routine17;
    1803..2047: Routine18;
    2048..2159: Routine19;
    2160..2257: Routine21;
    2258..2336: Routine20;
    2337..2435: Routine22;
    2436..2504: Routine5;
    2507..2716: Routine2;
    2720..3044: Routine23;
    3047..3304: Routine3;
    3305..3494: Routine24;
    3495..3552: Routine25;
    3553..3659: Routine26;
    3662..3833: Routine27;
    3836..4678: Routine28;
    4679..4885: Routine29;
    4886..5205: Routine30;
    5206..5282: Routine31;
    5283..5721: Routine1;
    5736..5758: Routine1_1;
    5761..5773: Routine32;
    5774..5774: Routine33;
    5842..6118: Routine34;
    6119..6381: Routine35;
    6398..7270: Routine36;
    7271..7319: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
