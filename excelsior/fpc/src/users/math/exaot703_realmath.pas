unit ExAot703_RealMath;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from math/RealMath.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init703(var Image: TCodeModule);
procedure Run703(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init703(var Image: TCodeModule);
  const DataBytes: array[0..123] of Byte = (
    82,101,97,108,77,97,116,104,0,0,0,0,130,2,0,0,136,2,0,0,142,2,0,0,148,2,0,0,154,2,0,0,
    160,2,0,0,166,2,0,0,172,2,0,0,178,2,0,0,184,2,0,0,55,3,0,0,112,0,0,0,208,1,0,0,
    138,1,0,0,218,1,0,0,43,2,0,0,204,2,0,0,243,2,0,0,248,2,0,0,0,3,0,0,72,0,0,0,
    173,0,0,0,252,0,0,0,77,1,0,0,53,2,0,0,106,2,0,0,8,3,0,0,11,3,0,0);

  begin with Image do begin
    Name := 'RealMath'; Path := Name+'.pas';
    Pool := 13; Procs := 18; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 6; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 849;
    Imports[1].Target := 863;
  end end;

procedure Run703(var PC: Integer; const D: TDirectContext);
  procedure Routine10;
  label B72, B83, B110;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      72: goto B72;
      83: goto B83;
      110: goto B110;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1065353216;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := RealBits(RealValue(v1) + RealValue(v2));
    v4 := LongInt(Int64(v3) - (8388608));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if RealValue(v6)=0 then D.Trap('real division by zero');
    v7 := RealBits(RealValue(v5) / RealValue(v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := RealBits(RealValue(v7) - RealValue(v8));
    v10 := RealBits(Abs(RealValue(v9)));
    v11 := Ord(((v10 and $7fffffff)<=$7f800000) and True and (RealValue(v10)>RealValue(897988540)));
    v12 := Ord(((v10 and $7fffffff)<=$7f800000) and True and (RealValue(v10)<RealValue(897988540)));
    v13 := Ord(v11 < v12);
    if v13=0 then begin D.Step(83); goto B83 end else begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B112, B121, B124, B130, B132, B158;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      112: goto B112;
      121: goto B121;
      124: goto B124;
      130: goto B130;
      132: goto B132;
      158: goto B158;
    else D.Trap('invalid continuation') end;
  B112:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(124); goto B124 end else begin D.Step(121); goto B121 end;
  B121:
    D.Trap('TRAP 72');
    Exit;
  B124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(132); goto B132 end else begin D.Step(130); goto B130 end;
  B130:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (2130706432);
    v3 := v2 or (1073741824);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (2130706432);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    PC := 158;
    D.Enter(10,D.Frame^);
    Exit;
  B158:
    v1 := D.Argument();
    v2 := v1 and not (1073741824);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) + (536870912));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B173, B186, B188;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      173: goto B173;
      186: goto B186;
      188: goto B188;
    else D.Trap('invalid continuation') end;
  B173:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(545259520)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(545259520)));
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(188); goto B188 end else begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(v1) * RealValue(v1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(RealValue(v3) * RealValue(1019415601));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := RealBits(RealValue(v5) * RealValue(1013157433));
    v7 := RealBits(RealValue(-1082130432) + RealValue(v6));
    v8 := RealBits(RealValue(v4) * RealValue(v7));
    v9 := RealBits(RealValue(1065353216) + RealValue(v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := RealBits(RealValue(v11) * RealValue(1042983595));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := RealBits(RealValue(v13) * RealValue(1028443341));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := RealBits(RealValue(v14) * RealValue(v15));
    v17 := RealBits(RealValue(-1082130432) + RealValue(v16));
    v18 := RealBits(RealValue(v12) * RealValue(v17));
    v19 := RealBits(RealValue(1065353216) + RealValue(v18));
    v20 := RealBits(RealValue(v10) * RealValue(v19));
    D.ResultWord(v20);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B252, B265, B271;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      252: goto B252;
      265: goto B265;
      271: goto B271;
    else D.Trap('invalid continuation') end;
  B252:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(545259520)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(545259520)));
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(271); goto B271 end else begin D.Step(265); goto B265 end;
  B265:
    D.ResultWord(1065353216);
    D.ReturnFrame();
    Exit;
  B271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(v1) * RealValue(v1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(RealValue(v3) * RealValue(1023969417));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := RealBits(RealValue(v5) * RealValue(1016219941));
    v7 := RealBits(RealValue(-1082130432) + RealValue(v6));
    v8 := RealBits(RealValue(v4) * RealValue(v7));
    v9 := RealBits(RealValue(1065353216) + RealValue(v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := RealBits(RealValue(v10) * RealValue(1056964608));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := RealBits(RealValue(v12) * RealValue(1034594987));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := RealBits(RealValue(v13) * RealValue(v14));
    v16 := RealBits(RealValue(-1082130432) + RealValue(v15));
    v17 := RealBits(RealValue(v11) * RealValue(v16));
    v18 := RealBits(RealValue(1065353216) + RealValue(v17));
    D.ResultWord(v18);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B333, B354, B356;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      333: goto B333;
      354: goto B354;
      356: goto B356;
    else D.Trap('invalid continuation') end;
  B333:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(1061752793)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v2) / RealValue(1061752793));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)>RealValue(545259520)));
    v5 := Ord(((v3 and $7fffffff)<=$7f800000) and True and (RealValue(v3)<RealValue(545259520)));
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(356); goto B356 end else begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B356:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := RealBits(RealValue(v1) * RealValue(v1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(RealValue(v3) * RealValue(990214499));
    v5 := RealBits(RealValue(-1087925470) + RealValue(v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(v9)=0 then D.Trap('real division by zero');
    v10 := RealBits(RealValue(v8) / RealValue(v9));
    v11 := RealBits(RealValue(1086727880) + RealValue(v10));
    if RealValue(v11)=0 then D.Trap('real division by zero');
    v12 := RealBits(RealValue(v7) / RealValue(v11));
    v13 := RealBits(RealValue(1061752791) + RealValue(v12));
    v14 := RealBits(RealValue(v6) * RealValue(v13));
    D.ResultWord(v14);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B394, B431, B439, B445, B447, B450, B452, B453, B459, B462;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      394: goto B394;
      431: goto B431;
      439: goto B439;
      445: goto B445;
      447: goto B447;
      450: goto B450;
      452: goto B452;
      453: goto B453;
      459: goto B459;
      462: goto B462;
    else D.Trap('invalid continuation') end;
  B394:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(Abs(RealValue(v2)));
    D.Words[D.Check(D.Frame^+4)] := v3;
    if RealValue(1061752793)=0 then D.Trap('real division by zero');
    v4 := RealBits(RealValue(v3) / RealValue(1061752793));
    v5 := Trunc(RealValue(v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := RealBits(v7);
    v9 := RealBits(RealValue(v8) * RealValue(1061752793));
    v10 := RealBits(RealValue(v6) - RealValue(v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := v11 and (7);
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := v12 and (1);
    if v13=0 then begin D.Step(439); goto B439 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(1061752793) - RealValue(v1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(102) shr (v1 and 31)));
    if v2=0 then begin D.Step(450); goto B450 end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 447;
    D.Enter(11,D.Frame^);
    Exit;
  B447:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(453); goto B453 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 452;
    D.Enter(12,D.Frame^);
    Exit;
  B452:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(60) shr (v1 and 31)));
    if v2=0 then begin D.Step(462); goto B462 end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(-RealValue(v1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B464, B473;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      464: goto B464;
      473: goto B473;
    else D.Trap('invalid continuation') end;
  B464:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(RealValue(v2) - RealValue(1070141401));
    D.ResultWord(v3);
    PC := 473;
    D.Enter(3,D.Frame^);
    Exit;
  B473:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B474, B516, B524, B527, B529, B530, B535, B543, B550, B553;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      474: goto B474;
      516: goto B516;
      524: goto B524;
      527: goto B527;
      529: goto B529;
      530: goto B530;
      535: goto B535;
      543: goto B543;
      550: goto B550;
      553: goto B553;
    else D.Trap('invalid continuation') end;
  B474:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 < v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := RealBits(Abs(RealValue(v6)));
    D.Words[D.Check(D.Frame^+4)] := v7;
    if RealValue(1061752793)=0 then D.Trap('real division by zero');
    v8 := RealBits(RealValue(v7) / RealValue(1061752793));
    v9 := Trunc(RealValue(v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := RealBits(v11);
    v13 := RealBits(RealValue(v12) * RealValue(1061752793));
    v14 := RealBits(RealValue(v10) - RealValue(v13));
    D.Words[D.Check(D.Frame^+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := v15 and (3);
    D.Words[D.Check(D.Frame^+6)] := v16;
    v17 := v16 and (1);
    if v17=0 then begin D.Step(527); goto B527 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(RealValue(1061752793) - RealValue(v1));
    D.ResultWord(v2);
    PC := 524;
    D.Enter(13,D.Frame^);
    Exit;
  B524:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(530); goto B530 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 529;
    D.Enter(13,D.Frame^);
    Exit;
  B529:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(6) shr (v1 and 31)));
    if v2=0 then begin D.Step(543); goto B543 end else begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(v1)=0 then D.Trap('real division by zero');
    v2 := RealBits(RealValue(1065353216) / RealValue(v1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(553); goto B553 end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(-RealValue(v1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B555, B564;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      555: goto B555;
      564: goto B564;
    else D.Trap('invalid continuation') end;
  B555:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(RealValue(1070141401) - RealValue(v2));
    D.ResultWord(v3);
    PC := 564;
    D.Enter(4,D.Frame^);
    Exit;
  B564:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B565;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      565: goto B565;
    else D.Trap('invalid continuation') end;
  B565:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(RealValue(v2) * RealValue(v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := RealBits(RealValue(1036828505) * RealValue(v4));
    v6 := RealBits(RealValue(1065353216) + RealValue(v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := RealBits(RealValue(1015567108) * RealValue(v7));
    v9 := RealBits(RealValue(1065353216) + RealValue(v8));
    if RealValue(v9)=0 then D.Trap('real division by zero');
    v10 := RealBits(RealValue(v6) / RealValue(v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := RealBits(RealValue(v13) * RealValue(1056964608));
    v15 := RealBits(RealValue(v12) - RealValue(v14));
    if RealValue(v15)=0 then D.Trap('real division by zero');
    v16 := RealBits(RealValue(v11) / RealValue(v15));
    v17 := RealBits(RealValue(1065353216) + RealValue(v16));
    D.ResultWord(v17);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B618, B630, B633, B639, B642, B648, B654, B660, B666, B672, B678, B684, B690, B696, B702, B713;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      618: goto B618;
      630: goto B630;
      633: goto B633;
      639: goto B639;
      642: goto B642;
      648: goto B648;
      654: goto B654;
      660: goto B660;
      666: goto B666;
      672: goto B672;
      678: goto B678;
      684: goto B684;
      690: goto B690;
      696: goto B696;
      702: goto B702;
      713: goto B713;
    else D.Trap('invalid continuation') end;
  B618:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(633); goto B633 end else begin D.Step(630); goto B630 end;
  B630:
    D.Trap('TRAP 72');
    Exit;
  B633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=9));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(702); goto B702 end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B642:
    D.ResultWord(1065353216);
    D.ReturnFrame();
    Exit;
  B648:
    D.ResultWord(1076754516);
    D.ReturnFrame();
    Exit;
  B654:
    D.ResultWord(1089237797);
    D.ReturnFrame();
    Exit;
  B660:
    D.ResultWord(1101049645);
    D.ReturnFrame();
    Exit;
  B666:
    D.ResultWord(1113220224);
    D.ReturnFrame();
    Exit;
  B672:
    D.ResultWord(1125411268);
    D.ReturnFrame();
    Exit;
  B678:
    D.ResultWord(1137293025);
    D.ReturnFrame();
    Exit;
  B684:
    D.ResultWord(1149834305);
    D.ReturnFrame();
    Exit;
  B690:
    D.ResultWord(1161449297);
    D.ReturnFrame();
    Exit;
  B696:
    D.ResultWord(1174223015);
    D.ReturnFrame();
    Exit;
  B702:
    v1 := D.Argument();
    D.ResultWord(1185682667);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (10));
    D.ResultWord(v3);
    PC := 713;
    D.Enter(15,D.Frame^);
    Exit;
  B713:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B716, B725, B734, B737, B749, B752;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      716: goto B716;
      725: goto B725;
      734: goto B734;
      737: goto B737;
      749: goto B749;
      752: goto B752;
    else D.Trap('invalid continuation') end;
  B716:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(0)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(0)));
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(737); goto B737 end else begin D.Step(725); goto B725 end;
  B725:
    D.ResultWord(1065353216);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(-RealValue(v1));
    D.ResultWord(v2);
    PC := 734;
    D.Enter(6,D.Frame^);
    Exit;
  B734:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v4 := RealBits(RealValue(v3) / RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Trunc(RealValue(v1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := RealBits(v4);
    v6 := RealBits(RealValue(v3) - RealValue(v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    D.ResultWord(v6);
    PC := 749;
    D.Enter(14,D.Frame^);
    Exit;
  B749:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 752;
    D.Enter(15,D.Frame^);
    Exit;
  B752:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B755, B759;
  var v1: LongInt;
  begin
    case PC of
      755: goto B755;
      759: goto B759;
    else D.Trap('invalid continuation') end;
  B755:
    v1 := D.Argument();
    D.Store(v1);
    D.Trap('TRAP 70');
    Exit;
  B759:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B760, B767;
  var v1, v2: LongInt;
  begin
    case PC of
      760: goto B760;
      767: goto B767;
    else D.Trap('invalid continuation') end;
  B760:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Trap('TRAP 70');
    Exit;
  B767:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B768, B775;
  var v1, v2: LongInt;
  begin
    case PC of
      768: goto B768;
      775: goto B775;
    else D.Trap('invalid continuation') end;
  B768:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Trap('TRAP 70');
    Exit;
  B775:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B776;
  var v1, v2: LongInt;
  begin
    case PC of
      776: goto B776;
    else D.Trap('invalid continuation') end;
  B776:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B779, B786, B797, B803, B813, B818;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      779: goto B779;
      786: goto B786;
      797: goto B797;
      803: goto B803;
      813: goto B813;
      818: goto B818;
    else D.Trap('invalid continuation') end;
  B779:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 786;
    D.Invoke(D.Target(1),1);
    Exit;
  B786:
    v1 := D.Argument();
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(813); goto B813 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := RealBits(v2);
    D.ResultWord(v3);
    PC := 803;
    D.IndirectCall();
    Exit;
  B803:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(797); goto B797 end else begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 818;
    D.Invoke(D.Target(1),1);
    Exit;
  B818:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B823;
  begin
    case PC of
      823: goto B823;
    else D.Trap('invalid continuation') end;
  B823:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..110: Routine10;
    112..158: Routine1;
    173..188: Routine11;
    252..271: Routine12;
    333..356: Routine13;
    394..462: Routine3;
    464..473: Routine2;
    474..553: Routine4;
    555..564: Routine5;
    565..565: Routine14;
    618..713: Routine15;
    716..752: Routine6;
    755..759: Routine7;
    760..767: Routine8;
    768..775: Routine9;
    776..776: Routine16;
    779..818: Routine17;
    823..823: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
