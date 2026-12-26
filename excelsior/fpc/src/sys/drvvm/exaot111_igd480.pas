unit ExAot111_IGD480;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvvm/IGD480.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init111(var Image: TCodeModule);
procedure Run111(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init111(var Image: TCodeModule);
  const DataBytes: array[0..319] of Byte = (
    73,71,68,52,56,48,0,0,15,0,0,0,7,0,0,0,11,0,0,0,3,0,0,0,13,0,0,0,5,0,0,0,
    9,0,0,0,1,0,0,0,14,0,0,0,6,0,0,0,10,0,0,0,2,0,0,0,12,0,0,0,4,0,0,0,
    8,0,0,0,0,0,0,0,255,15,0,0,254,15,0,0,239,15,0,0,238,15,0,0,255,14,0,0,254,14,0,0,
    239,14,0,0,238,14,0,0,221,13,0,0,252,15,0,0,207,15,0,0,204,15,0,0,255,12,0,0,252,12,0,0,
    207,12,0,0,204,12,0,0,1,4,0,0,205,3,0,0,208,3,0,0,253,3,0,0,253,3,0,0,253,3,0,0,
    253,3,0,0,215,3,0,0,253,3,0,0,253,3,0,0,211,3,0,0,229,3,0,0,240,3,0,0,243,3,0,0,
    237,3,0,0,234,3,0,0,45,99,109,97,112,0,0,0,115,99,114,48,0,0,0,0,0,0,0,0,115,99,114,48,
    0,0,0,0,2,4,0,0,44,0,0,0,127,0,0,0,181,0,0,0,233,0,0,0,193,1,0,0,98,2,0,0,
    221,2,0,0,0,3,0,0,35,3,0,0,169,3,0,0,15,0,0,0,16,0,0,0,14,0,0,0,16,0,0,0,
    13,0,0,0,16,0,0,0,12,0,0,0,14,0,0,0,4,0,0,0,48,0,0,0,3,0,0,0,15,0,0,0);

  begin with Image do begin
    Name := 'IGD480'; Path := Name+'.pas';
    Pool := 57; Procs := 11; Code := Procs;
    Multi := 6; Extra := 125;
    Globals := 29; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 66;
    Imports[2].Target := 35;
    Imports[3].Target := 68;
    Imports[4].Target := 50;
    Imports[5].Target := 56;
    Imports[6].Target := 0;
    Imports[7].Target := 58;
    Imports[8].Target := 55;
  end end;

procedure Run111(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B78, B86, B102, B113, B120;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      44: goto B44;
      78: goto B78;
      86: goto B86;
      102: goto B102;
      113: goto B113;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 15+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Global(10)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := LongInt(Int64(663) - (v14));
    v16 := LongInt(Cardinal(v15) shl (9 and 31));
    v17 := D.Words[D.Global(3)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Cardinal(v19) shl (10 and 31));
    D.Words[D.Check(D.Frame^+10)] := v20;
    v21 := D.Words[D.Global(7)];
    if v21=0 then begin D.Step(113); goto B113 end else begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v1;
    v2 := D.Check(D.Frame^+7);
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (1);
    if v7=0 then begin D.Step(86); goto B86 end else begin D.Step(102); goto B102 end;
  B102:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v6;
    begin D.Step(120); goto B120 end;
  B113:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v3,v4,v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B127, B133, B138, B148, B159, B162, B175, B180;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      127: goto B127;
      133: goto B133;
      138: goto B138;
      148: goto B148;
      159: goto B159;
      162: goto B162;
      175: goto B175;
      180: goto B180;
    else D.Trap('invalid continuation') end;
  B127:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    if v2=0 then begin D.Step(138); goto B138 end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 130;
    D.ReturnFrame();
    Exit;
  B138:
    D.Words[D.Global(5)] := 1;
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(14)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 148;
    D.Enter(1,D.Frame^);
    Exit;
  B148:
    D.ResultWord(2064384);
    D.ResultWord(32768);
    PC := 159;
    D.Invoke(D.Target(7),3);
    Exit;
  B159:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(175); goto B175 end else begin D.Step(162); goto B162 end;
  B162:
    D.Words[D.Check(D.Frame^+5)] := 1564675;
    v1 := D.Words[D.Check(Int64(1564675)+0)];
    v2 := v1 and not (128);
    D.Words[D.Check(Int64(1564675)+0)] := v2;
    begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 180;
    D.Enter(1,D.Frame^);
    Exit;
  B180:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B181, B195, B206, B211, B214, B227;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      181: goto B181;
      195: goto B195;
      206: goto B206;
      211: goto B211;
      214: goto B214;
      227: goto B227;
    else D.Trap('invalid continuation') end;
  B181:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 195;
    D.Enter(1,D.Frame^);
    Exit;
  B195:
    D.ResultWord(2064384);
    D.ResultWord(32768);
    PC := 206;
    D.Invoke(D.Target(7),3);
    Exit;
  B206:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 211;
    D.Enter(1,D.Frame^);
    Exit;
  B211:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(227); goto B227 end else begin D.Step(214); goto B214 end;
  B214:
    D.Words[D.Check(D.Frame^+5)] := 1564675;
    v1 := D.Words[D.Check(Int64(1564675)+0)];
    v2 := v1 or (128);
    D.Words[D.Check(Int64(1564675)+0)] := v2;
    begin D.Step(227); goto B227 end;
  B227:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B233, B302, B372, B410, B422, B448;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      233: goto B233;
      302: goto B302;
      372: goto B372;
      410: goto B410;
      422: goto B422;
      448: goto B448;
    else D.Trap('invalid continuation') end;
  B233:
    D.Reserve(5);
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 73;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+7)] := 16;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+9)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+8)] := 1;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+10)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+11)] := 4;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+4)] := 4;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := 480;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+3)] := 360;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+1)] := 1145913892;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v13)+14)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v15)+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v17)+13)] := 15;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+13)];
    D.Words[D.Check(D.Frame^+7)] := v19;
    v20 := Ord(v19 >= 0);
    if v20=0 then begin D.Step(372); goto B372 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Global(13)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Pool()+2;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := v12 and (15);
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    v15 := SarLongInt(v14,2 and 31);
    D.Words[D.Check(Int64(v10)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := SarLongInt(v16,4 and 31);
    D.Words[D.Check(D.Frame^+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Pool()+2;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := v20 and (15);
    if (v21<0) or (v21>15) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v19)+(v21))];
    v23 := SarLongInt(v22,2 and 31);
    D.Words[D.Check(Int64(v18)+1)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := SarLongInt(v24,4 and 31);
    D.Words[D.Check(D.Frame^+5)] := v25;
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Pool()+2;
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := v28 and (15);
    if (v29<0) or (v29>15) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v27)+(v29))];
    v31 := SarLongInt(v30,2 and 31);
    D.Words[D.Check(Int64(v26)+2)] := v31;
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := LongInt(Int64(v32) + (1));
    D.Words[D.Check(D.Frame^+4)] := v33;
    v34 := D.Words[D.Check(D.Frame^+7)];
    v35 := Ord(v33 > v34);
    if v35=0 then begin D.Step(302); goto B302 end else begin D.Step(372); goto B372 end;
  B372:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 512;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 512;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := 16;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+3)] := 2064384;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+5)] := 15;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (6));
    D.ResultWord(v9);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    PC := 410;
    D.Invoke(D.Target(7),6);
    Exit;
  B410:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(448); goto B448 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := LongInt(Int64(v6) * (v11));
    v13 := LongInt(Int64(v5) + (v12));
    D.Words[D.Check(Int64(v2)+(v3))] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(422); goto B422 end else begin D.Step(448); goto B448 end;
  B448:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B449, B465, B475, B479, B481, B486, B504, B569, B591, B600, B603, B609;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      449: goto B449;
      465: goto B465;
      475: goto B475;
      479: goto B479;
      481: goto B481;
      486: goto B486;
      504: goto B504;
      569: goto B569;
      591: goto B591;
      600: goto B600;
      603: goto B603;
      609: goto B609;
    else D.Trap('invalid continuation') end;
  B449:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(479); goto B479 end end else begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 > 16);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(479); goto B479 end end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Argument();
    if v1=0 then begin D.Step(486); goto B486 end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B486:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := Ord(v2 <= v8);
    if v9=0 then begin D.Step(600); goto B600 end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (3);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := v8 and (3);
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := v12 and (3);
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Pool()+2;
    v16 := D.Words[D.Check(D.Frame^+8)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v15)+(v16))];
    v18 := D.Pool()+2;
    v19 := D.Words[D.Check(D.Frame^+9)];
    if (v19<0) or (v19>15) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v18)+(v19))];
    v21 := LongInt(RolDWord(Cardinal(v20),4 and 31));
    v22 := LongInt(Int64(v17) + (v21));
    v23 := D.Pool()+2;
    v24 := D.Words[D.Check(D.Frame^+10)];
    if (v24<0) or (v24>15) then D.Trap('range');
    v25 := D.Words[D.Check(Int64(v23)+(v24))];
    v26 := LongInt(RolDWord(Cardinal(v25),8 and 31));
    v27 := LongInt(Int64(v22) + (v26));
    D.Words[D.Check(D.Frame^+6)] := v27;
    v28 := D.Words[D.Global(13)];
    v29 := D.Words[D.Check(D.Frame^+5)];
    if (v29<0) or (v29>15) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v28)+(v29))];
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := Ord(v30 <> v31);
    if v32=0 then begin D.Step(591); goto B591 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    D.ForwardWords(v6,v9,3);
    begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(504); goto B504 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(609); goto B609 end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 609;
    D.Enter(1,D.Frame^);
    Exit;
  B609:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B610, B626, B636, B640, B642, B647, B663, B732;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      610: goto B610;
      626: goto B626;
      636: goto B636;
      640: goto B640;
      642: goto B642;
      647: goto B647;
      663: goto B663;
      732: goto B732;
    else D.Trap('invalid continuation') end;
  B610:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(640); goto B640 end end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 > 16);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(640); goto B640 end end else begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Argument();
    if v1=0 then begin D.Step(647); goto B647 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B647:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := Ord(v2 <= v8);
    if v9=0 then begin D.Step(732); goto B732 end else begin D.Step(663); goto B663 end;
  B663:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Pool()+2;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := v9 and (15);
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    v12 := SarLongInt(v11,2 and 31);
    D.Words[D.Check(Int64(v7)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := SarLongInt(v13,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Pool()+2;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := v17 and (15);
    if (v18<0) or (v18>15) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    v20 := SarLongInt(v19,2 and 31);
    D.Words[D.Check(Int64(v15)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := SarLongInt(v21,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    v24 := D.Pool()+2;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := v25 and (15);
    if (v26<0) or (v26>15) then D.Trap('range');
    v27 := D.Words[D.Check(Int64(v24)+(v26))];
    v28 := SarLongInt(v27,2 and 31);
    D.Words[D.Check(Int64(v23)+2)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := LongInt(Int64(v29) + (1));
    D.Words[D.Check(D.Frame^+6)] := v30;
    v31 := D.Words[D.Check(D.Frame^+9)];
    v32 := Ord(v30 > v31);
    if v32=0 then begin D.Step(663); goto B663 end else begin D.Step(732); goto B732 end;
  B732:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B733, B740, B746, B748, B753, B767;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      733: goto B733;
      740: goto B740;
      746: goto B746;
      748: goto B748;
      753: goto B753;
      767: goto B767;
    else D.Trap('invalid continuation') end;
  B733:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(746); goto B746 end end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 511);
    D.ResultWord(v3);
    begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Argument();
    if v1=0 then begin D.Step(753); goto B753 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B753:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := SarLongInt(v4,4 and 31);
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    D.Words[D.Check(Int64(v1)+5)] := v6;
    v7 := D.Words[D.Global(13)];
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 767;
    D.Enter(1,D.Frame^);
    Exit;
  B767:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B768, B775, B781, B783, B788, B802;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      768: goto B768;
      775: goto B775;
      781: goto B781;
      783: goto B783;
      788: goto B788;
      802: goto B802;
    else D.Trap('invalid continuation') end;
  B768:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(781); goto B781 end end else begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 511);
    D.ResultWord(v3);
    begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Argument();
    if v1=0 then begin D.Step(788); goto B788 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B788:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := SarLongInt(v4,4 and 31);
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    D.Words[D.Check(Int64(v1)+6)] := v6;
    v7 := D.Words[D.Global(13)];
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 802;
    D.Enter(1,D.Frame^);
    Exit;
  B802:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B803, B829, B836, B842, B850, B854, B875, B886, B896, B898, B900, B904, B913, B915, B917, B920, B921, B933;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      803: goto B803;
      829: goto B829;
      836: goto B836;
      842: goto B842;
      850: goto B850;
      854: goto B854;
      875: goto B875;
      886: goto B886;
      896: goto B896;
      898: goto B898;
      900: goto B900;
      904: goto B904;
      913: goto B913;
      915: goto B915;
      917: goto B917;
      920: goto B920;
      921: goto B921;
      933: goto B933;
    else D.Trap('invalid continuation') end;
  B803:
    D.Reserve(3);
    D.Words[D.Global(10)] := 2031632;
    D.Words[D.Global(9)] := 2031616;
    D.Words[D.Global(8)] := 2031648;
    D.Words[D.Global(11)] := 2031631;
    begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(829); goto B829 end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(836); goto B836 end else begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(4095);
    PC := 850;
    D.Invoke(D.Target(7),6);
    Exit;
  B850:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Pool()+18;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(854); goto B854 end else begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := 347602944;
    D.Words[D.Check(D.Frame^+4)] := 40000;
    begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(898); goto B898 end end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Argument();
    if v1=0 then begin D.Step(886); goto B886 end else begin D.Step(900); goto B900 end;
  B900:
    D.Words[D.Check(D.Frame^+5)] := 40000;
    begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(915); goto B915 end end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Argument();
    if v1=0 then begin D.Step(904); goto B904 end else begin D.Step(917); goto B917 end;
  B917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(921); goto B921 end end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 933;
    D.Enter(1,D.Frame^);
    Exit;
  B933:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B937, B952, B953, B955, B970, B973, B975, B976, B978, B979, B983, B994, B997, B1001, B1002, B1004, B1005, B1007, B1008, B1010, B1011, B1013, B1014, B1020, B1021, B1025;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      937: goto B937;
      952: goto B952;
      953: goto B953;
      955: goto B955;
      970: goto B970;
      973: goto B973;
      975: goto B975;
      976: goto B976;
      978: goto B978;
      979: goto B979;
      983: goto B983;
      994: goto B994;
      997: goto B997;
      1001: goto B1001;
      1002: goto B1002;
      1004: goto B1004;
      1005: goto B1005;
      1007: goto B1007;
      1008: goto B1008;
      1010: goto B1010;
      1011: goto B1011;
      1013: goto B1013;
      1014: goto B1014;
      1020: goto B1020;
      1021: goto B1021;
      1025: goto B1025;
    else D.Trap('invalid continuation') end;
  B937:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+34;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+45;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(955); goto B955 end else begin D.Step(952); goto B952 end;
  B952:
    PC := 953;
    D.Enter(9,D.Frame^);
    Exit;
  B953:
    D.Words[D.Global(6)] := 1;
    begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (255);
    v5 := Ord((v4>=0) and (v4<=10));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1020); goto B1020 end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 975;
    D.Enter(2,D.Frame^);
    Exit;
  B975:
    D.ReturnFrame();
    Exit;
  B976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 978;
    D.Enter(3,D.Frame^);
    Exit;
  B978:
    D.ReturnFrame();
    Exit;
  B979:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,8 and 31);
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1014); goto B1014 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 1001;
    D.Enter(4,D.Frame^);
    Exit;
  B1001:
    D.ReturnFrame();
    Exit;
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
    D.ResultWord(v1);
    PC := 1007;
    D.Enter(5,D.Frame^);
    Exit;
  B1007:
    D.ReturnFrame();
    Exit;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1010;
    D.Enter(7,D.Frame^);
    Exit;
  B1010:
    D.ReturnFrame();
    Exit;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1013;
    D.Enter(8,D.Frame^);
    Exit;
  B1013:
    D.ReturnFrame();
    Exit;
  B1014:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B1020:
    v1 := D.Argument();
    begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(1025); goto B1025 end;
  B1025:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1026, B1048, B1053, B1060, B1088, B1095, B1100, B1114, B1117, B1120, B1125;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1026: goto B1026;
      1048: goto B1048;
      1053: goto B1053;
      1060: goto B1060;
      1088: goto B1088;
      1095: goto B1095;
      1100: goto B1100;
      1114: goto B1114;
      1117: goto B1117;
      1120: goto B1120;
      1125: goto B1125;
    else D.Trap('invalid continuation') end;
  B1026:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(18)] := v1;
    v2 := D.ExternalWord(D.Target(9),1);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Global(17);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 1048;
    D.Invoke(D.Target(9),1);
    Exit;
  B1048:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.ResultWord(0); begin D.Step(1060); goto B1060 end end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Pool()+50;
    v2 := D.Words[D.Global(17)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    v2 := D.Reserve(2);
    v3 := D.Pool()+52;
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 4;
    v4 := D.Pool()+54;
    v5 := D.Token(0,10);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 1088;
    D.Invoke(D.Target(5),33);
    Exit;
  B1088:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    if v1=0 then begin D.Step(1100); goto B1100 end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1100:
    v1 := D.ExternalWord(D.Target(9),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Pool()+55;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 1114;
    D.Invoke(D.Target(9),4);
    Exit;
  B1114:
    PC := 1117;
    D.Invoke(D.Target(9),8);
    Exit;
  B1117:
    PC := 1120;
    D.Invoke(D.Target(3),1);
    Exit;
  B1120:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1125;
    D.Invoke(D.Target(3),9);
    Exit;
  B1125:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..120: Routine1;
    127..180: Routine2;
    181..227: Routine3;
    233..448: Routine4;
    449..609: Routine5;
    610..732: Routine6;
    733..767: Routine7;
    768..802: Routine8;
    803..933: Routine9;
    937..1025: Routine10;
    1026..1125: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
