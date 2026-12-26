unit ExAot716_adaLex;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ada/adaLex.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init716(var Image: TCodeModule);
procedure Run716(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init716(var Image: TCodeModule);
  const DataBytes: array[0..1619] of Byte = (
    97,100,97,76,101,120,0,0,91,37,53,100,58,37,51,36,100,32,93,32,37,115,46,92,110,0,0,0,37,115,92,110,
    37,115,92,110,0,0,0,0,42,42,42,42,42,32,67,111,109,112,105,108,97,116,105,111,110,32,97,98,111,114,116,101,
    100,32,42,42,42,42,42,92,110,0,0,0,211,204,201,219,203,207,205,32,196,204,201,206,206,217,202,32,201,196,197,206,
    212,201,198,201,203,193,212,207,210,37,46,0,212,193,203,207,197,32,201,211,208,207,204,216,218,207,215,193,206,201,197,32,
    208,207,196,222,197,210,203,201,215,193,206,201,209,32,206,197,32,196,207,208,213,211,212,201,205,207,0,0,65,66,79,82,
    84,0,0,0,65,66,83,0,65,67,67,69,80,84,0,0,65,67,67,69,83,83,0,0,65,76,76,0,65,78,68,0,
    65,82,82,65,89,0,0,0,65,84,0,0,66,69,71,73,78,0,0,0,66,79,68,89,0,0,0,0,67,65,83,69,
    0,0,0,0,67,79,78,83,84,65,78,84,0,0,0,0,68,69,67,76,65,82,69,0,68,69,76,65,89,0,0,0,
    68,69,76,84,65,0,0,0,68,73,71,73,84,83,0,0,68,79,0,0,69,76,83,69,0,0,0,0,69,76,83,73,
    70,0,0,0,69,78,68,0,69,78,84,82,89,0,0,0,69,88,67,69,80,84,73,79,78,0,0,0,69,88,73,84,
    0,0,0,0,70,79,82,0,70,85,78,67,84,73,79,78,0,0,0,0,71,69,78,69,82,73,67,0,71,79,84,79,
    0,0,0,0,73,70,0,0,73,78,0,0,73,83,0,0,76,73,77,73,84,69,68,0,76,79,79,80,0,0,0,0,
    77,79,68,0,78,69,87,0,78,79,84,0,78,85,76,76,0,0,0,0,79,70,0,0,79,82,0,0,79,84,72,69,
    82,83,0,0,79,85,84,0,80,65,67,75,65,71,69,0,80,82,65,71,77,65,0,0,80,82,73,86,65,84,69,0,
    80,82,79,67,69,68,85,82,69,0,0,0,82,65,73,83,69,0,0,0,82,65,78,71,69,0,0,0,82,69,67,79,
    82,68,0,0,82,69,77,0,82,69,78,65,77,69,83,0,82,69,84,85,82,78,0,0,82,69,86,69,82,83,69,0,
    83,69,76,69,67,84,0,0,83,69,80,65,82,65,84,69,0,0,0,0,83,85,66,84,89,80,69,0,84,65,83,75,
    0,0,0,0,84,69,82,77,73,78,65,84,69,0,0,0,84,72,69,78,0,0,0,0,84,89,80,69,0,0,0,0,
    85,83,69,0,87,72,69,78,0,0,0,0,87,72,73,76,69,0,0,0,87,73,84,72,0,0,0,0,88,79,82,0,
    19,3,0,0,108,3,0,0,131,3,0,0,154,3,0,0,210,3,0,0,21,4,0,0,44,4,0,0,222,5,0,0,
    67,4,0,0,222,5,0,0,222,5,0,0,110,4,0,0,133,4,0,0,145,4,0,0,179,4,0,0,224,4,0,0,
    222,5,0,0,12,5,0,0,89,5,0,0,122,5,0,0,166,5,0,0,222,5,0,0,177,5,0,0,210,5,0,0,
    100,105,103,105,116,32,101,120,112,101,99,116,101,100,0,0,100,105,103,105,116,32,101,120,112,101,99,116,101,100,0,0,
    116,111,111,32,108,97,114,103,101,32,101,120,112,111,110,101,110,116,0,0,34,37,99,34,32,101,120,112,101,99,116,101,
    100,0,0,0,34,37,99,34,32,101,120,112,101,99,116,101,100,0,0,0,196,207,208,213,211,212,201,205,217,32,207,211,
    206,207,215,193,206,201,209,32,207,212,32,50,32,196,207,32,49,54,0,0,105,110,118,97,108,105,100,32,110,117,109,98,
    101,114,0,0,206,197,218,193,203,210,217,212,193,209,32,211,212,210,207,203,193,0,0,0,211,204,201,219,203,207,205,32,
    196,204,201,206,206,193,209,32,211,212,210,207,203,193,0,0,211,212,210,193,206,206,217,202,32,211,201,205,215,207,204,216,
    206,217,202,32,204,201,212,197,210,193,204,0,211,212,210,193,206,206,217,202,32,211,201,205,215,207,204,216,206,217,202,32,
    204,201,212,197,210,193,204,0,206,197,196,207,208,213,211,212,201,205,217,202,32,211,201,205,215,207,204,58,32,37,36,50,
    104,104,0,0,129,13,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,160,13,0,0,
    139,13,0,0,96,14,0,0,96,14,0,0,146,13,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,
    96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,
    96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,153,13,0,0,96,14,0,0,132,13,0,0,62,14,0,0,
    77,14,0,0,96,14,0,0,96,14,0,0,77,14,0,0,167,13,0,0,83,14,0,0,170,13,0,0,173,13,0,0,
    176,13,0,0,189,13,0,0,192,13,0,0,195,13,0,0,207,13,0,0,220,13,0,0,71,14,0,0,71,14,0,0,
    71,14,0,0,71,14,0,0,71,14,0,0,71,14,0,0,71,14,0,0,71,14,0,0,71,14,0,0,71,14,0,0,
    233,13,0,0,246,13,0,0,250,13,0,0,23,14,0,0,37,14,0,0,96,14,0,0,96,14,0,0,66,14,0,0,
    66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,
    66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,
    66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,
    66,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,96,14,0,0,66,14,0,0,
    66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,
    66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,
    66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,66,14,0,0,
    66,14,0,0,96,14,0,0,62,14,0,0,50,14,0,0,54,14,0,0,11,14,0,0,7,14,0,0,15,14,0,0,
    158,14,0,0,118,14,0,0,144,14,0,0,226,1,0,0,191,0,0,0,135,0,0,0,124,0,0,0,137,0,0,0,
    209,1,0,0,110,2,0,0,226,5,0,0,240,5,0,0,254,5,0,0,69,6,0,0,78,6,0,0,87,6,0,0,
    218,6,0,0,212,7,0,0,255,7,0,0,55,8,0,0,11,9,0,0,28,12,0,0,14,10,0,0,86,10,0,0,
    158,10,0,0,212,10,0,0,86,11,0,0,132,12,0,0,167,12,0,0,30,13,0,0,101,13,0,0,13,0,0,0,
    126,0,0,0,12,0,0,0,65,0,0,0,6,0,0,0,65,0,0,0);

  begin with Image do begin
    Name := 'adaLex'; Path := Name+'.pas';
    Pool := 368; Procs := 31; Code := Procs;
    Multi := 3; Extra := 256;
    Globals := 22; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 545;
    Imports[2].Target := 32;
    Imports[3].Target := 846;
    Imports[4].Target := 847;
    Imports[5].Target := 546;
  end end;

procedure Run716(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B124, B133;
  var v1, v2: LongInt;
  begin
    case PC of
      124: goto B124;
      133: goto B133;
    else D.Trap('invalid continuation') end;
  B124:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(7)] := v1;
    v2 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(9)] := v2;
    PC := 133;
    D.Invoke(D.Target(5),1);
    Exit;
  B133:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B135;
  var v1: LongInt;
  begin
    case PC of
      135: goto B135;
    else D.Trap('invalid continuation') end;
  B135:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B137, B138, B148, B153, B158, B165, B178, B179, B181;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      137: goto B137;
      138: goto B138;
      148: goto B148;
      153: goto B153;
      158: goto B158;
      165: goto B165;
      178: goto B178;
      179: goto B179;
      181: goto B181;
    else D.Trap('invalid continuation') end;
  B137:
    PC := 138;
    D.Enter(6,D.Frame^);
    Exit;
  B138:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+6)] := 0;
    begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 10);
    if v2=0 then begin D.Step(181); goto B181 end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(181); goto B181 end else begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 79);
    if v3=0 then begin D.Step(178); goto B178 end else begin D.Step(165); goto B165 end;
  B165:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>79) then D.Trap('range');
    v5 := D.Words[D.Global(7)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (6));
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(178); goto B178 end;
  B178:
    PC := 179;
    D.Enter(6,D.Frame^);
    Exit;
  B179:
    begin D.Step(148); goto B148 end;
  B181:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B191, B193, B209, B210, B212, B219, B240, B288, B293, B298, B302, B303, B308, B309, B323, B326, B328, B333, B350, B355, B360, B374, B377, B379, B415, B423, B431, B436, B450, B457, B460, B462;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      191: goto B191;
      193: goto B193;
      209: goto B209;
      210: goto B210;
      212: goto B212;
      219: goto B219;
      240: goto B240;
      288: goto B288;
      293: goto B293;
      298: goto B298;
      302: goto B302;
      303: goto B303;
      308: goto B308;
      309: goto B309;
      323: goto B323;
      326: goto B326;
      328: goto B328;
      333: goto B333;
      350: goto B350;
      355: goto B355;
      360: goto B360;
      374: goto B374;
      377: goto B377;
      379: goto B379;
      415: goto B415;
      423: goto B423;
      431: goto B431;
      436: goto B436;
      450: goto B450;
      457: goto B457;
      460: goto B460;
      462: goto B462;
    else D.Trap('invalid continuation') end;
  B191:
    D.Reserve(10);
    begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(210); goto B210 end else begin D.Step(209); goto B209 end;
  B209:
    D.ReturnFrame();
    Exit;
  B210:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(14)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(298); goto B298 end else begin D.Step(219); goto B219 end;
  B219:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*21);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    if (v7<0) or (v7>5) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*21);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v5 < v9);
    if v10=0 then begin D.Step(293); goto B293 end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    if (v4<0) or (v4>5) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*21);
    D.ForwardWords(v1,v5,21);
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (1));
    if (v8<0) or (v8>5) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v8)*21);
    v10 := D.Words[D.Global(13)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    if (v11<0) or (v11>5) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*21);
    D.ForwardWords(v9,v12,21);
    v13 := D.Words[D.Global(13)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    if (v14<0) or (v14>5) then D.Trap('range');
    v15 := D.Check(Int64(v13)+Int64(v14)*21);
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v15,v16,21);
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := Ord(v17 > 0);
    if v18=0 then begin D.Step(212); goto B212 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(212); goto B212 end;
  B293:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(212); goto B212 end;
  B298:
    D.ResultWord(0);
    PC := 302;
    D.Invoke(D.Target(5),2);
    Exit;
  B302:
    PC := 303;
    D.Enter(6,D.Frame^);
    Exit;
  B303:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(308); goto B308 end;
  B308:
    PC := 309;
    D.Enter(7,D.Frame^);
    Exit;
  B309:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := Ord(v4 <= v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(326); goto B326 end end else begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Argument();
    if v1=0 then begin D.Step(308); goto B308 end else begin D.Step(328); goto B328 end;
  B328:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 79;
    begin D.Step(333); goto B333 end;
  B333:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(45);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(333); goto B333 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,79)] := Byte(0);
    begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(436); goto B436 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := Ord(v4 <= v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(377); goto B377 end end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Argument();
    if v1=0 then begin D.Step(436); goto B436 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Pool()+2;
    v8 := D.Reserve(0);
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v10);
    v11 := D.Words[D.Global(13)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    if (v12<0) or (v12>5) then D.Trap('range');
    v13 := D.Check(Int64(v11)+Int64(v12)*21);
    v14 := LongInt(Int64(v13) + (1));
    D.Store(v14);
    D.ResultWord(v7);
    D.ResultWord(17);
    D.ResultWord(v8);
    D.ResultWord(2);
    PC := 415;
    D.Invoke(D.Target(2),1);
    Exit;
  B415:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 79);
    if v2=0 then begin D.Step(431); goto B431 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(94);
    begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(355); goto B355 end;
  B436:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 450;
    D.Invoke(D.Target(2),1);
    Exit;
  B450:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(460); goto B460 end end else begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Argument();
    if v1=0 then begin D.Step(308); goto B308 end else begin D.Step(462); goto B462 end;
  B462:
    D.Words[D.Global(14)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B465, B466, B477, B481;
  var v1, v2: LongInt;
  begin
    case PC of
      465: goto B465;
      466: goto B466;
      477: goto B477;
      481: goto B481;
    else D.Trap('invalid continuation') end;
  B465:
    PC := 466;
    D.Enter(4,D.Frame^);
    Exit;
  B466:
    v1 := D.Pool()+10;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 477;
    D.Invoke(D.Target(2),1);
    Exit;
  B477:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B481:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B482, B494, B495, B501, B506, B513, B519, B529, B534, B546, B553, B567, B572, B612, B620, B621;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      482: goto B482;
      494: goto B494;
      495: goto B495;
      501: goto B501;
      506: goto B506;
      513: goto B513;
      519: goto B519;
      529: goto B529;
      534: goto B534;
      546: goto B546;
      553: goto B553;
      567: goto B567;
      572: goto B572;
      612: goto B612;
      620: goto B620;
      621: goto B621;
    else D.Trap('invalid continuation') end;
  B482:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v2 > 5);
    if v3=0 then begin D.Step(495); goto B495 end else begin D.Step(494); goto B494 end;
  B494:
    PC := 495;
    D.Enter(8,D.Frame^);
    Exit;
  B495:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(572); goto B572 end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(572); goto B572 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(567); goto B567 end else begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 37);
    if v5=0 then begin D.Step(553); goto B553 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(553); goto B553 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 46);
    if v6=0 then begin D.Step(553); goto B553 end else begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(567); goto B567 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(567); goto B567 end;
  B567:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(501); goto B501 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(14)];
    if (v4<0) or (v4>5) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*21);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Reserve(2);
    v8 := D.Words[D.Global(13)];
    v9 := D.Words[D.Global(14)];
    if (v9<0) or (v9>5) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*21);
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v7)+1)] := v11;
    D.Words[D.Check(Int64(v7)+0)] := 79;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(255);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 612;
    D.Invoke(D.Target(3),1);
    Exit;
  B612:
    D.Release(2);
    v1 := D.Global(14);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=0 then begin D.Step(621); goto B621 end else begin D.Step(620); goto B620 end;
  B620:
    PC := 621;
    D.Enter(8,D.Frame^);
    Exit;
  B621:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B622, B632, B638, B644, B651, B653, B659, B669, B685, B691, B695, B697, B701, B705, B710, B716, B720, B722, B728, B732, B733, B737, B751, B761, B764, B767, B769, B771, B784, B787, B795, B798, B806, B809, B817, B820, B828, B831, B839, B842, B850, B853, B861, B864, B873, B876, B884, B887, B896, B899, B907, B910, B919, B922, B930, B933, B941, B944, B952, B955, B963, B966, B975, B978, B986, B989, B997, B1000, B1008, B1011, B1019, B1022, B1030, B1033, B1042, B1045, B1053, B1056, B1065, B1068, B1076, B1079, B1088, B1091, B1098, B1100, B1108, B1111, B1119, B1122, B1131, B1134, B1142, B1145, B1154, B1157;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      622: goto B622;
      632: goto B632;
      638: goto B638;
      644: goto B644;
      651: goto B651;
      653: goto B653;
      659: goto B659;
      669: goto B669;
      685: goto B685;
      691: goto B691;
      695: goto B695;
      697: goto B697;
      701: goto B701;
      705: goto B705;
      710: goto B710;
      716: goto B716;
      720: goto B720;
      722: goto B722;
      728: goto B728;
      732: goto B732;
      733: goto B733;
      737: goto B737;
      751: goto B751;
      761: goto B761;
      764: goto B764;
      767: goto B767;
      769: goto B769;
      771: goto B771;
      784: goto B784;
      787: goto B787;
      795: goto B795;
      798: goto B798;
      806: goto B806;
      809: goto B809;
      817: goto B817;
      820: goto B820;
      828: goto B828;
      831: goto B831;
      839: goto B839;
      842: goto B842;
      850: goto B850;
      853: goto B853;
      861: goto B861;
      864: goto B864;
      873: goto B873;
      876: goto B876;
      884: goto B884;
      887: goto B887;
      896: goto B896;
      899: goto B899;
      907: goto B907;
      910: goto B910;
      919: goto B919;
      922: goto B922;
      930: goto B930;
      933: goto B933;
      941: goto B941;
      944: goto B944;
      952: goto B952;
      955: goto B955;
      963: goto B963;
      966: goto B966;
      975: goto B975;
      978: goto B978;
      986: goto B986;
      989: goto B989;
      997: goto B997;
      1000: goto B1000;
      1008: goto B1008;
      1011: goto B1011;
      1019: goto B1019;
      1022: goto B1022;
      1030: goto B1030;
      1033: goto B1033;
      1042: goto B1042;
      1045: goto B1045;
      1053: goto B1053;
      1056: goto B1056;
      1065: goto B1065;
      1068: goto B1068;
      1076: goto B1076;
      1079: goto B1079;
      1088: goto B1088;
      1091: goto B1091;
      1098: goto B1098;
      1100: goto B1100;
      1108: goto B1108;
      1111: goto B1111;
      1119: goto B1119;
      1122: goto B1122;
      1131: goto B1131;
      1134: goto B1134;
      1142: goto B1142;
      1145: goto B1145;
      1154: goto B1154;
      1157: goto B1157;
    else D.Trap('invalid continuation') end;
  B622:
    D.Reserve(6);
    v1 := D.Pool()+152;
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.Step(651); goto B651 end else begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 122);
    if v2=0 then begin D.Step(651); goto B651 end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (32));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(653); goto B653 end;
  B651:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 255);
    if v2=0 then begin D.Step(669); goto B669 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+19;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 669;
    D.Enter(3,D.Frame^);
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 95);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],1);
    PC := 685;
    D.Enter(6,D.Frame^);
    Exit;
  B685:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(695); goto B695 end end else begin D.Step(691); goto B691 end;
  B691:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(695); goto B695 end;
  B695:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(701); goto B701 end end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 95);
    D.ResultWord(v2);
    begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(710); goto B710 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(733); goto B733 end;
  B710:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(720); goto B720 end end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(732); goto B732 end end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(732); goto B732 end end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(632); goto B632 end else begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+64)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=0 then begin D.Step(761); goto B761 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Global(9)];
    v2 := D.Pool()+27;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(46);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 761;
    D.Enter(3,D.Frame^);
    Exit;
  B761:
    v1 := D.Words[D.Global(11)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(767); goto B767 end end else begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Argument();
    if v1=0 then begin D.Step(771); goto B771 end else begin D.Step(769); goto B769 end;
  B769:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B771:
    v1 := D.Words[D.Global(12)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) - (65));
    v4 := Ord((v3>=0) and (v3<=23));
    D.ResultWord(v3);
    if v4=0 then begin PC := 1501; Exit end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B787:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+39;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(798); goto B798 end else begin D.Step(795); goto B795 end;
  B795:
    D.ResultWord(31);
    D.ReturnFrame();
    Exit;
  B798:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+41;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(809); goto B809 end else begin D.Step(806); goto B806 end;
  B806:
    D.ResultWord(32);
    D.ReturnFrame();
    Exit;
  B809:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+42;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(820); goto B820 end else begin D.Step(817); goto B817 end;
  B817:
    D.ResultWord(33);
    D.ReturnFrame();
    Exit;
  B820:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+44;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(831); goto B831 end else begin D.Step(828); goto B828 end;
  B828:
    D.ResultWord(34);
    D.ReturnFrame();
    Exit;
  B831:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+46;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(842); goto B842 end else begin D.Step(839); goto B839 end;
  B839:
    D.ResultWord(35);
    D.ReturnFrame();
    Exit;
  B842:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+47;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(853); goto B853 end else begin D.Step(850); goto B850 end;
  B850:
    D.ResultWord(36);
    D.ReturnFrame();
    Exit;
  B853:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+48;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(864); goto B864 end else begin D.Step(861); goto B861 end;
  B861:
    D.ResultWord(37);
    D.ReturnFrame();
    Exit;
  B864:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+50;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin D.Step(873); goto B873 end;
  B873:
    D.ResultWord(38);
    D.ReturnFrame();
    Exit;
  B876:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+51;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(887); goto B887 end else begin D.Step(884); goto B884 end;
  B884:
    D.ResultWord(39);
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+53;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin D.Step(896); goto B896 end;
  B896:
    D.ResultWord(40);
    D.ReturnFrame();
    Exit;
  B899:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+55;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(910); goto B910 end else begin D.Step(907); goto B907 end;
  B907:
    D.ResultWord(41);
    D.ReturnFrame();
    Exit;
  B910:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+57;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin D.Step(919); goto B919 end;
  B919:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  B922:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+60;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(933); goto B933 end else begin D.Step(930); goto B930 end;
  B930:
    D.ResultWord(43);
    D.ReturnFrame();
    Exit;
  B933:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+62;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(944); goto B944 end else begin D.Step(941); goto B941 end;
  B941:
    D.ResultWord(44);
    D.ReturnFrame();
    Exit;
  B944:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+64;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(955); goto B955 end else begin D.Step(952); goto B952 end;
  B952:
    D.ResultWord(45);
    D.ReturnFrame();
    Exit;
  B955:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+66;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(966); goto B966 end else begin D.Step(963); goto B963 end;
  B963:
    D.ResultWord(46);
    D.ReturnFrame();
    Exit;
  B966:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+68;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin D.Step(975); goto B975 end;
  B975:
    D.ResultWord(47);
    D.ReturnFrame();
    Exit;
  B978:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+69;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(989); goto B989 end else begin D.Step(986); goto B986 end;
  B986:
    D.ResultWord(48);
    D.ReturnFrame();
    Exit;
  B989:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+71;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1000); goto B1000 end else begin D.Step(997); goto B997 end;
  B997:
    D.ResultWord(49);
    D.ReturnFrame();
    Exit;
  B1000:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+73;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1011); goto B1011 end else begin D.Step(1008); goto B1008 end;
  B1008:
    D.ResultWord(50);
    D.ReturnFrame();
    Exit;
  B1011:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+74;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1019); goto B1019 end;
  B1019:
    D.ResultWord(51);
    D.ReturnFrame();
    Exit;
  B1022:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+76;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1030); goto B1030 end;
  B1030:
    D.ResultWord(52);
    D.ReturnFrame();
    Exit;
  B1033:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+79;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin D.Step(1042); goto B1042 end;
  B1042:
    D.ResultWord(53);
    D.ReturnFrame();
    Exit;
  B1045:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+81;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1056); goto B1056 end else begin D.Step(1053); goto B1053 end;
  B1053:
    D.ResultWord(54);
    D.ReturnFrame();
    Exit;
  B1056:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+82;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin D.Step(1065); goto B1065 end;
  B1065:
    D.ResultWord(55);
    D.ReturnFrame();
    Exit;
  B1068:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+85;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1079); goto B1079 end else begin D.Step(1076); goto B1076 end;
  B1076:
    D.ResultWord(56);
    D.ReturnFrame();
    Exit;
  B1079:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+87;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin D.Step(1088); goto B1088 end;
  B1088:
    D.ResultWord(57);
    D.ReturnFrame();
    Exit;
  B1091:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+64)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(1100); goto B1100 end else begin D.Step(1098); goto B1098 end;
  B1098:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1100:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+89;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1108); goto B1108 end;
  B1108:
    D.ResultWord(58);
    D.ReturnFrame();
    Exit;
  B1111:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+90;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1122); goto B1122 end else begin D.Step(1119); goto B1119 end;
  B1119:
    D.ResultWord(59);
    D.ReturnFrame();
    Exit;
  B1122:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+91;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin D.Step(1131); goto B1131 end;
  B1131:
    D.ResultWord(60);
    D.ReturnFrame();
    Exit;
  B1134:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+92;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1142); goto B1142 end;
  B1142:
    D.ResultWord(61);
    D.ReturnFrame();
    Exit;
  B1145:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+94;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin D.Step(1154); goto B1154 end;
  B1154:
    D.ResultWord(62);
    D.ReturnFrame();
    Exit;
  B1157:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+96;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin PC := 1504; Exit end else begin PC := 1166; Exit end;
  end;
  procedure Routine9_1;
  label B1166, B1169, B1177, B1180, B1188, B1191, B1200, B1203, B1211, B1214, B1222, B1225, B1233, B1236, B1245, B1248, B1256, B1259, B1267, B1270, B1278, B1281, B1289, B1292, B1300, B1303, B1311, B1314, B1322, B1325, B1333, B1336, B1344, B1347, B1355, B1358, B1366, B1369, B1377, B1380, B1388, B1391, B1399, B1402, B1410, B1413, B1421, B1424, B1432, B1435, B1443, B1446, B1454, B1457, B1465, B1468, B1476, B1479, B1487, B1490, B1498, B1501, B1502, B1504;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1166: goto B1166;
      1169: goto B1169;
      1177: goto B1177;
      1180: goto B1180;
      1188: goto B1188;
      1191: goto B1191;
      1200: goto B1200;
      1203: goto B1203;
      1211: goto B1211;
      1214: goto B1214;
      1222: goto B1222;
      1225: goto B1225;
      1233: goto B1233;
      1236: goto B1236;
      1245: goto B1245;
      1248: goto B1248;
      1256: goto B1256;
      1259: goto B1259;
      1267: goto B1267;
      1270: goto B1270;
      1278: goto B1278;
      1281: goto B1281;
      1289: goto B1289;
      1292: goto B1292;
      1300: goto B1300;
      1303: goto B1303;
      1311: goto B1311;
      1314: goto B1314;
      1322: goto B1322;
      1325: goto B1325;
      1333: goto B1333;
      1336: goto B1336;
      1344: goto B1344;
      1347: goto B1347;
      1355: goto B1355;
      1358: goto B1358;
      1366: goto B1366;
      1369: goto B1369;
      1377: goto B1377;
      1380: goto B1380;
      1388: goto B1388;
      1391: goto B1391;
      1399: goto B1399;
      1402: goto B1402;
      1410: goto B1410;
      1413: goto B1413;
      1421: goto B1421;
      1424: goto B1424;
      1432: goto B1432;
      1435: goto B1435;
      1443: goto B1443;
      1446: goto B1446;
      1454: goto B1454;
      1457: goto B1457;
      1465: goto B1465;
      1468: goto B1468;
      1476: goto B1476;
      1479: goto B1479;
      1487: goto B1487;
      1490: goto B1490;
      1498: goto B1498;
      1501: goto B1501;
      1502: goto B1502;
      1504: goto B1504;
    else D.Trap('invalid continuation') end;
  B1166:
    D.ResultWord(63);
    D.ReturnFrame();
    Exit;
  B1169:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+97;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1180); goto B1180 end else begin D.Step(1177); goto B1177 end;
  B1177:
    D.ResultWord(64);
    D.ReturnFrame();
    Exit;
  B1180:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+98;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1188); goto B1188 end;
  B1188:
    D.ResultWord(65);
    D.ReturnFrame();
    Exit;
  B1191:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+99;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1200); goto B1200 end;
  B1200:
    D.ResultWord(66);
    D.ReturnFrame();
    Exit;
  B1203:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+101;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1214); goto B1214 end else begin D.Step(1211); goto B1211 end;
  B1211:
    D.ResultWord(67);
    D.ReturnFrame();
    Exit;
  B1214:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+102;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1222); goto B1222 end;
  B1222:
    D.ResultWord(68);
    D.ReturnFrame();
    Exit;
  B1225:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+103;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1233); goto B1233 end;
  B1233:
    D.ResultWord(69);
    D.ReturnFrame();
    Exit;
  B1236:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+105;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1245); goto B1245 end;
  B1245:
    D.ResultWord(70);
    D.ReturnFrame();
    Exit;
  B1248:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+106;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1256); goto B1256 end;
  B1256:
    D.ResultWord(71);
    D.ReturnFrame();
    Exit;
  B1259:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+108;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1267); goto B1267 end;
  B1267:
    D.ResultWord(72);
    D.ReturnFrame();
    Exit;
  B1270:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+110;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1278); goto B1278 end;
  B1278:
    D.ResultWord(73);
    D.ReturnFrame();
    Exit;
  B1281:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+112;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1289); goto B1289 end;
  B1289:
    D.ResultWord(74);
    D.ReturnFrame();
    Exit;
  B1292:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+115;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1303); goto B1303 end else begin D.Step(1300); goto B1300 end;
  B1300:
    D.ResultWord(75);
    D.ReturnFrame();
    Exit;
  B1303:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+117;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1314); goto B1314 end else begin D.Step(1311); goto B1311 end;
  B1311:
    D.ResultWord(76);
    D.ReturnFrame();
    Exit;
  B1314:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+119;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1322); goto B1322 end;
  B1322:
    D.ResultWord(77);
    D.ReturnFrame();
    Exit;
  B1325:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+121;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1333); goto B1333 end;
  B1333:
    D.ResultWord(78);
    D.ReturnFrame();
    Exit;
  B1336:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+122;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1347); goto B1347 end else begin D.Step(1344); goto B1344 end;
  B1344:
    D.ResultWord(79);
    D.ReturnFrame();
    Exit;
  B1347:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+124;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1358); goto B1358 end else begin D.Step(1355); goto B1355 end;
  B1355:
    D.ResultWord(80);
    D.ReturnFrame();
    Exit;
  B1358:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+126;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1366); goto B1366 end;
  B1366:
    D.ResultWord(81);
    D.ReturnFrame();
    Exit;
  B1369:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+128;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1380); goto B1380 end else begin D.Step(1377); goto B1377 end;
  B1377:
    D.ResultWord(82);
    D.ReturnFrame();
    Exit;
  B1380:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+130;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1388); goto B1388 end;
  B1388:
    D.ResultWord(83);
    D.ReturnFrame();
    Exit;
  B1391:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+133;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1399); goto B1399 end;
  B1399:
    D.ResultWord(84);
    D.ReturnFrame();
    Exit;
  B1402:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+135;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1410); goto B1410 end;
  B1410:
    D.ResultWord(85);
    D.ReturnFrame();
    Exit;
  B1413:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+137;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1421); goto B1421 end;
  B1421:
    D.ResultWord(86);
    D.ReturnFrame();
    Exit;
  B1424:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+140;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1435); goto B1435 end else begin D.Step(1432); goto B1432 end;
  B1432:
    D.ResultWord(87);
    D.ReturnFrame();
    Exit;
  B1435:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+142;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1443); goto B1443 end;
  B1443:
    D.ResultWord(88);
    D.ReturnFrame();
    Exit;
  B1446:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+144;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1454); goto B1454 end;
  B1454:
    D.ResultWord(89);
    D.ReturnFrame();
    Exit;
  B1457:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+145;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1465); goto B1465 end;
  B1465:
    D.ResultWord(90);
    D.ReturnFrame();
    Exit;
  B1468:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+147;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1476); goto B1476 end;
  B1476:
    D.ResultWord(91);
    D.ReturnFrame();
    Exit;
  B1479:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+149;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1487); goto B1487 end;
  B1487:
    D.ResultWord(92);
    D.ReturnFrame();
    Exit;
  B1490:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+151;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1498); goto B1498 end;
  B1498:
    D.ResultWord(93);
    D.ReturnFrame();
    Exit;
  B1501:
    v1 := D.Argument();
    begin D.Step(1502); goto B1502 end;
  B1502:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1504:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1506, B1511, B1516, B1517, B1519;
  var v1, v2: LongInt;
  begin
    case PC of
      1506: goto B1506;
      1511: goto B1511;
      1516: goto B1516;
      1517: goto B1517;
      1519: goto B1519;
    else D.Trap('invalid continuation') end;
  B1506:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1511); goto B1511 end;
  B1511:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 10);
    if v2=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1516); goto B1516 end;
  B1516:
    PC := 1517;
    D.Enter(6,D.Frame^);
    Exit;
  B1517:
    begin D.Step(1506); goto B1506 end;
  B1519:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1520;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1520: goto B1520;
    else D.Trap('invalid continuation') end;
  B1520:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1534, B1550, B1582, B1585, B1591, B1593, B1599, B1600;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1534: goto B1534;
      1550: goto B1550;
      1582: goto B1582;
      1585: goto B1585;
      1591: goto B1591;
      1593: goto B1593;
      1599: goto B1599;
      1600: goto B1600;
    else D.Trap('invalid continuation') end;
  B1534:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v4,v5,4);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := v10 and (255);
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := SarLongInt(v12,8 and 31);
    D.Words[D.Check(D.Frame^+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1582); goto B1582 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1591); goto B1591 end end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,15)];
    v3 := Ord(v2 >= 128);
    D.ResultWord(v3);
    begin D.Step(1591); goto B1591 end;
  B1591:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1593); goto B1593 end;
  B1593:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1599;
    D.Enter(11,D.Frame^);
    Exit;
  B1599:
    D.ReturnFrame();
    Exit;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1605, B1613;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1605: goto B1605;
      1613: goto B1613;
    else D.Trap('invalid continuation') end;
  B1605:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1613;
    D.Enter(12,D.Frame^);
    Exit;
  B1613:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1614, B1622;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1614: goto B1614;
      1622: goto B1622;
    else D.Trap('invalid continuation') end;
  B1614:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 1622;
    D.Enter(12,D.Frame^);
    Exit;
  B1622:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1623, B1650, B1658, B1664, B1687, B1710, B1713, B1718, B1727, B1736, B1744, B1749;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1623: goto B1623;
      1650: goto B1650;
      1658: goto B1658;
      1664: goto B1664;
      1687: goto B1687;
      1710: goto B1710;
      1713: goto B1713;
      1718: goto B1718;
      1727: goto B1727;
      1736: goto B1736;
      1744: goto B1744;
      1749: goto B1749;
    else D.Trap('invalid continuation') end;
  B1623:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v9,v10,4);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v11,v12,4);
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v13);
    PC := 1650;
    D.Enter(11,D.Frame^);
    Exit;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,4);
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 15;
    begin D.Step(1658); goto B1658 end;
  B1658:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 15;
    begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v8,v9)];
    v11 := LongInt(Int64(v7) * (v10));
    v12 := LongInt(Int64(v4) + (v11));
    D.Words[D.Check(D.Frame^+12)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := Ord(v13 <= 15);
    if v14=0 then begin D.Step(1710); goto B1710 end else begin D.Step(1687); goto B1687 end;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := v8 and (255);
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := SarLongInt(v10,8 and 31);
    D.Words[D.Check(D.Frame^+12)] := v11;
    begin D.Step(1718); goto B1718 end;
  B1710:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1713); goto B1713 end;
  B1713:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 1;
    D.ReturnFrame();
    Exit;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1664); goto B1664 end else begin D.Step(1727); goto B1727 end;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1736); goto B1736 end;
  B1736:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Bytes[D.ByteIndex(v1,15)];
    v3 := Ord(v2 >= 128);
    if v3=0 then begin D.Step(1749); goto B1749 end else begin D.Step(1744); goto B1744 end;
  B1744:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 1;
    D.ReturnFrame();
    Exit;
  B1749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1754, B1784, B1794, B1799, B1807, B1812, B1817, B1822, B1827, B1848, B1880, B1882, B1887, B1900, B1905, B1910, B1921, B1923, B1929, B1971, B1990, B1999;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1754: goto B1754;
      1784: goto B1784;
      1794: goto B1794;
      1799: goto B1799;
      1807: goto B1807;
      1812: goto B1812;
      1817: goto B1817;
      1822: goto B1822;
      1827: goto B1827;
      1848: goto B1848;
      1880: goto B1880;
      1882: goto B1882;
      1887: goto B1887;
      1900: goto B1900;
      1905: goto B1905;
      1910: goto B1910;
      1921: goto B1921;
      1923: goto B1923;
      1929: goto B1929;
      1971: goto B1971;
      1990: goto B1990;
      1999: goto B1999;
    else D.Trap('invalid continuation') end;
  B1754:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v10,v11,4);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v12,v13,4);
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v14);
    PC := 1784;
    D.Enter(11,D.Frame^);
    Exit;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v3,v4,4);
    D.Words[D.Check(D.Frame^+11)] := 15;
    begin D.Step(1794); goto B1794 end;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1812); goto B1812 end else begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1794); goto B1794 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1822); goto B1822 end else begin D.Step(1817); goto B1817 end;
  B1817:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 1;
    D.ReturnFrame();
    Exit;
  B1822:
    D.Words[D.Check(D.Frame^+10)] := 127;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(1827); goto B1827 end;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := SarLongInt(v2,3 and 31);
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := v5 and (7);
    if Cardinal(v6)>31 then D.Trap('set element');
    v7 := LongInt(Cardinal(1) shl v6);
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v4,v7,kdDiv);
    v9 := v8 and (1);
    v10 := Ord(v9 = 1);
    D.Words[D.Check(D.Frame^+13)] := v10;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 15;
    begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := LongInt(Int64(2) * (v3));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := v9 and (255);
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := SarLongInt(v11,8 and 31);
    D.Words[D.Check(D.Frame^+13)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+15)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1880); goto B1880 end;
  B1880:
    D.Words[D.Check(D.Frame^+11)] := 15;
    begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1882); goto B1882 end;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1921); goto B1921 end end else begin D.Step(1910); goto B1910 end;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 > v6);
    D.ResultWord(v7);
    begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1990); goto B1990 end else begin D.Step(1923); goto B1923 end;
  B1923:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 15;
    begin D.Step(1929); goto B1929 end;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := LongInt(Int64(256) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := SarLongInt(v11,8 and 31);
    v13 := LongInt(Int64(1) - (v12));
    D.Words[D.Check(D.Frame^+13)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+11)];
    if (v15<0) or (v15>15) then D.Trap('range');
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := v16 and (255);
    D.Bytes[D.ByteIndex(v14,v15)] := Byte(v17);
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(D.Frame^+11)] := v19;
    v20 := D.Words[D.Check(D.Frame^+15)];
    v21 := Ord(v19 > v20);
    if v21=0 then begin D.Step(1929); goto B1929 end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := SarLongInt(v2,3 and 31);
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := SarLongInt(v5,3 and 31);
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := v8 and (7);
    if Cardinal(v9)>31 then D.Trap('set element');
    v10 := LongInt(Cardinal(1) shl v9);
    v11 := LongInt(Int64(v7) + (v10));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v11);
    begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1827); goto B1827 end else begin D.Step(1999); goto B1999 end;
  B1999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2004, B2013, B2045;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2004: goto B2004;
      2013: goto B2013;
      2045: goto B2045;
    else D.Trap('invalid continuation') end;
  B2004:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(2013); goto B2013 end;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := LongInt(Int64(2) * (v4));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := v9 and (255);
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := SarLongInt(v11,8 and 31);
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(2013); goto B2013 end else begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2047, B2069, B2075, B2083, B2086, B2088, B2092, B2098;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2047: goto B2047;
      2069: goto B2069;
      2075: goto B2075;
      2083: goto B2083;
      2086: goto B2086;
      2088: goto B2088;
      2092: goto B2092;
      2098: goto B2098;
    else D.Trap('invalid continuation') end;
  B2047:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v6,v7,4);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+4)] := 128;
    begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2075); goto B2075 end;
  B2075:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,15)];
    v3 := Ord(v2 < 128);
    if v3=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2083); goto B2083 end;
  B2083:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2086;
    D.Enter(17,D.Frame^);
    Exit;
  B2086:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2088); goto B2088 end;
  B2088:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 1;
    begin D.Step(2092); goto B2092 end;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(2069); goto B2069 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2103, B2132, B2137, B2145, B2146, B2148, B2166, B2171, B2173, B2178, B2191, B2196, B2199, B2204, B2215, B2217, B2223, B2265, B2289, B2295, B2301, B2304, B2307, B2310;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2103: goto B2103;
      2132: goto B2132;
      2137: goto B2137;
      2145: goto B2145;
      2146: goto B2146;
      2148: goto B2148;
      2166: goto B2166;
      2171: goto B2171;
      2173: goto B2173;
      2178: goto B2178;
      2191: goto B2191;
      2196: goto B2196;
      2199: goto B2199;
      2204: goto B2204;
      2215: goto B2215;
      2217: goto B2217;
      2223: goto B2223;
      2265: goto B2265;
      2289: goto B2289;
      2295: goto B2295;
      2301: goto B2301;
      2304: goto B2304;
      2307: goto B2307;
      2310: goto B2310;
    else D.Trap('invalid continuation') end;
  B2103:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v6,v7,4);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v8,v9,4);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Bytes[D.ByteIndex(v10,15)];
    v12 := Ord(v11 < 128);
    if v12=0 then begin D.Step(2137); goto B2137 end else begin D.Step(2132); goto B2132 end;
  B2132:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 1;
    D.ReturnFrame();
    Exit;
  B2137:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,15)];
    v3 := Ord(v2 < 128);
    if v3=0 then begin D.Step(2146); goto B2146 end else begin D.Step(2145); goto B2145 end;
  B2145:
    D.ReturnFrame();
    Exit;
  B2146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2148;
    D.Enter(11,D.Frame^);
    Exit;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v3)+4)] := v8;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 127;
    begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2310); goto B2310 end else begin D.Step(2171); goto B2171 end;
  B2171:
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(2173); goto B2173 end;
  B2173:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2178); goto B2178 end;
  B2178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2173); goto B2173 end;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2215); goto B2215 end end else begin D.Step(2199); goto B2199 end;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2215); goto B2215 end end else begin D.Step(2204); goto B2204 end;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 > v6);
    D.ResultWord(v7);
    begin D.Step(2215); goto B2215 end;
  B2215:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2289); goto B2289 end else begin D.Step(2217); goto B2217 end;
  B2217:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 15;
    begin D.Step(2223); goto B2223 end;
  B2223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := LongInt(Int64(256) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := SarLongInt(v11,8 and 31);
    v13 := LongInt(Int64(1) - (v12));
    D.Words[D.Check(D.Frame^+12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    if (v15<0) or (v15>15) then D.Trap('range');
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := v16 and (255);
    D.Bytes[D.ByteIndex(v14,v15)] := Byte(v17);
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(D.Frame^+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := Ord(v19 > v20);
    if v21=0 then begin D.Step(2223); goto B2223 end else begin D.Step(2265); goto B2265 end;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := SarLongInt(v2,3 and 31);
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := SarLongInt(v5,3 and 31);
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := v8 and (7);
    if Cardinal(v9)>31 then D.Trap('set element');
    v10 := LongInt(Cardinal(1) shl v9);
    v11 := LongInt(Int64(v7) + (v10));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v11);
    v12 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v12)],1);
    begin D.Step(2304); goto B2304 end;
  B2289:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 127);
    if v2=0 then begin D.Step(2301); goto B2301 end else begin D.Step(2295); goto B2295 end;
  B2295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(2304); goto B2304 end;
  B2301:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2304); goto B2304 end;
  B2304:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2307;
    D.Enter(17,D.Frame^);
    Exit;
  B2307:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2166); goto B2166 end;
  B2310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2315, B2348, B2354, B2356, B2358, B2362, B2367, B2383, B2387, B2391, B2420, B2429, B2434, B2475, B2489, B2499, B2538, B2540, B2546, B2569;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2315: goto B2315;
      2348: goto B2348;
      2354: goto B2354;
      2356: goto B2356;
      2358: goto B2358;
      2362: goto B2362;
      2367: goto B2367;
      2383: goto B2383;
      2387: goto B2387;
      2391: goto B2391;
      2420: goto B2420;
      2429: goto B2429;
      2434: goto B2434;
      2475: goto B2475;
      2489: goto B2489;
      2499: goto B2499;
      2538: goto B2538;
      2540: goto B2540;
      2546: goto B2546;
      2569: goto B2569;
    else D.Trap('invalid continuation') end;
  B2315:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v7,v8,4);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v9,v10,4);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Bytes[D.ByteIndex(v11,15)];
    v13 := Ord(v12 < 128);
    if v13<>0 then begin D.ResultWord(1); begin D.Step(2354); goto B2354 end end else begin D.Step(2348); goto B2348 end;
  B2348:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,15)];
    v3 := Ord(v2 < 128);
    D.ResultWord(v3);
    begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2362); goto B2362 end else begin D.Step(2356); goto B2356 end;
  B2356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2358;
    D.Enter(11,D.Frame^);
    Exit;
  B2358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B2362:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 31;
    begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2367); goto B2367 end else begin D.Step(2383); goto B2383 end;
  B2383:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 15;
    begin D.Step(2387); goto B2387 end;
  B2387:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 15;
    begin D.Step(2391); goto B2391 end;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v9,v10)];
    v12 := LongInt(Int64(v8) * (v11));
    Inc(D.Words[D.Check(v5)],v12);
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+15)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(2391); goto B2391 end else begin D.Step(2420); goto B2420 end;
  B2420:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2429); goto B2429 end;
  B2429:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 30;
    begin D.Step(2434); goto B2434 end;
  B2434:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := SarLongInt(v7,8 and 31);
    Inc(D.Words[D.Check(v4)],v8);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    v14 := v13 and (255);
    D.Words[D.Check(Int64(v9)+(v10))] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(2434); goto B2434 end else begin D.Step(2475); goto B2475 end;
  B2475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+31)];
    v7 := Ord(v6 < 128);
    if v7=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2489); goto B2489 end;
  B2489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    Dec(D.Words[D.Check(v2)],1);
    D.Words[D.Check(D.Frame^+10)] := 16;
    D.Words[D.Check(D.Frame^+14)] := 31;
    begin D.Step(2499); goto B2499 end;
  B2499:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (16));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Int64(2) * (v6));
    v8 := v7 and (255);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    v13 := SarLongInt(v12,7 and 31);
    v14 := LongInt(Int64(v8) + (v13));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v14);
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^+14)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(2499); goto B2499 end else begin D.Step(2538); goto B2538 end;
  B2538:
    begin D.Step(2569); goto B2569 end;
  B2540:
    D.Words[D.Check(D.Frame^+10)] := 16;
    D.Words[D.Check(D.Frame^+14)] := 31;
    begin D.Step(2546); goto B2546 end;
  B2546:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (16));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2546); goto B2546 end else begin D.Step(2569); goto B2569 end;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2574, B2581, B2587, B2597, B2603, B2609, B2619, B2625, B2631, B2639, B2641;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2574: goto B2574;
      2581: goto B2581;
      2587: goto B2587;
      2597: goto B2597;
      2603: goto B2603;
      2609: goto B2609;
      2619: goto B2619;
      2625: goto B2625;
      2631: goto B2631;
      2639: goto B2639;
      2641: goto B2641;
    else D.Trap('invalid continuation') end;
  B2574:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2 >= 65);
    if v3=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2581); goto B2581 end;
  B2581:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (65));
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    begin D.Step(2641); goto B2641 end;
  B2597:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2603); goto B2603 end;
  B2603:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 102);
    if v2=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2609); goto B2609 end;
  B2609:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (97));
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    begin D.Step(2641); goto B2641 end;
  B2619:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2625); goto B2625 end;
  B2625:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(2639); goto B2639 end else begin D.Step(2631); goto B2631 end;
  B2631:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (48));
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2641); goto B2641 end;
  B2639:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2641:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2646, B2653, B2659, B2669, B2675, B2681, B2691, B2697, B2703, B2711, B2713;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2646: goto B2646;
      2653: goto B2653;
      2659: goto B2659;
      2669: goto B2669;
      2675: goto B2675;
      2681: goto B2681;
      2691: goto B2691;
      2697: goto B2697;
      2703: goto B2703;
      2711: goto B2711;
      2713: goto B2713;
    else D.Trap('invalid continuation') end;
  B2646:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 >= 65);
    if v3=0 then begin D.Step(2669); goto B2669 end else begin D.Step(2653); goto B2653 end;
  B2653:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(2669); goto B2669 end else begin D.Step(2659); goto B2659 end;
  B2659:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (65));
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    begin D.Step(2713); goto B2713 end;
  B2669:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2675); goto B2675 end;
  B2675:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 <= 102);
    if v2=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2681); goto B2681 end;
  B2681:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (97));
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    begin D.Step(2713); goto B2713 end;
  B2691:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(2711); goto B2711 end else begin D.Step(2697); goto B2697 end;
  B2697:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(2711); goto B2711 end else begin D.Step(2703); goto B2703 end;
  B2703:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (48));
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2713); goto B2713 end;
  B2711:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2713:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2718, B2724, B2728, B2731, B2740, B2741, B2744, B2748, B2749, B2755, B2759, B2761, B2762, B2764, B2768, B2771;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2718: goto B2718;
      2724: goto B2724;
      2728: goto B2728;
      2731: goto B2731;
      2740: goto B2740;
      2741: goto B2741;
      2744: goto B2744;
      2748: goto B2748;
      2749: goto B2749;
      2755: goto B2755;
      2759: goto B2759;
      2761: goto B2761;
      2762: goto B2762;
      2764: goto B2764;
      2768: goto B2768;
      2771: goto B2771;
    else D.Trap('invalid continuation') end;
  B2718:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 2724;
    D.Enter(11,D.Frame^);
    Exit;
  B2724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2728;
    D.Enter(22,v2);
    Exit;
  B2728:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2741); goto B2741 end else begin D.Step(2731); goto B2731 end;
  B2731:
    v1 := D.Words[D.Global(9)];
    v2 := D.Pool()+176;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2740;
    D.Enter(3,D.Frame^);
    Exit;
  B2740:
    D.ReturnFrame();
    Exit;
  B2741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2744;
    D.Enter(13,D.Frame^);
    Exit;
  B2744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2748;
    D.Enter(14,D.Frame^);
    Exit;
  B2748:
    PC := 2749;
    D.Enter(6,D.Frame^);
    Exit;
  B2749:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 95);
    if v2=0 then begin D.Step(2764); goto B2764 end else begin D.Step(2755); goto B2755 end;
  B2755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2759;
    D.Enter(23,v2);
    Exit;
  B2759:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2764); goto B2764 end else begin D.Step(2761); goto B2761 end;
  B2761:
    PC := 2762;
    D.Enter(6,D.Frame^);
    Exit;
  B2762:
    begin D.Step(2741); goto B2741 end;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2768;
    D.Enter(22,v2);
    Exit;
  B2768:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2741); goto B2741 end else begin D.Step(2771); goto B2771 end;
  B2771:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2772, B2779, B2791, B2797, B2798, B2799, B2807, B2808, B2813, B2819, B2820, B2824, B2827, B2836, B2837, B2839, B2846, B2856, B2858, B2866, B2872, B2876, B2878, B2879, B2881, B2885, B2888, B2893, B2896, B2901;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2772: goto B2772;
      2779: goto B2779;
      2791: goto B2791;
      2797: goto B2797;
      2798: goto B2798;
      2799: goto B2799;
      2807: goto B2807;
      2808: goto B2808;
      2813: goto B2813;
      2819: goto B2819;
      2820: goto B2820;
      2824: goto B2824;
      2827: goto B2827;
      2836: goto B2836;
      2837: goto B2837;
      2839: goto B2839;
      2846: goto B2846;
      2856: goto B2856;
      2858: goto B2858;
      2866: goto B2866;
      2872: goto B2872;
      2876: goto B2876;
      2878: goto B2878;
      2879: goto B2879;
      2881: goto B2881;
      2885: goto B2885;
      2888: goto B2888;
      2893: goto B2893;
      2896: goto B2896;
      2901: goto B2901;
    else D.Trap('invalid continuation') end;
  B2772:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2779;
    D.Enter(11,D.Frame^);
    Exit;
  B2779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v3 <> 69);
    if v4=0 then begin D.Step(2798); goto B2798 end else begin D.Step(2791); goto B2791 end;
  B2791:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 101);
    if v2=0 then begin D.Step(2798); goto B2798 end else begin D.Step(2797); goto B2797 end;
  B2797:
    D.ReturnFrame();
    Exit;
  B2798:
    PC := 2799;
    D.Enter(6,D.Frame^);
    Exit;
  B2799:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(2813); goto B2813 end else begin D.Step(2807); goto B2807 end;
  B2807:
    PC := 2808;
    D.Enter(6,D.Frame^);
    Exit;
  B2808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(2820); goto B2820 end;
  B2813:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(2820); goto B2820 end else begin D.Step(2819); goto B2819 end;
  B2819:
    PC := 2820;
    D.Enter(6,D.Frame^);
    Exit;
  B2820:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    PC := 2824;
    D.Enter(22,v1);
    Exit;
  B2824:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2837); goto B2837 end else begin D.Step(2827); goto B2827 end;
  B2827:
    v1 := D.Words[D.Global(9)];
    v2 := D.Pool()+180;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2836;
    D.Enter(3,D.Frame^);
    Exit;
  B2836:
    D.ReturnFrame();
    Exit;
  B2837:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2839); goto B2839 end;
  B2839:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 1000);
    if v2=0 then begin D.Step(2858); goto B2858 end else begin D.Step(2846); goto B2846 end;
  B2846:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+184;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2856;
    D.Enter(3,D.Frame^);
    Exit;
  B2856:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2858); goto B2858 end;
  B2858:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    PC := 2866;
    D.Enter(6,D.Frame^);
    Exit;
  B2866:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 95);
    if v2=0 then begin D.Step(2881); goto B2881 end else begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2876;
    D.Enter(23,v2);
    Exit;
  B2876:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2881); goto B2881 end else begin D.Step(2878); goto B2878 end;
  B2878:
    PC := 2879;
    D.Enter(6,D.Frame^);
    Exit;
  B2879:
    begin D.Step(2839); goto B2839 end;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2885;
    D.Enter(22,v2);
    Exit;
  B2885:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2839); goto B2839 end else begin D.Step(2888); goto B2888 end;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2901); goto B2901 end else begin D.Step(2893); goto B2893 end;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2896;
    D.Enter(13,D.Frame^);
    Exit;
  B2896:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2888); goto B2888 end;
  B2901:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2902, B2926, B2930, B2932, B2933, B2935, B2938, B2941, B2944, B2948, B2949, B2955, B2959, B2961, B2962, B2964, B2968, B2971, B2975, B2979, B2983, B2989, B2994, B3009, B3013, B3014, B3021, B3025, B3028, B3032, B3034, B3038, B3044, B3050, B3055, B3070, B3074, B3075, B3082, B3085, B3089, B3091, B3094;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2902: goto B2902;
      2926: goto B2926;
      2930: goto B2930;
      2932: goto B2932;
      2933: goto B2933;
      2935: goto B2935;
      2938: goto B2938;
      2941: goto B2941;
      2944: goto B2944;
      2948: goto B2948;
      2949: goto B2949;
      2955: goto B2955;
      2959: goto B2959;
      2961: goto B2961;
      2962: goto B2962;
      2964: goto B2964;
      2968: goto B2968;
      2971: goto B2971;
      2975: goto B2975;
      2979: goto B2979;
      2983: goto B2983;
      2989: goto B2989;
      2994: goto B2994;
      3009: goto B3009;
      3013: goto B3013;
      3014: goto B3014;
      3021: goto B3021;
      3025: goto B3025;
      3028: goto B3028;
      3032: goto B3032;
      3034: goto B3034;
      3038: goto B3038;
      3044: goto B3044;
      3050: goto B3050;
      3055: goto B3055;
      3070: goto B3070;
      3074: goto B3074;
      3075: goto B3075;
      3082: goto B3082;
      3085: goto B3085;
      3089: goto B3089;
      3091: goto B3091;
      3094: goto B3094;
    else D.Trap('invalid continuation') end;
  B2902:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := Ord(v10 = 46);
    if v11=0 then begin D.Step(3044); goto B3044 end else begin D.Step(2926); goto B2926 end;
  B2926:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2930;
    D.Enter(23,v2);
    Exit;
  B2930:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3044); goto B3044 end else begin D.Step(2932); goto B2932 end;
  B2932:
    PC := 2933;
    D.Enter(6,D.Frame^);
    Exit;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2935;
    D.Enter(11,D.Frame^);
    Exit;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(2938); goto B2938 end;
  B2938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2941;
    D.Enter(13,D.Frame^);
    Exit;
  B2941:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2944;
    D.Enter(13,D.Frame^);
    Exit;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2948;
    D.Enter(14,D.Frame^);
    Exit;
  B2948:
    PC := 2949;
    D.Enter(6,D.Frame^);
    Exit;
  B2949:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 95);
    if v2=0 then begin D.Step(2964); goto B2964 end else begin D.Step(2955); goto B2955 end;
  B2955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2959;
    D.Enter(23,v2);
    Exit;
  B2959:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2964); goto B2964 end else begin D.Step(2961); goto B2961 end;
  B2961:
    PC := 2962;
    D.Enter(6,D.Frame^);
    Exit;
  B2962:
    begin D.Step(2938); goto B2938 end;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2968;
    D.Enter(22,v2);
    Exit;
  B2968:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2938); goto B2938 end else begin D.Step(2971); goto B2971 end;
  B2971:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2975;
    D.Enter(18,D.Frame^);
    Exit;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2979;
    D.Enter(18,D.Frame^);
    Exit;
  B2979:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2983;
    D.Enter(19,D.Frame^);
    Exit;
  B2983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(3014); goto B3014 end else begin D.Step(2989); goto B2989 end;
  B2989:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3013); goto B3013 end else begin D.Step(2994); goto B2994 end;
  B2994:
    v1 := D.Words[D.Global(9)];
    v2 := D.Pool()+189;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3009;
    D.Enter(3,D.Frame^);
    Exit;
  B3009:
    D.Release(1);
    begin D.Step(3014); goto B3014 end;
  B3013:
    PC := 3014;
    D.Enter(6,D.Frame^);
    Exit;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3021;
    D.Enter(25,v4);
    Exit;
  B3021:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3025;
    D.Enter(18,D.Frame^);
    Exit;
  B3025:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3034); goto B3034 end else begin D.Step(3028); goto B3028 end;
  B3028:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3032;
    D.Enter(19,D.Frame^);
    Exit;
  B3032:
    begin D.Step(3038); goto B3038 end;
  B3034:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3038;
    D.Enter(20,D.Frame^);
    Exit;
  B3038:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,6);
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B3044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(3075); goto B3075 end else begin D.Step(3050); goto B3050 end;
  B3050:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3074); goto B3074 end else begin D.Step(3055); goto B3055 end;
  B3055:
    v1 := D.Words[D.Global(9)];
    v2 := D.Pool()+193;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3070;
    D.Enter(3,D.Frame^);
    Exit;
  B3070:
    D.Release(1);
    begin D.Step(3075); goto B3075 end;
  B3074:
    PC := 3075;
    D.Enter(6,D.Frame^);
    Exit;
  B3075:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3082;
    D.Enter(25,v4);
    Exit;
  B3082:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3091); goto B3091 end else begin D.Step(3085); goto B3085 end;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3089;
    D.Enter(16,D.Frame^);
    Exit;
  B3089:
    begin D.Step(3094); goto B3094 end;
  B3091:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3094;
    D.Enter(15,D.Frame^);
    Exit;
  B3094:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3100, B3109, B3115, B3119, B3121, B3124, B3130, B3133, B3138, B3148, B3151, B3157, B3162, B3166, B3179, B3181, B3184, B3188, B3190, B3195, B3200;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3100: goto B3100;
      3109: goto B3109;
      3115: goto B3115;
      3119: goto B3119;
      3121: goto B3121;
      3124: goto B3124;
      3130: goto B3130;
      3133: goto B3133;
      3138: goto B3138;
      3148: goto B3148;
      3151: goto B3151;
      3157: goto B3157;
      3162: goto B3162;
      3166: goto B3166;
      3179: goto B3179;
      3181: goto B3181;
      3184: goto B3184;
      3188: goto B3188;
      3190: goto B3190;
      3195: goto B3195;
      3200: goto B3200;
    else D.Trap('invalid continuation') end;
  B3100:
    D.Reserve(7);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3109;
    D.Enter(24,D.Frame^);
    Exit;
  B3109:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 35);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3119); goto B3119 end end else begin D.Step(3115); goto B3115 end;
  B3115:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 58);
    D.ResultWord(v2);
    begin D.Step(3119); goto B3119 end;
  B3119:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3190); goto B3190 end else begin D.Step(3121); goto B3121 end;
  B3121:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 3124;
    D.Enter(6,D.Frame^);
    Exit;
  B3124:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 3;
    begin D.Step(3130); goto B3130 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3138); goto B3138 end end else begin D.Step(3133); goto B3133 end;
  B3133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    begin D.Step(3138); goto B3138 end;
  B3138:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3148); goto B3148 end;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3162); goto B3162 end end else begin D.Step(3151); goto B3151 end;
  B3151:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3162); goto B3162 end end else begin D.Step(3157); goto B3157 end;
  B3157:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 16);
    D.ResultWord(v3);
    begin D.Step(3162); goto B3162 end;
  B3162:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(3181); goto B3181 end else begin D.Step(3166); goto B3166 end;
  B3166:
    D.Words[D.Check(D.Frame^+6)] := 16;
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+197;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3179;
    D.Enter(3,D.Frame^);
    Exit;
  B3179:
    begin D.Step(3184); goto B3184 end;
  B3181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3184); goto B3184 end;
  B3184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3188;
    D.Enter(24,D.Frame^);
    Exit;
  B3188:
    begin D.Step(3195); goto B3195 end;
  B3190:
    D.Words[D.Check(D.Frame^+6)] := 10;
    D.Words[D.Check(D.Frame^+8)] := 32;
    begin D.Step(3195); goto B3195 end;
  B3195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3200;
    D.Enter(26,D.Frame^);
    Exit;
  B3200:
    v1 := D.Argument();
    if (v1<0) or (v1>94) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3204, B3212, B3221, B3234;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3204: goto B3204;
      3212: goto B3212;
      3221: goto B3221;
      3234: goto B3234;
    else D.Trap('invalid continuation') end;
  B3204:
    D.Reserve(1);
    D.Words[D.ExternalAddress(D.Target(1),2)] := 0;
    PC := 3212;
    D.Enter(21,D.Frame^);
    Exit;
  B3212:
    v1 := D.Argument();
    if (v1<0) or (v1>94) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(1),2);
    if v2=0 then begin D.Step(3234); goto B3234 end else begin D.Step(3221); goto B3221 end;
  B3221:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+205;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3234;
    D.Enter(3,D.Frame^);
    Exit;
  B3234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if (v1<0) or (v1>94) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3239, B3247, B3251, B3254, B3257, B3264, B3269, B3272, B3274, B3284, B3286, B3291, B3292, B3298, B3304, B3305, B3310, B3315, B3318, B3320, B3330, B3332, B3343, B3345;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3239: goto B3239;
      3247: goto B3247;
      3251: goto B3251;
      3254: goto B3254;
      3257: goto B3257;
      3264: goto B3264;
      3269: goto B3269;
      3272: goto B3272;
      3274: goto B3274;
      3284: goto B3284;
      3286: goto B3286;
      3291: goto B3291;
      3292: goto B3292;
      3298: goto B3298;
      3304: goto B3304;
      3305: goto B3305;
      3310: goto B3310;
      3315: goto B3315;
      3318: goto B3318;
      3320: goto B3320;
      3330: goto B3330;
      3332: goto B3332;
      3343: goto B3343;
      3345: goto B3345;
    else D.Trap('invalid continuation') end;
  B3239:
    D.Reserve(3);
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 34);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3251); goto B3251 end end else begin D.Step(3247); goto B3247 end;
  B3247:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 37);
    D.ResultWord(v2);
    begin D.Step(3251); goto B3251 end;
  B3251:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3257); goto B3257 end else begin D.Step(3254); goto B3254 end;
  B3254:
    D.Trap('TRAP 72');
    Exit;
  B3257:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 3264;
    D.Enter(6,D.Frame^);
    Exit;
  B3264:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3272); goto B3272 end end else begin D.Step(3269); goto B3269 end;
  B3269:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3286); goto B3286 end else begin D.Step(3274); goto B3274 end;
  B3274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+209;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3284;
    D.Enter(3,D.Frame^);
    Exit;
  B3284:
    begin D.Step(3345); goto B3345 end;
  B3286:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3298); goto B3298 end else begin D.Step(3291); goto B3291 end;
  B3291:
    PC := 3292;
    D.Enter(6,D.Frame^);
    Exit;
  B3292:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3345); goto B3345 end else begin D.Step(3298); goto B3298 end;
  B3298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 255);
    if v2=0 then begin D.Step(3332); goto B3332 end else begin D.Step(3304); goto B3304 end;
  B3304:
    PC := 3305;
    D.Enter(6,D.Frame^);
    Exit;
  B3305:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3318); goto B3318 end end else begin D.Step(3310); goto B3310 end;
  B3310:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 3);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3318); goto B3318 end end else begin D.Step(3315); goto B3315 end;
  B3315:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 10);
    D.ResultWord(v2);
    begin D.Step(3318); goto B3318 end;
  B3318:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3304); goto B3304 end else begin D.Step(3320); goto B3320 end;
  B3320:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+214;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3330;
    D.Enter(3,D.Frame^);
    Exit;
  B3330:
    begin D.Step(3345); goto B3345 end;
  B3332:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    PC := 3343;
    D.Enter(6,D.Frame^);
    Exit;
  B3343:
    begin D.Step(3264); goto B3264 end;
  B3345:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+64)] := v4;
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3358, B3361, B3366, B3369, B3371, B3381, B3383, B3386, B3392, B3402, B3404, B3405;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3358: goto B3358;
      3361: goto B3361;
      3366: goto B3366;
      3369: goto B3369;
      3371: goto B3371;
      3381: goto B3381;
      3383: goto B3383;
      3386: goto B3386;
      3392: goto B3392;
      3402: goto B3402;
      3404: goto B3404;
      3405: goto B3405;
    else D.Trap('invalid continuation') end;
  B3358:
    D.Reserve(1);
    PC := 3361;
    D.Enter(6,D.Frame^);
    Exit;
  B3361:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3369); goto B3369 end end else begin D.Step(3366); goto B3366 end;
  B3366:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(3369); goto B3369 end;
  B3369:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3383); goto B3383 end else begin D.Step(3371); goto B3371 end;
  B3371:
    v1 := D.Words[D.Global(9)];
    v2 := D.Pool()+220;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3381;
    D.Enter(3,D.Frame^);
    Exit;
  B3381:
    begin D.Step(3405); goto B3405 end;
  B3383:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3386;
    D.Enter(6,D.Frame^);
    Exit;
  B3386:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 39);
    if v2=0 then begin D.Step(3404); goto B3404 end else begin D.Step(3392); goto B3392 end;
  B3392:
    v1 := D.Words[D.Global(9)];
    v2 := D.Pool()+227;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3402;
    D.Enter(3,D.Frame^);
    Exit;
  B3402:
    begin D.Step(3405); goto B3405 end;
  B3404:
    PC := 3405;
    D.Enter(6,D.Frame^);
    Exit;
  B3405:
    v1 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(39);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(v3);
    v4 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v4,2)] := Byte(39);
    v5 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v5,3)] := Byte(0);
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v6)+64)] := 3;
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3429, B3443, B3454, B3457, B3460, B3461, B3467, B3468, B3474, B3475, B3481, B3482, B3488, B3489, B3495, B3496, B3498, B3499, B3501, B3502, B3504, B3505, B3511, B3513, B3514, B3517, B3518, B3520, B3521, B3523, B3524, B3530, B3532, B3533, B3535, B3536, B3542, B3544, B3545, B3548, B3549, B3555, B3557, B3558, B3561, B3562, B3568, B3570, B3571, B3574, B3575, B3578, B3579, B3588, B3591, B3592, B3595, B3596, B3599, B3600, B3603, B3607, B3608, B3614, B3617, B3618, B3621, B3622, B3631, B3634, B3635, B3638, B3639, B3642, B3646, B3647, B3650, B3651, B3655, B3657, B3661, B3663, B3667, B3670, B3671, B3673, B3675, B3679, B3680, B3696, B3699;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3429: goto B3429;
      3443: goto B3443;
      3454: goto B3454;
      3457: goto B3457;
      3460: goto B3460;
      3461: goto B3461;
      3467: goto B3467;
      3468: goto B3468;
      3474: goto B3474;
      3475: goto B3475;
      3481: goto B3481;
      3482: goto B3482;
      3488: goto B3488;
      3489: goto B3489;
      3495: goto B3495;
      3496: goto B3496;
      3498: goto B3498;
      3499: goto B3499;
      3501: goto B3501;
      3502: goto B3502;
      3504: goto B3504;
      3505: goto B3505;
      3511: goto B3511;
      3513: goto B3513;
      3514: goto B3514;
      3517: goto B3517;
      3518: goto B3518;
      3520: goto B3520;
      3521: goto B3521;
      3523: goto B3523;
      3524: goto B3524;
      3530: goto B3530;
      3532: goto B3532;
      3533: goto B3533;
      3535: goto B3535;
      3536: goto B3536;
      3542: goto B3542;
      3544: goto B3544;
      3545: goto B3545;
      3548: goto B3548;
      3549: goto B3549;
      3555: goto B3555;
      3557: goto B3557;
      3558: goto B3558;
      3561: goto B3561;
      3562: goto B3562;
      3568: goto B3568;
      3570: goto B3570;
      3571: goto B3571;
      3574: goto B3574;
      3575: goto B3575;
      3578: goto B3578;
      3579: goto B3579;
      3588: goto B3588;
      3591: goto B3591;
      3592: goto B3592;
      3595: goto B3595;
      3596: goto B3596;
      3599: goto B3599;
      3600: goto B3600;
      3603: goto B3603;
      3607: goto B3607;
      3608: goto B3608;
      3614: goto B3614;
      3617: goto B3617;
      3618: goto B3618;
      3621: goto B3621;
      3622: goto B3622;
      3631: goto B3631;
      3634: goto B3634;
      3635: goto B3635;
      3638: goto B3638;
      3639: goto B3639;
      3642: goto B3642;
      3646: goto B3646;
      3647: goto B3647;
      3650: goto B3650;
      3651: goto B3651;
      3655: goto B3655;
      3657: goto B3657;
      3661: goto B3661;
      3663: goto B3663;
      3667: goto B3667;
      3670: goto B3670;
      3671: goto B3671;
      3673: goto B3673;
      3675: goto B3675;
      3679: goto B3679;
      3680: goto B3680;
      3696: goto B3696;
      3699: goto B3699;
    else D.Trap('invalid continuation') end;
  B3429:
    D.Reserve(3);
    v1 := D.Pool()+241;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+363;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+365;
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(3443); goto B3443 end;
  B3443:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=121));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3679); goto B3679 end else begin D.Step(3454); goto B3454 end;
  B3454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3457:
    D.ResultWord(94);
    D.ReturnFrame();
    Exit;
  B3460:
    PC := 3461;
    D.Enter(6,D.Frame^);
    Exit;
  B3461:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    begin D.Step(3443); goto B3443 end;
  B3467:
    PC := 3468;
    D.Enter(6,D.Frame^);
    Exit;
  B3468:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    begin D.Step(3443); goto B3443 end;
  B3474:
    PC := 3475;
    D.Enter(6,D.Frame^);
    Exit;
  B3475:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    begin D.Step(3443); goto B3443 end;
  B3481:
    PC := 3482;
    D.Enter(6,D.Frame^);
    Exit;
  B3482:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    begin D.Step(3443); goto B3443 end;
  B3488:
    PC := 3489;
    D.Enter(6,D.Frame^);
    Exit;
  B3489:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    begin D.Step(3443); goto B3443 end;
  B3495:
    PC := 3496;
    D.Enter(6,D.Frame^);
    Exit;
  B3496:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B3498:
    PC := 3499;
    D.Enter(6,D.Frame^);
    Exit;
  B3499:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B3501:
    PC := 3502;
    D.Enter(6,D.Frame^);
    Exit;
  B3502:
    D.ResultWord(8);
    D.ReturnFrame();
    Exit;
  B3504:
    PC := 3505;
    D.Enter(6,D.Frame^);
    Exit;
  B3505:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(3513); goto B3513 end else begin D.Step(3511); goto B3511 end;
  B3511:
    D.ResultWord(9);
    D.ReturnFrame();
    Exit;
  B3513:
    PC := 3514;
    D.Enter(6,D.Frame^);
    Exit;
  B3514:
    D.ResultWord(23);
    D.ReturnFrame();
    Exit;
  B3517:
    PC := 3518;
    D.Enter(6,D.Frame^);
    Exit;
  B3518:
    D.ResultWord(10);
    D.ReturnFrame();
    Exit;
  B3520:
    PC := 3521;
    D.Enter(6,D.Frame^);
    Exit;
  B3521:
    D.ResultWord(11);
    D.ReturnFrame();
    Exit;
  B3523:
    PC := 3524;
    D.Enter(6,D.Frame^);
    Exit;
  B3524:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 45);
    if v2=0 then begin D.Step(3532); goto B3532 end else begin D.Step(3530); goto B3530 end;
  B3530:
    D.ResultWord(12);
    D.ReturnFrame();
    Exit;
  B3532:
    PC := 3533;
    D.Enter(10,D.Frame^);
    Exit;
  B3533:
    begin D.Step(3443); goto B3443 end;
  B3535:
    PC := 3536;
    D.Enter(6,D.Frame^);
    Exit;
  B3536:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(3544); goto B3544 end else begin D.Step(3542); goto B3542 end;
  B3542:
    D.ResultWord(13);
    D.ReturnFrame();
    Exit;
  B3544:
    PC := 3545;
    D.Enter(6,D.Frame^);
    Exit;
  B3545:
    D.ResultWord(22);
    D.ReturnFrame();
    Exit;
  B3548:
    PC := 3549;
    D.Enter(6,D.Frame^);
    Exit;
  B3549:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 61);
    if v2=0 then begin D.Step(3557); goto B3557 end else begin D.Step(3555); goto B3555 end;
  B3555:
    D.ResultWord(14);
    D.ReturnFrame();
    Exit;
  B3557:
    PC := 3558;
    D.Enter(6,D.Frame^);
    Exit;
  B3558:
    D.ResultWord(25);
    D.ReturnFrame();
    Exit;
  B3561:
    PC := 3562;
    D.Enter(6,D.Frame^);
    Exit;
  B3562:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 61);
    if v2=0 then begin D.Step(3570); goto B3570 end else begin D.Step(3568); goto B3568 end;
  B3568:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B3570:
    PC := 3571;
    D.Enter(6,D.Frame^);
    Exit;
  B3571:
    D.ResultWord(24);
    D.ReturnFrame();
    Exit;
  B3574:
    PC := 3575;
    D.Enter(6,D.Frame^);
    Exit;
  B3575:
    D.ResultWord(16);
    D.ReturnFrame();
    Exit;
  B3578:
    PC := 3579;
    D.Enter(6,D.Frame^);
    Exit;
  B3579:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (60));
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3603); goto B3603 end else begin D.Step(3588); goto B3588 end;
  B3588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3591:
    PC := 3592;
    D.Enter(6,D.Frame^);
    Exit;
  B3592:
    D.ResultWord(27);
    D.ReturnFrame();
    Exit;
  B3595:
    PC := 3596;
    D.Enter(6,D.Frame^);
    Exit;
  B3596:
    D.ResultWord(28);
    D.ReturnFrame();
    Exit;
  B3599:
    PC := 3600;
    D.Enter(6,D.Frame^);
    Exit;
  B3600:
    D.ResultWord(30);
    D.ReturnFrame();
    Exit;
  B3603:
    v1 := D.Argument();
    D.ResultWord(17);
    D.ReturnFrame();
    Exit;
  B3607:
    PC := 3608;
    D.Enter(6,D.Frame^);
    Exit;
  B3608:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 62);
    if v2=0 then begin D.Step(3617); goto B3617 end else begin D.Step(3614); goto B3614 end;
  B3614:
    D.ResultWord(18);
    D.ReturnFrame();
    Exit;
  B3617:
    PC := 3618;
    D.Enter(6,D.Frame^);
    Exit;
  B3618:
    D.ResultWord(21);
    D.ReturnFrame();
    Exit;
  B3621:
    PC := 3622;
    D.Enter(6,D.Frame^);
    Exit;
  B3622:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (61));
    v3 := Ord((v2>=0) and (v2<=1));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3642); goto B3642 end else begin D.Step(3631); goto B3631 end;
  B3631:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3634:
    PC := 3635;
    D.Enter(6,D.Frame^);
    Exit;
  B3635:
    D.ResultWord(26);
    D.ReturnFrame();
    Exit;
  B3638:
    PC := 3639;
    D.Enter(6,D.Frame^);
    Exit;
  B3639:
    D.ResultWord(29);
    D.ReturnFrame();
    Exit;
  B3642:
    v1 := D.Argument();
    D.ResultWord(19);
    D.ReturnFrame();
    Exit;
  B3646:
    PC := 3647;
    D.Enter(6,D.Frame^);
    Exit;
  B3647:
    D.ResultWord(20);
    D.ReturnFrame();
    Exit;
  B3650:
    PC := 3651;
    D.Enter(9,D.Frame^);
    Exit;
  B3651:
    v1 := D.Argument();
    if (v1<0) or (v1>94) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3655:
    PC := 3657;
    D.Enter(27,D.Frame^);
    Exit;
  B3657:
    v1 := D.Argument();
    if (v1<0) or (v1>94) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3661:
    PC := 3663;
    D.Enter(28,D.Frame^);
    Exit;
  B3663:
    v1 := D.Argument();
    if (v1<0) or (v1>94) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3667:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(3673); goto B3673 end else begin D.Step(3670); goto B3670 end;
  B3670:
    PC := 3671;
    D.Enter(6,D.Frame^);
    Exit;
  B3671:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  B3673:
    PC := 3675;
    D.Enter(29,D.Frame^);
    Exit;
  B3675:
    v1 := D.Argument();
    if (v1<0) or (v1>94) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3679:
    v1 := D.Argument();
    begin D.Step(3680); goto B3680 end;
  B3680:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+234;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(26);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3696;
    D.Enter(3,D.Frame^);
    Exit;
  B3696:
    D.Release(1);
    PC := 3699;
    D.Enter(6,D.Frame^);
    Exit;
  B3699:
    begin D.Step(3443); goto B3443 end;
  end;
  procedure Routine1;
  label B3702, B3716;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3702: goto B3702;
      3716: goto B3716;
    else D.Trap('invalid continuation') end;
  B3702:
    v1 := D.Words[D.Global(4)];
    if (v1<0) or (v1>94) then D.Trap('range');
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(12)];
    D.ForwardWords(v2,v3,65);
    v4 := D.Words[D.Global(5)];
    D.Words[D.Global(3)] := v4;
    PC := 3716;
    D.Enter(30,D.Frame^);
    Exit;
  B3716:
    v1 := D.Argument();
    if (v1<0) or (v1>94) then D.Trap('range');
    D.Words[D.Global(4)] := v1;
    v2 := Ord(v1=0);
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v3 = 6);
    D.Words[D.Global(11)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B3728, B3733, B3734, B3735, B3740, B3741;
  var v1, v2: LongInt;
  begin
    case PC of
      3728: goto B3728;
      3733: goto B3733;
      3734: goto B3734;
      3735: goto B3735;
      3740: goto B3740;
      3741: goto B3741;
    else D.Trap('invalid continuation') end;
  B3728:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 3733;
    D.Invoke(D.Target(5),2);
    Exit;
  B3733:
    PC := 3734;
    D.Enter(6,D.Frame^);
    Exit;
  B3734:
    PC := 3735;
    D.Enter(6,D.Frame^);
    Exit;
  B3735:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    PC := 3740;
    D.Enter(1,D.Frame^);
    Exit;
  B3740:
    PC := 3741;
    D.Enter(1,D.Frame^);
    Exit;
  B3741:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3742, B3771, B3772;
  var v1, v2: LongInt;
  begin
    case PC of
      3742: goto B3742;
      3771: goto B3771;
      3772: goto B3772;
    else D.Trap('invalid continuation') end;
  B3742:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 0;
    D.Words[D.Global(2)] := 94;
    D.Words[D.Global(4)] := 94;
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+64)] := 0;
    D.Words[D.Global(5)] := 0;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+64)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(14)] := 0;
    PC := 3771;
    D.Enter(6,D.Frame^);
    Exit;
  B3771:
    PC := 3772;
    D.Enter(6,D.Frame^);
    Exit;
  B3772:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    124..133: Routine6;
    135..135: Routine5;
    137..181: Routine7;
    191..462: Routine4;
    465..481: Routine8;
    482..621: Routine3;
    622..1157: Routine9;
    1166..1504: Routine9_1;
    1506..1519: Routine10;
    1520..1520: Routine11;
    1534..1600: Routine12;
    1605..1613: Routine13;
    1614..1622: Routine14;
    1623..1749: Routine15;
    1754..1999: Routine16;
    2004..2045: Routine17;
    2047..2098: Routine18;
    2103..2310: Routine19;
    2315..2569: Routine20;
    2574..2641: Routine22;
    2646..2713: Routine23;
    2718..2771: Routine24;
    2772..2901: Routine25;
    2902..3094: Routine26;
    3100..3200: Routine21;
    3204..3234: Routine27;
    3239..3345: Routine28;
    3358..3405: Routine29;
    3429..3699: Routine30;
    3702..3716: Routine1;
    3728..3741: Routine2;
    3742..3772: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
