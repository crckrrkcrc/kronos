unit ExAot24_xRef;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cool/xRef.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init24(var Image: TCodeModule);
procedure Run24(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init24(var Image: TCodeModule);
  const DataBytes: array[0..531] of Byte = (
    120,82,101,102,0,0,0,0,116,105,109,101,32,99,111,110,102,108,105,99,116,58,32,37,115,32,73,77,80,79,82,84,
    115,32,37,115,0,0,0,0,174,7,0,0,186,7,0,0,212,7,0,0,232,7,0,0,10,8,0,0,18,8,0,0,
    46,8,0,0,60,8,0,0,80,8,0,0,102,8,0,0,114,8,0,0,246,7,0,0,58,10,0,0,58,10,0,0,
    58,10,0,0,58,10,0,0,55,9,0,0,225,8,0,0,225,8,0,0,196,8,0,0,70,9,0,0,115,9,0,0,
    144,9,0,0,205,9,0,0,58,10,0,0,58,10,0,0,58,10,0,0,58,10,0,0,58,10,0,0,58,10,0,0,
    58,10,0,0,58,10,0,0,126,8,0,0,169,8,0,0,58,10,0,0,58,10,0,0,58,10,0,0,58,10,0,0,
    58,10,0,0,58,10,0,0,58,10,0,0,58,10,0,0,58,10,0,0,58,10,0,0,58,10,0,0,58,10,0,0,
    58,10,0,0,58,10,0,0,222,9,0,0,19,10,0,0,38,10,0,0,2,10,0,0,238,9,0,0,227,9,0,0,
    249,9,0,0,118,101,114,115,105,111,110,32,37,100,32,35,32,37,100,0,118,101,114,115,105,111,110,32,37,100,32,35,
    32,37,100,0,114,0,0,0,114,0,0,0,37,115,46,114,101,102,0,0,37,115,46,115,121,109,0,0,133,12,0,0,
    184,12,0,0,184,12,0,0,184,12,0,0,184,12,0,0,175,12,0,0,184,12,0,0,154,12,0,0,184,13,0,0,
    18,13,0,0,23,13,0,0,72,11,0,0,205,11,0,0,196,12,0,0,88,13,0,0,139,13,0,0,168,0,0,0,
    187,0,0,0,245,0,0,0,222,1,0,0,162,1,0,0,192,1,0,0,116,7,0,0,8,2,0,0,24,2,0,0,
    54,2,0,0,76,2,0,0,157,2,0,0,196,2,0,0,18,3,0,0,116,3,0,0,162,3,0,0,212,3,0,0,
    214,4,0,0,241,4,0,0,20,5,0,0,65,5,0,0,131,5,0,0,223,5,0,0,63,6,0,0,116,6,0,0,
    247,6,0,0,60,7,0,0,85,7,0,0,68,10,0,0,212,10,0,0,245,11,0,0,43,12,0,0,11,12,0,0,
    91,12,0,0,8,0,0,0,32,0,0,0,4,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'xRef'; Path := Name+'.pas';
    Pool := 87; Procs := 42; Code := Procs;
    Multi := 2; Extra := 48;
    Globals := 16; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 56;
    Imports[2].Target := 34;
    Imports[3].Target := 37;
    Imports[4].Target := 36;
    Imports[5].Target := 53;
  end end;

procedure Run24(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B168, B174;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      168: goto B168;
      174: goto B174;
    else D.Trap('invalid continuation') end;
  B168:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 174;
    D.Invoke(D.Target(3),1);
    Exit;
  B174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+5)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+2)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B187, B199, B206, B211, B218, B225, B231, B238;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      187: goto B187;
      199: goto B199;
      206: goto B206;
      211: goto B211;
      218: goto B218;
      225: goto B225;
      231: goto B231;
      238: goto B238;
    else D.Trap('invalid continuation') end;
  B187:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(206); goto B206 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+5)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(225); goto B225 end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(225); goto B225 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(206); goto B206 end;
  B225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(238); goto B238 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B238:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B245, B249, B254, B264, B267, B276, B282, B287, B292, B365, B372, B383, B398;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      245: goto B245;
      249: goto B249;
      254: goto B254;
      264: goto B264;
      267: goto B267;
      276: goto B276;
      282: goto B282;
      287: goto B287;
      292: goto B292;
      365: goto B365;
      372: goto B372;
      383: goto B383;
      398: goto B398;
    else D.Trap('invalid continuation') end;
  B245:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(287); goto B287 end else begin D.Step(254); goto B254 end;
  B254:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5198416);
    if v3=0 then begin D.Step(267); goto B267 end else begin D.Step(264); goto B264 end;
  B264:
    D.Trap('TRAP 72');
    Exit;
  B267:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v2)+11)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(282); goto B282 end else begin D.Step(276); goto B276 end;
  B276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B282:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(249); goto B249 end;
  B287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 292;
    D.Invoke(D.Target(3),1);
    Exit;
  B292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+10)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (6));
    v12 := LongInt(Int64(v11) + (1));
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.Words[D.Check(Int64(v11)+0)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) + (4));
    v17 := LongInt(Int64(v16) + (1));
    v18 := -(1);
    D.Words[D.Check(Int64(v17)+0)] := v18;
    D.Words[D.Check(Int64(v16)+0)] := 2147483520;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := LongInt(Int64(v20) + (8));
    v22 := LongInt(Int64(v21) + (1));
    v23 := -(1);
    D.Words[D.Check(Int64(v22)+0)] := v23;
    D.Words[D.Check(Int64(v21)+0)] := 2147483520;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := LongInt(Int64(v25) + (11));
    v27 := LongInt(Int64(v26) + (1));
    v28 := -(1);
    D.Words[D.Check(Int64(v27)+0)] := v28;
    D.ResultWord(v26);
    D.ResultWord(v27);
    D.SaveValues();
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 365;
    D.Invoke(D.Target(4),1);
    Exit;
  B365:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 372;
    D.Invoke(D.Target(3),3);
    Exit;
  B372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(Int64(v2)+12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 383;
    D.Invoke(D.Target(4),3);
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 398;
    D.Invoke(D.Target(3),1);
    Exit;
  B398:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 5198416;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B418, B427;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      418: goto B418;
      427: goto B427;
    else D.Trap('invalid continuation') end;
  B418:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 427;
    D.Invoke(D.Target(3),1);
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Global(8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>31) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B448, B456;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      448: goto B448;
      456: goto B456;
    else D.Trap('invalid continuation') end;
  B448:
    D.Reserve(1);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 456;
    D.Invoke(D.Target(3),1);
    Exit;
  B456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 43;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+4)] := 1;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v9 := D.Words[D.Global(8)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+8)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B478, B485, B501, B503, B505, B507, B509, B511, B513, B515, B518, B519;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      478: goto B478;
      485: goto B485;
      501: goto B501;
      503: goto B503;
      505: goto B505;
      507: goto B507;
      509: goto B509;
      511: goto B511;
      513: goto B513;
      515: goto B515;
      518: goto B518;
      519: goto B519;
    else D.Trap('invalid continuation') end;
  B478:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(485); goto B485 end else begin D.Step(501); goto B501 end;
  B501:
    D.ResultWord(1);
    PC := 503;
    D.Enter(12,D.Frame^);
    Exit;
  B503:
    D.ResultWord(2);
    PC := 505;
    D.Enter(12,D.Frame^);
    Exit;
  B505:
    D.ResultWord(3);
    PC := 507;
    D.Enter(12,D.Frame^);
    Exit;
  B507:
    D.ResultWord(4);
    PC := 509;
    D.Enter(12,D.Frame^);
    Exit;
  B509:
    D.ResultWord(5);
    PC := 511;
    D.Enter(12,D.Frame^);
    Exit;
  B511:
    D.ResultWord(6);
    PC := 513;
    D.Enter(12,D.Frame^);
    Exit;
  B513:
    D.ResultWord(7);
    PC := 515;
    D.Enter(12,D.Frame^);
    Exit;
  B515:
    D.ResultWord(31);
    PC := 518;
    D.Enter(12,D.Frame^);
    Exit;
  B518:
    PC := 519;
    D.Enter(13,D.Frame^);
    Exit;
  B519:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B520;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      520: goto B520;
    else D.Trap('invalid continuation') end;
  B520:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Words[D.Check(Int64(v2)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (4));
    Inc(D.Words[D.Check(v11)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B536;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      536: goto B536;
    else D.Trap('invalid continuation') end;
  B536:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v4,v6)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    if (v14<0) or (v14>v16) then D.Trap('range');
    v17 := D.Bytes[D.ByteIndex(v11,v14)];
    v18 := LongInt(Cardinal(v17) shl (8 and 31));
    v19 := LongInt(Int64(v9) + (v18));
    D.Words[D.Check(Int64(v2)+0)] := v19;
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := LongInt(Int64(v20) + (4));
    Inc(D.Words[D.Check(v21)],2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B566, B574, B579;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      566: goto B566;
      574: goto B574;
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B566:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 574;
    D.Enter(16,v3);
    Exit;
  B574:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 579;
    D.Enter(16,v2);
    Exit;
  B579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := v2 or (v4);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B588, B609, B617, B622, B626, B627, B633, B637, B643, B649, B653, B654, B660, B664, B665, B668;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      588: goto B588;
      609: goto B609;
      617: goto B617;
      622: goto B622;
      626: goto B626;
      627: goto B627;
      633: goto B633;
      637: goto B637;
      643: goto B643;
      649: goto B649;
      653: goto B653;
      654: goto B654;
      660: goto B660;
      664: goto B664;
      665: goto B665;
      668: goto B668;
    else D.Trap('invalid continuation') end;
  B588:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Words[D.Check(Int64(v2)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (4));
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := Ord(v13 >= 8);
    if v14=0 then begin D.Step(617); goto B617 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (128));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(627); goto B627 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 626;
    D.Enter(15,v2);
    Exit;
  B626:
    D.ReturnFrame();
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(643); goto B643 end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 637;
    D.Enter(15,v2);
    Exit;
  B637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(654); goto B654 end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 653;
    D.Enter(16,v2);
    Exit;
  B653:
    D.ReturnFrame();
    Exit;
  B654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(665); goto B665 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 664;
    D.Enter(17,v2);
    Exit;
  B664:
    D.ReturnFrame();
    Exit;
  B665:
    D.Trap('TRAP 72');
    Exit;
  B668:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B669, B676, B702;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      669: goto B669;
      676: goto B676;
      702: goto B702;
    else D.Trap('invalid continuation') end;
  B669:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (4));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v13);
    v14 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := Ord(v15=0);
    if v16=0 then begin D.Step(676); goto B676 end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B708, B715, B735, B751, B768, B777, B785;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      708: goto B708;
      715: goto B715;
      735: goto B735;
      751: goto B751;
      768: goto B768;
      777: goto B777;
      785: goto B785;
    else D.Trap('invalid continuation') end;
  B708:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(715); goto B715 end;
  B715:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (4));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+11)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := Ord(v11 > v13);
    if v14=0 then begin D.Step(751); goto B751 end else begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := LongInt(Int64(v6) + (1025));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 751;
    D.Invoke(D.Target(3),3);
    Exit;
  B751:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (11));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(715); goto B715 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(785); goto B785 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    begin D.Step(785); goto B785 end;
  B785:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B786, B795, B824, B843, B853, B870;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      786: goto B786;
      795: goto B795;
      824: goto B824;
      843: goto B843;
      853: goto B853;
      870: goto B870;
    else D.Trap('invalid continuation') end;
  B786:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 795;
    D.Invoke(D.Target(3),1);
    Exit;
  B795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+14)];
    v13 := LongInt(Int64(v12) - (32));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+13)];
    v16 := Ord(v13 > v15);
    if v16=0 then begin D.Step(870); goto B870 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (12));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (13));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := D.Check(Int64(v9)+129);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 843;
    D.Invoke(D.Target(3),3);
    Exit;
  B843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(870); goto B870 end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(853); goto B853 end else begin D.Step(870); goto B870 end;
  B870:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v2)+(v3))] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (14));
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B884, B892, B898, B908, B920, B926, B929;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      884: goto B884;
      892: goto B892;
      898: goto B898;
      908: goto B908;
      920: goto B920;
      926: goto B926;
      929: goto B929;
    else D.Trap('invalid continuation') end;
  B884:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 892;
    D.Enter(18,v3);
    Exit;
  B892:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 32);
    if v2=0 then begin D.Step(908); goto B908 end else begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(920); goto B920 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (32));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(929); goto B929 end else begin D.Step(926); goto B926 end;
  B926:
    D.Trap('TRAP 72');
    Exit;
  B929:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B930, B952, B962, B979;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      930: goto B930;
      952: goto B952;
      962: goto B962;
      979: goto B979;
    else D.Trap('invalid continuation') end;
  B930:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+14)] := 32;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (13));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(128);
    D.ResultWord(4);
    PC := 952;
    D.Invoke(D.Target(3),3);
    Exit;
  B952:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(979); goto B979 end else begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(962); goto B962 end else begin D.Step(979); goto B979 end;
  B979:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B980, B994, B1000, B1008, B1011, B1014, B1018, B1021, B1040, B1042, B1050, B1053, B1066, B1074, B1079, B1084, B1089, B1093, B1096, B1102, B1135, B1144, B1155, B1158, B1171, B1180, B1186, B1191, B1196, B1198, B1207, B1222;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      980: goto B980;
      994: goto B994;
      1000: goto B1000;
      1008: goto B1008;
      1011: goto B1011;
      1014: goto B1014;
      1018: goto B1018;
      1021: goto B1021;
      1040: goto B1040;
      1042: goto B1042;
      1050: goto B1050;
      1053: goto B1053;
      1066: goto B1066;
      1074: goto B1074;
      1079: goto B1079;
      1084: goto B1084;
      1089: goto B1089;
      1093: goto B1093;
      1096: goto B1096;
      1102: goto B1102;
      1135: goto B1135;
      1144: goto B1144;
      1155: goto B1155;
      1158: goto B1158;
      1171: goto B1171;
      1180: goto B1180;
      1186: goto B1186;
      1191: goto B1191;
      1196: goto B1196;
      1198: goto B1198;
      1207: goto B1207;
      1222: goto B1222;
    else D.Trap('invalid continuation') end;
  B980:
    D.Reserve(7);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 994;
    D.Enter(19,v3);
    Exit;
  B994:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    PC := 1008;
    D.Enter(10,D.Frame^);
    Exit;
  B1008:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1014); goto B1014 end else begin D.Step(1011); goto B1011 end;
  B1011:
    D.Trap('TRAP 72');
    Exit;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1021); goto B1021 end else begin D.Step(1018); goto B1018 end;
  B1018:
    D.Trap('TRAP 72');
    Exit;
  B1021:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (11));
    D.ForwardWords(v4,v8,2);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (13));
    v11 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v10);
    PC := 1040;
    D.Enter(20,v11);
    Exit;
  B1040:
    begin D.Step(1074); goto B1074 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    PC := 1050;
    D.Enter(10,D.Frame^);
    Exit;
  B1050:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1066;
    D.Invoke(D.Target(3),3);
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 1074;
    D.Enter(19,v3);
    Exit;
  B1074:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1079;
    D.Enter(18,v2);
    Exit;
  B1079:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1084;
    D.Enter(15,v2);
    Exit;
  B1084:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1089;
    D.Enter(18,v2);
    Exit;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(28);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    D.Words[D.Check(Int64(v5)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+11)];
    D.Words[D.Check(Int64(v5)+1)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1135;
    D.Invoke(D.Target(4),4);
    Exit;
  B1135:
    D.Release(4);
    D.Words[D.Global(3)] := 139;
    D.Words[D.Global(2)] := 0;
    begin D.Step(1198); goto B1198 end;
  B1144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v2,v4)];
    v8 := Ord(v7 = 82);
    if v8=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1180;
    D.Enter(15,v4);
    Exit;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1186;
    D.Enter(18,v3);
    Exit;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1196;
    D.Enter(18,v2);
    Exit;
  B1196:
    begin D.Step(1186); goto B1186 end;
  B1198:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1222); goto B1222 end else begin D.Step(1207); goto B1207 end;
  B1207:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := LongInt(Int64(v6) + (9));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1222;
    D.Invoke(D.Target(3),3);
    Exit;
  B1222:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Check(Int64(v8)+17);
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1238, B1244;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1238: goto B1238;
      1244: goto B1244;
    else D.Trap('invalid continuation') end;
  B1238:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 1244;
    D.Invoke(D.Target(3),1);
    Exit;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v6)+1)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v8)+3)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+4)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1265, B1271, B1299;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1265: goto B1265;
      1271: goto B1271;
      1299: goto B1299;
    else D.Trap('invalid continuation') end;
  B1265:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 1271;
    D.Enter(8,D.Frame^);
    Exit;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+19)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+20)];
    if (v10<0) or (v10>v12) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+(v10))] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Check(Int64(v14)+18);
    v16 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v15);
    PC := 1299;
    D.Enter(25,v16);
    Exit;
  B1299:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1300, B1304, B1309, B1311, B1316, B1323, B1328, B1333, B1339, B1344;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1300: goto B1300;
      1304: goto B1304;
      1309: goto B1309;
      1311: goto B1311;
      1316: goto B1316;
      1323: goto B1323;
      1328: goto B1328;
      1333: goto B1333;
      1339: goto B1339;
      1344: goto B1344;
    else D.Trap('invalid continuation') end;
  B1300:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1323); goto B1323 end;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1311); goto B1311 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1339); goto B1339 end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1304); goto B1304 end;
  B1344:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1345, B1361, B1364, B1379, B1385, B1388, B1396, B1410;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1345: goto B1345;
      1361: goto B1361;
      1364: goto B1364;
      1379: goto B1379;
      1385: goto B1385;
      1388: goto B1388;
      1396: goto B1396;
      1410: goto B1410;
    else D.Trap('invalid continuation') end;
  B1345:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1364;
    D.Enter(8,D.Frame^);
    Exit;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+20)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    begin D.Step(1396); goto B1396 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1385); goto B1385 end;
  B1385:
    D.Trap('TRAP 72');
    Exit;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1396;
    D.Enter(27,v6);
    Exit;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1410;
    D.Enter(9,D.Frame^);
    Exit;
  B1410:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1411, B1420, B1423, B1429, B1433, B1439, B1445, B1455, B1464, B1466, B1471, B1478, B1485, B1493, B1499;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1411: goto B1411;
      1420: goto B1420;
      1423: goto B1423;
      1429: goto B1429;
      1433: goto B1433;
      1439: goto B1439;
      1445: goto B1445;
      1455: goto B1455;
      1464: goto B1464;
      1466: goto B1466;
      1471: goto B1471;
      1478: goto B1478;
      1485: goto B1485;
      1493: goto B1493;
      1499: goto B1499;
    else D.Trap('invalid continuation') end;
  B1411:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1420); goto B1420 end;
  B1420:
    D.Trap('TRAP 72');
    Exit;
  B1423:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1429;
    D.Invoke(D.Target(3),1);
    Exit;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1433;
    D.Enter(18,v2);
    Exit;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1439;
    D.Enter(16,v3);
    Exit;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1445;
    D.Enter(15,v3);
    Exit;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1455); goto B1455 end;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    D.ReturnFrame();
    Exit;
  B1464:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1478); goto B1478 end;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1466); goto B1466 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1493); goto B1493 end;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    D.ReturnFrame();
    Exit;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1503, B1509, B1525, B1536, B1543, B1562, B1567, B1582, B1598;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1503: goto B1503;
      1509: goto B1509;
      1525: goto B1525;
      1536: goto B1536;
      1543: goto B1543;
      1562: goto B1562;
      1567: goto B1567;
      1582: goto B1582;
      1598: goto B1598;
    else D.Trap('invalid continuation') end;
  B1503:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    PC := 1509;
    D.Enter(8,D.Frame^);
    Exit;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1536); goto B1536 end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+(0))] := v5;
    D.ReturnFrame();
    Exit;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Check(Int64(v4)+21);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Check(Int64(v6)+22);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 1562;
    D.Invoke(D.Target(3),3);
    Exit;
  B1562:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(1562); goto B1562 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+(v3))] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Check(Int64(v7)+18);
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v8);
    PC := 1598;
    D.Enter(25,v9);
    Exit;
  B1598:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1599, B1610, B1621, B1623, B1626, B1631, B1641, B1651;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1599: goto B1599;
      1610: goto B1610;
      1621: goto B1621;
      1623: goto B1623;
      1626: goto B1626;
      1631: goto B1631;
      1641: goto B1641;
      1651: goto B1651;
    else D.Trap('invalid continuation') end;
  B1599:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    v6 := Ord(v3 > v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1621); goto B1621 end end else begin D.Step(1610); goto B1610 end;
  B1610:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := Ord(v6 = 2147483520);
    D.ResultWord(v7);
    begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1631); goto B1631 end else begin D.Step(1623); goto B1623 end;
  B1623:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1626;
    D.Enter(8,D.Frame^);
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1641); goto B1641 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(1641); goto B1641 end;
  B1641:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1651;
    D.Enter(9,D.Frame^);
    Exit;
  B1651:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1652, B1666, B1669, B1680, B1695, B1706, B1719;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      1652: goto B1652;
      1666: goto B1666;
      1669: goto B1669;
      1680: goto B1680;
      1695: goto B1695;
      1706: goto B1706;
      1719: goto B1719;
    else D.Trap('invalid continuation') end;
  B1652:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(0))];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1669); goto B1669 end else begin D.Step(1666); goto B1666 end;
  B1666:
    D.Trap('TRAP 72');
    Exit;
  B1669:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+21);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+22);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1680;
    D.Invoke(D.Target(3),3);
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (13));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := LongInt(Int64(v6) - (32));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 1695;
    D.Invoke(D.Target(3),3);
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1706;
    D.Invoke(D.Target(3),3);
    Exit;
  B1706:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1719;
    D.Invoke(D.Target(3),3);
    Exit;
  B1719:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(0))];
    D.Words[D.Check(Int64(v2)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+18)];
    D.Words[D.Check(Int64(v10)+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) + (6));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := LongInt(Int64(v17) + (12));
    D.ForwardWords(v16,v18,2);
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := LongInt(Int64(v21) + (8));
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Check(Int64(v23)+19);
    D.ForwardWords(v22,v24,2);
    v25 := D.Words[D.Check(D.Frame^)];
    v26 := D.Words[D.Check(Int64(v25)+7)];
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := LongInt(Int64(v27) + (4));
    v29 := D.Words[D.Check(D.Frame^)];
    v30 := LongInt(Int64(v29) + (15));
    D.ForwardWords(v28,v30,2);
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := D.Words[D.Check(Int64(v31)+7)];
    v33 := D.Words[D.Check(Int64(v32)+0)];
    v34 := LongInt(Int64(v33) + (11));
    v35 := D.Words[D.Check(D.Frame^)];
    v36 := LongInt(Int64(v35) + (9));
    D.ForwardWords(v34,v36,2);
    v37 := D.Words[D.Check(D.Frame^)];
    v38 := D.Words[D.Check(Int64(v37)+7)];
    v39 := D.Words[D.Check(Int64(v38)+0)];
    D.Words[D.Check(Int64(v39)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1783, B1802, B1813, B1832, B1851;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1783: goto B1783;
      1802: goto B1802;
      1813: goto B1813;
      1832: goto B1832;
      1851: goto B1851;
    else D.Trap('invalid continuation') end;
  B1783:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+20);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(4);
    PC := 1802;
    D.Invoke(D.Target(3),3);
    Exit;
  B1802:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1832); goto B1832 end else begin D.Step(1813); goto B1813 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1813); goto B1813 end else begin D.Step(1832); goto B1832 end;
  B1832:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+21);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+22);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Check(Int64(v6)+18);
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 1851;
    D.Enter(25,v8);
    Exit;
  B1851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1852, B1863;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1852: goto B1852;
      1863: goto B1863;
    else D.Trap('invalid continuation') end;
  B1852:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 1863;
    D.Invoke(D.Target(3),1);
    Exit;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B1877, B1889, B1893, B1899, B1904;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1877: goto B1877;
      1889: goto B1889;
      1893: goto B1893;
      1899: goto B1899;
      1904: goto B1904;
    else D.Trap('invalid continuation') end;
  B1877:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1889); goto B1889 end;
  B1889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1899); goto B1899 end;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1893); goto B1893 end;
  B1904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1908, B1918, B1934, B1940, B1962, B1966, B1972, B1978, B1984, B1990, B1996, B2002, B2004, B2010, B2016, B2022, B2024, B2030, B2036, B2038, B2044, B2050, B2056, B2058, B2064, B2066, B2072, B2078, B2084, B2094, B2100, B2106, B2108, B2114, B2128, B2134, B2140, B2150, B2156, B2160, B2162, B2166, B2172, B2174, B2180, B2192, B2196, B2202, B2208, B2214, B2217, B2220, B2224, B2230, B2236, B2241, B2244, B2248, B2252, B2256, B2260, B2270, B2273, B2277, B2281, B2285, B2290, B2293, B2313, B2320, B2322, B2326, B2334, B2338, B2344, B2351, B2354, B2359, B2363, B2367, B2371, B2374, B2377, B2381, B2387, B2393, B2399, B2405, B2416, B2419, B2423, B2427, B2431, B2435, B2445, B2448;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1908: goto B1908;
      1918: goto B1918;
      1934: goto B1934;
      1940: goto B1940;
      1962: goto B1962;
      1966: goto B1966;
      1972: goto B1972;
      1978: goto B1978;
      1984: goto B1984;
      1990: goto B1990;
      1996: goto B1996;
      2002: goto B2002;
      2004: goto B2004;
      2010: goto B2010;
      2016: goto B2016;
      2022: goto B2022;
      2024: goto B2024;
      2030: goto B2030;
      2036: goto B2036;
      2038: goto B2038;
      2044: goto B2044;
      2050: goto B2050;
      2056: goto B2056;
      2058: goto B2058;
      2064: goto B2064;
      2066: goto B2066;
      2072: goto B2072;
      2078: goto B2078;
      2084: goto B2084;
      2094: goto B2094;
      2100: goto B2100;
      2106: goto B2106;
      2108: goto B2108;
      2114: goto B2114;
      2128: goto B2128;
      2134: goto B2134;
      2140: goto B2140;
      2150: goto B2150;
      2156: goto B2156;
      2160: goto B2160;
      2162: goto B2162;
      2166: goto B2166;
      2172: goto B2172;
      2174: goto B2174;
      2180: goto B2180;
      2192: goto B2192;
      2196: goto B2196;
      2202: goto B2202;
      2208: goto B2208;
      2214: goto B2214;
      2217: goto B2217;
      2220: goto B2220;
      2224: goto B2224;
      2230: goto B2230;
      2236: goto B2236;
      2241: goto B2241;
      2244: goto B2244;
      2248: goto B2248;
      2252: goto B2252;
      2256: goto B2256;
      2260: goto B2260;
      2270: goto B2270;
      2273: goto B2273;
      2277: goto B2277;
      2281: goto B2281;
      2285: goto B2285;
      2290: goto B2290;
      2293: goto B2293;
      2313: goto B2313;
      2320: goto B2320;
      2322: goto B2322;
      2326: goto B2326;
      2334: goto B2334;
      2338: goto B2338;
      2344: goto B2344;
      2351: goto B2351;
      2354: goto B2354;
      2359: goto B2359;
      2363: goto B2363;
      2367: goto B2367;
      2371: goto B2371;
      2374: goto B2374;
      2377: goto B2377;
      2381: goto B2381;
      2387: goto B2387;
      2393: goto B2393;
      2399: goto B2399;
      2405: goto B2405;
      2416: goto B2416;
      2419: goto B2419;
      2423: goto B2423;
      2427: goto B2427;
      2431: goto B2431;
      2435: goto B2435;
      2445: goto B2445;
      2448: goto B2448;
    else D.Trap('invalid continuation') end;
  B1908:
    D.SaveValues();
    D.Reserve(24);
    v1 := D.Pool()+10;
    D.Words[D.Check(D.Frame^+33)] := v1;
    PC := 1918;
    D.Enter(23,D.Frame^);
    Exit;
  B1918:
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    PC := 1934;
    D.Enter(33,D.Frame^);
    Exit;
  B1934:
    D.Words[D.Check(D.Frame^+31)] := 2147483520;
    D.Words[D.Check(D.Frame^+32)] := 2147483520;
    begin D.Step(1940); goto B1940 end;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+23)] := v4;
    v5 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+23)];
    v7 := LongInt(Int64(v6) - (32));
    v8 := Ord((v7>=0) and (v7<=54));
    D.ResultWord(v7);
    if v8=0 then begin PC := 2617; Exit end else begin D.Step(1962); goto B1962 end;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+33)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1966:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 1972;
    D.Enter(21,D.Frame^);
    Exit;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+27)];
    D.Words[D.Check(Int64(v1)+4)] := 2147483520;
    begin D.Step(1940); goto B1940 end;
  B1978:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 1984;
    D.Enter(21,D.Frame^);
    Exit;
  B1984:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1990;
    D.Enter(22,D.Frame^);
    Exit;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1996;
    D.Enter(18,D.Frame^);
    Exit;
  B1996:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 2002;
    D.Enter(18,D.Frame^);
    Exit;
  B2002:
    begin D.Step(1940); goto B1940 end;
  B2004:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 2010;
    D.Enter(21,D.Frame^);
    Exit;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2016;
    D.Enter(22,D.Frame^);
    Exit;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2022;
    D.Enter(22,D.Frame^);
    Exit;
  B2022:
    begin D.Step(1940); goto B1940 end;
  B2024:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 2030;
    D.Enter(21,D.Frame^);
    Exit;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2036;
    D.Enter(22,D.Frame^);
    Exit;
  B2036:
    begin D.Step(1940); goto B1940 end;
  B2038:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 2044;
    D.Enter(21,D.Frame^);
    Exit;
  B2044:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2050;
    D.Enter(22,D.Frame^);
    Exit;
  B2050:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2056;
    D.Enter(18,D.Frame^);
    Exit;
  B2056:
    begin D.Step(1940); goto B1940 end;
  B2058:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(36);
    PC := 2064;
    D.Enter(21,D.Frame^);
    Exit;
  B2064:
    begin D.Step(1940); goto B1940 end;
  B2066:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(37);
    PC := 2072;
    D.Enter(21,D.Frame^);
    Exit;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2078;
    D.Enter(22,D.Frame^);
    Exit;
  B2078:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 2084;
    D.Enter(18,D.Frame^);
    Exit;
  B2084:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := D.Words[D.Check(D.Frame^+31)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.Words[D.Check(D.Frame^+31)] := 2147483520;
    begin D.Step(1940); goto B1940 end;
  B2094:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 2100;
    D.Enter(21,D.Frame^);
    Exit;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2106;
    D.Enter(22,D.Frame^);
    Exit;
  B2106:
    begin D.Step(1940); goto B1940 end;
  B2108:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 2114;
    D.Enter(21,D.Frame^);
    Exit;
  B2114:
    v1 := D.Words[D.Check(D.Frame^+27)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+27)];
    v3 := D.Words[D.Check(D.Frame^+32)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    D.Words[D.Check(D.Frame^+32)] := 2147483520;
    begin D.Step(1940); goto B1940 end;
  B2128:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 2134;
    D.Enter(21,D.Frame^);
    Exit;
  B2134:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2140;
    D.Enter(22,D.Frame^);
    Exit;
  B2140:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := D.Words[D.Check(D.Frame^+32)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.Words[D.Check(D.Frame^+32)] := 2147483520;
    begin D.Step(1940); goto B1940 end;
  B2150:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    D.ResultWord(41);
    PC := 2156;
    D.Enter(21,D.Frame^);
    Exit;
  B2156:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2160;
    D.Enter(18,D.Frame^);
    Exit;
  B2160:
    begin D.Step(1940); goto B1940 end;
  B2162:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    PC := 2166;
    D.Enter(22,D.Frame^);
    Exit;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2172;
    D.Enter(22,D.Frame^);
    Exit;
  B2172:
    begin D.Step(1940); goto B1940 end;
  B2174:
    v1 := D.Check(D.Frame^+28);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2180;
    D.Invoke(D.Target(3),1);
    Exit;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+28)];
    D.Words[D.Check(Int64(v1)+4)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+28)];
    D.Words[D.Check(Int64(v2)+3)] := 2147483520;
    v3 := D.Check(D.Frame^+25);
    D.ResultWord(v3);
    PC := 2192;
    D.Enter(20,D.Frame^);
    Exit;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+28)];
    D.ResultWord(v1);
    PC := 2196;
    D.Enter(22,D.Frame^);
    Exit;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+28)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2202;
    D.Enter(18,D.Frame^);
    Exit;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+28)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2208;
    D.Enter(18,D.Frame^);
    Exit;
  B2208:
    v1 := D.Check(D.Frame^+32);
    v2 := D.Words[D.Check(D.Frame^+28)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2214;
    D.Enter(35,D.Frame^);
    Exit;
  B2214:
    begin D.Step(1940); goto B1940 end;
  B2217:
    v1 := D.Check(D.Frame^+26);
    D.ResultWord(v1);
    PC := 2220;
    D.Enter(8,D.Frame^);
    Exit;
  B2220:
    v1 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v1);
    PC := 2224;
    D.Enter(20,D.Frame^);
    Exit;
  B2224:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2230;
    D.Enter(22,D.Frame^);
    Exit;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2236;
    D.Enter(18,D.Frame^);
    Exit;
  B2236:
    v1 := D.Check(D.Frame^+31);
    v2 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2241;
    D.Enter(9,D.Frame^);
    Exit;
  B2241:
    begin D.Step(1940); goto B1940 end;
  B2244:
    v1 := D.Check(D.Frame^+25);
    D.ResultWord(v1);
    PC := 2248;
    D.Enter(20,D.Frame^);
    Exit;
  B2248:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    PC := 2252;
    D.Enter(22,D.Frame^);
    Exit;
  B2252:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2256;
    D.Enter(18,D.Frame^);
    Exit;
  B2256:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2260;
    D.Enter(18,D.Frame^);
    Exit;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2270;
    D.Enter(34,D.Frame^);
    Exit;
  B2270:
    begin D.Step(1940); goto B1940 end;
  B2273:
    v1 := D.Check(D.Frame^+25);
    D.ResultWord(v1);
    PC := 2277;
    D.Enter(20,D.Frame^);
    Exit;
  B2277:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    PC := 2281;
    D.Enter(22,D.Frame^);
    Exit;
  B2281:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2285;
    D.Enter(18,D.Frame^);
    Exit;
  B2285:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2322); goto B2322 end else begin D.Step(2290); goto B2290 end;
  B2290:
    v1 := D.Check(D.Frame^+26);
    D.ResultWord(v1);
    PC := 2293;
    D.Enter(8,D.Frame^);
    Exit;
  B2293:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := D.Words[D.Check(D.Frame^+27)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+26)];
    D.Words[D.Check(Int64(v5)+3)] := 0;
    v6 := D.Words[D.Check(D.Frame^+26)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v7);
    PC := 2313;
    D.Enter(18,D.Frame^);
    Exit;
  B2313:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2320;
    D.Enter(9,D.Frame^);
    Exit;
  B2320:
    begin D.Step(2326); goto B2326 end;
  B2322:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2326;
    D.Enter(18,D.Frame^);
    Exit;
  B2326:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := Ord(v1 = 49);
    if v2=0 then begin D.Step(1940); goto B1940 end else begin D.Step(2334); goto B2334 end;
  B2334:
    v1 := D.Check(D.Frame^+30);
    D.ResultWord(v1);
    PC := 2338;
    D.Enter(18,D.Frame^);
    Exit;
  B2338:
    v1 := D.Words[D.Check(D.Frame^+30)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Check(D.Frame^+30)] := v2;
    begin D.Step(2344); goto B2344 end;
  B2344:
    v1 := D.Words[D.Check(D.Frame^+30)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1940); goto B1940 end else begin D.Step(2351); goto B2351 end;
  B2351:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2354;
    D.Enter(15,D.Frame^);
    Exit;
  B2354:
    v1 := D.Check(D.Frame^+30);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2344); goto B2344 end;
  B2359:
    v1 := D.Check(D.Frame^+25);
    D.ResultWord(v1);
    PC := 2363;
    D.Enter(20,D.Frame^);
    Exit;
  B2363:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    PC := 2367;
    D.Enter(22,D.Frame^);
    Exit;
  B2367:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2371;
    D.Enter(18,D.Frame^);
    Exit;
  B2371:
    begin D.Step(1940); goto B1940 end;
  B2374:
    v1 := D.Check(D.Frame^+26);
    D.ResultWord(v1);
    PC := 2377;
    D.Enter(8,D.Frame^);
    Exit;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v1);
    PC := 2381;
    D.Enter(20,D.Frame^);
    Exit;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2387;
    D.Enter(22,D.Frame^);
    Exit;
  B2387:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 2393;
    D.Enter(18,D.Frame^);
    Exit;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 2399;
    D.Enter(18,D.Frame^);
    Exit;
  B2399:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2405;
    D.Enter(18,D.Frame^);
    Exit;
  B2405:
    v1 := D.Words[D.Check(D.Frame^+26)];
    D.Words[D.Check(Int64(v1)+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+26)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2416;
    D.Enter(9,D.Frame^);
    Exit;
  B2416:
    begin D.Step(1940); goto B1940 end;
  B2419:
    v1 := D.Check(D.Frame^+25);
    D.ResultWord(v1);
    PC := 2423;
    D.Enter(20,D.Frame^);
    Exit;
  B2423:
    v1 := D.Check(D.Frame^+27);
    D.ResultWord(v1);
    PC := 2427;
    D.Enter(22,D.Frame^);
    Exit;
  B2427:
    v1 := D.Check(D.Frame^+29);
    D.ResultWord(v1);
    PC := 2431;
    D.Enter(18,D.Frame^);
    Exit;
  B2431:
    v1 := D.Check(D.Frame^+30);
    D.ResultWord(v1);
    PC := 2435;
    D.Enter(18,D.Frame^);
    Exit;
  B2435:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+27)];
    v3 := D.Words[D.Check(D.Frame^+29)];
    v4 := D.Words[D.Check(D.Frame^+30)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2445;
    D.Enter(28,D.Frame^);
    Exit;
  B2445:
    begin D.Step(1940); goto B1940 end;
  B2448:
    v1 := D.Check(D.Frame^+25);
    D.ResultWord(v1);
    PC := 2452;
    D.Enter(20,D.Frame^);
    Exit;
  end;
  procedure Routine14_1;
  label B2452, B2456, B2460, B2468, B2485, B2488, B2496, B2509, B2513, B2517, B2523, B2526, B2528, B2531, B2535, B2539, B2542, B2546, B2550, B2553, B2557, B2561, B2562, B2566, B2576, B2579, B2583, B2590, B2593, B2598, B2601, B2608, B2612, B2617, B2618, B2625;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2452: goto B2452;
      2456: goto B2456;
      2460: goto B2460;
      2468: goto B2468;
      2485: goto B2485;
      2488: goto B2488;
      2496: goto B2496;
      2509: goto B2509;
      2513: goto B2513;
      2517: goto B2517;
      2523: goto B2523;
      2526: goto B2526;
      2528: goto B2528;
      2531: goto B2531;
      2535: goto B2535;
      2539: goto B2539;
      2542: goto B2542;
      2546: goto B2546;
      2550: goto B2550;
      2553: goto B2553;
      2557: goto B2557;
      2561: goto B2561;
      2562: goto B2562;
      2566: goto B2566;
      2576: goto B2576;
      2579: goto B2579;
      2583: goto B2583;
      2590: goto B2590;
      2593: goto B2593;
      2598: goto B2598;
      2601: goto B2601;
      2608: goto B2608;
      2612: goto B2612;
      2617: goto B2617;
      2618: goto B2618;
      2625: goto B2625;
    else D.Trap('invalid continuation') end;
  B2452:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2456;
    D.Enter(18,D.Frame^);
    Exit;
  B2456:
    v1 := D.Check(D.Frame^+29);
    D.ResultWord(v1);
    PC := 2460;
    D.Enter(18,D.Frame^);
    Exit;
  B2460:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(v1 >= 32);
    if v2=0 then begin PC := 1940; Exit end else begin D.Step(2468); goto B2468 end;
  B2468:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := LongInt(Int64(v2) - (32));
    v4 := D.Words[D.Check(D.Frame^+13)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+27)] := v5;
    v6 := D.Words[D.Check(D.Frame^+27)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(2488); goto B2488 end else begin D.Step(2485); goto B2485 end;
  B2485:
    D.Trap('TRAP 72');
    Exit;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin PC := 1940; Exit end else begin D.Step(2496); goto B2496 end;
  B2496:
    v1 := D.Words[D.Check(D.Frame^+27)];
    v2 := D.Words[D.Check(D.Frame^+29)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+27)];
    v4 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin PC := 1940; Exit end;
  B2509:
    v1 := D.Check(D.Frame^+25);
    D.ResultWord(v1);
    PC := 2513;
    D.Enter(20,D.Frame^);
    Exit;
  B2513:
    v1 := D.Check(D.Frame^+30);
    D.ResultWord(v1);
    PC := 2517;
    D.Enter(18,D.Frame^);
    Exit;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+30)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2523;
    D.Enter(31,D.Frame^);
    Exit;
  B2523:
    begin PC := 1940; Exit end;
  B2526:
    PC := 2528;
    D.Enter(24,D.Frame^);
    Exit;
  B2528:
    begin PC := 1940; Exit end;
  B2531:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2535;
    D.Enter(18,D.Frame^);
    Exit;
  B2535:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    PC := 2539;
    D.Enter(26,D.Frame^);
    Exit;
  B2539:
    begin PC := 1940; Exit end;
  B2542:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2546;
    D.Enter(18,D.Frame^);
    Exit;
  B2546:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    PC := 2550;
    D.Enter(30,D.Frame^);
    Exit;
  B2550:
    begin PC := 1940; Exit end;
  B2553:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2557;
    D.Enter(18,D.Frame^);
    Exit;
  B2557:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    PC := 2561;
    D.Enter(32,D.Frame^);
    Exit;
  B2561:
    D.ReturnFrame();
    Exit;
  B2562:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2566;
    D.Enter(18,D.Frame^);
    Exit;
  B2566:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    PC := 2576;
    D.Enter(29,D.Frame^);
    Exit;
  B2576:
    begin PC := 1940; Exit end;
  B2579:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2583;
    D.Enter(18,D.Frame^);
    Exit;
  B2583:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin PC := 1940; Exit end else begin D.Step(2590); goto B2590 end;
  B2590:
    v1 := D.Check(D.Frame^+30);
    D.ResultWord(v1);
    PC := 2593;
    D.Enter(15,D.Frame^);
    Exit;
  B2593:
    v1 := D.Check(D.Frame^+24);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2583); goto B2583 end;
  B2598:
    v1 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    PC := 2601;
    D.Enter(15,D.Frame^);
    Exit;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin PC := 1940; Exit end else begin D.Step(2608); goto B2608 end;
  B2608:
    v1 := D.Check(D.Frame^+30);
    D.ResultWord(v1);
    PC := 2612;
    D.Enter(18,D.Frame^);
    Exit;
  B2612:
    v1 := D.Check(D.Frame^+24);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2601); goto B2601 end;
  B2617:
    v1 := D.Argument();
    begin D.Step(2618); goto B2618 end;
  B2618:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := LongInt(Int64(256) + (v1));
    if v2=71 then D.Finished^ := True
    else if v2=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v2));
    Exit;
  B2625:
    begin PC := 1940; Exit end;
  end;
  procedure Routine36;
  label B2628, B2647, B2653, B2682, B2688, B2695, B2705, B2713, B2715, B2719, B2728, B2760, B2766;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2628: goto B2628;
      2647: goto B2647;
      2653: goto B2653;
      2682: goto B2682;
      2688: goto B2688;
      2695: goto B2695;
      2705: goto B2705;
      2713: goto B2713;
      2715: goto B2715;
      2719: goto B2719;
      2728: goto B2728;
      2760: goto B2760;
      2766: goto B2766;
    else D.Trap('invalid continuation') end;
  B2628:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 1297699839);
    if v6=0 then begin D.Step(2695); goto B2695 end else begin D.Step(2647); goto B2647 end;
  B2647:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2688); goto B2688 end else begin D.Step(2653); goto B2653 end;
  B2653:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+65;
    D.ResultWord(v4);
    D.ResultWord(15);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.Words[D.Check(Int64(v5)+1)] := 3;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 2682;
    D.Invoke(D.Target(4),4);
    Exit;
  B2682:
    D.Release(4);
    D.Words[D.Global(3)] := 140;
    D.ReturnFrame();
    Exit;
  B2688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B2695:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 <> 255);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2713); goto B2713 end end else begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,1)];
    v4 := Ord(v3 <> 254);
    D.ResultWord(v4);
    begin D.Step(2713); goto B2713 end;
  B2713:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2719); goto B2719 end else begin D.Step(2715); goto B2715 end;
  B2715:
    D.Words[D.Global(3)] := 139;
    D.ReturnFrame();
    Exit;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (2<0) or (2>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,2)];
    v4 := Ord(v3 <> 2);
    if v4=0 then begin D.Step(2766); goto B2766 end else begin D.Step(2728); goto B2728 end;
  B2728:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+69;
    D.ResultWord(v4);
    D.ResultWord(15);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (2<0) or (2>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,2)];
    D.Words[D.Check(Int64(v5)+0)] := v8;
    D.Words[D.Check(Int64(v5)+1)] := 2;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 2760;
    D.Invoke(D.Target(4),4);
    Exit;
  B2760:
    D.Release(4);
    D.Words[D.Global(3)] := 140;
    D.ReturnFrame();
    Exit;
  B2766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2772, B2781, B2794, B2798, B2811, B2813, B2819, B2824, B2828, B2834, B2847, B2854, B2860, B2869, B2870, B2875, B2883, B2887;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2772: goto B2772;
      2781: goto B2781;
      2794: goto B2794;
      2798: goto B2798;
      2811: goto B2811;
      2813: goto B2813;
      2819: goto B2819;
      2824: goto B2824;
      2828: goto B2828;
      2834: goto B2834;
      2847: goto B2847;
      2854: goto B2854;
      2860: goto B2860;
      2869: goto B2869;
      2870: goto B2870;
      2875: goto B2875;
      2883: goto B2883;
      2887: goto B2887;
    else D.Trap('invalid continuation') end;
  B2772:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=0 then begin D.Step(2798); goto B2798 end else begin D.Step(2781); goto B2781 end;
  B2781:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+73;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2794;
    D.Invoke(D.Target(2),63);
    Exit;
  B2794:
    D.Release(1);
    begin D.Step(2813); goto B2813 end;
  B2798:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+74;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2811;
    D.Invoke(D.Target(2),63);
    Exit;
  B2811:
    D.Release(1);
    begin D.Step(2813); goto B2813 end;
  B2813:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2824); goto B2824 end else begin D.Step(2819); goto B2819 end;
  B2819:
    v1 := D.ExternalWord(D.Target(2),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B2824:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2828;
    D.Invoke(D.Target(2),18);
    Exit;
  B2828:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(2),8);
    if v2=0 then begin D.Step(2854); goto B2854 end else begin D.Step(2834); goto B2834 end;
  B2834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2847;
    D.Invoke(D.Target(3),3);
    Exit;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2854;
    D.Invoke(D.Target(2),30);
    Exit;
  B2854:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2870); goto B2870 end else begin D.Step(2860); goto B2860 end;
  B2860:
    v1 := D.ExternalWord(D.Target(2),9);
    D.Words[D.Global(3)] := v1;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    PC := 2869;
    D.Invoke(D.Target(2),3);
    Exit;
  B2869:
    D.ReturnFrame();
    Exit;
  B2870:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 2875;
    D.Invoke(D.Target(2),3);
    Exit;
  B2875:
    v1 := D.ExternalWord(D.Target(2),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2887); goto B2887 end else begin D.Step(2883); goto B2883 end;
  B2883:
    v1 := D.ExternalWord(D.Target(2),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(2887); goto B2887 end;
  B2887:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2888, B2904, B2906, B2911, B2914, B2919, B2944, B2948, B2973, B2975, B2993, B2996, B3002, B3005, B3011, B3020;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2888: goto B2888;
      2904: goto B2904;
      2906: goto B2906;
      2911: goto B2911;
      2914: goto B2914;
      2919: goto B2919;
      2944: goto B2944;
      2948: goto B2948;
      2973: goto B2973;
      2975: goto B2975;
      2993: goto B2993;
      2996: goto B2996;
      3002: goto B3002;
      3005: goto B3005;
      3011: goto B3011;
      3020: goto B3020;
    else D.Trap('invalid continuation') end;
  B2888:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2904;
    D.Enter(10,D.Frame^);
    Exit;
  B2904:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2914); goto B2914 end else begin D.Step(2906); goto B2906 end;
  B2906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(2914); goto B2914 end else begin D.Step(2911); goto B2911 end;
  B2911:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B2914:
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2948); goto B2948 end else begin D.Step(2919); goto B2919 end;
  B2919:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+75;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2944;
    D.Invoke(D.Target(4),4);
    Exit;
  B2944:
    D.Release(3);
    begin D.Step(2975); goto B2975 end;
  B2948:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+77;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2973;
    D.Invoke(D.Target(4),4);
    Exit;
  B2973:
    D.Release(3);
    begin D.Step(2975); goto B2975 end;
  B2975:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(D.Frame^+12);
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(v5);
    PC := 2993;
    D.Enter(37,D.Frame^);
    Exit;
  B2993:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3011); goto B3011 end else begin D.Step(2996); goto B2996 end;
  B2996:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3002;
    D.Enter(36,D.Frame^);
    Exit;
  B3002:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3011); goto B3011 end else begin D.Step(3005); goto B3005 end;
  B3005:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3011;
    D.Enter(14,D.Frame^);
    Exit;
  B3011:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3020;
    D.Invoke(D.Target(3),3);
    Exit;
  B3020:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B3021, B3032, B3034, B3039, B3042, B3050, B3053, B3060;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3021: goto B3021;
      3032: goto B3032;
      3034: goto B3034;
      3039: goto B3039;
      3042: goto B3042;
      3050: goto B3050;
      3053: goto B3053;
      3060: goto B3060;
    else D.Trap('invalid continuation') end;
  B3021:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3032;
    D.Enter(10,D.Frame^);
    Exit;
  B3032:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3042); goto B3042 end else begin D.Step(3034); goto B3034 end;
  B3034:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(3042); goto B3042 end else begin D.Step(3039); goto B3039 end;
  B3039:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B3042:
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3050;
    D.Enter(36,D.Frame^);
    Exit;
  B3050:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3060); goto B3060 end else begin D.Step(3053); goto B3053 end;
  B3053:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3060;
    D.Enter(14,D.Frame^);
    Exit;
  B3060:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3061, B3064, B3069, B3080, B3082;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3061: goto B3061;
      3064: goto B3064;
      3069: goto B3069;
      3080: goto B3080;
      3082: goto B3082;
    else D.Trap('invalid continuation') end;
  B3061:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3064); goto B3064 end;
  B3064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3082); goto B3082 end else begin D.Step(3069); goto B3069 end;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3080;
    D.Invoke(D.Target(3),2);
    Exit;
  B3080:
    begin D.Step(3064); goto B3064 end;
  B3082:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3083, B3087, B3092, B3095, B3101, B3112, B3114;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3083: goto B3083;
      3087: goto B3087;
      3092: goto B3092;
      3095: goto B3095;
      3101: goto B3101;
      3112: goto B3112;
      3114: goto B3114;
    else D.Trap('invalid continuation') end;
  B3083:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3087); goto B3087 end;
  B3087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3114); goto B3114 end else begin D.Step(3092); goto B3092 end;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3101); goto B3101 end else begin D.Step(3095); goto B3095 end;
  B3095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 3101;
    D.Enter(39,v3);
    Exit;
  B3101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 3112;
    D.Invoke(D.Target(3),2);
    Exit;
  B3112:
    begin D.Step(3087); goto B3087 end;
  B3114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3115, B3122, B3123, B3130, B3137, B3144, B3151, B3157, B3162;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3115: goto B3115;
      3122: goto B3122;
      3123: goto B3123;
      3130: goto B3130;
      3137: goto B3137;
      3144: goto B3144;
      3151: goto B3151;
      3157: goto B3157;
      3162: goto B3162;
    else D.Trap('invalid continuation') end;
  B3115:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3123); goto B3123 end else begin D.Step(3122); goto B3122 end;
  B3122:
    D.ReturnFrame();
    Exit;
  B3123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3130;
    D.Enter(40,v4);
    Exit;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3137;
    D.Enter(40,v4);
    Exit;
  B3137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3144;
    D.Enter(40,v4);
    Exit;
  B3144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3151;
    D.Enter(40,v4);
    Exit;
  B3151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 3157;
    D.Enter(38,v4);
    Exit;
  B3157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3162;
    D.Invoke(D.Target(3),2);
    Exit;
  B3162:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3163, B3173, B3178, B3189, B3192, B3202, B3205, B3208, B3213, B3224, B3226, B3229, B3234, B3245, B3247, B3253, B3255, B3256, B3262, B3267;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3163: goto B3163;
      3173: goto B3173;
      3178: goto B3178;
      3189: goto B3189;
      3192: goto B3192;
      3202: goto B3202;
      3205: goto B3205;
      3208: goto B3208;
      3213: goto B3213;
      3224: goto B3224;
      3226: goto B3226;
      3229: goto B3229;
      3234: goto B3234;
      3245: goto B3245;
      3247: goto B3247;
      3253: goto B3253;
      3255: goto B3255;
      3256: goto B3256;
      3262: goto B3262;
      3267: goto B3267;
    else D.Trap('invalid continuation') end;
  B3163:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+79;
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(3173); goto B3173 end;
  B3173:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3267); goto B3267 end else begin D.Step(3178); goto B3178 end;
  B3178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(3192); goto B3192 end else begin D.Step(3189); goto B3189 end;
  B3189:
    D.Trap('TRAP 72');
    Exit;
  B3192:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (32));
    v4 := Ord((v3>=0) and (v3<=7));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3255); goto B3255 end else begin D.Step(3202); goto B3202 end;
  B3202:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3205:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(3208); goto B3208 end;
  B3208:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3256); goto B3256 end else begin D.Step(3213); goto B3213 end;
  B3213:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 3224;
    D.Invoke(D.Target(3),2);
    Exit;
  B3224:
    begin D.Step(3208); goto B3208 end;
  B3226:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(3229); goto B3229 end;
  B3229:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3256); goto B3256 end else begin D.Step(3234); goto B3234 end;
  B3234:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 3245;
    D.Invoke(D.Target(3),2);
    Exit;
  B3245:
    begin D.Step(3229); goto B3229 end;
  B3247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3253;
    D.Enter(40,v3);
    Exit;
  B3253:
    begin D.Step(3256); goto B3256 end;
  B3255:
    v1 := D.Argument();
    begin D.Step(3256); goto B3256 end;
  B3256:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3262;
    D.Invoke(D.Target(3),2);
    Exit;
  B3262:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(3173); goto B3173 end;
  B3267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B3268, B3280, B3281, B3293, B3302, B3313, B3324, B3331, B3342;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3268: goto B3268;
      3280: goto B3280;
      3281: goto B3281;
      3293: goto B3293;
      3302: goto B3302;
      3313: goto B3313;
      3324: goto B3324;
      3331: goto B3331;
      3342: goto B3342;
    else D.Trap('invalid continuation') end;
  B3268:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    D.Words[D.Global(2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3281); goto B3281 end else begin D.Step(3280); goto B3280 end;
  B3280:
    D.ReturnFrame();
    Exit;
  B3281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3293;
    D.Invoke(D.Target(3),3);
    Exit;
  B3293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (10));
    D.ResultWord(v4);
    PC := 3302;
    D.Enter(39,D.Frame^);
    Exit;
  B3302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3313;
    D.Invoke(D.Target(3),3);
    Exit;
  B3313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3324;
    D.Invoke(D.Target(3),3);
    Exit;
  B3324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3331;
    D.Enter(41,D.Frame^);
    Exit;
  B3331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3342;
    D.Invoke(D.Target(3),3);
    Exit;
  B3342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B3346;
  var v1, v2: LongInt;
  begin
    case PC of
      3346: goto B3346;
    else D.Trap('invalid continuation') end;
  B3346:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B3351, B3358, B3364, B3375, B3378, B3388, B3400, B3407, B3413, B3415;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3351: goto B3351;
      3358: goto B3358;
      3364: goto B3364;
      3375: goto B3375;
      3378: goto B3378;
      3388: goto B3388;
      3400: goto B3400;
      3407: goto B3407;
      3413: goto B3413;
      3415: goto B3415;
    else D.Trap('invalid continuation') end;
  B3351:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    begin D.Step(3358); goto B3358 end;
  B3358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3415); goto B3415 end else begin D.Step(3364); goto B3364 end;
  B3364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 5198416);
    if v4=0 then begin D.Step(3378); goto B3378 end else begin D.Step(3375); goto B3375 end;
  B3375:
    D.Trap('TRAP 72');
    Exit;
  B3378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v7);
    PC := 3388;
    D.Enter(5,D.Frame^);
    Exit;
  B3388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3400;
    D.Invoke(D.Target(3),3);
    Exit;
  B3400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 3407;
    D.Invoke(D.Target(3),2);
    Exit;
  B3407:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3413;
    D.Invoke(D.Target(3),2);
    Exit;
  B3413:
    begin D.Step(3358); goto B3358 end;
  B3415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3416, B3422, B3431, B3433, B3438, B3444, B3451, B3456, B3458;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3416: goto B3416;
      3422: goto B3422;
      3431: goto B3431;
      3433: goto B3433;
      3438: goto B3438;
      3444: goto B3444;
      3451: goto B3451;
      3456: goto B3456;
      3458: goto B3458;
    else D.Trap('invalid continuation') end;
  B3416:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3431); goto B3431 end else begin D.Step(3422); goto B3422 end;
  B3422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B3431:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3433); goto B3433 end;
  B3433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3451); goto B3451 end else begin D.Step(3438); goto B3438 end;
  B3438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3451); goto B3451 end else begin D.Step(3444); goto B3444 end;
  B3444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3433); goto B3433 end;
  B3451:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3458); goto B3458 end else begin D.Step(3456); goto B3456 end;
  B3456:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3458); goto B3458 end;
  B3458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3467, B3470, B3475, B3482, B3500, B3505, B3511;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3467: goto B3467;
      3470: goto B3470;
      3475: goto B3475;
      3482: goto B3482;
      3500: goto B3500;
      3505: goto B3505;
      3511: goto B3511;
    else D.Trap('invalid continuation') end;
  B3467:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3470); goto B3470 end;
  B3470:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3500); goto B3500 end else begin D.Step(3475); goto B3475 end;
  B3475:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3500); goto B3500 end else begin D.Step(3482); goto B3482 end;
  B3482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(3470); goto B3470 end;
  B3500:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3511); goto B3511 end else begin D.Step(3505); goto B3505 end;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(3511); goto B3511 end;
  B3511:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3512, B3513, B3526, B3532, B3536, B3547, B3553, B3557;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3512: goto B3512;
      3513: goto B3513;
      3526: goto B3526;
      3532: goto B3532;
      3536: goto B3536;
      3547: goto B3547;
      3553: goto B3553;
      3557: goto B3557;
    else D.Trap('invalid continuation') end;
  B3512:
    PC := 3513;
    D.Enter(11,D.Frame^);
    Exit;
  B3513:
    D.Words[D.Global(5)] := 2147483520;
    v1 := D.Global(6);
    v2 := D.ExternalWord(D.Target(6),1);
    v3 := LongInt(Int64(v2) + (12));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 3526;
    D.Invoke(D.Target(2),62);
    Exit;
  B3526:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3536); goto B3536 end else begin D.Step(3532); goto B3532 end;
  B3532:
    v1 := D.ExternalWord(D.Target(2),4);
    D.Words[D.Global(6)] := v1;
    begin D.Step(3536); goto B3536 end;
  B3536:
    v1 := D.Global(7);
    v2 := D.ExternalWord(D.Target(6),1);
    v3 := LongInt(Int64(v2) + (12));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 3547;
    D.Invoke(D.Target(2),62);
    Exit;
  B3547:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3557); goto B3557 end else begin D.Step(3553); goto B3553 end;
  B3553:
    v1 := D.ExternalWord(D.Target(2),4);
    D.Words[D.Global(7)] := v1;
    begin D.Step(3557); goto B3557 end;
  B3557:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    168..174: Routine8;
    187..238: Routine9;
    245..398: Routine10;
    418..427: Routine12;
    448..456: Routine13;
    478..519: Routine11;
    520..520: Routine15;
    536..536: Routine16;
    566..579: Routine17;
    588..668: Routine18;
    669..702: Routine19;
    708..785: Routine20;
    786..870: Routine21;
    884..929: Routine22;
    930..979: Routine23;
    980..1222: Routine24;
    1238..1244: Routine25;
    1265..1299: Routine26;
    1300..1344: Routine27;
    1345..1410: Routine28;
    1411..1499: Routine29;
    1503..1598: Routine30;
    1599..1651: Routine31;
    1652..1719: Routine32;
    1783..1851: Routine33;
    1852..1863: Routine34;
    1877..1904: Routine35;
    1908..2448: Routine14;
    2452..2625: Routine14_1;
    2628..2766: Routine36;
    2772..2887: Routine37;
    2888..3020: Routine3;
    3021..3060: Routine4;
    3061..3082: Routine38;
    3083..3114: Routine40;
    3115..3162: Routine39;
    3163..3267: Routine41;
    3268..3342: Routine5;
    3346..3346: Routine1;
    3351..3415: Routine2;
    3416..3458: Routine6;
    3467..3511: Routine7;
    3512..3557: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
