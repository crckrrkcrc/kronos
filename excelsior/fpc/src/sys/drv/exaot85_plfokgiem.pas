unit ExAot85_PLfokGIEM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv/PLfokGIEM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init85(var Image: TCodeModule);
procedure Run85(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init85(var Image: TCodeModule);
  const DataBytes: array[0..403] of Byte = (
    80,76,102,111,107,71,73,69,77,0,0,0,56,99,0,0,160,134,1,0,72,232,1,0,24,240,1,0,168,97,0,0,
    80,195,0,0,248,36,1,0,59,58,32,85,32,65,32,48,44,48,32,79,32,69,67,48,32,86,52,48,32,0,0,0,
    67,67,32,0,86,49,32,0,86,50,32,0,86,51,32,0,197,1,0,0,205,1,0,0,213,1,0,0,69,67,49,32,
    0,0,0,0,69,67,77,32,0,0,0,0,69,67,79,32,0,0,0,0,69,67,53,32,0,0,0,0,252,1,0,0,
    4,2,0,0,12,2,0,0,20,2,0,0,85,32,0,0,68,32,0,0,68,2,0,0,87,2,0,0,11,3,0,0,
    11,3,0,0,11,3,0,0,11,3,0,0,11,3,0,0,11,3,0,0,11,3,0,0,11,3,0,0,11,3,0,0,
    11,3,0,0,11,3,0,0,11,3,0,0,11,3,0,0,11,3,0,0,89,2,0,0,100,2,0,0,111,2,0,0,
    131,2,0,0,152,2,0,0,173,2,0,0,199,2,0,0,252,2,0,0,3,3,0,0,84,3,0,0,80,3,0,0,
    80,3,0,0,80,3,0,0,80,3,0,0,80,3,0,0,80,3,0,0,59,3,0,0,97,0,0,0,0,0,0,0,
    78,111,116,32,97,108,108,32,112,97,114,97,109,101,116,101,114,115,92,110,0,0,0,0,84,111,111,32,108,111,110,103,
    32,100,114,105,118,101,114,32,110,97,109,101,92,110,0,0,181,3,0,0,60,0,0,0,72,0,0,0,174,0,0,0,
    138,0,0,0,195,0,0,0,6,1,0,0,47,1,0,0,141,1,0,0,181,1,0,0,236,1,0,0,43,2,0,0,
    25,3,0,0,85,3,0,0,110,3,0,0,3,0,0,0,12,0,0,0);

  begin with Image do begin
    Name := 'PLfokGIEM'; Path := Name+'.pas';
    Pool := 84; Procs := 15; Code := Procs;
    Multi := 1; Extra := 12;
    Globals := 15; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 45;
    Imports[2].Target := 36;
    Imports[3].Target := 46;
    Imports[4].Target := 71;
    Imports[5].Target := 0;
    Imports[6].Target := 58;
    Imports[7].Target := 50;
    Imports[8].Target := 56;
  end end;

procedure Run85(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B60, B71;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      60: goto B60;
      71: goto B71;
    else D.Trap('invalid continuation') end;
  B60:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 71;
    D.Invoke(D.Target(7),31);
    Exit;
  B71:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B72, B77, B82, B88, B92, B97;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      72: goto B72;
      77: goto B77;
      82: goto B82;
      88: goto B88;
      92: goto B92;
      97: goto B97;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(1);
    v1 := D.Pool()+10;
    D.ResultWord(v1);
    begin D.Step(77); goto B77 end;
  B77:
    D.ResultWord(21);
    D.ResultWord(21);
    PC := 82;
    D.Enter(1,D.Frame^);
    Exit;
  B82:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(92); goto B92 end else begin D.Step(88); goto B88 end;
  B88:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B92:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+6)] := 0;
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v7)+7)] := 0;
    v8 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v8)+8)] := 3;
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v9)+9)] := 50000;
    v10 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+10)] := 4;
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v11)+11)] := 125000;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B138, B144, B145, B158;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      138: goto B138;
      144: goto B144;
      145: goto B145;
      158: goto B158;
    else D.Trap('invalid continuation') end;
  B138:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(145); goto B145 end else begin D.Step(144); goto B144 end;
  B144:
    D.ReturnFrame();
    Exit;
  B145:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := KronosDivide(v3,10,kdDiv);
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := KronosDivide(v6,10,kdMod);
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 158;
    D.Enter(4,v8);
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Check(Int64(v8)+48);
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    Inc(D.Words[D.Check(v11)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B174, B179, B190, B194;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      174: goto B174;
      179: goto B179;
      190: goto B190;
      194: goto B194;
    else D.Trap('invalid continuation') end;
  B174:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(190); goto B190 end else begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(48);
    v5 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  B190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdMod);
    D.ResultWord(v2);
    PC := 194;
    D.Enter(4,D.Frame^);
    Exit;
  B194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B195, B227, B245, B261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      195: goto B195;
      227: goto B227;
      245: goto B245;
      261: goto B261;
    else D.Trap('invalid continuation') end;
  B195:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+6)] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+7)] := v7;
    v8 := D.Check(D.Frame^+5);
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    Inc(D.Words[D.Check(v8)],v10);
    v11 := D.Check(D.Frame^+4);
    v12 := D.Words[D.Global(3)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    Inc(D.Words[D.Check(v11)],v13);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Check(D.Frame^+7);
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v14);
    D.ResultWord(31);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 227;
    D.Enter(3,D.Frame^);
    Exit;
  B227:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(44);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(31);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 245;
    D.Enter(3,D.Frame^);
    Exit;
  B245:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(31);
    D.ResultWord(v5);
    PC := 261;
    D.Enter(1,D.Frame^);
    Exit;
  B261:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B262;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      262: goto B262;
    else D.Trap('invalid continuation') end;
  B262:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v3)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(Int64(v8)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+5)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := LongInt(Int64(v18) - (v20));
    D.Words[D.Check(Int64(v17)+6)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(Int64(v22)+7)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+5)];
    v26 := LongInt(Int64(v23) - (v25));
    D.Words[D.Check(Int64(v22)+7)] := v26;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B303, B344, B362, B380, B396;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      303: goto B303;
      344: goto B344;
      362: goto B362;
      380: goto B380;
      396: goto B396;
    else D.Trap('invalid continuation') end;
  B303:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Check(D.Frame^+6);
    v10 := D.Words[D.Global(3)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    Inc(D.Words[D.Check(v9)],v11);
    v12 := D.Check(D.Frame^+5);
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    Inc(D.Words[D.Check(v12)],v14);
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Pool()+16;
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+0)] := v17;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Check(D.Frame^+8);
    v20 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v18);
    D.ResultWord(47);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 344;
    D.Enter(3,D.Frame^);
    Exit;
  B344:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>47) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(44);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(47);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 362;
    D.Enter(3,D.Frame^);
    Exit;
  B362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>47) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(47);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 380;
    D.Enter(3,D.Frame^);
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>47) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(47);
    D.ResultWord(v5);
    PC := 396;
    D.Enter(1,D.Frame^);
    Exit;
  B396:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B397;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      397: goto B397;
    else D.Trap('invalid continuation') end;
  B397:
    D.SaveValues();
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+7)] := v4;
    v5 := D.Check(D.Frame^-2);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    Inc(D.Words[D.Check(v5)],v7);
    v8 := D.Check(D.Frame^-1);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    Inc(D.Words[D.Check(v8)],v10);
    v11 := D.Check(D.Frame^+8);
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    Inc(D.Words[D.Check(v11)],v13);
    v14 := D.Check(D.Frame^+7);
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    Inc(D.Words[D.Check(v14)],v16);
    v17 := D.Check(D.Frame^+6);
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    Inc(D.Words[D.Check(v17)],v19);
    v20 := D.Check(D.Frame^+5);
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(Int64(v21)+5)];
    Inc(D.Words[D.Check(v20)],v22);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B437, B450, B453, B459, B461, B467, B469, B475, B477, B481;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      437: goto B437;
      450: goto B450;
      453: goto B453;
      459: goto B459;
      461: goto B461;
      467: goto B467;
      469: goto B469;
      475: goto B475;
      477: goto B477;
      481: goto B481;
    else D.Trap('invalid continuation') end;
  B437:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+20;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(477); goto B477 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B453:
    v1 := D.Pool()+17;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 459;
    D.Enter(1,D.Frame^);
    Exit;
  B459:
    begin D.Step(481); goto B481 end;
  B461:
    v1 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 467;
    D.Enter(1,D.Frame^);
    Exit;
  B467:
    begin D.Step(481); goto B481 end;
  B469:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 475;
    D.Enter(1,D.Frame^);
    Exit;
  B475:
    begin D.Step(481); goto B481 end;
  B477:
    v1 := D.Argument();
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B481:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+7;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B492, B505, B508, B514, B516, B522, B524, B530, B532, B538, B540, B544;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      492: goto B492;
      505: goto B505;
      508: goto B508;
      514: goto B514;
      516: goto B516;
      522: goto B522;
      524: goto B524;
      530: goto B530;
      532: goto B532;
      538: goto B538;
      540: goto B540;
      544: goto B544;
    else D.Trap('invalid continuation') end;
  B492:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+31;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(540); goto B540 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B508:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 514;
    D.Enter(1,D.Frame^);
    Exit;
  B514:
    begin D.Step(544); goto B544 end;
  B516:
    v1 := D.Pool()+25;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 522;
    D.Enter(1,D.Frame^);
    Exit;
  B522:
    begin D.Step(544); goto B544 end;
  B524:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 530;
    D.Enter(1,D.Frame^);
    Exit;
  B530:
    begin D.Step(544); goto B544 end;
  B532:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 538;
    D.Enter(1,D.Frame^);
    Exit;
  B538:
    begin D.Step(544); goto B544 end;
  B540:
    v1 := D.Argument();
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B544:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+3;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+11)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B555, B577, B580, B585, B588, B599, B600, B601, B607, B612, B618, B623, B628, B631, B638, B641, B643, B648, B651, B662, B664, B669, B672, B683, B685, B690, B693, B709, B711, B716, B719, B760, B764, B770, B771, B777, B778, B779, B782, B787, B789;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      555: goto B555;
      577: goto B577;
      580: goto B580;
      585: goto B585;
      588: goto B588;
      599: goto B599;
      600: goto B600;
      601: goto B601;
      607: goto B607;
      612: goto B612;
      618: goto B618;
      623: goto B623;
      628: goto B628;
      631: goto B631;
      638: goto B638;
      641: goto B641;
      643: goto B643;
      648: goto B648;
      651: goto B651;
      662: goto B662;
      664: goto B664;
      669: goto B669;
      672: goto B672;
      683: goto B683;
      685: goto B685;
      690: goto B690;
      693: goto B693;
      709: goto B709;
      711: goto B711;
      716: goto B716;
      719: goto B719;
      760: goto B760;
      764: goto B764;
      770: goto B770;
      771: goto B771;
      777: goto B777;
      778: goto B778;
      779: goto B779;
      782: goto B782;
      787: goto B787;
      789: goto B789;
    else D.Trap('invalid continuation') end;
  B555:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+37;
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord((v7>=0) and (v7<=24));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(778); goto B778 end else begin D.Step(577); goto B577 end;
  B577:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B580:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(588); goto B588 end else begin D.Step(585); goto B585 end;
  B585:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B599:
    PC := 600;
    D.Enter(2,D.Frame^);
    Exit;
  B600:
    D.ReturnFrame();
    Exit;
  B601:
    v1 := D.Pool()+35;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 607;
    D.Enter(1,D.Frame^);
    Exit;
  B607:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(782); goto B782 end;
  B612:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 618;
    D.Enter(1,D.Frame^);
    Exit;
  B618:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(782); goto B782 end;
  B623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(631); goto B631 end else begin D.Step(628); goto B628 end;
  B628:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B631:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    if v3=0 then begin D.Step(641); goto B641 end else begin D.Step(638); goto B638 end;
  B638:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B641:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(651); goto B651 end else begin D.Step(648); goto B648 end;
  B648:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(1))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 662;
    D.Enter(5,D.Frame^);
    Exit;
  B662:
    begin D.Step(782); goto B782 end;
  B664:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(669); goto B669 end;
  B669:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(1))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 683;
    D.Enter(6,D.Frame^);
    Exit;
  B683:
    begin D.Step(782); goto B782 end;
  B685:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(693); goto B693 end else begin D.Step(690); goto B690 end;
  B690:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(1))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(2))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 709;
    D.Enter(7,D.Frame^);
    Exit;
  B709:
    begin D.Step(782); goto B782 end;
  B711:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(719); goto B719 end else begin D.Step(716); goto B716 end;
  B716:
    D.ResultWord(163);
    D.ReturnFrame();
    Exit;
  B719:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(1))];
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(2))];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v12) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(3))];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v15) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v14)+(4))];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    if (5<0) or (5>v18) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(5))];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    if (6<0) or (6>v21) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v20)+(6))];
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v16);
    D.ResultWord(v19);
    D.ResultWord(v22);
    PC := 760;
    D.Enter(8,D.Frame^);
    Exit;
  B760:
    D.Release(2);
    begin D.Step(782); goto B782 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.ResultWord(v3);
    PC := 770;
    D.Enter(9,D.Frame^);
    Exit;
  B770:
    D.ReturnFrame();
    Exit;
  B771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.ResultWord(v3);
    PC := 777;
    D.Enter(10,D.Frame^);
    Exit;
  B777:
    D.ReturnFrame();
    Exit;
  B778:
    v1 := D.Argument();
    begin D.Step(779); goto B779 end;
  B779:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B782:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(789); goto B789 end else begin D.Step(787); goto B787 end;
  B787:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B789:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B793, B823, B826, B827, B844, B847, B848, B852;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      793: goto B793;
      823: goto B823;
      826: goto B826;
      827: goto B827;
      844: goto B844;
      847: goto B847;
      848: goto B848;
      852: goto B852;
    else D.Trap('invalid continuation') end;
  B793:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+62;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and (255);
    v9 := Ord((v8>=0) and (v8<=7));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(847); goto B847 end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B826:
    D.ReturnFrame();
    Exit;
  B827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 844;
    D.Enter(11,D.Frame^);
    Exit;
  B844:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B847:
    v1 := D.Argument();
    begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    begin D.Step(852); goto B852 end;
  B852:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B853, B871, B877;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      853: goto B853;
      871: goto B871;
      877: goto B877;
    else D.Trap('invalid continuation') end;
  B853:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 871;
    D.Invoke(D.Target(2),34);
    Exit;
  B871:
    v1 := D.Argument();
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 877;
    D.Invoke(D.Target(7),3);
    Exit;
  B877:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B878, B890, B896, B900, B901, B905, B907, B928, B934, B936, B948;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      878: goto B878;
      890: goto B890;
      896: goto B896;
      900: goto B900;
      901: goto B901;
      905: goto B905;
      907: goto B907;
      928: goto B928;
      934: goto B934;
      936: goto B936;
      948: goto B948;
    else D.Trap('invalid continuation') end;
  B878:
    D.SaveValues();
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+70;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 890;
    D.Invoke(D.Target(7),1);
    Exit;
  B890:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(900); goto B900 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.ExternalWord(D.Target(7),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B900:
    PC := 901;
    D.Enter(2,D.Frame^);
    Exit;
  B901:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(907); goto B907 end else begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B907:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+71;
    v5 := D.Token(0,12);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 928;
    D.Invoke(D.Target(2),33);
    Exit;
  B928:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(936); goto B936 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B936:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 948;
    D.Invoke(D.Target(6),4);
    Exit;
  B948:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B949, B958, B969, B973, B989, B1000, B1004, B1010, B1041, B1044, B1047, B1052;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      949: goto B949;
      958: goto B958;
      969: goto B969;
      973: goto B973;
      989: goto B989;
      1000: goto B1000;
      1004: goto B1004;
      1010: goto B1010;
      1041: goto B1041;
      1044: goto B1044;
      1047: goto B1047;
      1052: goto B1052;
    else D.Trap('invalid continuation') end;
  B949:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(973); goto B973 end else begin D.Step(958); goto B958 end;
  B958:
    v1 := D.Pool()+72;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 969;
    D.Invoke(D.Target(9),5);
    Exit;
  B969:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B973:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 7);
    if v6=0 then begin D.Step(1004); goto B1004 end else begin D.Step(989); goto B989 end;
  B989:
    v1 := D.Pool()+78;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1000;
    D.Invoke(D.Target(9),5);
    Exit;
  B1000:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1004:
    v1 := D.Token(0,13);
    D.ResultWord(v1);
    PC := 1010;
    D.Invoke(D.Target(6),6);
    Exit;
  B1010:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(8),2);
    v8 := D.ExternalWord(D.Target(8),3);
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := LongInt(Int64(1) + (1));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1041;
    D.Enter(14,D.Frame^);
    Exit;
  B1041:
    PC := 1044;
    D.Invoke(D.Target(6),8);
    Exit;
  B1044:
    PC := 1047;
    D.Invoke(D.Target(4),1);
    Exit;
  B1047:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1052;
    D.Invoke(D.Target(4),9);
    Exit;
  B1052:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..71: Routine1;
    72..97: Routine2;
    138..158: Routine4;
    174..194: Routine3;
    195..261: Routine5;
    262..262: Routine6;
    303..396: Routine7;
    397..397: Routine8;
    437..481: Routine9;
    492..544: Routine10;
    555..789: Routine11;
    793..852: Routine12;
    853..877: Routine13;
    878..948: Routine14;
    949..1052: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
