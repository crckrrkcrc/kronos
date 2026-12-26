unit ExAot826_logic;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from math/logic.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init826(var Image: TCodeModule);
procedure Run826(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init826(var Image: TCodeModule);
  const DataBytes: array[0..191] of Byte = (
    108,111,103,105,99,0,0,0,92,110,92,110,0,0,0,0,37,99,61,37,100,32,0,0,92,110,37,115,32,61,32,0,
    79,75,0,0,98,97,100,46,46,46,0,0,92,110,37,100,58,37,100,44,32,114,101,115,117,108,116,61,37,100,44,32,
    116,105,109,101,61,37,100,0,92,110,32,89,111,117,114,32,116,105,109,101,32,105,115,32,117,112,46,32,79,110,99,101,
    32,97,103,97,105,110,63,0,89,111,117,114,32,98,101,115,116,32,114,101,115,117,108,116,32,105,115,32,37,100,0,0,
    66,65,78,65,78,33,33,33,0,0,0,0,122,2,0,0,36,0,0,0,66,0,0,0,108,0,0,0,134,0,0,0,
    182,0,0,0,97,1,0,0,128,1,0,0,205,1,0,0,4,0,0,0,5,0,0,0,3,0,0,0,1,0,0,0);

  begin with Image do begin
    Name := 'logic'; Path := Name+'.pas';
    Pool := 35; Procs := 9; Code := Procs;
    Multi := 2; Extra := 6;
    Globals := 23; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 6;
    Imports[2].Target := 36;
    Imports[3].Target := 41;
    Imports[4].Target := 34;
  end end;

procedure Run826(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B36;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      36: goto B36;
    else D.Trap('invalid continuation') end;
  B36:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := LongInt(Int64(v3) * (25173));
    v5 := LongInt(Int64(v4) + (13849));
    v6 := v5 and (65535);
    D.Words[D.Global(2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(2)];
    v9 := SarLongInt(v8,3 and 31);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v9,v13,kdMod);
    v15 := LongInt(Int64(v7) + (v14));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B66, B68, B73, B79, B82, B88, B94, B100, B104, B106;
  var v1, v2: LongInt;
  begin
    case PC of
      66: goto B66;
      68: goto B68;
      73: goto B73;
      79: goto B79;
      82: goto B82;
      88: goto B88;
      94: goto B94;
      100: goto B100;
      104: goto B104;
      106: goto B106;
    else D.Trap('invalid continuation') end;
  B66:
    D.Reserve(1);
    begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 73;
    D.Invoke(D.Target(4),1);
    Exit;
  B73:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(82); goto B82 end else begin D.Step(79); goto B79 end;
  B79:
    D.Finished^ := True;
    Exit;
  B82:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 48);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(104); goto B104 end end else begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 49);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(104); goto B104 end end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 110);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(104); goto B104 end end else begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 121);
    D.ResultWord(v2);
    begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Argument();
    if v1=0 then begin D.Step(68); goto B68 end else begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B108, B118;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      108: goto B108;
      118: goto B118;
    else D.Trap('invalid continuation') end;
  B108:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 118;
    D.Invoke(D.Target(1),1);
    Exit;
  B118:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v8)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B134, B143, B150, B152, B162, B177;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      134: goto B134;
      143: goto B143;
      150: goto B150;
      152: goto B152;
      162: goto B162;
      177: goto B177;
    else D.Trap('invalid continuation') end;
  B134:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(70);
    PC := 143;
    D.Invoke(D.Target(1),1);
    Exit;
  B143:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (2));
    v3 := Ord(v2 > 70);
    if v3=0 then begin D.Step(152); goto B152 end else begin D.Step(150); goto B150 end;
  B150:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(70);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 162;
    D.Invoke(D.Target(1),8);
    Exit;
  B162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(40);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    D.ResultWord(70);
    D.ResultWord(41);
    PC := 177;
    D.Enter(3,D.Frame^);
    Exit;
  B177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B182, B193, B195, B197, B199, B202, B208, B210, B212, B214, B218, B226, B233, B235, B245, B267, B275, B284, B293, B295, B306, B319, B324, B336, B346;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      182: goto B182;
      193: goto B193;
      195: goto B195;
      197: goto B197;
      199: goto B199;
      202: goto B202;
      208: goto B208;
      210: goto B210;
      212: goto B212;
      214: goto B214;
      218: goto B218;
      226: goto B226;
      233: goto B233;
      235: goto B235;
      245: goto B245;
      267: goto B267;
      275: goto B275;
      284: goto B284;
      293: goto B293;
      295: goto B295;
      306: goto B306;
      319: goto B319;
      324: goto B324;
      336: goto B336;
      346: goto B346;
    else D.Trap('invalid continuation') end;
  B182:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(199); goto B199 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 195;
    D.Enter(4,D.Frame^);
    Exit;
  B195:
    v1 := D.Argument();
    if v1=0 then begin D.Step(199); goto B199 end else begin D.Step(197); goto B197 end;
  B197:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(214); goto B214 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(214); goto B214 end else begin D.Step(208); goto B208 end;
  B208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 210;
    D.Enter(4,D.Frame^);
    Exit;
  B210:
    v1 := D.Argument();
    if v1=0 then begin D.Step(214); goto B214 end else begin D.Step(212); goto B212 end;
  B212:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(267); goto B267 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(70);
    PC := 226;
    D.Invoke(D.Target(1),1);
    Exit;
  B226:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := Ord(v2 > 70);
    if v3=0 then begin D.Step(235); goto B235 end else begin D.Step(233); goto B233 end;
  B233:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B235:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(70);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 245;
    D.Invoke(D.Target(1),8);
    Exit;
  B245:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(3)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := -(1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+19)];
    v9 := v6 and not (v8);
    D.Words[D.Check(Int64(v5)+19)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(70);
    PC := 275;
    D.Invoke(D.Target(1),1);
    Exit;
  B275:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(70);
    PC := 284;
    D.Invoke(D.Target(1),1);
    Exit;
  B284:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v5 > 70);
    if v6=0 then begin D.Step(295); goto B295 end else begin D.Step(293); goto B293 end;
  B293:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v2);
    D.ResultWord(70);
    D.ResultWord(v5);
    PC := 306;
    D.Enter(3,D.Frame^);
    Exit;
  B306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(70);
    D.ResultWord(v4);
    D.ResultWord(70);
    PC := 319;
    D.Invoke(D.Target(1),2);
    Exit;
  B319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(336); goto B336 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := v2 and (v4);
    D.Words[D.Check(Int64(v1)+19)] := v5;
    begin D.Step(346); goto B346 end;
  B336:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+19)] := v5;
    begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B353, B372;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      353: goto B353;
      372: goto B372;
    else D.Trap('invalid continuation') end;
  B353:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Bytes[D.ByteIndex(v4,0)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(Int64(v7)+65);
    D.ResultWord(v6);
    D.ResultWord(70);
    D.ResultWord(v8);
    PC := 372;
    D.Enter(3,D.Frame^);
    Exit;
  B372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v2)+19)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B384, B397, B402, B404, B406, B415, B420, B423, B432, B437, B440, B443, B449, B451, B454, B456, B460;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      384: goto B384;
      397: goto B397;
      402: goto B402;
      404: goto B404;
      406: goto B406;
      415: goto B415;
      420: goto B420;
      423: goto B423;
      432: goto B432;
      437: goto B437;
      440: goto B440;
      443: goto B443;
      449: goto B449;
      451: goto B451;
      454: goto B454;
      456: goto B456;
      460: goto B460;
    else D.Trap('invalid continuation') end;
  B384:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(406); goto B406 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 402;
    D.Enter(1,D.Frame^);
    Exit;
  B402:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 404;
    D.Enter(6,D.Frame^);
    Exit;
  B404:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(20);
    D.ResultWord(23);
    PC := 415;
    D.Enter(1,D.Frame^);
    Exit;
  B415:
    v1 := D.Argument();
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(423); goto B423 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.ResultWord(20);
    D.ResultWord(23);
    PC := 432;
    D.Enter(1,D.Frame^);
    Exit;
  B432:
    v1 := D.Argument();
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(440); goto B440 end else begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(440); goto B440 end;
  B440:
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 443;
    D.Enter(1,D.Frame^);
    Exit;
  B443:
    v1 := D.Argument();
    if (v1<0) or (v1>2) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 449;
    D.Enter(7,D.Frame^);
    Exit;
  B449:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(460); goto B460 end end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 454;
    D.Enter(7,D.Frame^);
    Exit;
  B454:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(460); goto B460 end end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 460;
    D.Enter(5,D.Frame^);
    Exit;
  B460:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B461, B482, B486, B491, B513, B518, B525, B534, B537, B540, B554, B562, B565, B581, B586, B596, B608, B610, B620, B632;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      461: goto B461;
      482: goto B482;
      486: goto B486;
      491: goto B491;
      513: goto B513;
      518: goto B518;
      525: goto B525;
      534: goto B534;
      537: goto B537;
      540: goto B540;
      554: goto B554;
      562: goto B562;
      565: goto B565;
      581: goto B581;
      586: goto B586;
      596: goto B596;
      608: goto B608;
      610: goto B610;
      620: goto B620;
      632: goto B632;
    else D.Trap('invalid continuation') end;
  B461:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v5 := D.Pool()+2;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 482;
    D.Invoke(D.Target(2),12);
    Exit;
  B482:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 4;
    begin D.Step(486); goto B486 end;
  B486:
    D.ResultWord(0);
    D.ResultWord(999);
    PC := 491;
    D.Enter(1,D.Frame^);
    Exit;
  B491:
    v1 := D.Argument();
    v2 := Ord(v1 < 500);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Pool()+4;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(65) + (v5));
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v7);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 513;
    D.Invoke(D.Target(2),12);
    Exit;
  B513:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(525); goto B525 end else begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(486); goto B486 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 537;
    D.Enter(7,D.Frame^);
    Exit;
  B537:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(534); goto B534 end else begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Pool()+6;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 554;
    D.Invoke(D.Target(2),12);
    Exit;
  B554:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(2);
    PC := 562;
    D.Invoke(D.Target(5),5);
    Exit;
  B562:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    PC := 565;
    D.Enter(2,D.Frame^);
    Exit;
  B565:
    v1 := D.Argument();
    v2 := Ord(v1 <> 48);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+19)];
    v6 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v5) shr (v3 and 31)));
    v7 := Ord(v2 = v6);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.SaveValues();
    D.ResultWord(2);
    PC := 581;
    D.Invoke(D.Target(5),5);
    Exit;
  B581:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=0 then begin D.Step(610); goto B610 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(70);
    PC := 596;
    D.Invoke(D.Target(1),1);
    Exit;
  B596:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    v4 := D.Pool()+8;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 608;
    D.Invoke(D.Target(2),12);
    Exit;
  B608:
    begin D.Step(632); goto B632 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(70);
    PC := 620;
    D.Invoke(D.Target(1),1);
    Exit;
  B620:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    v4 := D.Pool()+9;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 632;
    D.Invoke(D.Target(2),12);
    Exit;
  B632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B634, B653, B664, B669, B679, B688, B697, B700, B707, B717, B723, B725, B733, B738, B746, B749, B772, B783, B788, B790, B801, B802, B807, B812, B825, B829, B839;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      634: goto B634;
      653: goto B653;
      664: goto B664;
      669: goto B669;
      679: goto B679;
      688: goto B688;
      697: goto B697;
      700: goto B700;
      707: goto B707;
      717: goto B717;
      723: goto B723;
      725: goto B725;
      733: goto B733;
      738: goto B738;
      746: goto B746;
      749: goto B749;
      772: goto B772;
      783: goto B783;
      788: goto B788;
      790: goto B790;
      801: goto B801;
      802: goto B802;
      807: goto B807;
      812: goto B812;
      825: goto B825;
      829: goto B829;
      839: goto B839;
    else D.Trap('invalid continuation') end;
  B634:
    v1 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(94);
    v2 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(38);
    v3 := D.Words[D.Global(3)];
    D.Bytes[D.ByteIndex(v3,2)] := Byte(43);
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(8)] := 4;
    begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>4) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(9)] := 31;
    begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(679); goto B679 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>4) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(6)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Check(v3);
    if Cardinal(v4)>31 then D.Trap('set element');
    D.Words[v5] := D.Words[v5] or (1 shl v4);
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(664); goto B664 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(653); goto B653 end else begin D.Step(697); goto B697 end;
  B697:
    PC := 700;
    D.Invoke(D.Target(5),1);
    Exit;
  B700:
    v1 := D.Argument();
    v2 := v1 and (65535);
    D.Words[D.Global(2)] := v2;
    D.Words[D.Global(15)] := 0;
    begin D.Step(707); goto B707 end;
  B707:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(14)] := 1;
    begin D.Step(717); goto B717 end;
  B717:
    v1 := D.Words[D.Global(14)];
    v2 := D.Global(12);
    v3 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 723;
    D.Enter(8,D.Frame^);
    Exit;
  B723:
    v1 := D.Argument();
    if v1=0 then begin D.Step(738); goto B738 end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v2 < 6);
    if v3=0 then begin D.Step(749); goto B749 end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Global(14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(749); goto B749 end;
  B738:
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(749); goto B749 end else begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Global(14);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(749); goto B749 end;
  B749:
    v1 := D.Pool()+11;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    D.Store(v3);
    v4 := D.Words[D.Global(11)];
    D.Store(v4);
    v5 := D.Words[D.Global(12)];
    D.Store(v5);
    v6 := D.Words[D.Global(13)];
    v7 := KronosDivide(v6,1000,kdDiv);
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 772;
    D.Invoke(D.Target(2),12);
    Exit;
  B772:
    D.Release(4);
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 >= 120000);
    if v2=0 then begin D.Step(717); goto B717 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(790); goto B790 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Global(15)] := v1;
    begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Pool()+18;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 801;
    D.Invoke(D.Target(2),12);
    Exit;
  B801:
    PC := 802;
    D.Enter(2,D.Frame^);
    Exit;
  B802:
    v1 := D.Argument();
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(707); goto B707 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(829); goto B829 end else begin D.Step(812); goto B812 end;
  B812:
    v1 := D.Pool()+26;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 825;
    D.Invoke(D.Target(2),12);
    Exit;
  B825:
    D.Release(1);
    begin D.Step(839); goto B839 end;
  B829:
    v1 := D.Pool()+32;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 839;
    D.Invoke(D.Target(2),12);
    Exit;
  B839:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..36: Routine1;
    66..106: Routine2;
    108..118: Routine3;
    134..177: Routine4;
    182..346: Routine5;
    353..372: Routine6;
    384..460: Routine7;
    461..632: Routine8;
    634..839: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
