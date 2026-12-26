unit ExAot589_inNum;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inNum.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init589(var Image: TCodeModule);
procedure Run589(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init589(var Image: TCodeModule);
  const DataBytes: array[0..95] of Byte = (
    105,110,78,117,109,0,0,0,171,0,0,0,177,0,0,0,189,0,0,0,183,0,0,0,206,0,0,0,206,0,0,0,
    206,0,0,0,206,0,0,0,206,0,0,0,206,0,0,0,206,0,0,0,206,0,0,0,195,0,0,0,200,0,0,0,
    210,0,0,0,32,0,0,0,47,0,0,0,62,0,0,0,83,0,0,0,104,0,0,0,129,0,0,0,154,0,0,0);

  begin with Image do begin
    Name := 'inNum'; Path := Name+'.pas';
    Pool := 16; Procs := 8; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 4; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 227;
  end end;

procedure Run589(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B32, B38, B41;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      32: goto B32;
      38: goto B38;
      41: goto B41;
    else D.Trap('invalid continuation') end;
  B32:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(41); goto B41 end else begin D.Step(38); goto B38 end;
  B38:
    D.Trap('TRAP 72');
    Exit;
  B41:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(RealValue(v2) + RealValue(v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B47, B53, B56;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      47: goto B47;
      53: goto B53;
      56: goto B56;
    else D.Trap('invalid continuation') end;
  B47:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(56); goto B56 end else begin D.Step(53); goto B53 end;
  B53:
    D.Trap('TRAP 72');
    Exit;
  B56:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(RealValue(v2) - RealValue(v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B62, B68, B71;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      62: goto B62;
      68: goto B68;
      71: goto B71;
    else D.Trap('invalid continuation') end;
  B62:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(71); goto B71 end else begin D.Step(68); goto B68 end;
  B68:
    D.Trap('TRAP 72');
    Exit;
  B71:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := RealBits(RealValue(v2) * RealValue(v3));
    v5 := RealBits(RealValue(v4) * RealValue(1082130432));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B83, B89, B92;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      83: goto B83;
      89: goto B89;
      92: goto B92;
    else D.Trap('invalid continuation') end;
  B83:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(92); goto B92 end else begin D.Step(89); goto B89 end;
  B89:
    D.Trap('TRAP 72');
    Exit;
  B92:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if RealValue(v3)=0 then D.Trap('real division by zero');
    v4 := RealBits(RealValue(v2) / RealValue(v3));
    if RealValue(1082130432)=0 then D.Trap('real division by zero');
    v5 := RealBits(RealValue(v4) / RealValue(1082130432));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B104, B109, B114, B117;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      104: goto B104;
      109: goto B109;
      114: goto B114;
      117: goto B117;
    else D.Trap('invalid continuation') end;
  B104:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(117); goto B117 end else begin D.Step(114); goto B114 end;
  B114:
    D.Trap('TRAP 72');
    Exit;
  B117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := RealBits(v2);
    if RealValue(1082130432)=0 then D.Trap('real division by zero');
    v4 := RealBits(RealValue(v3) / RealValue(1082130432));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B129, B139, B142;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      129: goto B129;
      139: goto B139;
      142: goto B142;
    else D.Trap('invalid continuation') end;
  B129:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 14);
    if v5=0 then begin D.Step(142); goto B142 end else begin D.Step(139); goto B139 end;
  B139:
    D.Trap('TRAP 72');
    Exit;
  B142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := RealBits(RealValue(v2) * RealValue(1082130432));
    v4 := Trunc(RealValue(v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B154, B168, B171, B176, B177, B182, B183, B188, B189, B194, B195, B199, B200, B204, B205, B206, B209;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      154: goto B154;
      168: goto B168;
      171: goto B171;
      176: goto B176;
      177: goto B177;
      182: goto B182;
      183: goto B183;
      188: goto B188;
      189: goto B189;
      194: goto B194;
      195: goto B195;
      199: goto B199;
      200: goto B200;
      204: goto B204;
      205: goto B205;
      206: goto B206;
      209: goto B209;
    else D.Trap('invalid continuation') end;
  B154:
    D.SaveValues();
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=13));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(205); goto B205 end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B171:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 176;
    D.Enter(1,D.Frame^);
    Exit;
  B176:
    D.ReturnFrame();
    Exit;
  B177:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 182;
    D.Enter(2,D.Frame^);
    Exit;
  B182:
    D.ReturnFrame();
    Exit;
  B183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 188;
    D.Enter(4,D.Frame^);
    Exit;
  B188:
    D.ReturnFrame();
    Exit;
  B189:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 194;
    D.Enter(3,D.Frame^);
    Exit;
  B194:
    D.ReturnFrame();
    Exit;
  B195:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 199;
    D.Enter(6,D.Frame^);
    Exit;
  B199:
    D.ReturnFrame();
    Exit;
  B200:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 204;
    D.Enter(5,D.Frame^);
    Exit;
  B204:
    D.ReturnFrame();
    Exit;
  B205:
    v1 := D.Argument();
    begin D.Step(206); goto B206 end;
  B206:
    D.Trap('TRAP 69');
    Exit;
  B209:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B210;
  var v1: LongInt;
  begin
    case PC of
      210: goto B210;
    else D.Trap('invalid continuation') end;
  B210:
    v1 := D.Token(0,7);
    D.Words[D.ExternalAddress(D.Target(1),7)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    32..41: Routine1;
    47..56: Routine2;
    62..71: Routine3;
    83..92: Routine4;
    104..117: Routine5;
    129..142: Routine6;
    154..209: Routine7;
    210..210: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
