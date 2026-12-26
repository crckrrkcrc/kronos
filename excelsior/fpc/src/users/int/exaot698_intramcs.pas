unit ExAot698_intramcs;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from int/intramcs.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init698(var Image: TCodeModule);
procedure Run698(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init698(var Image: TCodeModule);
  const DataBytes: array[0..55] of Byte = (
    105,110,116,82,65,77,0,0,132,0,0,0,135,0,0,0,142,0,0,0,218,0,0,0,28,0,0,0,70,0,0,0,
    152,0,0,0,200,0,0,0,214,0,0,0,114,0,0,0,8,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'intRAM'; Path := Name+'.pas';
    Pool := 5; Procs := 7; Code := Procs;
    Multi := 1; Extra := 11;
    Globals := 15; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 724;
    Imports[1].Target := 851;
    Imports[2].Target := 865;
  end end;

procedure Run698(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B29, B33, B37, B42, B43, B45, B49, B51, B63, B68;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      28: goto B28;
      29: goto B29;
      33: goto B33;
      37: goto B37;
      42: goto B42;
      43: goto B43;
      45: goto B45;
      49: goto B49;
      51: goto B51;
      63: goto B63;
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B28:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(29); goto B29 end;
  B29:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 33;
    D.Invoke(D.Target(1),1);
    Exit;
  B33:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    if v1=0 then begin D.Step(51); goto B51 end else begin D.Step(37); goto B37 end;
  B37:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(45); goto B45 end else begin D.Step(42); goto B42 end;
  B42:
    PC := 43;
    D.Enter(3,D.Frame^);
    Exit;
  B43:
    begin D.Step(29); goto B29 end;
  B45:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 49;
    D.Invoke(D.Target(1),4);
    Exit;
  B49:
    begin D.Step(29); goto B29 end;
  B51:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v1;
    D.Words[D.Global(7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(5)];
    v4 := v2 and not (v3);
    v5 := D.Words[D.Global(4)];
    v6 := v4 or (v5);
    D.ResultWord(v6);
    PC := 63;
    D.Invoke(D.Target(3),2);
    Exit;
  B63:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    PC := 68;
    D.Invoke(D.Target(1),2);
    Exit;
  B68:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B70, B74, B78, B82, B87, B88, B90, B94, B96, B109, B113;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      70: goto B70;
      74: goto B74;
      78: goto B78;
      82: goto B82;
      87: goto B87;
      88: goto B88;
      90: goto B90;
      94: goto B94;
      96: goto B96;
      109: goto B109;
      113: goto B113;
    else D.Trap('invalid continuation') end;
  B70:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(74); goto B74 end;
  B74:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 78;
    D.Invoke(D.Target(1),1);
    Exit;
  B78:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    if v1=0 then begin D.Step(96); goto B96 end else begin D.Step(82); goto B82 end;
  B82:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(90); goto B90 end else begin D.Step(87); goto B87 end;
  B87:
    PC := 88;
    D.Enter(3,D.Frame^);
    Exit;
  B88:
    begin D.Step(74); goto B74 end;
  B90:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 94;
    D.Invoke(D.Target(1),4);
    Exit;
  B94:
    begin D.Step(74); goto B74 end;
  B96:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.Words[D.Global(7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    v4 := v2 and not (v3);
    v5 := D.Words[D.Global(4)];
    v6 := v4 or (v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 109;
    D.Invoke(D.Target(3),1);
    Exit;
  B109:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 113;
    D.Invoke(D.Target(1),2);
    Exit;
  B113:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B114, B129, B132, B135, B142, B147, B151;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      114: goto B114;
      129: goto B129;
      132: goto B132;
      135: goto B135;
      142: goto B142;
      147: goto B147;
      151: goto B151;
    else D.Trap('invalid continuation') end;
  B114:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((v4>=0) and (v4<=2));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(147); goto B147 end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B132:
    D.Words[D.Global(4)] := 0;
    D.ReturnFrame();
    Exit;
  B135:
    D.Words[D.Global(4)] := 1073741824;
    D.ReturnFrame();
    Exit;
  B142:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B147:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B151:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B152, B157, B160, B169, B176, B177, B179, B183, B191, B194, B198, B199;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      152: goto B152;
      157: goto B157;
      160: goto B160;
      169: goto B169;
      176: goto B176;
      177: goto B177;
      179: goto B179;
      183: goto B183;
      191: goto B191;
      194: goto B194;
      198: goto B198;
      199: goto B199;
    else D.Trap('invalid continuation') end;
  B152:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(160); goto B160 end else begin D.Step(157); goto B157 end;
  B157:
    D.Trap('TRAP 72');
    Exit;
  B160:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(5)];
    v3 := v1 and not (v2);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(177); goto B177 end end else begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 65535);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(177); goto B177 end end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    begin D.Step(177); goto B177 end;
  B177:
    v1 := D.Argument();
    if v1=0 then begin D.Step(183); goto B183 end else begin D.Step(179); goto B179 end;
  B179:
    D.ResultWord(5);
    PC := 183;
    D.Invoke(D.Target(1),4);
    Exit;
  B183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,10 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 191;
    D.Invoke(D.Target(3),5);
    Exit;
  B191:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(199); goto B199 end else begin D.Step(194); goto B194 end;
  B194:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 198;
    D.Invoke(D.Target(3),3);
    Exit;
  B198:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(199); goto B199 end;
  B199:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B200, B213;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      200: goto B200;
      213: goto B213;
    else D.Trap('invalid continuation') end;
  B200:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (1048575);
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.ResultWord(v3);
    PC := 213;
    D.Invoke(D.Target(3),6);
    Exit;
  B213:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B214, B217;
  begin
    case PC of
      214: goto B214;
      217: goto B217;
    else D.Trap('invalid continuation') end;
  B214:
    PC := 217;
    D.Invoke(D.Target(3),7);
    Exit;
  B217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B218, B226;
  begin
    case PC of
      218: goto B218;
      226: goto B226;
    else D.Trap('invalid continuation') end;
  B218:
    D.Words[D.Global(5)] := -1073741824;
    D.ResultWord(0);
    PC := 226;
    D.Enter(6,D.Frame^);
    Exit;
  B226:
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..68: Routine1;
    70..113: Routine2;
    114..151: Routine6;
    152..199: Routine3;
    200..213: Routine4;
    214..217: Routine5;
    218..226: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
