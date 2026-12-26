unit ExAot199_libCrash;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/libCrash.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init199(var Image: TCodeModule);
procedure Run199(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init199(var Image: TCodeModule);
  const DataBytes: array[0..43] of Byte = (
    108,105,98,67,114,97,115,104,0,0,0,0,117,1,0,0,24,0,0,0,79,1,0,0,239,0,0,0,38,1,0,0,
    99,0,0,0,3,0,0,0,100,0,0,0);

  begin with Image do begin
    Name := 'libCrash'; Path := Name+'.pas';
    Pool := 3; Procs := 6; Code := Procs;
    Multi := 1; Extra := 100;
    Globals := 11; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 55;
    Imports[2].Target := 0;
  end end;

procedure Run199(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24, B42, B90;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      24: goto B24;
      42: goto B42;
      90: goto B90;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    PC := 42;
    D.Invoke(D.Target(1),1);
    Exit;
  B42:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+17)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    D.Words[D.Check(Int64(v10)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v14)+9)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Global(0);
    v17 := LongInt(Int64(0) + (v16));
    D.Words[D.Check(Int64(v15)+4)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Check(D.Frame^+0);
    v20 := LongInt(Int64(0) + (v19));
    D.Words[D.Check(Int64(v18)+5)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Mask^;
    D.Words[D.Check(Int64(v21)+6)] := v22;
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := LongInt(Int64(v23) + (8));
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+5)];
    D.ForwardWords(v24,v26,6);
    v27 := D.Words[D.Global(2)];
    D.ResultWord(0);
    D.ResultWord(v27);
    D.ResultWord(v27);
    PC := 90;
    D.TransferProcess();
    Exit;
  B90:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B99, B109, B120, B123, B162, B176, B230, B237;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      99: goto B99;
      109: goto B109;
      120: goto B120;
      123: goto B123;
      162: goto B162;
      176: goto B176;
      230: goto B230;
      237: goto B237;
    else D.Trap('invalid continuation') end;
  B99:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (4));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 1);
    if v6=0 then begin D.Step(123); goto B123 end else begin D.Step(120); goto B120 end;
  B120:
    D.Trap('TRAP 72');
    Exit;
  B123:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (4));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Global(5)];
    v9 := LongInt(Int64(v8) + (4));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+17)];
    D.Words[D.Check(D.Frame^+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(Int64(v12)+17)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v17)+8)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v18)+2)] := 2;
    v19 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v19);
    D.ResultWord(0);
    PC := 162;
    D.Invoke(D.Target(1),3);
    Exit;
  B162:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(Int64(v4)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    PC := 176;
    D.Invoke(D.Target(1),2);
    Exit;
  B176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Words[D.Check(Int64(v8)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    D.Words[D.Check(Int64(v11)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := LongInt(Int64(v16) + (6));
    D.Words[D.Check(Int64(v14)+4)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(Int64(v20) + (8));
    D.ForwardWords(v19,v21,6);
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+4)];
    D.Words[D.Check(Int64(v23)+0)] := 1;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := LongInt(Int64(v24) + (4));
    Inc(D.Words[D.Check(v25)],1);
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := D.Words[D.Check(Int64(v26)+4)];
    D.Words[D.Check(Int64(v27)+0)] := 1;
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := LongInt(Int64(v28) + (4));
    Inc(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v30)+1)] := v31;
    PC := 230;
    D.Invoke(D.Target(1),1);
    Exit;
  B230:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Global(4);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 237;
    D.TransferProcess();
    Exit;
  B237:
    begin D.Step(109); goto B109 end;
  end;
  procedure Routine3;
  label B239, B253, B263, B268, B285, B293;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      239: goto B239;
      253: goto B253;
      263: goto B263;
      268: goto B268;
      285: goto B285;
      293: goto B293;
    else D.Trap('invalid continuation') end;
  B239:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    PC := 253;
    D.Invoke(D.Target(1),1);
    Exit;
  B253:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(268); goto B268 end else begin D.Step(263); goto B263 end;
  B263:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B268:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (14));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 285;
    D.Invoke(D.Target(3),4);
    Exit;
  B285:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Global(5);
    v3 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 293;
    D.TransferProcess();
    Exit;
  B293:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B294, B304, B314, B319, B334;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      294: goto B294;
      304: goto B304;
      314: goto B314;
      319: goto B319;
      334: goto B334;
    else D.Trap('invalid continuation') end;
  B294:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    PC := 304;
    D.Invoke(D.Target(1),1);
    Exit;
  B304:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(319); goto B319 end else begin D.Step(314); goto B314 end;
  B314:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (14));
    D.ForwardWords(v2,v4,64);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Global(5);
    v7 := D.Global(4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 334;
    D.TransferProcess();
    Exit;
  B334:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B335, B343, B351, B354, B365, B368;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      335: goto B335;
      343: goto B343;
      351: goto B351;
      354: goto B354;
      365: goto B365;
      368: goto B368;
    else D.Trap('invalid continuation') end;
  B335:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 343;
    D.Invoke(D.Target(1),1);
    Exit;
  B343:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(354); goto B354 end else begin D.Step(351); goto B351 end;
  B351:
    D.Trap('TRAP 72');
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(368); goto B368 end else begin D.Step(365); goto B365 end;
  B365:
    D.Trap('TRAP 72');
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+9)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B373, B398;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      373: goto B373;
      398: goto B398;
    else D.Trap('invalid continuation') end;
  B373:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    v1 := D.Mask^;
    D.Words[D.Global(6)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Token(0,5);
    v4 := D.Words[D.Global(3)];
    v5 := D.Global(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(100);
    D.ResultWord(v5);
    PC := 398;
    D.Invoke(D.Target(1),24);
    Exit;
  B398:
    v1 := D.Words[D.Global(6)];
    D.Mask^ := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..90: Routine1;
    99..237: Routine5;
    239..293: Routine3;
    294..334: Routine4;
    335..368: Routine2;
    373..398: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
