unit ExAot799_piano;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/piano.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init799(var Image: TCodeModule);
procedure Run799(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init799(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    112,105,97,110,111,0,0,0,114,0,0,0,120,0,0,0,142,0,0,0,126,0,0,0,132,0,0,0,29,0,0,0,
    35,0,0,0,41,0,0,0,47,0,0,0,53,0,0,0,59,0,0,0,65,0,0,0,71,0,0,0,77,0,0,0,
    83,0,0,0,89,0,0,0,95,0,0,0,97,119,115,101,100,102,116,103,121,104,117,106,0,0,0,0,147,0,0,0,
    8,0,0,0);

  begin with Image do begin
    Name := 'piano'; Path := Name+'.pas';
    Pool := 23; Procs := 2; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 866;
    Imports[1].Target := 267;
  end end;

procedure Run799(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B8, B26, B29, B35, B41, B47, B53, B59, B65, B71, B77, B83, B89, B95, B101, B103, B111, B114, B120, B126, B132, B138, B142, B146;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8: goto B8;
      26: goto B26;
      29: goto B29;
      35: goto B35;
      41: goto B41;
      47: goto B47;
      53: goto B53;
      59: goto B59;
      65: goto B65;
      71: goto B71;
      77: goto B77;
      83: goto B83;
      89: goto B89;
      95: goto B95;
      101: goto B101;
      103: goto B103;
      111: goto B111;
      114: goto B114;
      120: goto B120;
      126: goto B126;
      132: goto B132;
      138: goto B138;
      142: goto B142;
      146: goto B146;
    else D.Trap('invalid continuation') end;
  B8:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+7;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord((v5>=0) and (v5<=11));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(101); goto B101 end else begin D.Step(26); goto B26 end;
  B26:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B29:
    D.Words[D.Check(D.Frame^+6)] := 7643;
    begin D.Step(103); goto B103 end;
  B35:
    D.Words[D.Check(D.Frame^+6)] := 7214;
    begin D.Step(103); goto B103 end;
  B41:
    D.Words[D.Check(D.Frame^+6)] := 6809;
    begin D.Step(103); goto B103 end;
  B47:
    D.Words[D.Check(D.Frame^+6)] := 6427;
    begin D.Step(103); goto B103 end;
  B53:
    D.Words[D.Check(D.Frame^+6)] := 6066;
    begin D.Step(103); goto B103 end;
  B59:
    D.Words[D.Check(D.Frame^+6)] := 5726;
    begin D.Step(103); goto B103 end;
  B65:
    D.Words[D.Check(D.Frame^+6)] := 5404;
    begin D.Step(103); goto B103 end;
  B71:
    D.Words[D.Check(D.Frame^+6)] := 5101;
    begin D.Step(103); goto B103 end;
  B77:
    D.Words[D.Check(D.Frame^+6)] := 4815;
    begin D.Step(103); goto B103 end;
  B83:
    D.Words[D.Check(D.Frame^+6)] := 4545;
    begin D.Step(103); goto B103 end;
  B89:
    D.Words[D.Check(D.Frame^+6)] := 4289;
    begin D.Step(103); goto B103 end;
  B95:
    D.Words[D.Check(D.Frame^+6)] := 4049;
    begin D.Step(103); goto B103 end;
  B101:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := Ord((v2>=0) and (v2<=4));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(138); goto B138 end else begin D.Step(111); goto B111 end;
  B111:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(142); goto B142 end;
  B120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(142); goto B142 end;
  B126:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(142); goto B142 end;
  B132:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(142); goto B142 end;
  B138:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B142:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 146;
    D.Invoke(D.Target(2),2);
    Exit;
  B146:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B147, B151, B156, B160, B166, B171, B196, B218, B225, B231, B255, B278, B287, B296, B301, B308, B311, B317, B322, B325, B331, B337, B340, B344, B355, B360, B369;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      147: goto B147;
      151: goto B151;
      156: goto B156;
      160: goto B160;
      166: goto B166;
      171: goto B171;
      196: goto B196;
      218: goto B218;
      225: goto B225;
      231: goto B231;
      255: goto B255;
      278: goto B278;
      287: goto B287;
      296: goto B296;
      301: goto B301;
      308: goto B308;
      311: goto B311;
      317: goto B317;
      322: goto B322;
      325: goto B325;
      331: goto B331;
      337: goto B337;
      340: goto B340;
      344: goto B344;
      355: goto B355;
      360: goto B360;
      369: goto B369;
    else D.Trap('invalid continuation') end;
  B147:
    D.ResultWord(0);
    PC := 151;
    D.Invoke(D.Target(1),1);
    Exit;
  B151:
    D.Words[D.Global(6)] := 2;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    begin D.Step(156); goto B156 end;
  B156:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(7)] := 11;
    begin D.Step(160); goto B160 end;
  B160:
    D.Words[D.Global(5)] := 64;
    D.Words[D.Global(8)] := 230;
    begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(196); goto B196 end else begin D.Step(171); goto B171 end;
  B171:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(1) + (v6));
    if (v7<0) or (v7>24) then D.Trap('range');
    v8 := -(1);
    D.Words[D.Check(Int64(v4)+(v7))] := v8;
    begin D.Step(218); goto B218 end;
  B196:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(1) + (v6));
    if (v7<0) or (v7>24) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v7))] := 0;
    begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(1354) shr (v1 and 31)));
    if v2=0 then begin D.Step(255); goto B255 end else begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 160);
    if v2=0 then begin D.Step(255); goto B255 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(1) + (v6));
    if (v7<0) or (v7>24) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v7))] := 0;
    begin D.Step(278); goto B278 end;
  B255:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    if (v3<0) or (v3>299) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*25);
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(1) + (v6));
    if (v7<0) or (v7>24) then D.Trap('range');
    v8 := -(1);
    D.Words[D.Check(Int64(v4)+(v7))] := v8;
    begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(166); goto B166 end else begin D.Step(287); goto B287 end;
  B287:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(160); goto B160 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 301;
    D.Invoke(D.Target(2),1);
    Exit;
  B301:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(311); goto B311 end else begin D.Step(308); goto B308 end;
  B308:
    D.Finished^ := True;
    Exit;
  B311:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(325); goto B325 end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(325); goto B325 end else begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(325); goto B325 end;
  B325:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(340); goto B340 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(340); goto B340 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(340); goto B340 end;
  B340:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(7)] := 11;
    begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+19;
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>12) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v1 = v4);
    if v5=0 then begin D.Step(360); goto B360 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 360;
    D.Enter(1,D.Frame^);
    Exit;
  B360:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(344); goto B344 end else begin D.Step(369); goto B369 end;
  B369:
    begin D.Step(156); goto B156 end;
  end;
begin
  case PC of
    8..146: Routine1;
    147..369: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
