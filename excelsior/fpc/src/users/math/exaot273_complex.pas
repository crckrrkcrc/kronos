unit ExAot273_Complex;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from math/Complex.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init273(var Image: TCodeModule);
procedure Run273(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init273(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    67,111,109,112,108,101,120,0,128,1,0,0,127,0,0,0,107,0,0,0,117,0,0,0,90,0,0,0,167,0,0,0,
    203,0,0,0,232,0,0,0,5,1,0,0,46,1,0,0,103,1,0,0,52,0,0,0,67,0,0,0);

  begin with Image do begin
    Name := 'Complex'; Path := Name+'.pas';
    Pool := 2; Procs := 13; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 4; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
  end end;

procedure Run273(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B52, B58;
  var v1, v2: LongInt;
  begin
    case PC of
      52: goto B52;
      58: goto B58;
    else D.Trap('invalid continuation') end;
  B52:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 58;
    D.Invoke(D.Target(1),1);
    Exit;
  B58:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 123456789;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B67, B73, B83, B89;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      67: goto B67;
      73: goto B73;
      83: goto B83;
      89: goto B89;
    else D.Trap('invalid continuation') end;
  B67:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(89); goto B89 end else begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 123456789);
    if v3=0 then begin D.Step(89); goto B89 end else begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 89;
    D.Invoke(D.Target(1),2);
    Exit;
  B89:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B90, B99;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      90: goto B90;
      99: goto B99;
    else D.Trap('invalid continuation') end;
  B90:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 99;
    D.Enter(11,D.Frame^);
    Exit;
  B99:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B107, B115;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      107: goto B107;
      115: goto B115;
    else D.Trap('invalid continuation') end;
  B107:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 115;
    D.Enter(12,D.Frame^);
    Exit;
  B115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B117, B125;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      117: goto B117;
      125: goto B125;
    else D.Trap('invalid continuation') end;
  B117:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 125;
    D.Enter(12,D.Frame^);
    Exit;
  B125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B127, B137, B147, B149, B151, B166;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      127: goto B127;
      137: goto B137;
      147: goto B147;
      149: goto B149;
      151: goto B151;
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B127:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(147); goto B147 end end else begin D.Step(137); goto B137 end;
  B137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Abs(v3);
    v5 := Ord(v4 <> 123456789);
    D.ResultWord(v5);
    begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Argument();
    if v1=0 then begin D.Step(151); goto B151 end else begin D.Step(149); goto B149 end;
  B149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 151;
    D.Enter(11,D.Frame^);
    Exit;
  B151:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v5)+2)] := -123456789;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 166;
    D.Enter(12,D.Frame^);
    Exit;
  B166:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B167, B182, B189, B192;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      167: goto B167;
      182: goto B182;
      189: goto B189;
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B167:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 123456789);
    if v4=0 then begin D.Step(189); goto B189 end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := RealBits(-RealValue(v2));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B189:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 192;
    D.Enter(11,D.Frame^);
    Exit;
  B192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := RealBits(-RealValue(v6));
    D.Words[D.Check(Int64(v4)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B203, B212, B228, B230;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      203: goto B203;
      212: goto B212;
      228: goto B228;
      230: goto B230;
    else D.Trap('invalid continuation') end;
  B203:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 212;
    D.Enter(11,D.Frame^);
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := RealBits(RealValue(v3) + RealValue(v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := RealBits(RealValue(v9) + RealValue(v11));
    D.Words[D.Check(Int64(v7)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v13);
    PC := 228;
    D.Enter(12,D.Frame^);
    Exit;
  B228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 230;
    D.Enter(12,D.Frame^);
    Exit;
  B230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B232, B241, B257, B259;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      232: goto B232;
      241: goto B241;
      257: goto B257;
      259: goto B259;
    else D.Trap('invalid continuation') end;
  B232:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 241;
    D.Enter(11,D.Frame^);
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := RealBits(RealValue(v3) - RealValue(v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := RealBits(RealValue(v9) - RealValue(v11));
    D.Words[D.Check(Int64(v7)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v13);
    PC := 257;
    D.Enter(12,D.Frame^);
    Exit;
  B257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 259;
    D.Enter(12,D.Frame^);
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B261, B270, B298, B300;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      261: goto B261;
      270: goto B270;
      298: goto B298;
      300: goto B300;
    else D.Trap('invalid continuation') end;
  B261:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 270;
    D.Enter(11,D.Frame^);
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := RealBits(RealValue(v3) * RealValue(v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := RealBits(RealValue(v8) * RealValue(v10));
    v12 := RealBits(RealValue(v6) - RealValue(v11));
    D.Words[D.Check(Int64(v1)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := RealBits(RealValue(v15) * RealValue(v17));
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := RealBits(RealValue(v20) * RealValue(v22));
    v24 := RealBits(RealValue(v18) + RealValue(v23));
    D.Words[D.Check(Int64(v13)+1)] := v24;
    v25 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v25);
    PC := 298;
    D.Enter(12,D.Frame^);
    Exit;
  B298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 300;
    D.Enter(12,D.Frame^);
    Exit;
  B300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B302, B311, B355, B357;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      302: goto B302;
      311: goto B311;
      355: goto B355;
      357: goto B357;
    else D.Trap('invalid continuation') end;
  B302:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 311;
    D.Enter(11,D.Frame^);
    Exit;
  B311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := RealBits(RealValue(v7) * RealValue(v9));
    v11 := RealBits(RealValue(v5) + RealValue(v10));
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := RealBits(RealValue(v14) * RealValue(v16));
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := RealBits(RealValue(v19) * RealValue(v21));
    v23 := RealBits(RealValue(v17) + RealValue(v22));
    v24 := D.Words[D.Check(D.Frame^+7)];
    if RealValue(v24)=0 then D.Trap('real division by zero');
    v25 := RealBits(RealValue(v23) / RealValue(v24));
    D.Words[D.Check(Int64(v12)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := D.Words[D.Check(Int64(v29)+1)];
    v31 := RealBits(RealValue(v28) * RealValue(v30));
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(Int64(v32)+1)];
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := D.Words[D.Check(Int64(v34)+0)];
    v36 := RealBits(RealValue(v33) * RealValue(v35));
    v37 := RealBits(RealValue(v31) - RealValue(v36));
    v38 := D.Words[D.Check(D.Frame^+7)];
    if RealValue(v38)=0 then D.Trap('real division by zero');
    v39 := RealBits(RealValue(v37) / RealValue(v38));
    D.Words[D.Check(Int64(v26)+1)] := v39;
    v40 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v40);
    PC := 355;
    D.Enter(12,D.Frame^);
    Exit;
  B355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 357;
    D.Enter(12,D.Frame^);
    Exit;
  B357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B359, B371, B377, B380, B382;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      359: goto B359;
      371: goto B371;
      377: goto B377;
      380: goto B380;
      382: goto B382;
    else D.Trap('invalid continuation') end;
  B359:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v6)));
    v8 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v6)));
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.ResultWord(0); begin D.Step(377); goto B377 end end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v4)));
    v6 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v4)));
    v7 := Ord(v5 = v6);
    D.ResultWord(v7);
    begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 380;
    D.Enter(12,D.Frame^);
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 382;
    D.Enter(12,D.Frame^);
    Exit;
  B382:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B384;
  begin
    case PC of
      384: goto B384;
    else D.Trap('invalid continuation') end;
  B384:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..58: Routine11;
    67..89: Routine12;
    90..99: Routine4;
    107..115: Routine2;
    117..125: Routine3;
    127..166: Routine1;
    167..192: Routine5;
    203..230: Routine6;
    232..259: Routine7;
    261..300: Routine8;
    302..357: Routine9;
    359..382: Routine10;
    384..384: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
