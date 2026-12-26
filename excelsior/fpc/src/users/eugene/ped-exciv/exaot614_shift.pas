unit ExAot614_shift;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/shift.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init614(var Image: TCodeModule);
procedure Run614(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init614(var Image: TCodeModule);
  const DataBytes: array[0..27] of Byte = (
    115,104,105,102,116,0,0,0,177,0,0,0,153,0,0,0,12,0,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'shift'; Path := Name+'.pas';
    Pool := 2; Procs := 3; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 14; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 407;
    Imports[2].Target := 414;
    Imports[3].Target := 419;
    Imports[4].Target := 402;
    Imports[5].Target := 401;
    Imports[6].Target := 399;
    Imports[7].Target := 845;
    Imports[8].Target := 55;
  end end;

procedure Run614(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B12, B29, B30, B33, B40, B44, B46, B47, B52, B59, B61, B66, B70, B72, B73, B76, B81, B82, B105, B109, B141, B146, B147;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      12: goto B12;
      29: goto B29;
      30: goto B30;
      33: goto B33;
      40: goto B40;
      44: goto B44;
      46: goto B46;
      47: goto B47;
      52: goto B52;
      59: goto B59;
      61: goto B61;
      66: goto B66;
      70: goto B70;
      72: goto B72;
      73: goto B73;
      76: goto B76;
      81: goto B81;
      82: goto B82;
      105: goto B105;
      109: goto B109;
      141: goto B141;
      146: goto B146;
      147: goto B147;
    else D.Trap('invalid continuation') end;
  B12:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(30); goto B30 end else begin D.Step(29); goto B29 end;
  B29:
    D.ReturnFrame();
    Exit;
  B30:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(52); goto B52 end else begin D.Step(33); goto B33 end;
  B33:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(44); goto B44 end end else begin D.Step(40); goto B40 end;
  B40:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(44); goto B44 end;
  B44:
    v1 := D.Argument();
    if v1=0 then begin D.Step(47); goto B47 end else begin D.Step(46); goto B46 end;
  B46:
    D.ReturnFrame();
    Exit;
  B47:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(76); goto B76 end;
  B52:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(61); goto B61 end else begin D.Step(59); goto B59 end;
  B59:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 61;
    D.Enter(1,D.Frame^);
    Exit;
  B61:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(70); goto B70 end end else begin D.Step(66); goto B66 end;
  B66:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(70); goto B70 end;
  B70:
    v1 := D.Argument();
    if v1=0 then begin D.Step(73); goto B73 end else begin D.Step(72); goto B72 end;
  B72:
    D.ReturnFrame();
    Exit;
  B73:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(82); goto B82 end else begin D.Step(81); goto B81 end;
  B81:
    D.ReturnFrame();
    Exit;
  B82:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Check(Int64(v6)+Int64(v9)*3);
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 105;
    D.Invoke(D.Target(5),1);
    Exit;
  B105:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 109;
    D.Invoke(D.Target(5),9);
    Exit;
  B109:
    v1 := D.ExternalAddress(D.Target(5),2);
    Inc(D.Words[D.Check(v1)],32768);
    v2 := D.ExternalAddress(D.Target(5),3);
    Inc(D.Words[D.Check(v2)],32768);
    v3 := D.ExternalAddress(D.Target(5),4);
    Inc(D.Words[D.Check(v3)],32768);
    v4 := D.ExternalAddress(D.Target(5),5);
    Inc(D.Words[D.Check(v4)],32768);
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    PC := 141;
    D.Invoke(D.Target(5),8);
    Exit;
  B141:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(147); goto B147 end else begin D.Step(146); goto B146 end;
  B146:
    D.ReturnFrame();
    Exit;
  B147:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(105); goto B105 end;
  end;
  procedure Routine1;
  label B153, B166, B176;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      153: goto B153;
      166: goto B166;
      176: goto B176;
    else D.Trap('invalid continuation') end;
  B153:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Token(0,2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 166;
    D.Invoke(D.Target(3),5);
    Exit;
  B166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 176;
    D.Invoke(D.Target(3),5);
    Exit;
  B176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B177, B182, B187, B193, B196, B201, B204, B208;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      177: goto B177;
      182: goto B182;
      187: goto B187;
      193: goto B193;
      196: goto B196;
      201: goto B201;
      204: goto B204;
      208: goto B208;
    else D.Trap('invalid continuation') end;
  B177:
    D.Words[D.Global(2)] := 2147483520;
    PC := 182;
    D.Invoke(D.Target(2),3);
    Exit;
  B182:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 187;
    D.Invoke(D.Target(2),1);
    Exit;
  B187:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(196); goto B196 end else begin D.Step(193); goto B193 end;
  B193:
    D.Finished^ := True;
    Exit;
  B196:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 201;
    D.Invoke(D.Target(4),1);
    Exit;
  B201:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    D.ResultWord(v1);
    PC := 204;
    D.Enter(1,D.Frame^);
    Exit;
  B204:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 208;
    D.Invoke(D.Target(4),3);
    Exit;
  B208:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    12..147: Routine2;
    153..176: Routine1;
    177..208: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
