unit ExAot827_orbit;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from math/orbit.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init827(var Image: TCodeModule);
procedure Run827(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init827(var Image: TCodeModule);
  const DataBytes: array[0..47] of Byte = (
    111,114,98,105,116,0,0,0,210,1,0,0,40,0,0,0,97,0,0,0,135,0,0,0,186,0,0,0,224,0,0,0,
    229,0,0,0,234,0,0,0,34,1,0,0,92,1,0,0);

  begin with Image do begin
    Name := 'orbit'; Path := Name+'.pas';
    Pool := 2; Procs := 10; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 267;
    Imports[2].Target := 74;
  end end;

procedure Run827(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B40, B49, B65, B84;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      40: goto B40;
      49: goto B49;
      65: goto B65;
      84: goto B84;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 49;
    D.Invoke(D.Target(1),16);
    Exit;
  B49:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if RealValue(v2)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(1065353216) / RealValue(v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 65;
    D.Invoke(D.Target(1),4);
    Exit;
  B65:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := RealBits(RealValue(v2) - RealValue(v3));
    v5 := D.Argument();
    v6 := RealBits(RealValue(v5) * RealValue(v4));
    v7 := RealBits(RealValue(v6) * RealValue(1056964608));
    v8 := D.Argument();
    D.Words[D.Check(Int64(v8)+0)] := v7;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.ResultWord(v11);
    PC := 84;
    D.Invoke(D.Target(1),3);
    Exit;
  B84:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := RealBits(RealValue(v2) + RealValue(v3));
    v5 := D.Argument();
    v6 := RealBits(RealValue(v5) * RealValue(v4));
    v7 := RealBits(RealValue(v6) * RealValue(1056964608));
    v8 := D.Argument();
    D.Words[D.Check(Int64(v8)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B97;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      97: goto B97;
    else D.Trap('invalid continuation') end;
  B97:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    D.Words[D.Global(3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := RealBits(RealValue(v4) - RealValue(v5));
    D.Words[D.Global(4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := RealBits(RealValue(v7) + RealValue(v8));
    D.Words[D.Global(5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := RealBits(RealValue(v10) + RealValue(v11));
    D.Words[D.Global(6)] := v12;
    v13 := D.Words[D.Global(5)];
    v14 := D.Words[D.Global(3)];
    v15 := RealBits(RealValue(v13) - RealValue(v14));
    if RealValue(1145044992)=0 then D.Trap('real division by zero');
    v16 := RealBits(RealValue(v15) / RealValue(1145044992));
    D.Words[D.Global(7)] := v16;
    v17 := D.Words[D.Global(6)];
    v18 := D.Words[D.Global(4)];
    v19 := RealBits(RealValue(v17) - RealValue(v18));
    if RealValue(1133379584)=0 then D.Trap('real division by zero');
    v20 := RealBits(RealValue(v19) / RealValue(1133379584));
    D.Words[D.Global(8)] := v20;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B135, B142, B148, B154, B158, B160, B162;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      135: goto B135;
      142: goto B142;
      148: goto B148;
      154: goto B154;
      158: goto B158;
      160: goto B160;
      162: goto B162;
    else D.Trap('invalid continuation') end;
  B135:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(158); goto B158 end end else begin D.Step(142); goto B142 end;
  B142:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(158); goto B158 end end else begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(158); goto B158 end end else begin D.Step(154); goto B154 end;
  B154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 > v4);
    D.ResultWord(v5);
    begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Argument();
    if v1=0 then begin D.Step(162); goto B162 end else begin D.Step(160); goto B160 end;
  B160:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(3)];
    v4 := RealBits(RealValue(v2) - RealValue(v3));
    v5 := D.Words[D.Global(7)];
    if RealValue(v5)=0 then D.Trap('real division by zero');
    v6 := RealBits(RealValue(v4) / RealValue(v5));
    v7 := Trunc(RealValue(v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(4)];
    v11 := RealBits(RealValue(v9) - RealValue(v10));
    v12 := D.Words[D.Global(8)];
    if RealValue(v12)=0 then D.Trap('real division by zero');
    v13 := RealBits(RealValue(v11) / RealValue(v12));
    v14 := Trunc(RealValue(v13));
    v15 := LongInt(Int64(284) - (v14));
    D.Words[D.Check(Int64(v8)+0)] := v15;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B186, B197, B199, B223;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      186: goto B186;
      197: goto B197;
      199: goto B199;
      223: goto B223;
    else D.Trap('invalid continuation') end;
  B186:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 197;
    D.Enter(3,D.Frame^);
    Exit;
  B197:
    v1 := D.Argument();
    if v1=0 then begin D.Step(223); goto B223 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>299) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*25);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>24) then D.Trap('range');
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := v7 and (31);
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := D.Check(v6);
    if Cardinal(v8)>31 then D.Trap('set element');
    D.Words[v9] := D.Words[v9] or (1 shl v8);
    begin D.Step(223); goto B223 end;
  B223:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B224, B228;
  begin
    case PC of
      224: goto B224;
      228: goto B228;
    else D.Trap('invalid continuation') end;
  B224:
    D.ResultWord(1);
    PC := 228;
    D.Invoke(D.Target(2),1);
    Exit;
  B228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B229, B233;
  begin
    case PC of
      229: goto B229;
      233: goto B233;
    else D.Trap('invalid continuation') end;
  B229:
    D.ResultWord(0);
    PC := 233;
    D.Invoke(D.Target(2),1);
    Exit;
  B233:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B234, B245, B261, B267, B289;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      234: goto B234;
      245: goto B245;
      261: goto B261;
      267: goto B267;
      289: goto B289;
    else D.Trap('invalid continuation') end;
  B234:
    D.Reserve(3);
    v1 := D.Reserve(25);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 24;
    begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(245); goto B245 end else begin D.Step(261); goto B261 end;
  B261:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 299;
    begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>299) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*25);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v3,v4,25);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(267); goto B267 end else begin D.Step(289); goto B289 end;
  B289:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B290, B296, B301, B310, B321, B330, B332, B338, B347;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      290: goto B290;
      296: goto B296;
      301: goto B301;
      310: goto B310;
      321: goto B321;
      330: goto B330;
      332: goto B332;
      338: goto B338;
      347: goto B347;
    else D.Trap('invalid continuation') end;
  B290:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 301;
    D.Enter(1,D.Frame^);
    Exit;
  B301:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 > 50);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(330); goto B330 end end else begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(Abs(RealValue(v1)));
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(1092616192)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(1092616192)));
    v5 := Ord(v3 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(330); goto B330 end end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(Abs(RealValue(v1)));
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(1056964608)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(1056964608)));
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Argument();
    if v1=0 then begin D.Step(296); goto B296 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 50);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(347); goto B347 end end else begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := RealBits(Abs(RealValue(v1)));
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(1056964608)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(1056964608)));
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    begin D.Step(347); goto B347 end;
  B347:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B348, B429, B431, B437, B439, B445, B448, B450, B453, B459, B465;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      348: goto B348;
      429: goto B429;
      431: goto B431;
      437: goto B437;
      439: goto B439;
      445: goto B445;
      448: goto B448;
      450: goto B450;
      453: goto B453;
      459: goto B459;
      465: goto B465;
    else D.Trap('invalid continuation') end;
  B348:
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1069547520;
    D.Words[D.Check(D.Frame^+6)] := 1008981770;
    v1 := RealBits(RealValue(1008981770) * RealValue(1061158912));
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := RealBits(RealValue(v3) * RealValue(1120403456));
    v5 := RealBits(RealValue(v2) - RealValue(v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := RealBits(RealValue(v7) * RealValue(1120403456));
    v9 := RealBits(RealValue(v6) - RealValue(v8));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := RealBits(RealValue(v11) * RealValue(1120403456));
    v13 := RealBits(RealValue(v10) + RealValue(v12));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := RealBits(RealValue(v15) * RealValue(1120403456));
    v17 := RealBits(RealValue(v14) + RealValue(v16));
    D.Words[D.Check(D.Frame^+11)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := RealBits(RealValue(v20) * RealValue(1120403456));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := RealBits(RealValue(v22) * RealValue(1120403456));
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v21);
    D.ResultWord(v23);
    PC := 429;
    D.Enter(2,D.Frame^);
    Exit;
  B429:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(465); goto B465 end else begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)>RealValue(v2)));
    v4 := Ord(((v1 and $7fffffff)<=$7f800000) and ((v2 and $7fffffff)<=$7f800000) and (RealValue(v1)<RealValue(v2)));
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(459); goto B459 end else begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 448;
    D.Enter(8,D.Frame^);
    Exit;
  B448:
    v1 := D.Argument();
    if v1=0 then begin D.Step(453); goto B453 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 453;
    D.Enter(4,D.Frame^);
    Exit;
  B453:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := RealBits(RealValue(v1) + RealValue(v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(439); goto B439 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := RealBits(RealValue(v1) + RealValue(v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(431); goto B431 end;
  B465:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B466, B486, B487, B492;
  var v1, v2: LongInt;
  begin
    case PC of
      466: goto B466;
      486: goto B486;
      487: goto B487;
      492: goto B492;
    else D.Trap('invalid continuation') end;
  B466:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(2)] := v2;
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(1078530009);
    D.ResultWord(1075235811);
    PC := 486;
    D.Enter(2,D.Frame^);
    Exit;
  B486:
    PC := 487;
    D.Enter(9,D.Frame^);
    Exit;
  B487:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 492;
    D.Invoke(D.Target(3),1);
    Exit;
  B492:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..84: Routine1;
    97..97: Routine2;
    135..162: Routine3;
    186..223: Routine4;
    224..228: Routine5;
    229..233: Routine6;
    234..289: Routine7;
    290..347: Routine8;
    348..465: Routine9;
    466..492: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
