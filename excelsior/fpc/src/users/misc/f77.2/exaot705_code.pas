unit ExAot705_Code;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/Code.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init705(var Image: TCodeModule);
procedure Run705(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init705(var Image: TCodeModule);
  const DataBytes: array[0..63] of Byte = (
    67,111,100,101,0,0,0,0,65,0,0,0,69,0,0,0,79,0,0,0,77,111,100,48,0,0,0,0,230,0,0,0,
    36,0,0,0,97,0,0,0,151,0,0,0,161,0,0,0,224,0,0,0,119,0,0,0,188,0,0,0,209,0,0,0);

  begin with Image do begin
    Name := 'Code'; Path := Name+'.pas';
    Pool := 7; Procs := 9; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 4; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run705(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B36, B49, B54, B62, B65, B69, B76, B79, B82, B86, B89, B93, B96;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      36: goto B36;
      49: goto B49;
      54: goto B54;
      62: goto B62;
      65: goto B65;
      69: goto B69;
      76: goto B76;
      79: goto B79;
      82: goto B82;
      86: goto B86;
      89: goto B89;
      93: goto B93;
      96: goto B96;
    else D.Trap('invalid continuation') end;
  B36:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 12);
    if v5=0 then begin D.Step(54); goto B54 end else begin D.Step(49); goto B49 end;
  B49:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B54:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=2));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(89); goto B89 end else begin D.Step(62); goto B62 end;
  B62:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B65:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B69:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 76;
    D.Enter(1,D.Frame^);
    Exit;
  B76:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B79:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 82;
    D.Enter(1,D.Frame^);
    Exit;
  B82:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 86;
    D.Enter(1,D.Frame^);
    Exit;
  B86:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B89:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B93:
    D.Trap('TRAP 70');
    Exit;
  B96:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B97, B107, B115, B118;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      97: goto B97;
      107: goto B107;
      115: goto B115;
      118: goto B118;
    else D.Trap('invalid continuation') end;
  B97:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <= 12);
    if v5=0 then begin D.Step(115); goto B115 end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B115:
    D.Trap('TRAP 72');
    Exit;
  B118:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B119, B126, B130, B134, B138, B142, B146, B150;
  var v1, v2: LongInt;
  begin
    case PC of
      119: goto B119;
      126: goto B126;
      130: goto B130;
      134: goto B134;
      138: goto B138;
      142: goto B142;
      146: goto B146;
      150: goto B150;
    else D.Trap('invalid continuation') end;
  B119:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(256);
    PC := 126;
    D.Enter(2,D.Frame^);
    Exit;
  B126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 130;
    D.Enter(2,D.Frame^);
    Exit;
  B130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 134;
    D.Enter(2,D.Frame^);
    Exit;
  B134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(0);
    PC := 138;
    D.Enter(2,D.Frame^);
    Exit;
  B138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 142;
    D.Enter(2,D.Frame^);
    Exit;
  B142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(0);
    PC := 146;
    D.Enter(2,D.Frame^);
    Exit;
  B146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(0);
    PC := 150;
    D.Enter(2,D.Frame^);
    Exit;
  B150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B151;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      151: goto B151;
    else D.Trap('invalid continuation') end;
  B151:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (16));
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B161, B169, B171;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      161: goto B161;
      169: goto B169;
      171: goto B171;
    else D.Trap('invalid continuation') end;
  B161:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 169;
    D.Enter(3,D.Frame^);
    Exit;
  B169:
    D.ResultWord(12);
    PC := 171;
    D.Enter(1,D.Frame^);
    Exit;
  B171:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+6);
    D.ForwardWords(v2,v3,1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v4,4)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Pool()+5;
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B188, B196;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      188: goto B188;
      196: goto B196;
    else D.Trap('invalid continuation') end;
  B188:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 196;
    D.Enter(1,D.Frame^);
    Exit;
  B196:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+7);
    D.ForwardWords(v2,v3,1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v5) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,4)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B209, B223;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      209: goto B209;
      223: goto B223;
    else D.Trap('invalid continuation') end;
  B209:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v4,v5,1);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(12);
    D.ResultWord(v7);
    PC := 223;
    D.Enter(2,D.Frame^);
    Exit;
  B223:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B224, B227;
  var v1, v2: LongInt;
  begin
    case PC of
      224: goto B224;
      227: goto B227;
    else D.Trap('invalid continuation') end;
  B224:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 227;
    D.Enter(3,D.Frame^);
    Exit;
  B227:
    v1 := D.Argument();
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B230;
  begin
    case PC of
      230: goto B230;
    else D.Trap('invalid continuation') end;
  B230:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..96: Routine1;
    97..118: Routine2;
    119..150: Routine6;
    151..151: Routine3;
    161..171: Routine4;
    188..196: Routine7;
    209..223: Routine8;
    224..227: Routine5;
    230..230: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
